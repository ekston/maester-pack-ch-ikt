function Test-MtChiktTargetedMamPolicy {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory)][ValidateSet('iOS','Android')][string]$Platform,
        [Parameter(Mandatory)][ValidateSet('Transfer','Encryption')][string]$Setting
    )
    $endpoint = if ($Platform -eq 'iOS') { '/beta/deviceAppManagement/iosManagedAppProtections' } else { '/beta/deviceAppManagement/androidManagedAppProtections' }
    $uri = $endpoint + '?$expand=assignments'
    $visited = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    $ids = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $matches = 0
    while ($uri) {
        if ($visited.Count -ge 1000 -or -not $visited.Add($uri)) { throw 'Targeted MAM pagination repeated or exceeded safety limit.' }
        $page = Invoke-MgGraphRequest -Method GET -Uri $uri -OutputType Hashtable -ErrorAction Stop
        if ($page -isnot [System.Collections.IDictionary] -or $page['value'] -isnot [System.Collections.IList]) { throw 'Targeted MAM response lacks a collection.' }
        foreach ($policy in $page['value']) {
            if ($policy -isnot [System.Collections.IDictionary] -or -not $policy['id'] -or -not $ids.Add([string]$policy['id'])) { throw 'Targeted MAM inventory contains missing or duplicate policy IDs.' }
            if ($policy['isAssigned'] -isnot [bool] -or -not $policy['isAssigned'] -or $policy['assignments'] -isnot [System.Collections.IList]) { continue }
            if ($policy['assignments@odata.nextLink']) { continue }
            $inclusion = @($policy['assignments'] | Where-Object {
                $_.target.'@odata.type' -in @('#microsoft.graph.groupAssignmentTarget','#microsoft.graph.allLicensedUsersAssignmentTarget') -and
                ($_.target.'@odata.type' -ne '#microsoft.graph.groupAssignmentTarget' -or $_.target.groupId)
            }).Count -gt 0
            if (-not $inclusion) { continue }
            $match = switch ($Setting) {
                'Transfer' {
                    $policy['allowedOutboundDataTransferDestinations'] -in @('managedApps','none') -and
                    $policy['allowedOutboundClipboardSharingLevel'] -in @('managedApps','managedAppsWithPasteIn','blocked') -and
                    $policy['saveAsBlocked'] -is [bool] -and $policy['saveAsBlocked'] -and
                    $policy['dataBackupBlocked'] -is [bool] -and $policy['dataBackupBlocked']
                }
                'Encryption' {
                    if ($Platform -eq 'iOS') {
                        $policy['appDataEncryptionType'] -in @('whenDeviceLocked','whenDeviceLockedExceptOpenFiles','afterDeviceRestart')
                    } else {
                        $policy['encryptAppData'] -is [bool] -and $policy['encryptAppData'] -and
                        $policy['disableAppEncryptionIfDeviceEncryptionIsEnabled'] -is [bool] -and -not $policy['disableAppEncryptionIfDeviceEncryptionIsEnabled']
                    }
                }
            }
            if ($match) { $matches++ }
        }
        $uri = $page['@odata.nextLink']
        if ($uri) {
            $next = $null
            if (-not [Uri]::TryCreate([string]$uri,[UriKind]::Absolute,[ref]$next) -or $next.Scheme -ne 'https' -or $next.Host -ne 'graph.microsoft.com' -or -not $next.IsDefaultPort -or $next.UserInfo -or $next.Fragment -or $next.AbsolutePath -ne $endpoint) {
                throw 'Unexpected targeted MAM pagination URL.'
            }
            $uri = $next.AbsoluteUri
        }
    }
    $detail = "Targeted $Platform app protection policies returned: $($ids.Count); matching $Setting configuration with consistent inclusion signals: $matches. Does not establish effective assignments, app coverage, or protection across the population."
    if ($matches -gt 0) {
        Add-MtTestResultDetail -Result $detail
        return $true
    }
    Add-MtTestResultDetail -Result "$detail Review applicability, assignment metadata, policy settings and alternative controls." -Investigate
    return $null
}
