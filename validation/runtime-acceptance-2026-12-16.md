# Combined runtime acceptance — 16 December 2026

Source snapshot: [04190ed](https://github.com/ekston/maester-pack-ch-ikt/tree/04190edf2de122170d3751a80668e3f5e4def80e); code checkpoint 321e3ee. Maester 3.0.0, report schema 2.1, PowerShell 7.7, macOS, Graph and Exchange Online connected. All three pack states Ready. 44 unique test IDs, 35 seconds, zero execution errors.

| Pack | Version | Passed | Failed | Investigate | Skipped |
|---|---|---:|---:|---:|---:|
| CH-IKT | 0.1.2-rc.2 | 4 | 15 | 1 | 6 |
| CH-BUND | 0.1.2-rc.2 | 4 | 0 | 3 | 0 |
| CH-FINMA | 0.2.2-rc.1 | 4 | 0 | 7 | 0 |
| Total | | 12 | 15 | 11 | 6 |

Installed pack content digests matched [native scanner run 11](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49803867771) for all three packs. Corrected CHIKT.1016 and CHFINMA.1008 both returned Investigate with identical guarded observation text; CHIKT.1016 retained no Control mapping. CHBUND.1006/1007 executed the corrected named helper and returned Investigate and Passed respectively. No code change is needed based on this run.

Six skipped CH-IKT predicates remain unexercised: 1010 local inactivity threshold unset; 1017 no applicable feature update profiles; 1023/1024 no assigned Defender Antivirus policies; 1025/1026 optional Security & Compliance connection absent. These limitations are retained for the preview; do not force a verdict by changing the tenant. No assertion of full predicate coverage, independent source acceptance, or regulatory compliance.

Raw reports and tenant details are excluded. This author-side aggregate record is not an independent review.

**Code freeze:** use the above snapshot as the tested baseline. No further combined tenant run requested unless a material pack code or dependency change is made. Stable admission remains subject to independent review; companion and publication mechanics still need completion.
