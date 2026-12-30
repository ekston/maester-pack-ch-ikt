# Developer handover

> **Current decision, 30 December 2026:** [Release assurance and community review](ASSURANCE.md) supersedes the historical mandatory commissioned independent-review gate below. Historical checkpoints are preserved; author verification and transparent unresolved source limitations remain required. Do not wait for recruited reviewers or a minimum feedback count.

24 December 2026. Read this first, then [PUBLICATION.md](PUBLICATION.md) for the release gates and listing decision, [RUNBOOK.md](RUNBOOK.md) for the human-only steps, and [APPROACH.md](APPROACH.md) for assessment semantics.

## State

- Publication path: one consolidated candidate (PR #10, with earlier #6 and #9 preserved for provenance). Owner accepted the design and selected **Second Reading — Security assessment review**. Keep the three identities distinct; the application stays under `workbench/` for this preview. Display naming only; do not rename storage keys/paths, schema or IDs.
- Proposed preview tag: `swiss-maester-v0.9.0-rc.1`. The existing RC5 runtime checkpoint is reusable if pack contents match. Finish the [actual local round trip](RUNBOOK.md#2-second-reading-local-acceptance-about-10-min), consolidated/final CI and explicit labelled preview decision; see [release notes](RELEASE-NOTES.md). Do not publish stable/index listing or promote FINMA classifications.

- Three unpublished Maester 3.0.0 review candidates: CH-IKT 0.1.2-rc.6 (26 IDs), CH-BUND 0.1.2-rc.4 (7), CH-FINMA 0.2.2-rc.5 (11). All four AI-assisted reviews of frozen RC5 received. Consolidated candidate `7c7202e` passed all seven CI jobs and fresh installed acceptance of all three matching pack digests.
- Assurance Workbench 0.6-rc.4, catalogue 0.4.3 (65 prompts, all 44 IDs linked). Owner review completed 11/11; RC4 installed runtime acceptance passed; catalogue 0.4.2 scoped actual local report acceptance passed.
- GitHub release `v0.1.0` ("First Release", 15 Dec 2026, the original 17-test CH-IKT at `12f460d`) is public. No Maester Packs index entry. The original CH-IKT `v0.1.0` tag must not move.
- Previous preview technical gates passed at 7c7202e and catalogue 0.4.1. RC4 owner-review batch changes CH-FINMA digest; all seven CI jobs and native scan passed at `f0f49f5`; fresh installed acceptance and scoped actual local report validation passed. [Local acceptance](validation/workbench-local-acceptance-rc4-2026-12-22.md). [Offline checkpoint](validation/finma-owner-batch-validation-2026-12-22.md). Remaining: owner preview decision, CI on final publication commit and remote install verification after prerelease cooldown. Independent recommendation-level source review remains a stable admission/index-listing blocker. Actual older-project migration not confirmed; synthetic migration passed in CI.

- Corrective RC5 and Workbench 0.6-rc.4 after all three targeted independent reviews: [reconciliation](validation/finma-owner-batch-review-reconciliation-2026-12-22.md). RC4 acceptance is historical. Corrective RC5 passed seven CI jobs and installed acceptance at `6acf9e9`; see [runtime record](validation/runtime-acceptance-finma-rc5-2026-12-23.md). [Scoped local browser acceptance](validation/workbench-local-acceptance-rc5-2026-12-23.md) met with actual migrated history and operator-confirmed persistence; independent human/licensed CIS source evidence remains open; no promotion authorised.

## Branches

| Branch | Role |
|---|---|
| `main` | Trunk and default branch. Work in short-lived branches off `main` and merge by pull request after CI passes. |
| `consolidate/swiss-maester` | Former integration branch, merged into `main`. Delete once its last pull request is merged. |
| `workbench/preview-07` | Separate Workbench preview line: 38 prompts, catalogue `0.2.0-preview07.1`, own workflow `workbench.yml` (adds Windows and macOS jobs). Not merged into the 0.6 line; its import fixes are already ported. |
| `claude/consolidate-import-fixes`, `claude/workbench-review-fixes` | Stale agent branches. Delete. |

CI (`.github/workflows/offline-acceptance.yml`) runs on every pull request and on push to `main`. Branch protection on `main` (required checks) is not verified; set it in the repository settings.

## Layout

- `maester-pack-ch-*/`: one pack per folder; manifest and guide at the folder root, tests and help in `tests/`, generated from `tools/catalogue.json` (CH-IKT generation needs the pinned upstream Maester checkout).
- `coverage/`: CH-IKT measure ledger (108 measures) and candidate register.
- `validation/`: release records, validators, the 44-row `review-register.json` and `reviewer-pack/`.
- `workbench/`: `template.html` and `catalogue.json` are the source; `index.html` is generated and committed.

## Local checks

Python 3, PowerShell 7, Git.

```bash
python3 -m venv .venv && .venv/bin/pip install 'jsonschema==4.25.1' 'playwright==1.57.0'
```

```bash
.venv/bin/python validation/validate.py
```

```bash
git clone https://github.com/maester365/maester .upstream-maester && git -C .upstream-maester checkout c176c6631ed37fcd3bfbc8ae2182d45a05888a3c && .venv/bin/python validation/check-generation.py .upstream-maester
```

```bash
pwsh -NoProfile -File validation/offline-powershell.ps1
```

```bash
pwsh -NoProfile -Command 'Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser -Force; ./validation/native-pack-scan.ps1'
```

```bash
.venv/bin/python workbench/build.py && git diff --exit-code -- workbench/index.html
```

```bash
.venv/bin/python -m playwright install chromium firefox webkit
```

```bash
for e in chromium firefox webkit; do BROWSER_ENGINE=$e .venv/bin/python workbench/rc5-browser-test.py && BROWSER_ENGINE=$e .venv/bin/python workbench/storage-test.py || break; done
```

```bash
for t in smoke-test.py regression-test.py security-test.py combined-test.py; do .venv/bin/python workbench/$t || break; done
```

The last loop takes `CHROMIUM_PATH` if Chromium is not where Playwright expects it. A tenant run is separate and manual; see the root README, `maester-pack-ch-bund/docs/validation.md` and `maester-pack-ch-finma/docs/validation.md`.

## Rules that are easy to break

- Never renumber, reuse or delete a test ID or a Workbench review ID.
- Any change under `maester-pack-ch-*/` changes the installed digests. It then needs CI, a native pack scan and a fresh installed 44-ID runtime run before the checklist can be ticked again. Batch pack changes; do not change pack code while the independent review is open.
- Edit `workbench/template.html` or `catalogue.json`, then rebuild. CI fails if `index.html` differs from the build.
- Catalogue versions must not collide between lines. The 0.6 line accepts 0.1.0–0.4.0 project files; preview-07 uses `0.2.0-preview07.1`. Any catalogue change needs a new version and a migration test.
- No tenant data in Git: no raw reports, UPNs, tenant IDs, saved projects or screenshots of real tenants. `.gitignore` covers the usual names, not everything.
- CIS Benchmark text and PDFs are licensed; never commit them. Cite section, page and paraphrase only.
- No wording that implies compliance, certification or endorsement by BACS, BWL, the Confederation or FINMA.

## Open work, in order

1. All four targeted RC5 reviews received. See [A](validation/review-rc5-A-reconciliation-2026-12-21.md), [B](validation/review-rc5-B-reconciliation-2026-12-21.md), [C](validation/review-rc5-C-reconciliation-2026-12-21.md) and [D / consolidated candidate](validation/review-rc5-D-reconciliation-2026-12-21.md). Preserve raw returns privately. FINMA 1004–1008 remain unmapped; independent source review remains outstanding.
2. Audit-log session-shadowing checked 21 Dec against pinned Maester 3.0.0: normal EXO + Security & Compliance connection is mitigated upstream; the unqualified fallback can still return a misleading value when no eligible EXO module exports the command. CH-IKT 1012 may fail; CH-FINMA 1004 would Investigate, not fail. No pack change proposed from synthetic evidence alone. The 21 Dec runtime acceptance used the authorised development tenant with both Graph and EXO connected; optional IPPS was not exercised. No claim that the fallback defect was reproduced on a live tenant. See [audit-log session verification](validation/audit-log-session-verification-2026-12-21.md).
3. Final-RC pack batch, one digest change:
   - Done 21 Dec: CH-BUND "Unreleased" wording, Homepage/Support on CH-BUND and CH-FINMA, CH-BUND CHANGELOG, stale CHANGELOG headings, LICENSE holder ("ekston" everywhere), CH-IKT "direct or partial" wording (none is direct) and README report-reading and maintenance notes from the red-team review.
   - Review correction batch implemented in draft; see D reconciliation for residual limitations and retest requirements.
4. Done: [consolidated installed acceptance](validation/runtime-acceptance-consolidated-2026-12-21.md), 44 exact IDs, all three digests matched, zero Error/NotRun. Historical checkpoint; [RC4 installed runtime acceptance](validation/runtime-acceptance-finma-owner-batch-2026-12-22.md) now confirms all three matching digests and 44 exact IDs.
5. Done with scoped limitations: [22 Dec catalogue 0.4.1 real-report Workbench acceptance](validation/workbench-local-acceptance-2026-12-22.md). Operator confirmed import, classifications, note/owner persistence across close/reopen and export/reopen; exact browser version and actual older-project migration not confirmed.
6. Pre-release tag, v0.1.0 note, and (after review) the index: RUNBOOK.md steps 3–5.

The accepted 0.8 design and Second Reading identity supersede the earlier proposals in [DESIGN-REVIEW.md](workbench/DESIGN-REVIEW.md). Formal trademark clearance, final usability/security/privacy assurance and public preview approval are separate. The historical article draft was removed from the tree (recover it from history at `09c446c`); prepare a current article only against the final release and its verified limitations.

## Records

- Release gates and history: `PUBLICATION.md`, `validation/README.md`.
- Runtime evidence: `validation/runtime-acceptance-rc5-2026-12-16.md`.
- Source checks: `validation/federal-source-verification-2026-12-16.md`, `validation/cis-m365-v7-crosscheck-2026-12-17.md`.
- Review state: historical `validation/review-register.json`, `validation/review-reconciliation.md`, `validation/reviewer-pack/`, [RC5 review A intake](validation/review-rc5-A-reconciliation-2026-12-21.md), [RC5 review B intake](validation/review-rc5-B-reconciliation-2026-12-21.md), [RC5 review C intake](validation/review-rc5-C-reconciliation-2026-12-21.md).
- Workbench behaviour and data contract: `workbench/README.md`.
