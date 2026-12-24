function Invoke-MtChbundBuiltIn {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][string]$Id)
    $rows = @(Invoke-MtTest -Id $Id -ErrorAction Stop)
    if ($rows.Count -ne 1 -or $null -eq $rows[0]) { throw "Expected one result for $Id; received $($rows.Count)." }
    $row = $rows[0]
    if ([string]$row.Id -ne $Id) { throw "Underlying result ID does not match $Id." }
    $detail = "Underlying test: $Id ($($row.Result))."
    if ($row.ResultDetail.TestResult) { $detail += "`n`n$($row.ResultDetail.TestResult)" }
    switch ([string]$row.Result) {
        'Passed' { Add-MtTestResultDetail -Result $detail; return $true }
        'Failed' { Add-MtTestResultDetail -Result $detail; return $false }
        'Investigate' { Add-MtTestResultDetail -Result $detail -Investigate; return $null }
        { $_ -in @('Skipped','NotRun') } {
            Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason "$detail $($row.ReasonDetail)"
            return $null
        }
        default { throw "Underlying test $Id returned $($row.Result): $($row.ReasonDetail)" }
    }
}
