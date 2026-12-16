# Workbench 0.6-rc.1 — local acceptance

Catalogue 0.4.0; 0.5 browser regression checkpoint was a99c8c8/run 45. The new persistence workflow needs fresh browser acceptance. The packs remain frozen at e403c97, not reinstalled.

1. Download [workbench/index.html](https://github.com/ekston/maester-pack-ch-ikt/blob/consolidate/swiss-maester/workbench/index.html) using GitHub's Download raw file control, and open the downloaded local HTML in your desktop browser (prefer actual Safari on macOS if available). No web server.
2. Import the existing combined RC5 Maester JSON, locally. Expected: 44 uniquely identified tests, 65 prompts across all three selected profiles; 12 Passed, 4 Failed, 22 Investigate, 6 Skipped, no errors. No need for a new tenant run. Scope selection is not legal applicability.
3. Open Technical findings; search "Unadmitted evidence lead" (four rows) and "Indicator" (six rows). Review an item, record a fictional note/owner, enable Remember on this browser, close and reopen the same HTML in the same browser, verify the restored assessment, export a project backup and reopen it. If local file storage is unavailable, verify the visible fallback and backup workflow. Verify run history, classifications, note and owner. Avoid uploading raw reports or project files.
4. If a saved catalogue 0.3 project exists, keep its original and open it with the new Workbench. Verify existing records, and the migration notice and changed linked evidence flags. Save as a new copy. If no prior project exists, synthetic migration has already passed in CI; mark local migration not exercised.
5. Report browser/version, successful or unsuccessful import/save/reopen and any UI issue. No tenant identity or actual evidence notes needed.

CI covered the real file URL and visible file chooser in Chromium/Firefox/WebKit using synthetic reports. Local desktop acceptance is separate, not a production security audit. The Workbench is an editable local project file, not a controlled system of record.
