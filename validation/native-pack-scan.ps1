# Check using the actual pinned Maester engine. Never connect to a tenant.
$ErrorActionPreference = 'Stop'
Import-Module Maester -RequiredVersion 3.0.0
$root = Split-Path $PSScriptRoot -Parent
$expected = [ordered]@{
    'maester-pack-ch-ikt' = @{Code='CHIKT'; Count=26}
    'maester-pack-ch-bund' = @{Code='CHBUND'; Count=7}
    'maester-pack-ch-finma' = @{Code='CHFINMA'; Count=11}
}
$failed = $false
foreach ($name in $expected.Keys) {
    $path = Join-Path $root $name
    $result = Test-MtPack -Path $path
    $manifest = Get-Content (Join-Path $path 'maester-pack.json') -Raw | ConvertFrom-Json
    $expectedIds = @(1..$expected[$name].Count | ForEach-Object { 'MP.{0}.{1}' -f $expected[$name].Code,(1000+$_) })
    $actualIds = @($result.TestIds)
    $diff = @(Compare-Object -ReferenceObject $expectedIds -DifferenceObject $actualIds)
    $result | Select-Object Id,Version,IsValid,Risk,Errors,Warnings,Findings,TestIds,Digest | ConvertTo-Json -Depth 20 | Write-Output
    if (-not $result.IsValid -or $result.Id -ne $manifest.Id -or $result.Version -ne $manifest.Version -or $actualIds.Count -ne $expectedIds.Count -or $diff.Count -ne 0) {
        Write-Warning "$name did not meet the native pack validation gate."
        $failed = $true
    }
}
if ($failed) { throw 'One or more Maester native pack checks failed.' }
Write-Output 'PASS: all three packs validated by Maester 3.0.0; 44 exact test IDs. Review scan findings and risk separately.'

# Native scanning validates syntax and risk but cannot guarantee that a Maester
# private helper is visible in an external pack. Exercise 1003 in an external
# scope with the real pinned module; mock only two commands confirmed exported.
& {
    $module=Get-Module Maester
    foreach ($name in @('Invoke-MtGraphRequest','Add-MtTestResultDetail')) {
        if (-not $module.ExportedCommands.ContainsKey($name)) {throw "Missing public pack dependency: $name"}
    }
    . (Join-Path $root 'maester-pack-ch-finma/helpers/Test-MtChfinmaStandingPrivilegeReference.ps1')
    $role='62e90394-69f5-4237-9190-012177145e10'
    $user='11111111-1111-4111-8111-111111111111'
    $state=@{assignment='Activated';end='2027-01-01T00:00:00Z';investigate=$false}
    function Invoke-MtGraphRequest {
        [CmdletBinding()]param([string]$RelativeUri,[string]$ApiVersion,[string]$Filter,[hashtable]$QueryParameters,[string[]]$Select)
        switch ($RelativeUri) {
            'roleManagement/directory/roleDefinitions' {@{id=$role}}
            'roleManagement/directory/roleAssignmentScheduleInstances' {@{id='fictional';roleDefinitionId=$role;principalId=$user;principal=@{id=$user;'@odata.type'='#microsoft.graph.user'};assignmentType=$state.assignment;endDateTime=$state.end}}
            'users' {if ($Filter -ne "id eq '$user'") {throw 'Unexpected query'};@{id=$user;userPrincipalName='fictional@example.invalid'}}
            default {throw 'Unexpected route'}
        }
    }
    function Add-MtTestResultDetail { [CmdletBinding()]param([string]$Result,[switch]$Investigate);$state.investigate=[bool]$Investigate }
    if ((Test-MtChfinmaStandingPrivilegeReference) -ne $true) {throw 'External scope activation regression'}
    $state.assignment='Assigned';$state.end=$null
    if ($null -ne (Test-MtChfinmaStandingPrivilegeReference) -or -not $state.investigate) {throw 'External scope undeclared permanent assignment regression'}
    if ((Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$user})) -ne $true -or $state.investigate) {throw 'External scope declared emergency user regression'}
}
Write-Output 'PASS: CHFINMA 1003 external scope with pinned real Maester module and mocked public Graph reads.'
