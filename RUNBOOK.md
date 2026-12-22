# Publication runbook

21 December 2026. Step-by-step for the human-only gates in [PUBLICATION.md](PUBLICATION.md). Run in order. Steps marked *verify* could not be confirmed without a live Maester install or the packs.maester.cloud UI.

## 0. Prerequisites

- PowerShell 7, Maester **3.0.0** exactly (`Get-Module Maester -ListAvailable`), ExchangeOnlineManagement.
- A fresh clone of the repository: `git clone https://github.com/ekston/maester-pack-ch-ikt swiss-maester`. Check out the exact reviewed candidate commit supplied by the maintainer after CI, not a moving branch or an older single-pack copy.
- Development tenant only. Nothing from the run goes into Git (see [HANDOVER.md](HANDOVER.md), rules).

## Quick path for the operator

The release maintainer reviews the source and CI first. If a fresh report and matching installed candidate already exist, hand them off for provenance verification instead of repeating the run. See the [21 Dec checkpoint](validation/runtime-acceptance-2026-12-21.md). The operator should only run the approved development-tenant acceptance when needed and check the local Workbench. The following helper automates the native scan, project-scoped installation, digest match, combined run and privacy-allowlisted acceptance summary.

From the root of a fresh Git checkout of the reviewed commit, in a private approved local directory (not a shared or synchronised repository containing reports):

```powershell
pwsh -NoProfile -File ./validation/Invoke-SwissRuntimeAcceptance.ps1
```

The helper requires PowerShell 7, Git, Maester 3.0.0 and ExchangeOnlineManagement. It checks that the pack folders are unmodified, scans all 44 IDs without a tenant connection, and installs local packs into a new project directory next to the checkout. Read Maester's three pack approval prompts. No automatic approval is used. To choose a different approved location outside the source checkout, supply `-RunDirectory <new-directory>` (it must not exist yet).

- At the prompt, type `DEVELOPMENT` only if authorised to use the development tenant. Sign in to Microsoft Graph and Exchange Online as requested. Review the read scopes; do not grant unapproved permissions.
- Privately verify that the two services are connected to the same authorised development tenant. Type `SAME TENANT` only if verified.
- The script runs the 44 checks and writes `report.json` and `acceptance-summary.json` in the private run directory it prints. The former can contain tenant information. Keep it local, and **share only `acceptance-summary.json`** after reviewing it. The summary is built from a fixed allowlist of public pack metadata, validated digests, aggregate counts and structural checks; it is not a proof of compliance or a signature.
- If a step stops, do not alter tenant settings or permissions to force a pass. If the summary exists, hand back only the summary; otherwise report the step and a sanitised error. The maintainer can troubleshoot. If report generation completed but the summary was interrupted, use the offline-only recovery command:

```powershell
pwsh -NoProfile -File ./validation/Invoke-SwissRuntimeAcceptance.ps1 -SummariseOnly -RunDirectory '/path/to/private-run-directory'
```

After a successful run, open the checked-out `workbench/index.html` in the actual desktop browser and import `report.json` locally. Follow step 2 below and report only browser/version, whether each check passed, and any sanitised issue. The maintainer handles the GitHub acceptance record, digest comparison against the release candidate, reviewer reconciliation and release preparation.

The summary has synthetic regression coverage (`python3 validation/test-runtime-acceptance.py`). The 21 Dec connected runtime and scoped local browser gates passed using the existing report, not the helper; see the [runtime checkpoint](validation/runtime-acceptance-2026-12-21.md) and [local Workbench record](validation/workbench-local-acceptance.md). The helper's connected path subsequently passed for the consolidated candidate at `7c7202e`; see the [new runtime checkpoint](validation/runtime-acceptance-consolidated-2026-12-21.md). A new tenant run is not required for the local browser check. Section 1 below is the underlying manual procedure, for troubleshooting or if the helper cannot run.

## 1. Installed runtime re-run (about 10 min)

The consolidated review batch changes predicates, metadata and help. It invalidates the 21 Dec installed-digest acceptance for the previous pack versions. Wait for candidate CI before running against an authorised development tenant. This step is complete for the previous `7c7202e` candidate. RC4 passed installed acceptance at f0f49f5. Corrective RC5 changes CH-FINMA content; repeat after CI passes, using the exact new commit.

```powershell
# Start in the parent of the freshly cloned swiss-maester directory.
git -C ./swiss-maester rev-parse HEAD
if ($env:MAESTER_PACK_LOCK) { throw 'Start a session without a custom pack-lock override.' }
if (Test-Path ./swiss-run) { throw 'Choose a fresh run directory.' }
New-Item -ItemType Directory -Path ./swiss-run
Set-Location ./swiss-run
'{}' | Set-Content ./maester-config.json
Import-Module Maester -RequiredVersion 3.0.0
Install-MtPack ../swiss-maester/maester-pack-ch-ikt -Scope Project
Install-MtPack ../swiss-maester/maester-pack-ch-bund -Scope Project
Install-MtPack ../swiss-maester/maester-pack-ch-finma -Scope Project
Get-MtPack | Format-Table Code, Id, Version, Status, Reason
(Get-Content ./maester-packs.lock.json -Raw | ConvertFrom-Json).Packs |
    Where-Object { $_.Code -in @('CHIKT','CHBUND','CHFINMA') } |
    Format-Table Code, Version, Digest
```

Use a new empty run directory outside the repository; do not reuse a directory containing an old Maester config or lock. Do not set a custom pack-lock override. Review the scan and approval prompts. Expect CHIKT 0.1.2-rc.6, CHBUND 0.1.2-rc.4 and CHFINMA 0.2.2-rc.5, all Ready; stop if any version, ID or digest differs. Compare the lock digests with the native pack scan of the exact source commit above. `Get-MtPack` reports readiness and versions but does not expose the digest in 3.0.0. Install and run from the same project folder so the lock resolution cannot silently select an older user-scoped pack.

```powershell
Connect-Maester -Service Graph, ExchangeOnline
Test-MtConnection -Service Graph
Test-MtConnection -Service ExchangeOnline
Invoke-Maester -Pack CHIKT, CHBUND, CHFINMA -SkipBuiltIn -OutputFolder ./test-results
```

Both connection checks must return True, and the services must be authorised for the same development tenant (verify locally). Maester 3.0.0 declares `-Pack` as an array, so the combined invocation is supported. Do not add `-IncludePreview`.

Pass criteria, against [the RC5 record](validation/runtime-acceptance-rc5-2026-12-16.md):

- 44 distinct expected test IDs, 0 errors, 0 NotRun, all three expected installed digests.
- Historical baseline: 12 Passed / 4 Failed / 22 Investigate / 6 Skipped in the 16 Dec development tenant. These are not target counts or a compliance score; explain changes in tenant configuration, permissions, applicability and connection state.

For the audit checks CHIKT 1012 and CHFINMA 1004, review the underlying `CIS.M365.3.1.1` result as well as the enclosing result. If a non-match is unexpected or Security & Compliance is connected, follow the read-only [audit-log session verification](validation/audit-log-session-verification-2026-12-21.md). The optional Security & Compliance connection may also exercise the two DLP indicators omitted from the baseline; do not change tenant settings merely to obtain a pass.

Record the source commit, counts, versions and the three lock-file digests in a new `validation/runtime-acceptance-<date>.md`. No raw reports, tenant IDs, lock files or local paths.

## 2. Workbench local acceptance (about 15 min)

Complete for the consolidated candidate `7c7202e` on 22 Dec; see [operator acceptance](validation/workbench-local-acceptance-2026-12-22.md). Repeat if relevant Workbench or report format changes. Earlier detailed procedure: [validation/workbench-local-acceptance.md](validation/workbench-local-acceptance.md). Short form:

1. Download `workbench/index.html` with GitHub's Download raw file. Open the local file in Safari.
2. Import `report.json` from the quick-path helper, or `test-results/*.json` from the manual step 1 (the main results JSON, not the HTML or an affected-objects export). Expect 44 tests and 65 prompts.
3. In Technical findings, search "Unadmitted evidence lead" (5 rows) and "Indicator" (6 rows).
4. Edit one item with a fictional note and owner, enable Remember on this browser, close and reopen. The note must persist.
5. Export project and reopen the export. Skip the catalogue 0.3 migration step unless an old saved project exists.
6. Record browser version and the outcome of import, save, reopen and export. No real notes or tenant names.

## 3. Tag and release

Only after steps 1 and 2 pass and the listing decision (PUBLICATION.md) is taken.

1. GitHub > Releases > Draft a new release.
2. Tag `swiss-maester-v0.9.0-rc.1` on the tested `main` commit. Do not touch `v0.1.0`.
3. Title "Swiss Maester packs 0.9.0-rc.1 (preview)". Tick **Set as a pre-release**.
4. Body: the three pack versions, the not-endorsed and not-a-compliance-assessment lines from PUBLICATION.md, "Independent recommendation-level source admission and licensed CIS verification remain pending. This preview is not a compliance assessment or endorsement.".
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
