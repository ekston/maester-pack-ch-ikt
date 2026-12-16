function Test-MtChbundAllDirectConnectTargetsBlocked {
    [CmdletBinding()]
    [OutputType([bool])]
    param($setting)
    if ($setting -isnot [System.Collections.IDictionary]) { return $false }
    foreach ($axis in @('usersAndGroups','applications')) {
        $expected = if ($axis -eq 'usersAndGroups') { 'AllUsers' } else { 'AllApplications' }
        $expectedType = if ($axis -eq 'usersAndGroups') { 'user' } else { 'application' }
        $config = $setting[$axis]
        if ($config -isnot [System.Collections.IDictionary] -or $config['accessType'] -ne 'blocked') { return $false }
        $targets = @($config['targets'])
        if ($targets.Count -ne 1 -or $null -eq $targets[0] -or $targets[0]['target'] -ne $expected -or $targets[0]['targetType'] -ne $expectedType) { return $false }
    }
    return $true
}

function Test-MtChbundDirectConnectBlock {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][ValidateSet('Inbound','Outbound')][string]$Direction)

    # Conservative sufficient predicate: both axes block their complete population.
    # Null partner settings inherit the default. A missing field is not evidence of inheritance.
    $property = 'b2bDirectConnect' + $Direction
    $default = Invoke-MgGraphRequest -Method GET -Uri '/v1.0/policies/crossTenantAccessPolicy/default' -OutputType Hashtable -ErrorAction Stop
    if ($default -isnot [System.Collections.IDictionary] -or -not $default.Contains($property) -or $null -eq $default[$property]) {
        throw 'Cross-tenant default response lacks the requested B2B Direct Connect setting.'
    }
    $defaultBlocked = Test-MtChbundAllDirectConnectTargetsBlocked -Setting $default[$property]
    $uri = '/v1.0/policies/crossTenantAccessPolicy/partners'
    $visited = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    $partnerIds = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $review = 0
    while ($uri) {
        if ($visited.Count -ge 1000 -or -not $visited.Add($uri)) { throw 'Cross-tenant partner pagination repeated or exceeded the safety limit.' }
        $page = Invoke-MgGraphRequest -Method GET -Uri $uri -OutputType Hashtable -ErrorAction Stop
        if ($page -isnot [System.Collections.IDictionary] -or -not $page.Contains('value') -or $null -eq $page['value'] -or $page['value'] -isnot [System.Collections.IList]) {
            throw 'Cross-tenant partner collection response is incomplete.'
        }
        foreach ($partner in $page['value']) {
            if ($partner -isnot [System.Collections.IDictionary] -or -not $partner['tenantId'] -or -not $partnerIds.Add([string]$partner['tenantId'])) {
                throw 'Missing or duplicate cross-tenant partner identifier.'
            }
            if (-not $partner.Contains($property)) { throw 'Partner response lacks requested Direct Connect setting.' }
            $effective = if ($null -eq $partner[$property]) { $default[$property] } else { $partner[$property] }
            if (-not (Test-MtChbundAllDirectConnectTargetsBlocked -Setting $effective)) { $review++ }
        }
        $uri = $page['@odata.nextLink']
        if ($uri) {
            $next = $null
            if (-not [Uri]::TryCreate([string]$uri,[UriKind]::Absolute,[ref]$next) -or $next.Scheme -ne 'https' -or $next.Host -ne 'graph.microsoft.com' -or -not $next.IsDefaultPort -or $next.UserInfo -or $next.Fragment -or $next.AbsolutePath -ne '/v1.0/policies/crossTenantAccessPolicy/partners') {
                throw 'Unexpected cross-tenant partner pagination URL.'
            }
            $uri = [string]$next.AbsoluteUri
        }
    }
    $detail = "B2B Direct Connect $Direction : default blocks both complete target populations = $defaultBlocked; partners reviewed = $($partnerIds.Count); partner settings requiring review = $review."
    if ($defaultBlocked -and $review -eq 0) {
        Add-MtTestResultDetail -Result "$detail Configuration evidence only."
        return $true
    }
    Add-MtTestResultDetail -Result "$detail Review narrower blocks, applicability and exceptions. This is not a finding against the entire directive." -Investigate
    return $null
}
