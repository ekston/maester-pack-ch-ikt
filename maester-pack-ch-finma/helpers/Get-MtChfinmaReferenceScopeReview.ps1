function Get-MtChfinmaReferenceScopeReview {
    # Conservative guard for selected native passes, not an effective-policy simulator.
    [CmdletBinding()]
    [OutputType([string])]
    param([Parameter(Mandatory)][string]$Id)
    if ($Id -eq 'CIS.M365.5.3.1') {
        $roles = @(Invoke-MtGraphRequest -RelativeUri 'roleManagement/directory/roleDefinitions' -ApiVersion beta -Filter 'isPrivileged eq true' -ErrorAction Stop)
        $instances = @(Invoke-MtGraphRequest -RelativeUri 'roleManagement/directory/roleAssignmentScheduleInstances' -QueryParameters @{ expand = 'principal' } -ErrorAction Stop)
        if ($roles.Count -eq 0 -or @($roles | Where-Object { -not $_.id }).Count -gt 0) { return 'Privileged role definitions absent or incomplete.' }
        if (@($instances | Where-Object { -not $_.roleDefinitionId -or -not $_.principalId }).Count -gt 0) { return 'Role assignment inventory incomplete.' }
        if (@($instances | Where-Object { $_.roleDefinitionId -in $roles.id }).Count -eq 0) { return 'No privileged assignment instances evaluated; manual inventory review required.' }
        return ''
    }
    if ($Id -notin @('CIS.M365.5.2.2.2','CISA.MS.AAD.3.6','CISA.MS.AAD.1.1','CIS.M365.5.2.2.6','CIS.M365.5.2.2.7','CIS.M365.5.2.2.9','CIS.M365.5.2.2.12','CIS.M365.5.2.2.10')) { return '' }
    $policies = @(Get-MtConditionalAccessPolicy -ErrorAction Stop)
    if ($policies.Count -eq 0) { return 'No Conditional Access policies returned for native pass.' }
    if (@($policies | Where-Object { -not $_.id -or $_.state -notin @('enabled','disabled','enabledForReportingButNotEnforced') }).Count -gt 0) { return 'Policy inventory missing ID or recognised state.' }
    if (@($policies.id | Sort-Object -Unique).Count -ne $policies.Count) { return 'Policy inventory contains duplicate IDs.' }
    $candidates = 0
    foreach ($policy in $policies) {
        if ($policy.state -ne 'enabled') { continue }
        $c = $policy.conditions
        $g = $policy.grantControls
        if ($null -eq $c) { return 'Enabled policy lacks condition metadata.' }
        # Session-only policies have no grants and cannot be native candidates.
        if ($null -eq $g) { continue }
        $candidate = switch ($Id) {
            'CISA.MS.AAD.1.1' { 'block' -in $g.builtInControls -and ('other' -in $c.clientAppTypes -or 'exchangeActiveSync' -in $c.clientAppTypes) }
            'CISA.MS.AAD.3.6' { $null -ne $g.authenticationStrength }
            'CIS.M365.5.2.2.12' { 'block' -in $g.builtInControls -and 'deviceCodeFlow' -in @((@($c.authenticationFlows.transferMethods) -join ',') -split ',' | ForEach-Object { $_.Trim() }) }
            'CIS.M365.5.2.2.9' { 'compliantDevice' -in $g.builtInControls -or 'domainJoinedDevice' -in $g.builtInControls }
            'CIS.M365.5.2.2.10' { 'urn:user:registersecurityinfo' -in $c.applications.includeUserActions }
            'CIS.M365.5.2.2.6' { @($c.userRiskLevels | Where-Object { $_ }).Count -gt 0 }
            'CIS.M365.5.2.2.7' { @($c.signInRiskLevels | Where-Object { $_ }).Count -gt 0 }
            default { 'mfa' -in $g.builtInControls -or $null -ne $g.authenticationStrength }
        }
        if (-not $candidate) { continue }
        $candidates++
        if ($null -eq $c.users -or $null -eq $c.applications) { return 'Candidate policy lacks user or application scope metadata.' }
        if (@(@($c.users.excludeUsers) + @($c.users.excludeGroups) + @($c.users.excludeRoles) + @($c.applications.excludeApplications) | Where-Object { $_ }).Count -gt 0 -or $null -ne $c.users.excludeGuestsOrExternalUsers) {
            return 'Potentially matching enabled policy has exclusions; resolve population, emergency accounts and alternative policies manually.'
        }
        if ($Id -in @('CISA.MS.AAD.1.1','CISA.MS.AAD.3.6')) {
            if ($c.platforms -or $c.locations -or $c.devices -or @($c.userRiskLevels | Where-Object { $_ }).Count -gt 0 -or @($c.signInRiskLevels | Where-Object { $_ }).Count -gt 0 -or @($c.insiderRiskLevels | Where-Object { $_ }).Count -gt 0 -or $c.authenticationFlows -or $c.clientApplications) { return 'Potentially matching CISA policy has additional scope conditions; effective coverage needs review.' }
            if ($Id -eq 'CISA.MS.AAD.3.6' -and @($c.clientAppTypes | Where-Object { $_ -and $_ -ne 'all' }).Count -gt 0) { return 'Phishing-resistant policy may be limited by client type.' }
            if ($Id -eq 'CISA.MS.AAD.3.6' -and $g.authenticationStrength.id -ne '00000000-0000-0000-0000-000000000004') { return 'Authentication strength is not the documented built-in phishing-resistant strength ID; inspect custom combinations.' }
            if ($Id -eq 'CISA.MS.AAD.3.6' -and $g.operator -eq 'OR' -and @($g.builtInControls | Where-Object { $_ }).Count -gt 0) { return 'Alternative grants may bypass authentication strength.' }
        }
        if ($Id -in @('CIS.M365.5.2.2.2','CIS.M365.5.2.2.6','CIS.M365.5.2.2.7') -and $g.authenticationStrength -and $g.authenticationStrength.id -notin @('00000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-000000000004')) { return 'Custom authentication strength requires validation of allowed combinations.' }
    }
    if ($candidates -eq 0) { return 'No potentially matching enabled policy found for native pass.' }
    return ''
}
