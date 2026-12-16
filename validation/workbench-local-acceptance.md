# Workbench 0.5-rc.1 — local acceptance

Code snapshot [a99c8c8](https://github.com/ekston/maester-pack-ch-ikt/tree/a99c8c825009faaae9b249b835f7675e99e8fc1d); catalogue 0.4.0; all seven jobs passed in [run 45](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49884438162). The packs remain frozen at e403c97, not reinstalled.

1. Download [workbench/index.html](https://github.com/ekston/maester-pack-ch-ikt/blob/a99c8c825009faaae9b249b835f7675e99e8fc1d/workbench/index.html) using GitHub's Download raw file control, and open the downloaded local HTML in your desktop browser (prefer actual Safari on macOS if available). No web server.
2. Import the existing combined RC5 Maester JSON, locally. Expected: 44 uniquely identified tests, 65 prompts across all three selected profiles; 12 Passed, 4 Failed, 22 Investigate, 6 Skipped, no errors. No need for a new tenant run. Scope selection is not legal applicability.
3. Open Technical findings; search "Unadmitted evidence lead" (four rows) and "Indicator" (six rows). Review an item, record a fictional note/owner, save the project and reopen it. Verify run history, classifications, note and owner. Avoid uploading raw reports or project files.
4. If a saved catalogue 0.3 project exists, keep its original and open it with the new Workbench. Verify existing records, and the migration notice and changed linked evidence flags. Save as a new copy. If no prior project exists, synthetic migration has already passed in CI; mark local migration not exercised.
5. Report browser/version, successful or unsuccessful import/save/reopen and any UI issue. No tenant identity or actual evidence notes needed.

CI covered the real file URL and visible file chooser in Chromium/Firefox/WebKit using synthetic reports. Local desktop acceptance is separate, not a production security audit. The Workbench is an editable local project file, not a controlled system of record.
