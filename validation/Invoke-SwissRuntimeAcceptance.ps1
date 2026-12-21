# Swiss Maester 3.0.0 release-candidate acceptance. Run only in an authorised development tenant.
# No tenant configuration writes. Installs the three local packs into a new project and
# writes the Maester report privately. Only acceptance-summary.json is designed for handoff.
[CmdletBinding()]
param(
    [string] $RunDirectory,
    [switch] $SummariseOnly
)
$ErrorActionPreference = 'Stop'
$spec = @(
    @{ Code='CHIKT'; Id='ekston.ch-ikt-minimalstandard'; Version='0.1.2-rc.5'; Folder='maester-pack-ch-ikt'; Count=26 },
    @{ Code='CHBUND'; Id='ekston.ch-bund'; Version='0.1.2-rc.3'; Folder='maester-pack-ch-bund'; Count=7 },
    @{ Code='CHFINMA'; Id='ekston.ch-finma'; Version='0.2.2-rc.2'; Folder='maester-pack-ch-finma'; Count=11 }
)
$statuses = @('Passed','Failed','Investigate','Skipped','NotRun','Error')
$version = '3.0.0'
$root = Split-Path $PSScriptRoot -Parent
function Read-Json([string]$path) {
    try { Get-Content -LiteralPath $path -Raw | ConvertFrom-Json -AsHashtable -ErrorAction Stop }
    catch { throw 'Required local JSON file missing or invalid. Do not share raw files or exception text.' }
}
function Write-Json($value,[string]$path) {
    $value | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath $path -Encoding utf8
}
function Test-Digest($value) {
    $value -is [string] -and $value -cmatch '^sha256:[0-9a-f]{64}$'
}
function Get-ExpectedIds($pack) {
    @(1..$pack.Count | ForEach-Object { 'MP.{0}.{1}' -f $pack.Code,(1000+$_) })
}
function Get-SwissSummary([string]$folder) {
    $meta = Read-Json (Join-Path $folder 'local-run-metadata.json')
    $lock = Read-Json (Join-Path $folder 'maester-packs.lock.json')
    $report = Read-Json (Join-Path $folder 'report.json')
    $checks = [ordered]@{
        SourceCommitRecorded = ($meta.sourceCommit -is [string] -and $meta.sourceCommit -cmatch '^[a-f0-9]{40}$')
        DevelopmentTenantConfirmedByOperator = ($meta.developmentTenantConfirmed -is [bool] -and $meta.developmentTenantConfirmed)
        MaesterVersion = ($report.CatalogVersion -ceq $version -and $meta.maesterVersion -ceq $version)
        ReportSchema = ($report.SchemaVersion -ceq '2.1' -and $report.EndOfJson -ceq 'EndOfJson')
        RealPackOnlyRun = ($report.Selection.BuiltIn -ceq 'None' -and $report.Selection.DryRun -is [bool] -and -not $report.Selection.DryRun)
        PackIdentityVersionAndDigests = $true
        ExactExpectedIds = $true
        NoUnknownVerdicts = $true
        NoErrorsOrNotRun = $true
    }
    $safeCommit = if ($checks.SourceCommitRecorded) { $meta.sourceCommit } else { $null }
    $totals = [ordered]@{}
    foreach ($s in $statuses) { $totals[$s] = 0 }
    $expectedIds = @($spec | ForEach-Object { Get-ExpectedIds $_ })
    $rows = @($report.Tests)
    $unknownRows = @($rows | Where-Object { $_.Id -cnotin $expectedIds }).Count
    if ($rows.Count -ne 44 -or $unknownRows -ne 0 -or $report.Tests -isnot [array]) { $checks.ExactExpectedIds = $false }
    if (@($lock.Packs).Count -ne 3 -or @($meta.packs).Count -ne 3 -or @($report.Packs).Count -ne 3) {
        $checks.PackIdentityVersionAndDigests = $false
    }
    $packSummaries = @(foreach ($pack in $spec) {
        $scan = @($meta.packs | Where-Object { $_.code -ceq $pack.Code })
        $installed = @($lock.Packs | Where-Object { $_.Code -ceq $pack.Code })
        $reported = @($report.Packs | Where-Object { $_.Code -ceq $pack.Code })
        $digestsMatch = $false
        $safeDigest = $null
        if ($scan.Count -eq 1 -and $installed.Count -eq 1 -and $reported.Count -eq 1) {
            $entry = $installed[0]
            $scanned = $scan[0]
            $observed = $reported[0]
            $digestsMatch = ($scanned.id -ceq $pack.Id -and $scanned.version -ceq $pack.Version -and
                $entry.Id -ceq $pack.Id -and $entry.Version -ceq $pack.Version -and
                $observed.Id -ceq $pack.Id -and $observed.Version -ceq $pack.Version -and
                $observed.Status -ceq 'Ready' -and $observed.Risk -ceq 'Low' -and
                $observed.BuiltIn -is [bool] -and -not $observed.BuiltIn -and
                (Test-Digest $entry.Digest) -and $entry.Digest -ceq $scanned.digest -and
                $scanned.nativeScanPassed -is [bool] -and $scanned.nativeScanPassed)
            if ($digestsMatch) { $safeDigest = $entry.Digest }
        }
        if (-not $digestsMatch) { $checks.PackIdentityVersionAndDigests = $false }
        $counts = [ordered]@{}
        foreach ($s in $statuses) { $counts[$s] = 0 }
        $missing = @(); $duplicates = 0; $unknownStatuses = 0
        foreach ($id in (Get-ExpectedIds $pack)) {
            $found = @($rows | Where-Object { $_.Id -ceq $id })
            if ($found.Count -eq 0) { $missing += $id; continue }
            if ($found.Count -ne 1) { $duplicates++; continue }
            $verdict = $found[0].Result
            if ($verdict -isnot [string] -or $verdict -cnotin $statuses) { $unknownStatuses++; continue }
            $counts[$verdict]++; $totals[$verdict]++
        }
        if ($missing.Count -or $duplicates) { $checks.ExactExpectedIds = $false }
        if ($unknownStatuses) { $checks.NoUnknownVerdicts = $false }
        if ($counts.Error -or $counts.NotRun) { $checks.NoErrorsOrNotRun = $false }
        [ordered]@{
            code=$pack.Code; expectedVersion=$pack.Version; digest=$safeDigest; identityVersionAndDigestMatched=$digestsMatch
            expectedIds=$pack.Count; counts=$counts; missingExpectedIds=$missing; duplicateExpectedIdCount=$duplicates; unknownVerdictCount=$unknownStatuses
        }
    })
    $met = @($checks.Values | Where-Object { $_ -ne $true }).Count -eq 0
    [ordered]@{
        summaryVersion=1
        sourceCommit=$safeCommit
        expectedMaesterVersion=$version
        technicalRuntimeGate=$(if ($met) { 'met' } else { 'not met' })
        checks=$checks
        expectedTestCount=44
        observedRowCount=$rows.Count
        unexpectedRowCount=$unknownRows
        totalCounts=$totals
        packs=$packSummaries
        qualification='Technical execution only; no compliance verdict, full predicate coverage, independent review, or Workbench acceptance.'
    }
}
function Save-SwissSummary([string]$folder) {
    $summary = Get-SwissSummary $folder
    Write-Json $summary (Join-Path $folder 'acceptance-summary.json')
    $summary | ConvertTo-Json -Depth 12
    if ($summary.technicalRuntimeGate -ne 'met') { throw 'Technical runtime acceptance did not pass. Share only acceptance-summary.json if authorised.' }
}
if ($SummariseOnly) {
    if (-not $RunDirectory) { throw 'Provide -RunDirectory for -SummariseOnly.' }
    Save-SwissSummary ([IO.Path]::GetFullPath($RunDirectory))
    return
}

if ($PSVersionTable.PSVersion.Major -lt 7) { throw 'PowerShell 7 is required.' }
if ($env:MAESTER_PACK_LOCK) { throw 'Start a fresh session without a custom MAESTER_PACK_LOCK override.' }
$commit = (& git -C $root rev-parse HEAD)
if ($LASTEXITCODE -ne 0 -or $commit -cnotmatch '^[a-f0-9]{40}$') { throw 'A Git checkout of the reviewed source is required.' }
$dirty = @(& git -C $root status --porcelain --untracked-files=all -- 'maester-pack-ch-ikt' 'maester-pack-ch-bund' 'maester-pack-ch-finma')
if ($LASTEXITCODE -ne 0 -or $dirty.Count) { throw 'Pack source must be a clean checkout.' }
if (-not $RunDirectory) {
    $RunDirectory = Join-Path (Split-Path $root -Parent) ('swiss-maester-run-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
}
$folder = [IO.Path]::GetFullPath($RunDirectory)
$repo = [IO.Path]::GetFullPath($root).TrimEnd([IO.Path]::DirectorySeparatorChar,[IO.Path]::AltDirectorySeparatorChar)
if ($folder -eq $repo -or $folder.StartsWith($repo + [IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) {
    throw 'Choose a private run directory outside the source checkout.'
}
if (Test-Path -LiteralPath $folder) { throw 'Choose a new, non-existing run directory.' }
if (-not (Get-Module -ListAvailable Maester | Where-Object { $_.Version -eq [version]$version })) {
    throw 'Install Maester 3.0.0 from the approved source before running.'
}
Import-Module Maester -RequiredVersion $version
if (@(Get-Module Maester | Where-Object { $_.Version -ne [version]$version }).Count) {
    throw 'Start a fresh PowerShell 7 process with Maester 3.0.0 only.'
}
New-Item -ItemType Directory -Path $folder | Out-Null
Push-Location $folder
try {
    '{}' | Set-Content -LiteralPath './maester-config.json' -Encoding utf8
    Write-Host 'Offline native scans (no tenant sign-in)...'
    $scans = @(foreach ($pack in $spec) {
        $scan = Test-MtPack -Path (Join-Path $root $pack.Folder)
        $expected = Get-ExpectedIds $pack
        $ids = @($scan.TestIds)
        if (-not $scan.IsValid -or $scan.Id -cne $pack.Id -or $scan.Version -cne $pack.Version -or
            $scan.Risk -ne 'Low' -or -not (Test-Digest $scan.Digest) -or
            @($scan.Errors | Where-Object { $null -ne $_ }).Count -or
            @($scan.Warnings | Where-Object { $null -ne $_ }).Count -or
            @($scan.Findings | Where-Object { $null -ne $_ }).Count -or
            $ids.Count -ne $pack.Count -or @(Compare-Object $expected $ids -CaseSensitive).Count) {
            throw ('Native scan did not meet the frozen candidate gate for ' + $pack.Code)
        }
        [ordered]@{code=$pack.Code;id=$pack.Id;version=$pack.Version;digest=$scan.Digest;nativeScanPassed=$true}
    })
    Write-Host 'Install local, project-scoped packs. Read and approve each Maester prompt.'
    foreach ($pack in $spec) { Install-MtPack (Join-Path $root $pack.Folder) -Scope Project }
    $lock = Read-Json './maester-packs.lock.json'
    $ready = @(Get-MtPack -Id $spec.Id)
    foreach ($pack in $spec) {
        $entry = @($lock.Packs | Where-Object { $_.Code -ceq $pack.Code })
        $state = @($ready | Where-Object { $_.Code -ceq $pack.Code })
        $expectedDigest = @($scans | Where-Object { $_.code -ceq $pack.Code })[0].digest
        if ($entry.Count -ne 1 -or $state.Count -ne 1 -or $entry[0].Id -cne $pack.Id -or $entry[0].Version -cne $pack.Version -or
            $state[0].Id -cne $pack.Id -or $state[0].Version -cne $pack.Version -or $state[0].Status -cne 'Ready' -or
            $entry[0].Digest -cne $expectedDigest) { throw ('Installed pack does not match the native scan: ' + $pack.Code) }
    }
    if (@($lock.Packs).Count -ne 3 -or $ready.Count -ne 3) { throw 'Unexpected pack inventory.' }
    Write-Host 'Offline scan and installed versions/digests match.'
    Write-Host 'The next step requests read access to Microsoft Graph and Exchange Online.'
    if ((Read-Host 'Type DEVELOPMENT to confirm that your organisation permits this run in an authorised DEVELOPMENT tenant') -cne 'DEVELOPMENT') {
        throw 'Cancelled before tenant connection.'
    }
    Connect-Maester -Service Graph,ExchangeOnline
    if (-not (Test-MtConnection -Service Graph) -or -not (Test-MtConnection -Service ExchangeOnline)) {
        throw 'Required service connection missing; do not run the tests.'
    }
    Write-Host 'Verify privately that both authenticated services point to the same authorised development tenant.'
    if ((Read-Host 'Type SAME TENANT only after verifying both connections and approved read scopes') -cne 'SAME TENANT') {
        throw 'Cancelled before testing.'
    }
    Write-Json ([ordered]@{ sourceCommit=$commit;maesterVersion=$version;developmentTenantConfirmed=$true;packs=$scans }) './local-run-metadata.json'
    Write-Host 'Running 44 selected Swiss tests. Raw report stays in this private directory.'
    Invoke-Maester -Pack CHIKT,CHBUND,CHFINMA -SkipBuiltIn -OutputJsonFile './report.json' -NonInteractive -ExcludeAffectedObjects -DisableTelemetry -SkipVersionCheck
    Save-SwissSummary $folder
    Write-Host 'Work with report.json locally in the Workbench. Share only acceptance-summary.json, after reviewing it.'
    Write-Host "Private run directory: $folder"
} finally { Pop-Location }
