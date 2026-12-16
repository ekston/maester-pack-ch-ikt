function Test-MtChiktMigratedSmsVoicePolicy {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    $policy = Invoke-MgGraphRequest -Method GET -Uri '/v1.0/policies/authenticationMethodsPolicy' -OutputType Hashtable -ErrorAction Stop
    $migration = [string]$policy.policyMigrationState
    if ($migration -notin @('preMigration','migrationInProgress','migrationComplete')) { throw 'Authentication methods migration state absent or unrecognised.' }
    $review = $migration -ne 'migrationComplete'
    foreach ($method in @('sms','voice')) {
        $value = Invoke-MgGraphRequest -Method GET -Uri "/v1.0/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/$method" -OutputType Hashtable -ErrorAction Stop
        if ([string]$value.id -ne $method -or [string]$value.state -notin @('enabled','disabled')) { throw 'Authentication method configuration missing or malformed.' }
        if ($value.state -ne 'disabled') { $review = $true }
    }
    $detail = 'Reference predicate: completed migration and SMS/voice disabled. Email OTP and other authentication paths are not assessed.'
    if ($review) { Add-MtTestResultDetail -Result "$detail Review migration and method state." -Investigate; return $null }
    Add-MtTestResultDetail -Result "$detail Reference predicate matched."
    return $true
}
