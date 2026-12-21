# Publication runbook

21 December 2026. Step-by-step for the human-only gates in [PUBLICATION.md](PUBLICATION.md). Run in order. Steps marked *verify* could not be confirmed without a live Maester install or the packs.maester.cloud UI.

## 0. Prerequisites

- PowerShell 7, Maester **3.0.0** exactly (`Get-Module Maester -ListAvailable`), ExchangeOnlineManagement.
- A fresh clone of `main`: `git clone https://github.com/ekston/maester-pack-ch-ikt swiss-maester`. An older single-pack copy of CH-IKT will load the wrong version.
- Development tenant only. Nothing from the run goes into Git (see [HANDOVER.md](HANDOVER.md), rules).

## 1. Installed runtime re-run (about 10 min) — done 21 Dec

Result: [validation/runtime-acceptance-2026-12-21.md](validation/runtime-acceptance-2026-12-21.md). Repeat only if pack files change.

The pre-listing batch (PR 4) changed documentation and manifest metadata only. No test or helper code changed, but installed digests did, so the RC5 runtime record no longer covers the shipped files.

```powershell
cd swiss-maester
Install-MtPack ./maester-pack-ch-ikt   -Force
Install-MtPack ./maester-pack-ch-bund  -Force
Install-MtPack ./maester-pack-ch-finma -Force
Get-MtPack | Format-Table Id, Version, Status, Reason
```

Expect ch-ikt 0.1.2-rc.5, ch-bund 0.1.2-rc.3 and ch-finma 0.2.2-rc.2, all Ready. If CH-IKT 0.1.0 still shows, run `Uninstall-MtPack ekston.ch-ikt-minimalstandard` and reinstall; one 16 Dec run picked up the old version.

```powershell
mkdir ../swiss-run; cd ../swiss-run
Connect-Maester -Service Graph, ExchangeOnline
Invoke-Maester -Pack CHIKT, CHBUND, CHFINMA -SkipBuiltIn -OutputFolder ./test-results
```

`-Pack` accepts several codes in one call (confirmed 21 Dec). Do not add `-IncludePreview`.

Pass criteria, against [the RC5 record](validation/runtime-acceptance-rc5-2026-12-16.md):

- 44 distinct test IDs, 0 errors, 0 NotRun.
- Totals near 12 Passed / 4 Failed / 22 Investigate / 6 Skipped. Differences are expected only from tenant changes since 16 Dec.

Record counts, versions and the three `Get-MtPack` digests in a new `validation/runtime-acceptance-<date>.md`. No raw reports, tenant IDs or local paths.

## 2. Workbench local acceptance (about 15 min)

Full procedure: [validation/workbench-local-acceptance.md](validation/workbench-local-acceptance.md). Short form:

1. Download `workbench/index.html` with GitHub's Download raw file. Open the local file in Safari.
2. Import `test-results/*.json` from step 1 (the JSON, not the HTML). Expect 44 tests and 65 prompts.
3. In Technical findings, search "Unadmitted evidence lead" (4 rows) and "Indicator" (6 rows).
4. Edit one item with a fictional note and owner, enable Remember on this browser, close and reopen. The note must persist.
5. Export project and reopen the export. Skip the catalogue 0.3 migration step unless an old saved project exists.
6. Record browser version and the outcome of import, save, reopen and export. No real notes or tenant names.

## 3. Tag and release

Only after steps 1 and 2 pass and the listing decision (PUBLICATION.md) is taken.

1. GitHub > Releases > Draft a new release.
2. Tag `swiss-maester-v0.9.0-rc.1` on the tested `main` commit. Do not touch `v0.1.0`.
3. Title "Swiss Maester packs 0.9.0-rc.1 (preview)". Tick **Set as a pre-release**.
4. Body: the three pack versions, the not-endorsed and not-a-compliance-assessment lines from PUBLICATION.md, "independent review pending".
5. Publish.

Maester's default resolution ignores pre-releases, so only users who name the tag get it. After the cooldown (*verify* the period shown), test remote installs in a clean session:

```powershell
Install-MtPack ekston/maester-pack-ch-ikt/maester-pack-ch-ikt@swiss-maester-v0.9.0-rc.1
Install-MtPack ekston/maester-pack-ch-ikt/maester-pack-ch-bund@swiss-maester-v0.9.0-rc.1
Install-MtPack ekston/maester-pack-ch-ikt/maester-pack-ch-finma@swiss-maester-v0.9.0-rc.1
```

## 4. The existing v0.1.0 release

GitHub release `v0.1.0` ("First Release", 15 Dec 2026) is public and carries the old 17-test CH-IKT with "direct or partial" wording. Edit it: tick Set as a pre-release and add at the top: "Superseded by the Swiss Maester monorepo previews; the coverage wording in this release overstates the mapping." Do not move or delete the tag.

## 5. Maester Packs index (deferred)

Only after the independent review (see the listing decision in PUBLICATION.md).

1. packs.maester.cloud/publish, signed in as repository administrator.
2. Select the repository, then folder `maester-pack-ch-ikt`. Check, read every finding, Publish.
3. Repeat for `maester-pack-ch-bund` and `maester-pack-ch-finma`.
4. *Verify* whether the index accepts a pre-release tag. If it lists stable releases only, listing waits for a stable tag.

## Housekeeping

- Branch protection on `main`: require the offline acceptance checks.
- Delete merged branches (claude/consolidate-import-fixes, consolidate/swiss-maester, docs/prelisting-honesty, docs/publication-runbook). Check workbench/preview-07 and claude/workbench-review-fixes before deleting.
