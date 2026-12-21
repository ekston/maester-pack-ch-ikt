# Developer handover

17 December 2026. Read this first, then [PUBLICATION.md](PUBLICATION.md) for the release gates and listing decision, [RUNBOOK.md](RUNBOOK.md) for the human-only steps, and [APPROACH.md](APPROACH.md) for assessment semantics.

## State

- Three Maester 3.0.0 packs at release-candidate stage: CH-IKT 0.1.2-rc.5 (26 IDs), CH-BUND 0.1.2-rc.3 (7), CH-FINMA 0.2.2-rc.2 (11). Pack code is frozen at `e403c97` for the independent review. Since then only documentation and manifest metadata changed (21 Dec pre-listing batch: wording, Homepage/Support, CHANGELOGs, LICENSE holder); test and helper code is unchanged, but the installed digests are not.
- Assurance Workbench 0.6-rc.2, catalogue 0.4.0 (65 prompts, all 44 IDs linked).
- GitHub release `v0.1.0` ("First Release", 15 Dec 2026, the original 17-test CH-IKT at `12f460d`) is public. No Maester Packs index entry. The original CH-IKT `v0.1.0` tag must not move.
- Blocking gate: independent source/predicate review (all 44 reviewer decisions pending). Final-digest installed runtime and scoped local desktop Workbench acceptance recorded 21 Dec; repeat runtime after any pack-folder change. Pre-release and index decisions remain open. See PUBLICATION.md and RUNBOOK.md.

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

1. Collect the reviewer CSVs (`validation/reviewer-pack/checklist.csv` columns); preserve the historical pre-RC5 register and record current RC5 decisions separately. [Review A intake](validation/review-rc5-A-reconciliation-2026-12-21.md): one confirmed wording defect, four already-guarded claims and one known residual caveat; insufficient provenance for independent approval. [Review B intake](validation/review-rc5-B-reconciliation-2026-12-21.md): all four proposed documentation corrections confirmed against frozen code; three scoped accepts corroborated; no core predicate change established. [Review C intake](validation/review-rc5-C-reconciliation-2026-12-21.md): source findings independently cross-checked by maintainer against pinned CISA/ASD/FINMA and code; reviewer lacked repository/CIS access. Four leads remain withheld, 1008 classification reconsideration queued, no weakening of admission rule. Await D. FINMA 1004–1007 stay unadmitted evidence leads unless a reviewer verifies independent support; the [CIS v7.0.0 cross-check](validation/cis-m365-v7-crosscheck-2026-12-17.md) found support for 1004 and 1006 only.
2. Audit-log session-shadowing checked 21 Dec against pinned Maester 3.0.0: normal EXO + Security & Compliance connection is mitigated upstream; the unqualified fallback can still return a misleading value when no eligible EXO module exports the command. CH-IKT 1012 may fail; CH-FINMA 1004 would Investigate, not fail. No pack change proposed from synthetic evidence alone. The 21 Dec runtime acceptance used the authorised development tenant with both Graph and EXO connected; optional IPPS was not exercised. No claim that the fallback defect was reproduced on a live tenant. See [audit-log session verification](validation/audit-log-session-verification-2026-12-21.md).
3. Final-RC pack batch, one digest change:
   - Done 21 Dec: CH-BUND "Unreleased" wording, Homepage/Support on CH-BUND and CH-FINMA, CH-BUND CHANGELOG, stale CHANGELOG headings, LICENSE holder ("ekston" everywhere), CH-IKT "direct or partial" wording (none is direct) and README report-reading and maintenance notes from the red-team review.
   - Open: any accepted reviewer changes; a result-text disclaimer if wanted (test code change).
4. Done for the unchanged batch: [21 Dec runtime checkpoint](validation/runtime-acceptance-2026-12-21.md) verified the 44-row report and all 153 installed pack files against main; operator confirmed the authorised development tenant and run-lock provenance. Use the [runtime helper](RUNBOOK.md#quick-path-for-the-operator) after any further pack change.
5. Done with scoped limitations: [21 Dec real-report Workbench acceptance](validation/workbench-local-acceptance.md#21-december-2026--real-report-desktop-record). Safari local import, reload and backup recovery passed; browser/window-close persistence and real older-project migration not exercised.
6. Pre-release tag, v0.1.0 note, and (after review) the index: RUNBOOK.md steps 3–5.

Not scheduled: the Workbench 0.7 redesign in [DESIGN-REVIEW.md](workbench/DESIGN-REVIEW.md) is a proposal only, and the draft article was removed from the tree (recover it from history at `09c446c`).

## Records

- Release gates and history: `PUBLICATION.md`, `validation/README.md`.
- Runtime evidence: `validation/runtime-acceptance-rc5-2026-12-16.md`.
- Source checks: `validation/federal-source-verification-2026-12-16.md`, `validation/cis-m365-v7-crosscheck-2026-12-17.md`.
- Review state: historical `validation/review-register.json`, `validation/review-reconciliation.md`, `validation/reviewer-pack/`, [RC5 review A intake](validation/review-rc5-A-reconciliation-2026-12-21.md), [RC5 review B intake](validation/review-rc5-B-reconciliation-2026-12-21.md), [RC5 review C intake](validation/review-rc5-C-reconciliation-2026-12-21.md).
- Workbench behaviour and data contract: `workbench/README.md`.
