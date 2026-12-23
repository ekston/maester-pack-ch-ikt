# Maester Assurance Workbench — 0.7-preview.4

A standalone, local companion to the Swiss Maester packs. Use it to assess the human side of configuration evidence, document local architecture decisions and track follow-ups. It is not a compliance certification, formal risk acceptance system, or regulator-approved tool.

**Development revision, not the validated 0.6-rc.4 release candidate.** This branch keeps catalogue 0.4.3, all 65 review IDs, all 44 linked Swiss test IDs, the project schema and storage key. The shell and review interaction require separate browser acceptance. The owner selected the compact slate and blue Workbench design; the display name is retained for this preview.

## Getting started

1. Open `index.html` locally in an approved browser (download the complete, version-pinned source archive). No server, account or automatic network requests. Choose **Demo** to explore fictional data; start a new assessment before using actual reports.
2. Use Maester 3.0.0 and run only the authorised packs. See the [root README](../README.md). Import the Maester results JSON, such as `TestResults-…json`, from the Maester output folder, not the HTML report, an affected-objects export, or the acceptance summary.
3. Confirm the relevant **Assessment profiles**. The first import suggests profiles from recognised Swiss test IDs if none has been selected; profile selection does not establish legal applicability. The 65 starter prompts link all 44 candidate technical IDs to manual or hybrid evidence routes, not an exhaustive requirements catalogue.

## Work with the evidence

- **Overview** explains the workflow and the three references. For an existing project it lists unassessed prompts, recorded open review actions, and items needing attention separately. A fresh prompt is not an active task. A recorded open action has a non-closed task state plus an owner, due date, next action, or an explicit In progress/Waiting state. Untouched action status is shown as Not recorded in the list and CSV, without changing stored records. Its priority queue lists changed evidence, requested evidence, recorded actions and unassessed prompts; counts can overlap and are not compliance coverage.
- **Evidence & decisions** is the main review area. Search or filter by profile, evidence outcome or follow-up. Open any list filter and tick one or several options; the dropdown stays open during selection. Select all or clear all (no selection shows no matching rows). Options within a filter are alternatives; separate filters combine. The profile list filter does not change assessment scope. Saved evidence outcomes and action statuses remain single choices. Select **Review** to open the persistent inspector beside the list (above the list on a narrow window). The source, caveats, expected evidence and linked imported results appear before the editable fields. Record scope, local policy, evidence reference/date, alternative/exception rationale, owner, dates, outcome and next action. A supported human outcome does not change an imported test verdict. Apply or cancel before leaving an edited record; if you navigate away with unapplied changes, the app asks whether to discard them.
- **Technical findings** shows machine observations as reported, and any separately recorded technical follow-ups. Search test IDs, titles and classifications. Select any combination of verdicts and follow-ups, or use **Everything except passed** in the verdict dropdown to include non-pass and no-longer-observed tests. Review a test to see linked in-scope review items. A missing row is not a failed result; a pass does not close an action.
- **Run history** keeps prior snapshots, compares the last two runs by ID and warns when provenance differs. Different pack/catalogue versions can invalidate direct comparisons. Retain earlier runs as history; do not use old passes as evidence of a revised predicate.
- **Help & references** explains source labels, verdicts, how to reassess, data handling and scope. Follow the explicit publication links to the primary sources if authorised; no reference is fetched automatically.

### Deliberate acknowledgement

The editor separates acknowledgement of the current linked technical snapshot from saving a human decision or follow-up. Select **Acknowledge the current linked technical snapshot** only after reviewing those observations, then Apply changes. A save without that selection retains the previous acknowledgement and the changed-evidence warning. Acknowledgement records the snapshot, not a formal approval or a claim of effective control. An unchanged result does not establish that underlying detailed evidence is unchanged. The recorded action/outcome, review date and acknowledgement remain separate. Closed actions remain closed when technical evidence changes; the warning asks you to revisit the judgement.

Example: a OneDrive observation may remain Investigate if the SharePoint ceiling permits authenticated guests. Review direct OneDrive evidence, the approved collaboration design, and site-level controls; record your scoped judgement and rationale, without changing the imported observation. The unadmitted lead is not a FINMA requirement.

## Store and reassess

- Opt in to **Remember on this browser** only on an approved device and origin. Applied changes are saved locally and the project restores on reopening; otherwise work is in memory. Browser storage may be cleared, is not encrypted by the app, and can be unavailable for file URLs or private browsing.
- **Export project** requests a portable JSON backup. Apply or cancel any open review draft before exporting; an export request is not proof of durable backup. Save in approved storage and use **Import project backup** when moving or restoring. Import later reports into the same tenant project. Different tenants or conflicting reports with the same timestamp are rejected. Older runs do not replace newer ones. Entries without a stable unique ID stay visible but cannot inherit decisions.
- CSV exports follow the filtered rows. CSV is not a backup or re-import format. Use project JSON for portability.
- One project per browser origin; one editor at a time, no collaboration or concurrent editing guarantees. Stale-copy checks block overwriting a newer saved copy but are not a transactional lock. Forget saved copy removes browser storage, not the open assessment. Protect exported files and data under your organisation's normal rules.

## Data boundary

The tool processes input locally; there is no account, telemetry, server, or automatic upload. It retains sanitised project metadata (tenant identifier/name, report provenance, test IDs, title, verdict, severity, parent/control references, known tags and reason codes), review records and action fields. Raw report contents, affected objects, detailed verdicts, raw scripts and account information are discarded, but retained identifiers, titles and notes may still contain sensitive information. Do not enter secrets or attach source evidence. Record references; keep original reports and authoritative evidence in the approved evidence store.

Reads the Maester result JSON (`Tests`, `TenantId`, `ExecutedAt` with Z or UTC offset; 3.0 schema 2.1 and compatible 2.x fields). [Result schema](https://maester.dev/docs/result-schema). Review IDs independent of test IDs. Test records use exact instance IDs; hybrid association can use parent IDs. One tenant and single editor per project. No authentication, role separation, formal approvals, tamper-proof history or guaranteed future migrations. Supported historical catalogue versions are 0.1.0 through 0.4.3 as explicitly implemented.

## Build and test

The standalone `index.html` is generated from `template.html` and `catalogue.json` using `python3 workbench/build.py` from the repository root. Review IDs, pack metadata and catalogue classifications are unchanged; do not recycle IDs. Existing importer, validation, storage, project migration and CSV contracts are retained. The only intended acknowledgement-semantic change is explicit consent to acknowledge linked evidence when saving a record. Older acknowledgements remain historical records, not approvals.

Browser matrix: Chromium, Firefox and WebKit use `rc5-browser-test.py`, `storage-test.py` and `journey-test.py`. Existing Chromium fixture tests run `smoke-test.py`, `regression-test.py`, `security-test.py` and `combined-test.py`. Tests use synthetic fixtures; they are not live-tenant or production security validation.

The previous validated checkpoint, change history and limitations remain at the [0.6-rc.4 README](https://github.com/ekston/maester-pack-ch-ikt/blob/69b2b42346e5a5cf90249fee0a6b5faddddd0e7b/workbench/README.md), [runtime record](../validation/runtime-acceptance-finma-rc5-2026-12-23.md) and [actual local Workbench acceptance](../validation/workbench-local-acceptance-rc5-2026-12-23.md). The design direction is recorded in [DESIGN-REVIEW.md](DESIGN-REVIEW.md); further UX, formal security/privacy review and stable release remain separate decisions.
