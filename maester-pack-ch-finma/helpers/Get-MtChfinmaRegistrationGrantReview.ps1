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
    # A native pass proves at least one policy matched, not the effective combined design.
    $registrationPolicies = @($policies | Where-Object { $_.state -eq 'enabled' -and 'urn:user:registersecurityinfo' -in @($_.conditions.applications.includeUserActions) })
    if ($registrationPolicies.Count -gt 1) {
        return "Native registration comparison matched at least one policy; $($registrationPolicies.Count) enabled registration policies are present. Review combined scope and grants; additional policies may strengthen protection."
    }
    $matched = 0
    foreach ($policy in $policies) {
        if ($policy.state -ne 'enabled') { continue }
        $c = $policy.conditions
        if ($null -eq $c) { return 'Enabled policy lacks condition metadata.' }
        if ('urn:user:registersecurityinfo' -notin @($c.applications.includeUserActions)) { continue }
        # Keep exact allowlists for scope-bearing objects. Unknown populated properties
        # are not assumed to be harmless, including at the policy and nested scope levels.
        $knownPolicy = @('id','templateId','displayName','description','createdDateTime','modifiedDateTime','deletedDateTime','state','sessionControls','conditions','grantControls','@odata.type','@odata.context')
        $policyFields = if ($policy -is [System.Collections.IDictionary]) { @($policy.Keys) } else { @($policy.PSObject.Properties.Name) }
        foreach ($field in $policyFields) {
            if ($field -notin $knownPolicy -and $null -ne $policy.$field) { return 'Unrecognised registration policy metadata; review effective scope.' }
        }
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
        # Graph beta's documented authenticationStrength@odata.context is metadata,
        # not a grant route; allow this exact key, not arbitrary future annotation names.
        # Future populated grant fields are not presumed to be safe alternatives.
        $grantFields = if ($g -is [System.Collections.IDictionary]) { @($g.Keys) } else { @($g.PSObject.Properties.Name) }
        foreach ($field in $grantFields) {
            if ($field -notin @('operator','builtInControls','authenticationStrength','termsOfUse','customAuthenticationFactors','@odata.type','authenticationStrength@odata.context') -and $null -ne $g.$field) {
                return 'Unrecognised grant metadata; review before relying on the managed-device comparison.'
            }
        }
        if ($null -eq $c.users -or $c.users.includeUsers -isnot [System.Collections.IList] -or @($c.users.includeUsers).Count -ne 1 -or $c.users.includeUsers[0] -ne 'All' -or $c.applications.includeUserActions -isnot [System.Collections.IList] -or @($c.applications.includeUserActions).Count -ne 1) {
            return 'Registration policy does not establish explicit all-user and registration-action scope.'
        }
        $nestedScopes = @(
            @{ Object = $c.users; Known = @('includeUsers','excludeUsers','includeGroups','excludeGroups','includeRoles','excludeRoles','includeGuestsOrExternalUsers','excludeGuestsOrExternalUsers','@odata.type'); Label = 'user' },
            @{ Object = $c.applications; Known = @('includeApplications','excludeApplications','includeUserActions','includeAuthenticationContextClassReferences','applicationFilter','@odata.type'); Label = 'application' }
        )
        foreach ($scope in $nestedScopes) {
            $o = $scope.Object
            $fields = if ($o -is [System.Collections.IDictionary]) { @($o.Keys) } else { @($o.PSObject.Properties.Name) }
            foreach ($field in $fields) {
                if ($field -notin $scope.Known -and $null -ne $o.$field) { return "Unrecognised registration $($scope.Label) scope metadata; review effective scope." }
            }
        }
        foreach ($field in @('excludeUsers','excludeGroups','excludeRoles')) {
            if (@($c.users.$field | Where-Object { $null -ne $_ }).Count -gt 0) { return 'Registration user exclusions require manual review; do not remove approved emergency access exclusions to obtain a pass.' }
        }
        if ($null -ne $c.users.excludeGuestsOrExternalUsers -or $null -ne $c.applications.applicationFilter -or @($c.applications.excludeApplications | Where-Object { $null -ne $_ }).Count -gt 0) {
            return 'Registration exclusions or filters require manual review.'
        }
        if ($null -ne $c.platforms -or $null -ne $c.locations -or $null -ne $c.devices -or $null -ne $c.authenticationFlows -or $null -ne $c.clientApplications -or $c.clientAppTypes -isnot [System.Collections.IList] -or @($c.clientAppTypes).Count -ne 1 -or $c.clientAppTypes[0] -ne 'all' -or @($c.servicePrincipalRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0 -or @($c.userRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0 -or @($c.signInRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0 -or @($c.insiderRiskLevels | Where-Object { $null -ne $_ }).Count -gt 0) {
            return 'Registration scope contains additional conditions; review effective coverage and onboarding manually.'
        }
        # Reject unknown populated condition metadata rather than assuming full scope.
        $conditionFields = if ($c -is [System.Collections.IDictionary]) { @($c.Keys) } else { @($c.PSObject.Properties.Name) }
        foreach ($field in $conditionFields) {
            if ($field -notin @('users','applications','platforms','locations','devices','authenticationFlows','clientApplications','clientAppTypes','userRiskLevels','signInRiskLevels','insiderRiskLevels','servicePrincipalRiskLevels','@odata.type') -and @($c.$field | Where-Object { $null -ne $_ }).Count -gt 0) {
                return 'Unrecognised registration condition metadata; review effective scope.'
            }
        }
        $matched++
    }
    if ($matched -eq 0) { return 'No enabled, fully scoped managed-device registration policy established by the guard.' }
    return ''
}
