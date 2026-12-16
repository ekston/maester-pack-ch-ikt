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
