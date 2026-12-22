# Workbench 0.6-rc.3 / catalogue 0.4.2 — scoped actual local acceptance (22 December 2026)

Candidate source `f0f49f5bb5fd9bf7772d5679f3ff2195bfb55d3e`; CHFINMA 0.2.2-rc.4. The operator confirmed the local desktop workflow using the private report from the [accepted installed run](runtime-acceptance-finma-owner-batch-2026-12-22.md). No raw report, project backup, tenant data, or screenshot is committed.

| Step | Outcome |
|---|---|
| Import the new Maester report into the local Workbench | Pass, operator and screenshot confirmed the revised MP.CHFINMA.1007 title, Investigate verdict and unadmitted evidence-lead classification. |
| Save disposable manual evidence review; return to technical findings | Pass, operator confirmed and screenshot shows MP.CHFINMA.1007 remains Investigate. |
| Export project, close/reopen Workbench, import backup and recover the test evidence record | Pass, operator confirmed. |

The report's 44-ID inventory was independently checked at the runtime checkpoint; the 65 linked review prompts and three browser engines are covered by CI. Full on-screen counts, the exact desktop browser/version, actual migration of a pre-0.4.2 project, every manual outcome, security review, and long-term browser storage persistence were not independently verified in this session. This is scoped local usability and evidence separation acceptance only, not a certification or compliance result.

Together with the [offline checkpoint](finma-owner-batch-validation-2026-12-22.md) and installed runtime checkpoint, the candidate has met these technical preview gates. Independent source admission, known unexercised live predicate cases, design/naming review and owner publication decision remain separate. No merge, release or index listing authorised.
