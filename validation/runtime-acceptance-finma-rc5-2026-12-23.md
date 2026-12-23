# Corrective FINMA RC5 installed runtime acceptance — 23 December 2026

Operator-supplied privacy-allowlisted summary from the authorised development-tenant acceptance helper. Source commit `6acf9e939dde24429da291c16ccd69cf3b9cb9d1`, Maester 3.0.0 exactly. All nine summary checks passed; technicalRuntimeGate = met. Independently reconciled summary pack identities, versions, exact expected IDs, counts and digests against local native Maester scan evidence in [the corrective review reconciliation](finma-owner-batch-review-reconciliation-2026-12-22.md). All seven [candidate CI jobs](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/51190403144) passed, including the native pack scan, PowerShell and three browser engines.

| Pack | Installed version | IDs | Passed | Failed | Investigate | Skipped |
|---|---|---:|---:|---:|---:|---:|
| CHIKT | 0.1.2-rc.6 | 26 | 4 | 3 | 12 | 7 |
| CHBUND | 0.1.2-rc.4 | 7 | 4 | 0 | 3 | 0 |
| CHFINMA | 0.2.2-rc.5 | 11 | 3 | 0 | 8 | 0 |
| **Total** | | **44** | **11** | **3** | **23** | **7** |

All 44 expected IDs present exactly once; no unexpected rows, missing or duplicate IDs, unknown verdicts, Error or NotRun.

| Pack | Installed digest (matches native scan) |
|---|---|
| CHIKT | `sha256:d0f0c269f5de6cb714e3e6b4b2e75ba8f645357b6c1cd67b469c4ce79b9e7e07` |
| CHBUND | `sha256:8b495afbddf7ddd8bd0ba5044ed47f12b8bc0c6bb16c3819ee9bdf849cae4011` |
| CHFINMA | `sha256:bca6b02fed32599a50ac2f88aef1ca5c36d2b4a3bbef5b601d2560eafb49c991` |

Compared with the [RC4 acceptance](runtime-acceptance-finma-owner-batch-2026-12-22.md), the CHIKT and CHBUND digests are unchanged; FINMA has a new digest and the same aggregate verdict counts. CHIKT has one fewer Failed and one more Skipped; the private per-test result and cause are not established by the summary. Do not infer from these aggregates that an individual positive path was exercised. No target pass rate.

This establishes installed execution and digest corroboration, not regulatory compliance, operational effectiveness, full positive/negative predicate coverage or independent source admission. Seven skipped tests remain explicit limitations. Raw report and tenant data remain private. Report provenance relies on operator confirmation and digest corroboration, not a report signature.

Next: scoped actual local desktop Workbench 0.6-rc.4 / catalogue 0.4.3 acceptance with the RC5 report; then recommendation-level human admission under the owner-approved lineage criterion, licensed CIS confirmation where applicable and remaining positive-path evidence. No stable release, merge or index submission authorised.
