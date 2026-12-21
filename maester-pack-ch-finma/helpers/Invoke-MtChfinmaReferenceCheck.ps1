function Invoke-MtChfinmaReferenceCheck {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][string]$Id,[switch]$EvidenceLead)
    $rows = @(Invoke-MtTest -Id $Id -ErrorAction Stop)
    if ($rows.Count -ne 1 -or $null -eq $rows[0]) { throw "Expected one underlying result for $Id; received $($rows.Count)." }
    $row = $rows[0]
    if ([string]$row.Id -ne $Id) { throw "Underlying result ID does not match $Id." }
    $classification = if ($EvidenceLead) { 'Unadmitted evidence lead only; no reference-profile mapping.' } else { 'Advisory reference ambition only.' }
    $detail = "Underlying test: $Id ($($row.Result)). $classification Not a FINMA compliance verdict."
    if ($row.ResultDetail.TestResult) { $detail += "`n`n$($row.ResultDetail.TestResult)" }
    switch ([string]$row.Result) {
        'Passed' {
            $scopeReview = Get-MtChfinmaReferenceScopeReview -Id $Id
            if ($scopeReview) { Add-MtTestResultDetail -Result "$detail`n`nNative predicate matched, but scope guard requires review: $scopeReview" -Investigate; return $null }
            Add-MtTestResultDetail -Result "$detail`n`nThe observed configuration matches the technical predicate. Verify scope and local policy separately."; return $true }
        'Failed' { Add-MtTestResultDetail -Result "$detail`n`nTechnical predicate non-match: review risk, scope, exceptions and equivalent controls before deciding on change." -Investigate; return $null }
        'Investigate' { Add-MtTestResultDetail -Result $detail -Investigate; return $null }
        { $_ -in @('Skipped','NotRun') } { Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason "$detail $($row.ReasonDetail)"; return $null }
        default { throw "Underlying test $Id returned $($row.Result): $($row.ReasonDetail)" }
    }
}
