# RC5 review D — predicate robustness and consolidated correction candidate

21 December 2026. Received all 44 review D decisions (18 accept as scoped, 26 revise). AI-assisted technical review of frozen pack commit d18dee6 and Maester 3.0.0 c176c663. This is maintainer reconciliation, not independent approval. Raw review remains private.

| Finding | Maintainer disposition |
| --- | --- |
| A: CA application filters | Confirmed from guard and native code. Any non-null application filter now requires review, including include-mode filters. |
| B: alternative grants | Confirmed for CISA 3.6. Built-in controls, terms of use and custom factors combined with a non-AND operator require review. The native display-name comparison differs from the [documented Graph example](https://learn.microsoft.com/en-us/graph/api/authenticationstrengthroot-list-policies?view=graph-rest-1.0); possible false non-match remains pending actual tenant evidence or upstream fix. No local replacement of the native predicate. |
| C: permanent GA emergency accounts | Native 5.3.1 intentionally allows up to two configured emergency access users. Conservative local Investigate is now required for permanent privileged assignments including native-accepted emergencies. This is not an instruction to remove authorised emergency access. Time-limited service principals are distinguished from activated user/group assignments. |
| D: scoped help | CH-IKT scoped native failures map to Investigate, with explicit skip/error distinction. |
| MAM 1018–1021 | Assigned exclusions, unknown/malformed assignment signals, incomplete assignment paging, or another assigned policy not meeting the predicate prevent a pass. This stricter sufficient condition does not calculate effective policy precedence or population. |
| CISA 7.2 and DISA V-270204 | Guard zero evaluated GA user principals, empty enabled user inventory and incomplete inactivity timestamps. Contrary to D's group claim, pinned Get-MtRoleMember expands returned role-assignable groups; group lookup 404 remains unresolved upstream. Ratio is a limited indicator, not proof of effective role coverage. |
| Metadata and services | Document all 14 reviewed permission gaps using existing read scope coverage (Directory.Read.All for directory user/role inventory), and remove Graph service from EXO-only 1014/1022. Native static scan is not proof of least privilege or actual service-side entitlement. |
| Consent 1016/1008 | D's source concern resolved: [Microsoft Learn](https://learn.microsoft.com/en-us/microsoft-365/admin/misc/user-consent) explicitly documents the exact owned-resource-only DeveloperConsent example. Narrow predicate retained; unknown policy IDs still Investigate. |
| Aggregation / wrapper | BUND/FINMA wrappers assert matching native row ID. Existing skip-versus-Investigate precedence preserves the skip reason with all native result lines; mixed scoped/unscoped failure issue not exercised by current tests. |
| Audit session | Normal EXO resolution mitigated upstream; unqualified fallback remains a risk, documented separately. No live IPPS test. |

Additional A/B/C corrections: narrow Safe Attachments observation to selected configuration, fix federal separate beta OTP text and licence skips, pin CISA URLs, replace independence heading with sources under review, distinguish exact scope and exceptions. Demote FINMA 1008 to unadmitted evidence lead because the restrictive CISA option is not its exclusive recommendation. Preserve the 44 IDs, 65 Workbench prompts and consent predicate parity. Six provisional reference objectives and five unmapped leads (1004–1008); no stable admission, no FINMA compliance verdict. Do not relax the independent recommendation-level support rule.

Local PowerShell mock suite includes new app filter, alternative grant, permanent assignment, conflicting MAM, mismatched native result and positive-inventory cases. Maester 3.0.0 Test-MtPack covers syntax/static risk, not live policy behaviour. Runtime summary validation covers synthetic report and privacy cases. Current candidate CI, real tenant execution and changed catalogue migration/browser tests remain gates; a previous RC5 report is not acceptance of new digests. No tenant changes to obtain a pass.

Review limitations: not all suggested mock cases were implemented; native underlying checks, module resolution and positive branches are not comprehensively exercised on a tenant. Source independence/licensed CIS verification remain open. No model identity or raw reviewer source excerpts stored in the register.

## Local exact-candidate checkpoint

Pack-only source checkpoint `47eaad03a7ef174640a22eb2ac0f25baa89bb42a`. PowerShell 7 offline mocks, Maester 3.0.0 native scan (44 exact IDs, all Low risk, no errors/warnings/findings), runtime-summary synthetic suite, and Workbench deterministic catalogue build passed locally. Full schema validation and browser regressions await CI (local Python lacks jsonschema and browser test dependencies). No tenant connection was made. Local native scan digests:

| Pack | Version | Digest |
| --- | --- | --- |
| CHIKT | 0.1.2-rc.6 | `sha256:d0f0c269f5de6cb714e3e6b4b2e75ba8f645357b6c1cd67b469c4ce79b9e7e07` |
| CHBUND | 0.1.2-rc.4 | `sha256:8b495afbddf7ddd8bd0ba5044ed47f12b8bc0c6bb16c3819ee9bdf849cae4011` |
| CHFINMA | 0.2.2-rc.3 | `sha256:7d6eefd9e7e5735c6bfce203395686a4d02d317573f55947e3ea457c7a34380b` |
