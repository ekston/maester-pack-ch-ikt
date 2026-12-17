function Test-MtChfinmaRemoteDomainForwarding {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    # Read only. Unlike CISA.MS.EXO.1.1 in Maester 3.0.0, an empty response is not a pass.
    $domains = @(Get-RemoteDomain -ErrorAction Stop)
    if ($domains.Count -eq 0 -or $null -in $domains) {
        throw 'No usable Exchange remote-domain configuration was returned.'
    }
    $seen = @{}
    $enabled = 0
    foreach ($domain in $domains) {
        $name = [string]$domain.DomainName
        if ([string]::IsNullOrWhiteSpace($name) -or $domain.AutoForwardEnabled -isnot [bool] -or $seen.ContainsKey($name)) {
            throw 'Exchange returned an incomplete or ambiguous remote-domain configuration.'
        }
        $seen[$name] = $true
        if ($domain.AutoForwardEnabled) { $enabled++ }
    }
    if (-not $seen.ContainsKey('*')) {
        throw 'Default remote domain (*) was not returned; completeness cannot be established.'
    }
    $detail = "Observed $($domains.Count) remote domains including the default; $enabled permit automatic forwarding. Unadmitted evidence lead only: remote-domain automatic forwarding configuration. No reference-profile mapping. Other forwarding mechanisms are outside this check."
    if ($enabled -gt 0) {
        Add-MtTestResultDetail -Result "$detail Review explicitly approved exceptions and compensating controls. This is not a FINMA compliance verdict." -Investigate
        return $null
    }
    Add-MtTestResultDetail -Result $detail
    return $true
}
