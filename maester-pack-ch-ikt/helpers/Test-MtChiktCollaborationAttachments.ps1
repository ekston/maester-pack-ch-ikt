function Test-MtChiktCollaborationAttachments {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    $policies = @(Get-MtExo -Request AtpPolicyForO365 -ErrorAction Stop)
    if ($policies.Count -ne 1 -or $policies[0].EnableATPForSPOTeamsODB -isnot [bool]) {
        throw 'Expected one ATP policy with explicit Boolean EnableATPForSPOTeamsODB.'
    }
    $enabled = $policies[0].EnableATPForSPOTeamsODB
    Add-MtTestResultDetail -Result "Observed EnableATPForSPOTeamsODB = $enabled. Safe Documents settings are not assessed. This is tenant configuration evidence only, not proof of malware detection effectiveness or licence coverage."
    return $enabled
}
