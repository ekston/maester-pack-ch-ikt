function Test-MtChfinmaConsentRestriction {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    $policy = Invoke-MgGraphRequest -Method GET -Uri '/v1.0/policies/authorizationPolicy' -OutputType Hashtable -ErrorAction Stop
    if ($policy -isnot [System.Collections.IDictionary] -or -not $policy.Contains('defaultUserRolePermissions')) { throw 'Authorization policy response is incomplete.' }
    $role = $policy['defaultUserRolePermissions']
    if ($role -isnot [System.Collections.IDictionary] -or -not $role.Contains('permissionGrantPoliciesAssigned') -or $null -eq $role['permissionGrantPoliciesAssigned'] -or $role['permissionGrantPoliciesAssigned'] -isnot [System.Collections.IList]) { throw 'Default-user permission-grant policy collection is absent or malformed.' }
    $policies = @($role['permissionGrantPoliciesAssigned'])
    $review = 0
    foreach ($entry in $policies) {
        if ($entry -isnot [string] -or [string]::IsNullOrWhiteSpace($entry)) { throw 'Malformed permission-grant policy identifier.' }
        # Microsoft Learn documents this exact owned-resource-only example: https://learn.microsoft.com/en-us/microsoft-365/admin/misc/user-consent
        if ($entry -ne 'ManagePermissionGrantsForOwnedResource.DeveloperConsent') { $review++ }
    }
    $detail = "Default-user grant policies observed: $($policies.Count); policies requiring review: $review. This is the default role only, not an inventory of existing grants."
    if ($review -eq 0) { Add-MtTestResultDetail -Result "$detail Technical predicate matched."; return $true }
    Add-MtTestResultDetail -Result "$detail Review self-consent and custom policy definitions, approval paths and alternatives." -Investigate
    return $null
}
