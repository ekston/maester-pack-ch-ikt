function Test-MtChfinmaDkimConfiguration {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    $domains = @(Get-AcceptedDomain -ResultSize Unlimited -ErrorAction Stop)
    if ($domains.Count -eq 0) { throw 'Accepted domain inventory returned no records.' }
    $seen = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $applicable = [System.Collections.Generic.List[string]]::new()
    $unknown = 0
    foreach ($domain in $domains) {
        $name = [string]$domain.DomainName
        if ([string]::IsNullOrWhiteSpace($name) -or -not $seen.Add($name)) { throw 'Missing or duplicate accepted domain.' }
        # Only a typed true can justify excluding a domain; ambiguous flags require review.
        if (($domain.InitialDomain -is [bool] -and $domain.InitialDomain) -or ($domain.IsCoExistenceDomain -is [bool] -and $domain.IsCoExistenceDomain) -or ($domain.SendingFromDomainDisabled -is [bool] -and $domain.SendingFromDomainDisabled)) { continue }
        if ($domain.InitialDomain -isnot [bool] -or $domain.IsCoExistenceDomain -isnot [bool] -or $domain.SendingFromDomainDisabled -isnot [bool]) { $unknown++; continue }
        $applicable.Add($name)
    }
    if ($applicable.Count -eq 0 -and $unknown -eq 0) {
        Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason 'No applicable custom Exchange sending domains in the returned inventory.'
        return $null
    }
    $configs = @(Get-DkimSigningConfig -ErrorAction Stop)
    $indexed = [System.Collections.Generic.Dictionary[string,object]]::new([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($config in $configs) {
        $name = [string]$config.Domain
        if ([string]::IsNullOrWhiteSpace($name) -or $indexed.ContainsKey($name)) { throw 'Missing or duplicate DKIM signing configuration domain.' }
        $indexed.Add($name,$config)
    }
    $review = $unknown
    foreach ($name in $applicable) {
        if (-not $indexed.ContainsKey($name)) { $review++; continue }
        $config = $indexed[$name]
        if ($config.Enabled -isnot [bool] -or -not $config.Enabled -or [string]$config.Status -ne 'Valid') { $review++ }
    }
    $detail = "Accepted domains: $($domains.Count); evaluated sending domains: $($applicable.Count); unresolved applicability: $unknown; domains requiring review: $review. Exchange configuration only; no DNS or mail-flow test."
    if ($review -eq 0 -and $applicable.Count -gt 0) { Add-MtTestResultDetail -Result "$detail Reference predicate matched."; return $true }
    Add-MtTestResultDetail -Result "$detail Review domain scope, DKIM status and external signing architecture." -Investigate
    return $null
}
