# Installed runtime checkpoint — 21 December 2026

**Accepted for the unchanged candidate, 21 December 2026: report inspection, installed-store verification and operator attestation.** This is not a compliance assessment or independent source review. No raw report, tenant identifiers, session details, or local paths are retained here.

The supplied Maester 3.0.0 report uses schema 2.1, selected only the named Swiss packs and is not a dry run. Graph and Exchange Online report Connected. It includes all 44 expected test IDs exactly once, without any extra rows. The three packages report Ready and Low risk with the candidate versions. Zero errors or NotRun results.

| Pack | Version | Passed | Failed | Investigate | Skipped |
| --- | --- | ---: | ---: | ---: | ---: |
| CH-IKT | 0.1.2-rc.5 | 4 | 4 | 12 | 6 |
| CH-BUND | 0.1.2-rc.3 | 4 | 0 | 3 | 0 |
| CH-FINMA | 0.2.2-rc.2 | 4 | 0 | 7 | 0 |
| **Total** | | **12** | **4** | **22** | **6** |

Counts match the [16 Dec RC5 runtime baseline](runtime-acceptance-rc5-2026-12-16.md). The six previously skipped IDs remain skipped. Audit wrappers report CHIKT 1012 Failed and CHFINMA 1004 Investigate; both include CIS.M365.3.1.1 Failed, and CHIKT 1012 also includes CISA.MS.EXO.13.1 Passed. The report does not list a Security & Compliance connection; this run does not establish the session-shadowing defect or exercise the optional IPPS path.

## Installed package identity

The Maester user-scoped lock on the operator's Mac was last modified before the report's execution. A subsequent read-only `Get-MtPack` check returned all three versions Ready and Low risk. For each installed pack, every relative file path and Git blob SHA-1 matched the corresponding folder of [main at 818cecd](https://github.com/ekston/maester-pack-ch-ikt/tree/818cecd12e4519469a7753452206f1cdbf355a85) with no missing, extra or changed files. All 153 files matched. At the time of this historical checkpoint, the pack folders were unchanged on draft PR #6; the consolidated review corrections subsequently changed all three digests.

Independently recomputed the Maester 3.0.0 folder digest from the installed files: sorted relative path, tab, lower-case SHA-256 of file bytes, newline, then SHA-256 of the resulting UTF-8 stream. No PowerShell signature block was present. All three match the local lock:

| Pack | Files | Installed digest |
| --- | ---: | --- |
| CH-IKT | 76 | `sha256:d93208784eaab07567862a4c13b5477db36f0d3e7ee5fa3e2dc02b698074b6ee` |
| CH-BUND | 32 | `sha256:67cd7ba3d7fcdbc3ed42535de6badc4ba6f798ef32bca9988fc687bcb353d4e4` |
| CH-FINMA | 45 | `sha256:3dff08819405e5e898d370ee8d54f12f764728fda9ce5fa92cf7052771249ca6` |

The report contains version and readiness metadata but no installed digest or package commit. The invocation uses the three codes and `-SkipBuiltIn`, with no explicit pack-lock override; the local lock predates the report. This is strong provenance evidence, not a direct report-to-digest binding. The operator confirmed that the report came from the authorised development tenant, Graph and Exchange Online targeted that same tenant, and no custom lock override was used. The supplied local run directory contained neither a project lock nor a project configuration. These corroborate the earlier user-lock evidence.

## Decision

Technical runtime acceptance is recorded for the unchanged candidate. No repeat of this run is needed unless a future pack file changes. Retain the six skips, synthetic-only branches, and unexercised optional IPPS path as limitations. The provenance evidence is corroborative, not cryptographically bound to the report. See the separate [real-report Workbench record](workbench-local-acceptance.md#21-december-2026--real-report-desktop-record). Independent reviewer decisions and pre-release approval were open at this checkpoint. This record is historical: the later consolidated candidate has a [separate acceptance record](runtime-acceptance-consolidated-2026-12-21.md).

For future runs, the [runtime acceptance helper](Invoke-SwissRuntimeAcceptance.ps1) produces an allowlisted handoff summary directly from the scanned pack, project lock and report. It was not used to produce this historical report.

## Earlier main-side acceptance record (PR #8)

The record merged in PR #8 described the pre-listing batch at `48a39c2`, unchanged through `bdba379`, with a 12:25 CET combined run on Maester 3.0.0, PowerShell 7.7.0 and macOS (32.6 seconds). It reported the same aggregate counts and per-test equivalence to the 16 Dec RC5 baseline: Failed CHIKT 1006, 1011, 1012 and 1013; Skipped CHIKT 1010, 1017, 1023–1026. Its initial provenance inference from manifest text and the scan digests was superseded by the installed-store corroboration above. These historical test-level observations are not independently verified for the newer consolidated candidate, whose summary contains only aggregate results. The original record remains in Git history at `7fec7df`.
