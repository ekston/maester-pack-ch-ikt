function Invoke-MtChfinmaReferenceCheck {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][string]$Id)
    $rows = @(Invoke-MtTest -Id $Id -ErrorAction Stop)
    if ($rows.Count -ne 1 -or $null -eq $rows[0]) { throw "Expected one underlying result for $Id; received $($rows.Count)." }
    $row = $rows[0]
    $detail = "Underlying test: $Id ($($row.Result)). Advisory reference ambition only; not a FINMA compliance verdict."
    if ($row.ResultDetail.TestResult) { $detail += "`n`n$($row.ResultDetail.TestResult)" }
    switch ([string]$row.Result) {
        'Passed' {
            $scopeReview = Get-MtChfinmaReferenceScopeReview -Id $Id
            if ($scopeReview) { Add-MtTestResultDetail -Result "$detail`n`nNative predicate matched, but scope guard requires review: $scopeReview" -Investigate; return $null }
            Add-MtTestResultDetail -Result "$detail`n`nThe observed configuration matches the reference predicate. Verify scope and local policy separately."; return $true }
        'Failed' { Add-MtTestResultDetail -Result "$detail`n`nReference deviation: review risk, scope, exceptions and equivalent controls before deciding on change." -Investigate; return $null }
        'Investigate' { Add-MtTestResultDetail -Result $detail -Investigate; return $null }
        { $_ -in @('Skipped','NotRun') } { Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason "$detail $($row.ReasonDetail)"; return $null }
        default { throw "Underlying test $Id returned $($row.Result): $($row.ReasonDetail)" }
    }
}
