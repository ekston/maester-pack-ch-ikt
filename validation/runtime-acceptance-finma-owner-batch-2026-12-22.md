# FINMA owner-review batch installed runtime acceptance — 22 December 2026

Operator-supplied privacy-allowlisted summary from the authorised development-tenant run of the repository helper. Source commit `f0f49f5bb5fd9bf7772d5679f3ff2195bfb55d3e`, Maester 3.0.0 exactly. All nine summary checks passed, including operator confirmation, report schema, pack-only real run, pack identity/version/digest and exact IDs. The `technicalRuntimeGate` is met.

The [offline checkpoint](finma-owner-batch-validation-2026-12-22.md) records the independent Maester native scan for this exact candidate and the seven passing CI jobs ([run 106](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/51159605922)). The installed digests below match that scan exactly.

| Pack | Installed version | IDs | Passed | Failed | Investigate | Skipped |
|---|---|---:|---:|---:|---:|---:|
| CHIKT | 0.1.2-rc.6 | 26 | 4 | 4 | 12 | 6 |
| CHBUND | 0.1.2-rc.4 | 7 | 4 | 0 | 3 | 0 |
| CHFINMA | 0.2.2-rc.4 | 11 | 3 | 0 | 8 | 0 |
| **Total** | | **44** | **11** | **4** | **23** | **6** |

All 44 expected IDs are present exactly once; zero missing, unexpected, duplicate or unknown rows; no Error or NotRun results. Counts across the packs reconcile to the aggregate.

| Pack | Installed digest (matches native scan) |
|---|---|
| CHIKT | `sha256:d0f0c269f5de6cb714e3e6b4b2e75ba8f645357b6c1cd67b469c4ce79b9e7e07` |
| CHBUND | `sha256:8b495afbddf7ddd8bd0ba5044ed47f12b8bc0c6bb16c3819ee9bdf849cae4011` |
| CHFINMA | `sha256:0ea5fb4b5f69ded38bd0896b871f4537d5fc4bfcd0129c2ad0f14fe4f5a9f827` |

Compared with the [previous consolidated runtime checkpoint](runtime-acceptance-consolidated-2026-12-21.md), CHIKT and CHBUND counts and digests are unchanged; CHFINMA RC4 has one fewer Passed and one more Investigate. The aggregate summary does not identify which test changed or why. This is consistent with, but does not prove, the revised conservative predicates. There is no target pass count. Raw report, tenant identifiers and local paths are not included.

## Boundary and next gates

This establishes installed technical execution, not full positive/negative predicate coverage, operational effectiveness, compliance, or independent source admission. Report provenance rests on operator confirmation and digest corroboration, not a cryptographic report signature. The six skipped tests remain explicit limitations; the eight FINMA Investigate outcomes are review prompts, not regulatory failures.

Catalogue 0.4.2 passed synthetic browser CI; subsequent [scoped actual local acceptance](workbench-local-acceptance-rc4-2026-12-22.md) confirms real-report import, manual hybrid evidence review with unchanged technical verdict, and export/reopen/restore. Independent recommendation-level source review remains required; see [targeted reviewer brief](finma-owner-batch-review-brief.md). No publication, merge or index listing authorised by this checkpoint.
