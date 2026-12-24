function Get-MtChfinmaReferenceScopeReview {
    # Conservative guard for selected native passes, not an effective-policy simulator.
    [CmdletBinding()]
    [OutputType([string])]
    param([Parameter(Mandatory)][string]$Id)
    if ($Id -eq 'CISA.MS.AAD.7.2') {
        $members = @(Get-MtRoleMember -RoleId '62e90394-69f5-4237-9190-012177145e10' -ErrorAction Stop)
        if (@($members | Where-Object { $_.'@odata.type' -eq '#microsoft.graph.user' -and $_.id }).Count -eq 0) { return 'No Global Administrator user principals evaluated; review active and eligible assignments and group membership.' }
        return ''
    }
    if ($Id -eq 'DISA.V-270204') {
        $users = @(Invoke-MtGraphRequest -RelativeUri 'users' -Filter 'accountEnabled eq true' -Select id,userPrincipalName,displayName,userType,accountEnabled,createdDateTime,signInActivity -ErrorAction Stop)
        if ($users.Count -eq 0 -or @($users | Where-Object { -not $_.id -or $_.accountEnabled -isnot [bool] -or -not $_.accountEnabled -or (-not $_.signInActivity.lastSignInDateTime -and -not $_.createdDateTime) }).Count -gt 0 -or @($users.id | Sort-Object -Unique).Count -ne $users.Count) { return 'No enabled users evaluated or enabled-user inventory incomplete; review inactivity evidence.' }
        return ''
    }
    if ($Id -eq 'CIS.M365.5.3.1') {
        $roles = @(Invoke-MtGraphRequest -RelativeUri 'roleManagement/directory/roleDefinitions' -ApiVersion beta -Filter 'isPrivileged eq true' -ErrorAction Stop)
        $instances = @(Invoke-MtGraphRequest -RelativeUri 'roleManagement/directory/roleAssignmentScheduleInstances' -QueryParameters @{ expand = 'principal' } -ErrorAction Stop)
        if ($roles.Count -eq 0 -or @($roles | Where-Object { -not $_.id }).Count -gt 0) { return 'Privileged role definitions absent or incomplete.' }
        if (@($instances | Where-Object { -not $_.roleDefinitionId -or -not $_.principalId }).Count -gt 0) { return 'Role assignment inventory incomplete.' }
        if (@($instances | Where-Object { $_.roleDefinitionId -in $roles.id }).Count -eq 0) { return 'No privileged assignment instances evaluated; manual inventory review required.' }
        $privileged = @($instances | Where-Object { $_.roleDefinitionId -in $roles.id })
        if (@($privileged | Where-Object { $_.assignmentType -eq 'Assigned' -and $null -eq $_.endDateTime }).Count -gt 0) { return 'Permanent privileged assignment observed (including a native-accepted emergency access assignment); review and retain approved emergency access.' }
        if (@($privileged | Where-Object { $_.assignmentType -notin @('Assigned','Activated') }).Count -gt 0) { return 'Privileged assignment type missing or unrecognised.' }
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
        if (@(@($c.users.excludeUsers) + @($c.users.excludeGroups) + @($c.users.excludeRoles) + @($c.applications.excludeApplications) | Where-Object { $_ }).Count -gt 0 -or $null -ne $c.users.excludeGuestsOrExternalUsers -or $null -ne $c.applications.applicationFilter) {
            return 'Potentially matching enabled policy has exclusions; resolve population, emergency accounts and alternative policies manually.'
        }
        if ($Id -in @('CISA.MS.AAD.1.1','CISA.MS.AAD.3.6')) {
            if ($c.platforms -or $c.locations -or $c.devices -or @($c.userRiskLevels | Where-Object { $_ }).Count -gt 0 -or @($c.signInRiskLevels | Where-Object { $_ }).Count -gt 0 -or @($c.insiderRiskLevels | Where-Object { $_ }).Count -gt 0 -or $c.authenticationFlows -or $c.clientApplications) { return 'Potentially matching CISA policy has additional scope conditions; effective coverage needs review.' }
            if ($Id -eq 'CISA.MS.AAD.3.6' -and @($c.clientAppTypes | Where-Object { $_ -and $_ -ne 'all' }).Count -gt 0) { return 'Phishing-resistant policy may be limited by client type.' }
            if ($Id -eq 'CISA.MS.AAD.3.6' -and $g.authenticationStrength.id -ne '00000000-0000-0000-0000-000000000004') { return 'Authentication strength is not the documented built-in phishing-resistant strength ID; inspect custom combinations.' }
            if ($Id -eq 'CISA.MS.AAD.3.6' -and $g.operator -ne 'AND' -and @(@($g.builtInControls) + @($g.termsOfUse) + @($g.customAuthenticationFactors) | Where-Object { $_ }).Count -gt 0) { return 'Alternative grants may bypass authentication strength.' }
        }
        if ($Id -in @('CIS.M365.5.2.2.2','CIS.M365.5.2.2.6','CIS.M365.5.2.2.7') -and $g.authenticationStrength -and $g.authenticationStrength.id -notin @('00000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-000000000004')) { return 'Custom authentication strength requires validation of allowed combinations.' }
    }
    if ($candidates -eq 0) { return 'No potentially matching enabled policy found for native pass.' }
    return ''
}
