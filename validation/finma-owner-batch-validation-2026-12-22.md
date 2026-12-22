# FINMA owner-review batch — offline acceptance checkpoint

**22 December 2026**, candidate commit `f0f49f5bb5fd9bf7772d5679f3ff2195bfb55d3e` on draft PR #6. [CI run 106](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/51159605922) completed successfully, all seven jobs. No release, merge or tenant access.

The complete 224-file baseline at `859df81` was recovered by blob SHA; exactly 43 changed files uploaded and individually verified against the resulting Git tree, with no deletions. CH-IKT and CH-BUND pack folders unchanged. Owner decisions applied without changing the six provisional/five unadmitted FINMA classifications, 44 test IDs, 65 explicit review IDs or tenant read permissions.

| Gate | Result |
|---|---|
| Structure and deterministic FINMA/BUND/Workbench generation | Pass |
| Pinned upstream CH-IKT generation | Pass |
| PowerShell parser and offline helper mocks | Pass (63 files parsed; additional 1007 and 1010 cases) |
| Synthetic runtime-summary privacy and acceptance tests | Pass |
| Native Maester 3.0.0 pack scan | Pass: 44 exact IDs, all three Low risk, no errors, warnings or findings |
| Chromium, Firefox, WebKit | Pass: file URL, catalogue migration, hybrid evidence, storage; Chromium existing smoke/regression/security/combined tests |

Synthetic regression covers all four recognised SharePoint ceilings, missing/malformed data, native registration positive and adversarial OR/condition cases, old/unknown versions, preserved manual evidence decisions and unchanged imported verdicts. No actual desktop-browser testing or positive/negative live tenant scenarios were performed for RC4. Local cloud shell had no PowerShell executable or runnable browser; CI performed those offline checks. All prior installed/runtime and actual Safari evidence belongs to earlier pack digests/catalogue versions.

## Exact native scan digests

| Pack | Version | Native scan digest |
|---|---|---|
| CHIKT | 0.1.2-rc.6 | `sha256:d0f0c269f5de6cb714e3e6b4b2e75ba8f645357b6c1cd67b469c4ce79b9e7e07` |
| CHBUND | 0.1.2-rc.4 | `sha256:8b495afbddf7ddd8bd0ba5044ed47f12b8bc0c6bb16c3819ee9bdf849cae4011` |
| CHFINMA | 0.2.2-rc.4 | `sha256:0ea5fb4b5f69ded38bd0896b871f4537d5fc4bfcd0129c2ad0f14fe4f5a9f827` |

The first two match the [previous installed-accepted checkpoint](runtime-acceptance-consolidated-2026-12-21.md); CHFINMA changed. The subsequent [installed runtime checkpoint](runtime-acceptance-finma-owner-batch-2026-12-22.md) confirms all three matching digests, 44 exact IDs, and no Error/NotRun. No target pass count. Use the pinned candidate commit above and the privacy-allowlisted helper in [RUNBOOK.md](../RUNBOOK.md). Share only reviewed acceptance-summary.json, not the raw report. The subsequent [scoped actual local Workbench checkpoint](workbench-local-acceptance-rc4-2026-12-22.md) confirms report import, manual review separation and project backup restore; save an older-project backup before migration. This is execution and evidence-handling validation, not a compliance finding.

## Remaining gates

- Independent source lineage, scope and licensed CIS verification, and targeted predicate review: [delta review brief](finma-owner-batch-review-brief.md).
- Installed runtime and scoped actual local Workbench acceptance passed; known unexercised predicates and actual older-project migration remain explicit limitations.
- Owner preview/release decision; stable admission and index listing not authorised. Workbench visual identity and naming remain provisional, tracked separately.
