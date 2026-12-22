function Test-MtChfinmaSharingCeiling {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][ValidateSet('SharePoint','OneDrive')][string]$Workload)
    # Microsoft documents OneDrive's sharing ceiling cannot exceed SharePoint's.
    # This read proves the SharePoint setting, not the separate OneDrive setting.
    $data = Invoke-MgGraphRequest -Method GET -Uri 'https://graph.microsoft.com/v1.0/admin/sharepoint/settings' -OutputType Hashtable -ErrorAction Stop
    $known = @('disabled','existingExternalUserSharingOnly','externalUserSharingOnly','externalUserAndGuestSharing')
    if ($null -eq $data -or -not $data.ContainsKey('sharingCapability') -or $data['sharingCapability'] -isnot [string] -or $data['sharingCapability'] -notin $known) {
        Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason 'Graph did not return a recognised SharePoint sharingCapability. No sharing verdict can be established.'
        return $null
    }
    $actual = $data['sharingCapability']
    $detail = "Observed SharePoint tenant sharingCapability = $actual via Microsoft Graph. Unadmitted evidence lead only; no reference-profile mapping."
    if ($Workload -eq 'SharePoint') {
        if ($actual -ne 'externalUserAndGuestSharing') {
            Add-MtTestResultDetail -Result "$detail Anonymous sharing is not permitted by the tenant ceiling. Individual links and access were not inspected."
            return $true
        }
        Add-MtTestResultDetail -Result "$detail The tenant ceiling permits anonymous sharing; review scope and approved exceptions." -Investigate
        return $null
    }
    if ($actual -eq 'disabled') {
        Add-MtTestResultDetail -Result "$detail Microsoft documents that OneDrive cannot be more permissive than SharePoint. The OneDrive upper bound establishes internal-only sharing under the documented service constraint. Inferred evidence; the separate OneDrive setting was not read."
        return $true
    }
    Add-MtTestResultDetail -Result "$detail The upper bound is too permissive to establish OneDrive's actual ceiling. Its separate setting may be stricter. Inspect the OneDrive slider in SharePoint Admin Center > Policies > Sharing and record the direct value, applicable scope, date and evidence reference in the hybrid review; assess any justified exception separately. Do not narrow SharePoint solely to obtain a pass. This is unresolved evidence, not a detected OneDrive deviation." -Investigate
    return $null
}
