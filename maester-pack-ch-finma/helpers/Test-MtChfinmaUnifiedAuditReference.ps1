function Test-MtChfinmaUnifiedAuditReference {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    # Never rely on cached or unqualified native result alone. Microsoft documents
    # a false value from the Security & Compliance version of this command.
    $connections=@(Get-ConnectionInformation -ErrorAction Stop | Where-Object {$_.State -eq 'Connected' -and $_.IsEopSession -is [bool] -and -not $_.IsEopSession})
    if ($connections.Count -ne 1 -or -not $connections[0].ModuleName) {
        Add-MtTestResultDetail -Result 'Authoritative Exchange Online connection could not be uniquely established; validate the audit setting manually.' -Investigate
        return $null
    }
    $moduleName=Split-Path -Path $connections[0].ModuleName -Leaf
    if ($moduleName -notmatch '^[A-Za-z0-9_.-]+$') {
        Add-MtTestResultDetail -Result 'Exchange Online module identity is not recognised.' -Investigate
        return $null
    }
    $command=Get-Command -Name Get-AdminAuditLogConfig -ErrorAction Stop
    # Fail closed if IPPS shadows the EXO function. No dynamic invocation or
    # fallback to a command whose session provenance is not established.
    if ($command.ModuleName -ne $moduleName -or $command.CommandType -notin @('Function','Cmdlet')) {
        Add-MtTestResultDetail -Result 'Audit cmdlet is not resolved to the authoritative Exchange Online connection; review session provenance.' -Investigate
        return $null
    }
    $rows=@(Get-AdminAuditLogConfig -ErrorAction Stop)
    if ($rows.Count -ne 1 -or $null -eq $rows[0] -or $rows[0].UnifiedAuditLogIngestionEnabled -isnot [bool]) {
        Add-MtTestResultDetail -Result 'Exchange Online audit setting response is missing, malformed or inconsistent.' -Investigate
        return $null
    }
    if (-not $rows[0].UnifiedAuditLogIngestionEnabled) {
        Add-MtTestResultDetail -Result 'Authoritative Exchange Online evidence indicates unified audit ingestion is disabled. Unadmitted evidence lead; review local policy and exceptions.' -Investigate
        return $null
    }
    Add-MtTestResultDetail -Result 'Authoritative Exchange Online evidence indicates unified audit ingestion is enabled. Unadmitted evidence lead; actual events, retention, SIEM forwarding and monitoring require separate verification.'
    return $true
}
