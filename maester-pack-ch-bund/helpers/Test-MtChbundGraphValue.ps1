function Test-MtChbundGraphValue {
    [CmdletBinding()]
    [OutputType([bool])]
    param([Parameter(Mandatory)][string]$Uri,[Parameter(Mandatory)][string]$Property,[Parameter(Mandatory)][string]$Expected)
    # A failed request is not evidence. The engine should report its error; permission/connection metadata permits preflight skips.
    $data = Invoke-MgGraphRequest -Method GET -Uri $Uri -OutputType Hashtable -ErrorAction Stop
    if ($null -eq $data -or -not $data.ContainsKey($Property) -or [string]::IsNullOrWhiteSpace([string]$data[$Property])) {
        Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason "The Graph response did not contain a usable $Property value."
        return $null
    }
    $actual = [string]$data[$Property]
    $detail = "Tenant setting: $Property = $actual. Expected: $Expected. This is evidence of configuration only."
    if ($actual -eq $Expected) { Add-MtTestResultDetail -Result $detail; return $true }
    Add-MtTestResultDetail -Result "$detail Review applicability, effective population, and exceptions; no full-clause failure inferred." -Investigate
    return $null
}
