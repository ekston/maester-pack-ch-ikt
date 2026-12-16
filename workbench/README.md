# Maester Assurance Workbench — release candidate 0.5-rc.1

A standalone, offline companion to the Swiss Maester packs. The workbench records the human side of assurance separately from automated evidence. Not a compliance certification, formal risk acceptance system, or regulator-approved tool.

## Run

1. Save `index.html` and open it in a browser. No server or installation is required. Choose **Demo** for fictional data; start a new assessment before using real data.
2. Produce a Maester JSON result, e.g. `Invoke-Maester -OutputFolder ./test-results` (or `-OutputJsonFile ./test-results/latest.json`). Import the corresponding result JSON, not the HTML or affected-objects export.
3. Select the assessment profiles explicitly; this is not a legal applicability determination. The 65 starter prompts link all 44 RC5 technical IDs to manual or hybrid evidence routes. They are not an exhaustive requirements catalogue. Some links are contextual rather than direct evidence.
4. Review an item; enter scope, local policy, evidence references, owner, dates, disposition, alternatives, and next action. Do not attach customer data or secrets. The evidence outcome and action status are independent. A passed linked check does not close the action.
5. Save the project JSON in an approved location. Reopen it before importing later Maester results. Reports from a different tenant or conflicting runs with the same timestamp are rejected. Imports retain manual records and prior snapshots; older runs do not replace newer ones. Export filtered rows as CSV for further work or handover.

**Storage:** The app has no server, no network calls, no cookies, and no localStorage. In-memory edits are lost on closing unless exported. The project stores tenant identifiers/name, report timestamps, test IDs, titles, results, severity, parent ID, control references and reason codes; it deliberately discards raw report contents, affected objects, raw scripts, detailed verdicts and account information. Titles or identifiers may still contain sensitive data. Project notes are potentially sensitive. Protect files under your normal information-handling rules. CSV is a reporting export, not a re-import format. Do not upload or share project files publicly.

## Data contract and boundaries

Reads the documented Maester result JSON (`Tests`, `TenantId`, `ExecutedAt`; 3.0 schema 2.1 and compatible 2.x fields). [Result schema](https://maester.dev/docs/result-schema). Stable review IDs are independent of test IDs. Technical records use the exact test row ID, including instance IDs; hybrid items may also associate a parent ID. Missing rows are shown as not observed, not failed. Where family definitions or instance membership change, review that change manually. Run history compares IDs and warns on catalogue version changes. Single tenant per project; one human editing session at a time; no authentication, role separation, tamper-proof history, approvals, concurrency, general migration across future catalogue versions or automatic linking across different test IDs. A saved project is editable JSON, not audit-grade immutable evidence. The raw Maester report and authoritative evidence remain the system of record. No assertion of conformity or regulatory coverage is made. Do not rely on the starter source mappings before the packs' independent review and runtime validation.

## Developer notes

`index.html` is the generated standalone application with embedded `catalogue.json`; `template.html` is the source. To regenerate, run `python build.py` from this folder. Review and edit `catalogue.json` directly; never recycle review IDs. For production, add signed/reviewed catalogue manifests and explicit migrations for future versions.

`python smoke-test.py` requires Python Playwright and Chromium (`CHROMIUM_PATH` to override). Smoke tests use `set_content` because the execution environment blocked local-file and localhost navigation. Verified the UI using synthetic report data: demo, record editing, subsequent run import preserving notes, missing test results, rejecting another tenant, save/reopen, CSV export, and history. Not yet tested using a real Maester report or opening from a real file URL in this environment. No production security review. Cross-browser validation, source-catalogue version pinning, evidence expiry/staleness and review history are next release gates.

Recommended public delivery: a pinned, downloadable HTML artifact hosted alongside the blog, with source on GitHub. For regulated environments, prefer a locally downloaded copy or an internally hosted, reviewed build over depending on code served from an external website.

## Prototype 0.2 — reassessment and compatibility

- `catalogue.json` is now the canonical, explicitly versioned source of the 38 review items. IDs are permanent and no longer generated from Markdown table positions. Existing 0.1 projects migrate to 0.2 using the identical review IDs; prior decisions without evidence acknowledgement remain visibly unacknowledged. Unknown catalogue versions are rejected.
- **Needs attention** filters highlight overdue open actions, review dates reached, and changes in linked test IDs, verdicts, framework mappings or relevant pack/version metadata since the decision was last acknowledged. A closed action stays closed: the tool asks the architect to revisit it rather than silently changing the disposition. Applying a record acknowledges the current technical snapshot; this is not a formal approval. A review date remains due until explicitly changed. An unchanged verdict is not proof that underlying detailed evidence has not changed.
- The latest report's `Packs` metadata is retained in sanitised form (ID, code, version, status), and visible in run history. Changes in versions or scope can affect comparability. Raw report contents remain outside the project.
- Older custom tests may have missing or duplicate IDs, as shown in upstream Maester parity fixtures. Such rows are kept separately with a reason and original verdict; none can inherit a decision keyed by ID. The history and technical view distinguish them from trackable rows. Counts in history's verdict columns refer to uniquely identified rows only; ambiguous rows have their own count.
- `python build.py` now builds from the explicit catalogue; `python smoke-test.py` and `python regression-test.py` exercise browser workflows. Both pass in Chromium using `set_content`. Regression fixtures are projections of official upstream parity fixtures, not complete files or live reports. See `fixtures/README.md` for source blob identifiers and limitations. No network requests observed in the regression run.

Remaining gates: run a real Maester export in an ordinary desktop browser, test Safari/Firefox and actual file-URL loading, inspect security and privacy, validate pack discovery and runtime in a development tenant, and independently review source mappings. The app is still a single-editor prototype; export is an editable local file, not a controlled evidence repository or immutable approval log. No release or deployment has been performed.

## 0.3-rc.1

Added normalised timestamp checks, scalar control mapping support, reason-code drift detection and hostile-input/CSV regression coverage. Catalogue remains 0.2.0. All three Chromium test scripts passed using set_content; actual file navigation blocked by environment. Firefox and WebKit unavailable. This is not a complete security audit.

## 0.4-rc.1 — shared repository integration

The catalogue is 0.3.0: 59 prompts, including 26 CH-IKT prompts (existing five retained, six measure/indicator follow-ups and 15 additional category prompts). All 17 CH-IKT test IDs now have a review link; indicators are explicitly contextual, never coverage. Earlier 0.1.0/0.2.0 projects retain their IDs and decisions. On first report import into an empty project, profiles are selected from recognised test IDs; these selections are editable and not an applicability assessment. No subsequent import overrides them. Category prompts are not an exhaustive measure-by-measure assessment.

## 0.5-rc.1 — RC5 catalogue sync

Catalogue 0.4.0 pins the installed-accepted pack baseline e403c97 (Maester 3.0.0). 65 prompts: 27 CH-IKT, 10 CH-BUND, 28 CH-FINMA. All 59 pre-existing review IDs remain; six new prompts cover data leakage, Direct Connect and provisional FINMA architecture ambitions. SMS/voice evidence belongs to risk-based authentication, not account lifecycle. Current catalogue classifications distinguish partial technical evidence, six CH-IKT indicators, seven provisional FINMA reference ambitions and four unadmitted FINMA evidence leads. No regulatory coverage or compliance scoring. Recognised report tags are retained separately, not inferred from a newer catalogue. Source and applicability remain provisional where noted. Projects from 0.1.0–0.3.0 migrate with stable IDs, actions, notes and run history; changed linked evidence is flagged for re-review, never auto-closed. Save a new project copy. Unknown future versions rejected.

Build now verifies the exact linked inventory and classification against the three pack source directories. CI adds synthetic file-URL tests for Chromium, Firefox and WebKit. No real tenant report is committed or sent to CI. Actual Safari desktop and local user workflow still need manual verification; passing WebKit is not a Safari certification.

### Browser acceptance checkpoint

[Run 49883769790](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49883769790), code d10fb31: Chromium and Firefox passed the new actual-file-URL regression; WebKit has not yet been confirmed. Existing Chromium smoke, parity regression, security and 44-row combined tests passed. The new file-URL case verifies stable records, migrated closed action, changed linked evidence, classification search, pack versions and no external HTTP or JS errors. The input is synthetic. Local real-report import and actual Safari remain separate manual gates. Initial runner issue: Ubuntu latest had moved to 26.04, unsupported by pinned Playwright 1.57.0; pin browser jobs to Ubuntu 24.04. No frozen pack contents changed.

WebKit first run identified a real pointer interception defect: an absolutely positioned transparent file input overlapped Save project. Corrected clipping, input box geometry and pointer hit-testing, keeping the visible label and keyboard focus path. New regression clicks the visible Import label to trigger the file chooser, rather than relying solely on direct automation of the input. Re-run all engines.

**Final browser CI checkpoint:** [run 45](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49884438162), a99c8c8: all seven jobs passed, including Chromium, Firefox and WebKit actual-file-URL regressions with visible file-chooser activation, save/export and migration. Existing Chromium regressions also passed. All four unchanged pack gates passed. Headless WebKit on Linux is not proof of Safari on macOS; local real-report verification remains separate. See [local acceptance](../validation/workbench-local-acceptance.md).
