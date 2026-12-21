# Workbench 0.6-rc.2 — local acceptance

Catalogue 0.4.0; 0.5 browser regression checkpoint was a99c8c8/run 45. 0.6 browser acceptance passed all seven jobs in [run 53](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49889252070), b85f4fd. Local-file import/export was tested; autosave/restore was tested on loopback HTTP, not guaranteed on file URLs. The packs remain frozen at e403c97, not reinstalled. 0.6-rc.2 changes report parsing only (ea74c74, all seven jobs in [run 49926483017](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49926483017)); run this acceptance against 0.6-rc.2.

1. Download [workbench/index.html](https://github.com/ekston/maester-pack-ch-ikt/blob/main/workbench/index.html) using GitHub's Download raw file control, and open the downloaded local HTML in your desktop browser (prefer actual Safari on macOS if available). No web server.
2. Import the existing combined RC5 Maester JSON, locally. Expected: 44 uniquely identified tests, 65 prompts across all three selected profiles; 12 Passed, 4 Failed, 22 Investigate, 6 Skipped, no errors. No need for a new tenant run. Scope selection is not legal applicability.
3. Open Technical findings; search "Unadmitted evidence lead" (four rows) and "Indicator" (six rows). Review an item, record a fictional note/owner, enable Remember on this browser, close and reopen the same HTML in the same browser, verify the restored assessment, export a project backup and reopen it. If local file storage is unavailable, verify the visible fallback and backup workflow. Verify run history, classifications, note and owner. Avoid uploading raw reports or project files.
4. If a saved catalogue 0.3 project exists, keep its original and open it with the new Workbench. Verify existing records, and the migration notice and changed linked evidence flags. Save as a new copy. If no prior project exists, synthetic migration has already passed in CI; mark local migration not exercised.
5. Report browser/version, successful or unsuccessful import/save/reopen and any UI issue. No tenant identity or actual evidence notes needed.

CI covered the real file URL and visible file chooser in Chromium/Firefox/WebKit using synthetic reports. Local desktop acceptance is separate, not a production security audit. The Workbench is an editable local project file, not a controlled system of record.

## 21 December 2026 — real-report desktop record

**Scoped local acceptance passed.** Workbench 0.6-rc.2, catalogue 0.4.0, exact generated HTML Git blob `3145d0bf3053b31e3528c8fb9c6635d353a46048` at the 21 Dec main checkpoint. Actual Safari 27.3 on macOS 27.3, opened from a local file URL in an isolated private window to avoid modifying the operator's existing assessment.

| Check | Observed result |
| --- | --- |
| Import | 44 technical rows; 12 Passed, 4 Failed, 22 Investigate, 6 Skipped, 0 NotRun, 0 Error. All three profiles selected; 65 review prompts. |
| Classifications | Search for Unadmitted evidence lead: 4 rows; Indicator: 6 rows. |
| Review record | Fictional owner and next action entered for one review item; no real assessment decision made. |
| Remember and reload | Saved on this browser appeared; after reloading the local HTML, rows, prompts and fictional owner remained. |
| Backup and reset | Exported a valid project JSON (format version 1, catalogue 0.4.0, three profiles, one run, one review record with owner and next action); reset after the replacement warning, then re-imported the backup. Project restored appeared; 44 rows, 65 prompts and the fictional owner recovered. |
| Run history after restoration | Maester 3.0.0 / schema 2.1, zero ambiguous rows; all three expected pack versions Ready, counts unchanged. |

The isolated private window was closed at the end; the existing regular assessment was left unchanged. Persistence across closing and reopening the browser/window was not tested, nor was migration of an actual older project (synthetic migration is covered by CI). Use exported backups for durable handover; do not assume file-URL browser storage is permanent. This record does not certify browser security or tenant compliance. No report, project export, tenant identity, private record contents or screenshot is retained in Git.
