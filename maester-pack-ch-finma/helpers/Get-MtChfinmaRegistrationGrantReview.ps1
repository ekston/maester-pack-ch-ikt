function Get-MtChfinmaRegistrationGrantReview {
    # Additional FINMA-only guard for the managed-device reference implementation.
    # Native 3.0.0 checks OR and built-in controls, not every grant route.
    [CmdletBinding()]
    [OutputType([string])]
    param()

    $policies = @(Get-MtConditionalAccessPolicy -ErrorAction Stop)
    if ($policies.Count -eq 0 -or @($policies | Where-Object { -not $_.id -or $_.state -notin @('enabled','disabled','enabledForReportingButNotEnforced') }).Count -gt 0 -or @($policies.id | Sort-Object -Unique).Count -ne $policies.Count) {
        return 'Registration policy inventory absent, incomplete or duplicated.'
    }
    $matched = 0
    foreach ($policy in $policies) {
        if ($policy.state -ne 'enabled') { continue }
        $c = $policy.conditions
        if ($null -eq $c) { return 'Enabled policy lacks condition metadata.' }
        if ('urn:user:registersecurityinfo' -notin @($c.applications.includeUserActions)) { continue }
        $g = $policy.grantControls
        # Alternative or stronger policies remain review evidence, not an automatic match.
        if ($null -eq $g -or $g.operator -ne 'OR' -or $g.builtInControls -isnot [System.Collections.IList]) {
            return 'Registration grants are missing, malformed or outside the native OR comparison; assess the complete grant design manually.'
        }
        $grants = @($g.builtInControls)
        if ('compliantDevice' -notin $grants -or @($grants | Where-Object { $_ -isnot [string] -or $_ -notin @('compliantDevice','domainJoinedDevice') }).Count -gt 0 -or @($grants | Sort-Object -Unique).Count -ne $grants.Count) {
            return 'Registration grant does not establish the managed-device comparison; review alternative or stronger grants.'
        }
        if ($null -ne $g.authenticationStrength -or @($g.termsOfUse | Where-Object { $null -ne $_ }).Count -gt 0 -or @($g.customAuthenticationFactors | Where-Object { $null -ne $_ }).Count -gt 0) {
            return 'A non-device OR grant could bypass the managed-device requirement; review the complete grant combination.'
        }
        # Future populated grant fields are not presumed to be safe alternatives.
        $grantFields = if ($g -is [System.Collections.IDictionary]) { @($g.Keys) } else { @($g.PSObject.Properties.Name) }
        foreach ($field in $grantFields) {
            if ($field -notin @('operator','builtInControls','authenticationStrength','termsOfUse','customAuthenticationFactors','@odata.type') -and $null -ne $g.$field) {
                return 'Unrecognised grant metadata; review before relying on the managed-device comparison.'
            }
        }
        if ($null -eq $c.users -or $c.users.includeUsers -isnot [System.Collections.IList] -or @($c.users.includeUsers).Count -ne 1 -or $c.users.includeUsers[0] -ne 'All' -or $c.applications.includeUserActions -isnot [System.Collections.IList] -or @($c.applications.includeUserActions).Count -ne 1) {
            return 'Registration policy does not establish explicit all-user and registration-action scope.'
        }
        foreach ($field in @('excludeUsers','excludeGroups','excludeRoles')) {
            if (@($c.users.$field | Where-Object { $null -ne $_ }).Count -gt 0) { return 'Registration user exclusions require manual review.' }
        }
        if ($null -ne $c.users.excludeGuestsOrExternalUsers -or $null -ne $c.applications.applicationFilter -or @($c.applications.excludeApplications | Where-Object { $null -ne $_ }).Count -gt 0) {
            return 'Registration exclusions or filters require manual review.'
        }
        if ($null -ne $c.platforms -or $null -ne $c.locations -or $null -ne $c.devices -or $null -ne $c.authenticationFlows -or $null -ne $c.clientApplications -or @($c.clientAppTypes | Where-Object { $_ -ne 'all' }).Count -gt 0 -or @($c.userRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0 -or @($c.signInRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0 -or @($c.insiderRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0) {
            return 'Registration scope contains additional conditions; review effective coverage and onboarding manually.'
        }
        # Reject unknown populated condition metadata rather than assuming full scope.
        $conditionFields = if ($c -is [System.Collections.IDictionary]) { @($c.Keys) } else { @($c.PSObject.Properties.Name) }
        foreach ($field in $conditionFields) {
            if ($field -notin @('users','applications','platforms','locations','devices','authenticationFlows','clientApplications','clientAppTypes','userRiskLevels','signInRiskLevels','insiderRiskLevels','@odata.type') -and @($c.$field | Where-Object { $null -ne $_ }).Count -gt 0) {
                return 'Unrecognised registration condition metadata; review effective scope.'
            }
        }
        $matched++
    }
    if ($matched -eq 0) { return 'No enabled, fully scoped managed-device registration policy established by the guard.' }
    return ''
}
