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
            if ($scopeReview -match 'exclusions') { $scopeReview += ' Do not remove approved emergency access exclusions to obtain a pass.' }
            if ($scopeReview) { Add-MtTestResultDetail -Result "$detail`n`nNative predicate matched, but scope guard requires review: $scopeReview" -Investigate; return $null }
            if ($Id -eq 'CIS.M365.5.2.2.10') {
                $grantReview = Get-MtChfinmaRegistrationGrantReview
                if ($grantReview) { Add-MtTestResultDetail -Result "$detail`n`nNative predicate matched, but registration grant guard requires review: $grantReview" -Investigate; return $null }
                Add-MtTestResultDetail -Result "$detail`n`nManaged-device reference configuration matched: compliant device, optionally OR hybrid-joined device (hybrid join alone does not demonstrate compliance). Review actual enrolment, onboarding and recovery separately."; return $true
            }
            Add-MtTestResultDetail -Result "$detail`n`nThe observed configuration matches the technical predicate. Verify scope and local policy separately."; return $true }
        'Failed' {
            if ($Id -eq 'CIS.M365.5.2.2.10') { Add-MtTestResultDetail -Result "$detail`n`nManaged-device comparison did not match. Review trusted registration, strong-authentication/TAP, first enrolment, guest and recovery workflows through separate hybrid evidence; no conclusion about equivalent controls." -Investigate; return $null }
            Add-MtTestResultDetail -Result "$detail`n`nTechnical predicate non-match: review risk, scope, exceptions and equivalent controls before deciding on change." -Investigate; return $null }
        'Investigate' { Add-MtTestResultDetail -Result $detail -Investigate; return $null }
        { $_ -in @('Skipped','NotRun') } { Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason "$detail $($row.ReasonDetail)"; return $null }
        default { throw "Underlying test $Id returned $($row.Result): $($row.ReasonDetail)" }
    }
}
