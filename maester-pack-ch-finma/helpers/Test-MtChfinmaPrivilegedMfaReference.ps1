function Test-MtChfinmaPrivilegedMfaReference {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    # Exact role IDs from the pinned Maester 3.0.0 CISA comparison; do not
    # derive a smaller population from a partially returned role inventory.
    $required = @(
        '62e90394-69f5-4237-9190-012177145e10','fe930be7-5e62-47db-91af-98c3a49a38b1',
        '29232cdf-9323-42fd-ade2-1d097af3e4de','f28a1f50-f6e7-4571-818b-6a12f2af6b6c',
        '9b895d92-2cd3-44c7-9d02-a6ac2d5ea5c3','e8611ab8-c189-46e8-94e1-60213ab1f814',
        '158c047a-c907-4556-b7ef-446551a6b5f7','8ac3fc64-6eca-42ea-9e69-59f4c7b60eb2'
    )
    $policies = @(Get-MtConditionalAccessPolicy -ErrorAction Stop)
    if ($policies.Count -eq 0 -or @($policies | Where-Object { -not $_.id -or $_.state -notin @('enabled','disabled','enabledForReportingButNotEnforced') }).Count -gt 0 -or @($policies.id | Sort-Object -Unique).Count -ne $policies.Count) {
        Add-MtTestResultDetail -Result 'Conditional Access inventory absent, incomplete or duplicated; no positive evidence.' -Investigate
        return $null
    }
    $matchCount = 0
    foreach ($policy in $policies) {
        if ($policy.state -ne 'enabled') { continue }
        $c = $policy.conditions
        $g = $policy.grantControls
        if ($null -eq $c) {
            Add-MtTestResultDetail -Result 'Enabled policy has missing condition metadata; review inventory.' -Investigate
            return $null
        }
        if ($null -eq $g -or $g.authenticationStrength.id -ne '00000000-0000-0000-0000-000000000004') { continue }
        if ($null -eq $c.users -or $null -eq $c.applications -or $c.users.includeRoles -isnot [System.Collections.IList] -or $c.applications.includeApplications -isnot [System.Collections.IList] -or $c.clientAppTypes -isnot [System.Collections.IList]) { continue }
        $roles = @($c.users.includeRoles)
        if (@($roles | Where-Object { $_ -isnot [string] -or $_ -notmatch '^[0-9a-fA-F]{8}-(?:[0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$' }).Count -ne 0 -or @($roles | Sort-Object -Unique).Count -ne $roles.Count -or @($required | Where-Object { $_ -notin $roles }).Count -gt 0) { continue }
        if ($c.applications.includeApplications.Count -ne 1 -or $c.applications.includeApplications[0] -ne 'All' -or $c.clientAppTypes.Count -ne 1 -or $c.clientAppTypes[0] -ne 'all') { continue }
        if (@(@($c.users.excludeUsers)+@($c.users.excludeGroups)+@($c.users.excludeRoles)+@($c.applications.excludeApplications)+@($c.applications.includeUserActions)+@($c.applications.includeAuthenticationContextClassReferences) | Where-Object { $null -ne $_ }).Count -gt 0 -or $null -ne $c.users.excludeGuestsOrExternalUsers -or $null -ne $c.applications.applicationFilter) { continue }
        if ($null -ne $c.platforms -or $null -ne $c.locations -or $null -ne $c.devices -or $null -ne $c.authenticationFlows -or $null -ne $c.clientApplications -or @(@($c.userRiskLevels)+@($c.signInRiskLevels)+@($c.insiderRiskLevels)+@($c.servicePrincipalRiskLevels) | Where-Object { $null -ne $_ }).Count -gt 0) { continue }
        # Conservative shape allowlists; future populated scope/grant fields cannot establish a pass.
        $objects = @(
            @{Object=$policy;Known=@('id','templateId','displayName','description','createdDateTime','modifiedDateTime','deletedDateTime','state','sessionControls','conditions','grantControls','@odata.type','@odata.context')},
            @{Object=$c;Known=@('users','applications','platforms','locations','devices','authenticationFlows','clientApplications','clientAppTypes','userRiskLevels','signInRiskLevels','insiderRiskLevels','servicePrincipalRiskLevels','@odata.type')},
            @{Object=$c.users;Known=@('includeUsers','excludeUsers','includeGroups','excludeGroups','includeRoles','excludeRoles','includeGuestsOrExternalUsers','excludeGuestsOrExternalUsers','@odata.type')},
            @{Object=$c.applications;Known=@('includeApplications','excludeApplications','includeUserActions','includeAuthenticationContextClassReferences','applicationFilter','@odata.type')},
            @{Object=$g;Known=@('operator','builtInControls','authenticationStrength','termsOfUse','customAuthenticationFactors','@odata.type','authenticationStrength@odata.context')}
        )
        $unknown = $false
        foreach ($entry in $objects) {
            $obj=$entry.Object
            $fields=if ($obj -is [System.Collections.IDictionary]) {@($obj.Keys)} else {@($obj.PSObject.Properties.Name)}
            foreach ($field in $fields) {
                if ($field -notin $entry.Known -and $null -ne $obj.$field) { $unknown=$true }
            }
        }
        if ($unknown -or $g.operator -notin @('AND','OR')) { continue }
        # Only the stable built-in ID, with no alternate OR grant or unknown grant route.
        if ($g.operator -eq 'OR' -and @(@($g.builtInControls)+@($g.termsOfUse)+@($g.customAuthenticationFactors) | Where-Object { $null -ne $_ }).Count -gt 0) { continue }
        if ('block' -in @($g.builtInControls)) { continue }
        $matchCount++
    }
    if ($matchCount -eq 0) {
        Add-MtTestResultDetail -Result 'No enabled, fully scoped policy with the documented phishing-resistant strength ID and all pinned highly privileged roles established. Review equivalent strengths, alternative policies and approved exclusions manually; do not remove emergency access to obtain a pass.' -Investigate
        return $null
    }
    Add-MtTestResultDetail -Result 'Built-in phishing-resistant authentication strength ID and exact required role inclusion matched a broad enabled Conditional Access policy. Native CISA.MS.AAD.3.6 is a separate comparator (display-name dependent). Configuration evidence only; assess effective coverage and exceptions separately.'
    return $true
}
