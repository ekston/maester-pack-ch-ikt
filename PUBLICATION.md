# Publication candidate — Swiss Maester

> **Current decision, 30 December 2026:** [Release assurance and community review](ASSURANCE.md) supersedes the historical mandatory commissioned independent-review gate below. Historical checkpoints are preserved; author verification and transparent unresolved source limitations remain required. Do not wait for recruited reviewers or a minimum feedback count.

Current release: [RC2 preview](https://github.com/ekston/maester-pack-ch-ikt/releases/tag/swiss-maester-v0.9.0-rc.2); [30 December acceptance checkpoint](validation/candidate-2026-12-30.md). For the next release, follow [1.0 release preparation](RELEASE-PREPARATION-1.0.md), not the historical gates/instructions below. Remote RC2 verification under the normal trust policy, stable release owner decision and Maester Packs index listing remain open. The remaining document is the historical 24 December publication record; its independent-review gate is superseded by ASSURANCE.md.

This project is not endorsed by BACS, BWL/FONES, the Confederation or FINMA. It is not a compliance assessment. The first publication should be an explicitly labelled preview for review, not a stable claim of validated coverage. The release stays on the existing monorepo. Do not move the original CH-IKT v0.1.0 tag.

## Historical preview decision (24 December 2026)

The owner accepted the visual design and chose three separate identities: Maester (upstream engine), Swiss Maester (packs), and **Second Reading — Security assessment review** (optional local companion). The proposed monorepo pre-release is `swiss-maester-v0.9.0-rc.1`, with Second Reading 0.8-preview.5. A qualified application name is not a claim of trademark clearance. This record does not authorise publication by itself.

| Gate | State |
| --- | --- |
| Installed packs RC5, Maester 3.0.0 | Met at `6acf9e9` with matching digests and 44 exact IDs; seven skipped. Reuse only if final pack trees/digests match. |
| Second Reading design and name | Owner accepted; keep design frozen. |
| Browser CI | All seven jobs passed on consolidated code checkpoint `f88981f` ([run](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/51602440702)); require green CI on the final main commit. |
| Existing private assessment round trip | Met on 0.8-preview.5: operator confirmed existing assessment import, project export and management summary print. [Scoped acceptance record](validation/second-reading-local-acceptance-2026-12-24.md). No new tenant run if pack content matches. |
| Labelled GitHub preview | Pending owner approval following final gates. Draft [release notes](RELEASE-NOTES.md). |
| Remote installation | Post-publication, after prerelease cooldown; verify all three named-tag installs before announcing installation support. |
| Stable 1.0 / Maester Packs index | Deferred: independent source/predicate review, remaining positive-path checks and security/privacy validation. No new stable admissions. |

## Candidate content

| Pack directory | Code | Candidate version | Test IDs |
|---|---|---|---:|
| maester-pack-ch-ikt | CHIKT | 0.1.2-rc.6 | 26 |
| maester-pack-ch-bund | CHBUND | 0.1.2-rc.4 | 7 |
| maester-pack-ch-finma | CHFINMA | 0.2.2-rc.5 | 11 |

Maester 3.0.0 exact. All IDs preserved. CH-IKT 1016 is an indicator and shares the guarded consent predicate with CH-FINMA 1008. CH-BUND and CH-IKT support selected, scoped technical evidence; CH-FINMA describes provisional reference ambitions. 44 test rows do not mean 44 distinct configuration observations or full coverage.

## Acceptance checklist

- [x] Original combined 44-ID installed run (15 Dec): zero execution errors; six skipped; not all predicates exercised.
- [x] Consent correction passed structure, generation and offline mocks (run 5); documentation checkpoint passed run 7.
- [x] Native `Test-MtPack` scan at code checkpoint 321e3ee: all three packs valid, Low risk, zero errors, warnings and findings; all four CI jobs passed ([run 11](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49803867771)). Re-run on final publication commit.
- [x] Combined installed-pack retest of corrected CH-IKT 1016 and CH-BUND 1006/1007: 44 unique IDs, all three expected versions and digests, no execution errors. See [runtime acceptance](validation/runtime-acceptance-2026-12-16.md).
- [x] Six unexercised predicates documented and explicitly retained as preview limitations; no tenant changes solely for validation. Full predicate coverage remains a separate gate.
- [x] RC5 code checkpoint `e403c97`: structure, deterministic generation, offline PowerShell mocks and native pack scan jobs passed ([run 33](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49879511005)).
- [x] Fresh installed 44-ID runtime acceptance of all three corrected packs; all three installed digests match run 33, zero errors. [RC5 runtime acceptance](validation/runtime-acceptance-rc5-2026-12-16.md). Positive targeted MAM and several positive CA/PIM branches remain synthetic only.
- [ ] Independent source/predicate review. For FINMA, verify licensed CIS where relied upon (especially 1004, 1006 and 1007) or identify independent, substantively qualifying public-source corroboration; 1005 now has a new public FBI source lead, not an admission. Do not grant stable admission if unavailable. Keep a reviewer decision record. Reviewer pack: [validation/reviewer-pack](validation/reviewer-pack/README.md). Author-side [CIS v7.0.0 cross-check](validation/cis-m365-v7-crosscheck-2026-12-17.md): 1004 and 1006 match at predicate level; CIS does not corroborate 1005 or the prior 1007 predicate; revised 1007 targets internal-only but uses inferred evidence, not the direct CIS property.
- [x] Author-side verification of the seven federal source clauses, applicability and edition relationship against German PDF page images. [Federal source check](validation/federal-source-verification-2026-12-16.md). Independent review and broader manual routes remain open. No general Swiss obligation.
- [x] Verify README, pack guides, licence/NOTICE, manifest versions and absence of sensitive tenant data (21 Dec pre-listing batch, PR 4: wording, Homepage/Support, CHANGELOGs, LICENSE holder; all seven CI jobs passed at 7c24d76). Repeat on the final tagged commit.
- [x] Workbench catalogue 0.4.0 links all 44 IDs, classifies indicators/evidence leads and preserves 59 review IDs; adds six prompts.
- [x] Workbench 0.5 browser CI: Chromium, Firefox and WebKit passed actual file-URL import, migration and export; existing Chromium regressions and all four pack jobs passed. [Run 45](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49884438162), a99c8c8.
- [x] Workbench 0.6 redesigned workflow and persistence regression passed all seven jobs ([run 53](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49889252070), b85f4fd). All pack code unchanged.
- [x] Workbench 0.6-rc.2 import hardening: stable stored runs across reload and timestamps require an offset; regressions added. ea74c74 passed all seven jobs ([run 49926483017](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49926483017)). Catalogue, project format and pack code unchanged.
- [x] Final-digest installed acceptance for the 21 Dec metadata batch: [report and installed-store checkpoint](validation/runtime-acceptance-2026-12-21.md) matches all 44 IDs and all 153 pack files; operator confirmed authorised same development tenant and no custom lock override. Historical acceptance only; the consolidated review batch changes all three digests. Report-to-digest provenance is corroborative, not cryptographic.
- [x] Actual local desktop verification with a real report and saved project, kept private: Safari file-URL import, classifications, fictional review record, reload and backup recovery passed. [Local Workbench acceptance](validation/workbench-local-acceptance.md). Browser/window-close persistence and real older-project migration were not exercised. Update draft article only once baseline and source caveats are reconciled.

- [x] Consolidated RC5 reviewer correction candidate: all seven CI jobs passed (including catalogue 0.4.1 browser regressions); installed 44-ID runtime acceptance passed at `7c7202e`, with all three installed digests independently matched. [Runtime acceptance](validation/runtime-acceptance-consolidated-2026-12-21.md), [review disposition](validation/review-rc5-D-reconciliation-2026-12-21.md).
- [x] Repeat actual local desktop Workbench acceptance with catalogue 0.4.1 and the new private report (44 tests, 65 prompts, five unadmitted evidence leads, six indicators; note/owner persistence across close/reopen and project export/reopen). Operator confirmed all steps on 22 Dec. [Acceptance record](validation/workbench-local-acceptance-2026-12-22.md).

- [x] FINMA owner review complete: [11 decisions](validation/finma-owner-admission-review.md), nine scoped approvals and two revisions. Owner approval is not independent admission.
- [x] RC4 owner-review batch candidate CI and native pack scan: all seven jobs passed at `f0f49f5`. [Offline checkpoint and exact digests](validation/finma-owner-batch-validation-2026-12-22.md).
- [x] Fresh installed 44-ID digest acceptance: all three native scan digests matched; zero Error/NotRun at `f0f49f5`. [Runtime checkpoint](validation/runtime-acceptance-finma-owner-batch-2026-12-22.md).
- [x] Workbench 0.6-rc.3 / catalogue 0.4.2 synthetic hybrid review and migration CI passed in all three browser engines.
- [x] Scoped actual local report acceptance for catalogue 0.4.2: RC4 report imported; CHFINMA 1007 remains Investigate after manual evidence review; export/close/reopen/restore confirmed by operator. [Local acceptance record](validation/workbench-local-acceptance-rc4-2026-12-22.md).

- [x] Three targeted FINMA owner-batch reviews received and reconciled; code and documentation corrections prepared, no admissions changed. [Reconciliation](validation/finma-owner-batch-review-reconciliation-2026-12-22.md).
- [x] Corrective RC5 / catalogue 0.4.3: seven CI jobs, native scan digest and installed execution acceptance at `6acf9e9`; [runtime record](validation/runtime-acceptance-finma-rc5-2026-12-23.md). RC4 acceptance is historical.
- [x] Scoped local desktop Workbench acceptance with RC5 report and migrated history; prior warning, operator-confirmed persistence, current warning logic and independent verdict semantics corroborated. [Acceptance record](validation/workbench-local-acceptance-rc5-2026-12-23.md).
- [x] Author-side focused FINMA source triage completed under the approved auditable lineage criterion; exact pinned CISA policies and official dated public sources reviewed, new FBI forwarding lead recorded. [Focused independent human review brief and register](validation/finma-source-admission-shortlist-2026-12-23.md). No classifications promoted.
- [ ] Independent human source admission under the owner-approved auditable lineage criterion, licensed CIS review where relied upon and remaining positive paths. Prioritise 1009, 1003, 1002 and 1011; review 1005's new lead. No stable release or index submission.

## Review / distribution sequence

1. Freeze a specific commit, not a moving branch. Share its source archive with reviewers; include limitations. Keep the draft PR open during review.
2. Once gates are satisfied, merge reviewed changes. Create a uniquely named immutable GitHub release/tag (suggested monorepo tag `swiss-maester-v0.9.0-rc.1` for a preview only; verify actual prerelease versions and registry selection first). Do not move historical tags. The connector does not provide release creation; use GitHub UI or gh CLI after approval.
3. Verify local install and documented repository/folder install paths against Maester 3.0.0. Pack manifests are at the roots of their respective directories. The tag/release selector is repository-wide, not per folder. Default resolution ignores GitHub prereleases; use an explicit preview tag and test all three remote installations after the cooldown. Do not assume the release tag equals the individual manifest version. Maester enforces a cooldown for new remote releases; do not instruct users to bypass it.
4. On [Maester Packs](https://packs.maester.cloud/publish), sign in as repository administrator. Select the repository and then the specific pack folder, Check, inspect findings, and Publish. Repeat for all three directories. The index is optional and separate from installing from GitHub. Do not list an unreviewed stable release.
5. Publish the article and companion links when approved. Preview and stable labels must be explicit.

Upstream reference: [Maester 3.0.0 writing a pack](https://github.com/maester365/maester/blob/3.0.0/website/docs/packs/writing-a-pack.md#publishing-your-pack), [pack installation](https://github.com/maester365/maester/blob/3.0.0/website/docs/packs/index.md), [native validation command](https://github.com/maester365/maester/blob/3.0.0/powershell/public/packs/Test-MtPack.ps1).

See [author review checkpoint](validation/author-review-checkpoint.md) and [44-row reviewer register](validation/review-register.json). Independent reviewer findings have been reconciled for the corrected preview candidate; recommendation-level source independence and licensed CIS verification remain open. See [review disposition](validation/review-rc5-D-reconciliation-2026-12-21.md).

## Listing decision (recommendation, 21 Dec 2026)

The 15 Dec red-team review recommended not listing and shipping the mapping as a crosswalk or article. Its reasons: the pack mostly relabels built-in checks, a report under a Swiss federal standard's name reads as a scorecard, and Maester updates can break wrapped IDs.

Since then CH-IKT has guarded checks of its own, and the README states that no test is a direct link, that a pass count is not a score, and that there is no maintenance commitment. Still open: recommendation-level source admission, including licensed CIS verification where required. A packs.maester.cloud listing is the step that most resembles endorsement and is the hardest to withdraw quietly.

Recommendation, pending the owner's decision:

1. Publish a GitHub **pre-release** `swiss-maester-v0.9.0-rc.1` after runbook steps 1 and 2. Maester ignores pre-releases unless the tag is named.
2. Publish the article around Swiss Maester and Second Reading, linking that immutable tag after remote verification.
3. Defer the Maester Packs index until reviewer decisions are recorded.

Step-by-step: [RUNBOOK.md](RUNBOOK.md).

## Workbench history (through 23 Dec 2026)

0.6-rc.2 passes CI in Chromium, Firefox and WebKit on synthetic reports. The 21 Dec scoped desktop check passed in actual Safari on a real report with save/reload and backup restore (runbook step 2). The corrected catalogue 0.4.1 passed browser CI, and on 22 Dec the operator confirmed the repeat local desktop acceptance, including close/reopen persistence and backup reopen. RC4 / catalogue 0.4.2 also passed the scoped actual local hybrid evidence and project backup restore check. The 23 Dec scoped RC5 local acceptance corroborated actual migration from catalogue 0.4.2 to 0.4.3, retained history, stale-evidence warning, latest-run semantics and operator-confirmed persistence. See [actual local acceptance](validation/workbench-local-acceptance-rc5-2026-12-23.md). This does not establish every historical migration or browser combination. Single-editor local tool, not an evidence system; no security review. Acceptable for a labelled preview, not for a stable release.

## Independent review follow-up

The previously frozen 04190ed remains a valid technical checkpoint, not the publication candidate after source review. RC3 changes 1009 and 1014; re-run offline and native scan and batch targeted live validation after remaining accepted fixes. All 44 IDs remain. See [review reconciliation](validation/review-reconciliation.md). No stable publication or index listing until source-admission blockers are resolved. A clearly labelled preview requires owner approval, local Second Reading acceptance and final CI.

CH-BUND RC3 adds migration and Authenticator OTP guards (1003–1005). Graph beta OTP read and installed execution confirmed at RC5; official source verification remains.

RC4 CH-IKT and RC2 CH-FINMA add shared conservative CA/PIM guards; offline and combined runtime passed at RC5, subject to branch coverage limitations. Scope guard is not effective policy simulation; potentially relevant exclusions require manual review.

CH-FINMA RC3 distinguishes six provisional ambitions from five unadmitted evidence leads (1004–1008); these have no Control mapping and are excluded from the reference framework. All eleven technical IDs remain discoverable. This is not stable source admission.

CH-IKT RC5 corrects 1011 and 1018–1022 with guarded local reads. All IDs and declared permissions retained. The 20:14 installed run validates execution of these predicates; positive populated MAM cases remain synthetic only. Final independent source checks remain open. Workbench synchronisation and technical acceptance of catalogue 0.4.1 are complete.
