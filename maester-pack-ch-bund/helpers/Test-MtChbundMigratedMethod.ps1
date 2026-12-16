function Test-MtChbundMigratedMethod {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][ValidateSet('sms','voice','softwareOath')][string]$Method)
    $policy = Invoke-MgGraphRequest -Method GET -Uri '/v1.0/policies/authenticationMethodsPolicy' -OutputType Hashtable -ErrorAction Stop
    $migration = [string]$policy.policyMigrationState
    if ($migration -notin @('preMigration','migrationInProgress','migrationComplete')) { throw 'Authentication methods migration state absent or unrecognised.' }
    $methodConfig = Invoke-MgGraphRequest -Method GET -Uri "/v1.0/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/$Method" -OutputType Hashtable -ErrorAction Stop
    if ([string]$methodConfig.id -ne $Method -or [string]$methodConfig.state -notin @('enabled','disabled')) { throw 'Authentication method configuration absent or malformed.' }
    $review = $migration -ne 'migrationComplete' -or $methodConfig.state -ne 'disabled'
    $detail = "Federal employee context; tenant setting only. Migration: $migration; method $Method : $($methodConfig.state)."
    if ($Method -eq 'softwareOath') {
        $auth = Invoke-MgGraphRequest -Method GET -Uri '/beta/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/microsoftAuthenticator' -OutputType Hashtable -ErrorAction Stop
        if ([string]$auth.id -ne 'MicrosoftAuthenticator' -or $auth.isSoftwareOathEnabled -isnot [bool]) {
            $review = $true
            $detail += ' Microsoft Authenticator OTP beta property not established; inspect manually.'
        } else {
            $detail += " Microsoft Authenticator OTP enabled: $($auth.isSoftwareOathEnabled)."
            if ($auth.isSoftwareOathEnabled) { $review = $true }
        }
    }
    if ($review) { Add-MtTestResultDetail -Result "$detail Review employee scope, effective methods and exceptions; no full-clause failure inferred." -Investigate; return $null }
    Add-MtTestResultDetail -Result "$detail Reference predicate matched; actual employee authentication is not assessed."
    return $true
}
