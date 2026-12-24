# RC5 targeted review A — intake and maintainer reconciliation

21 December 2026. **AI-assisted review received; not independent source approval.** Scope: CH-IKT 1001–1026. The returned CSV contains 26 unique test IDs, 20 accept-as-scoped and six revise decisions. It identifies itself as Claude 3.7 Sonnet (AI-assisted), but carries the date 2025-05-18, before the candidate. No frozen commit or precise code locators were reported. Treat the recorded date and claimed affirmative source/predicate verification as uncorroborated. The original response remains with the maintainer; this is a summary, not a verbatim republication.

Reference: the [frozen reviewer snapshot](https://github.com/ekston/maester-pack-ch-ikt/tree/d18dee6c8eb823638defd2c6d034ad98d4950798), identical to the RC5 code freeze for the reviewed files; catalogue, implicated helpers, 1015 source/help and offline mock file Git blobs also matched the current draft PR #6 head `aa496f4`. Upstream engine: Maester 3.0.0 at `c176c6631ed37fcd3bfbc8ae2182d45a05888a3c`.

## Six change requests

| ID | Returned finding | Maintainer disposition against pinned source |
| --- | --- | --- |
| 1005 | Empty PIM data can pass; add role-setting check. | Already guarded for the specified empty-inventory scenario. Native CIS.M365.5.3.1 can pass vacuously, but the Swiss wrapper invokes `Get-MtChiktReferenceScopeReview` on a native pass. No role definitions or matching privileged assignment instances requires Investigate. Existing mock asserts empty PIM review. The native predicate checks assignments, not activation policy settings. No duplicate fix. Separately consider clarifying that time-limited service principal assignments are accepted by the native predicate. |
| 1009 | Missing migration check can give a false pass. | Already fixed. `Test-MtChiktMigratedSmsVoicePolicy` requires migrationComplete AND explicit disabled SMS and voice; incomplete migration returns Investigate, malformed state throws. Existing mocks cover incomplete migration and missing state. No duplicate fix. |
| 1011 | Empty shared mailboxes can pass. | Already fixed. `Test-MtChiktSharedMailboxAccounts` uses EXO inventory, skips zero returned mailboxes, checks GUID integrity and exact Graph resolution, logs evaluated counts and throws on malformed or incomplete matched accounts. Existing mocks cover empty, incomplete and duplicate responses. Actual tenant inventory completeness remains a limitation. |
| 1012 | EXO/IPPS command shadowing can cause false failure. | Known, separately investigated in the [21 Dec session-verification note](audit-log-session-verification-2026-12-21.md). Pinned upstream normally qualifies the eligible EXO module; the unqualified fallback remains a residual risk. Optional IPPS was not exercised in the accepted development-tenant run. Preserve limitation; consider a documentation caveat in the final batch, no unverified guard change now. Reviewer did not demonstrate a new failure. |
| 1014 | Empty malware policy inventory can pass. | Already fixed. `Test-MtChiktMalwarePolicyMetadata` throws for empty/malformed inventory, absent enabled default or no active policies. Nonmatching configured policy returns Investigate. Existing mocks cover absent default, empty inventory and access error. No duplicate fix. |
| 1015 | Highest-priority Safe Attachments policy does not establish recipient coverage; clarify scope. | **Confirmed actionable wording defect**, with correction to reviewer account of code. Pinned native `Test.CIS.M365.2.1.4.ps1` selects enabled Strict then Standard preset, highest-priority enabled custom rule, or built-in protection. It tests Enable, Block, quarantine tag, rule state and a coarse scope check; a group target can satisfy that check and exceptions are reported, not proof of effective coverage. Not simply Priority 0. Current Swiss reading implies attachment detonation generally. Narrow catalogue-generated help and result reading to the selected policy/rule configuration, explicitly exclude effective recipient coverage, lower-priority policies, actual scanning/detonation and detection outcomes; reassess partial versus indicator with review D/source evidence. Batch with other accepted changes, regenerate and retest. |

## Checks on approvals and evidence quality

The response's affirmative rows were compared against the RC5 catalogue. At least these clear descriptions do not correspond to the frozen candidate; do not endorse them as verified:

| ID | Actual RC5 test |
| --- | --- |
| 1002 | Highly privileged roles use phishing-resistant MFA (not just MFA for admin roles). |
| 1003 | Blocks legacy authentication (not the phishing-resistant admin policy, which is 1002). |
| 1017 | Windows feature update policy target builds (not a minimum OS admission/MDM policy). |
| 1023 | Defender Antivirus real-time monitoring configuration (not Defender for Endpoint onboarding). |
| 1024 | Defender Antivirus script scanning configuration (not tamper protection). |
| 1026 | Enabled Teams DLP policy metadata covers all accounts without Teams location exceptions or administrative-unit scope (not proof of enforcement). |

The catalogue does confirm the six indicator IDs (1006, 1014, 1016, 1017, 1025, 1026); the other 20 partial tests span nine distinct measures. That is a structural fact, not normative approval. The reviewer supports configuration-versus-effectiveness caveats and accepted synthetic-only positive MAM cases, consistent with existing limitations; no new live evidence. The remaining accept-as-scoped rows are input to the later reconciliation, not proof of verified source edition, page, population, independence or predicate. The review used generic source landing-page locators and did not provide the primary source passages or code locators necessary to independently confirm the blanket yes decisions. Source page locators have not been independently rechecked in this intake.

## Next

- Keep all 44 final reviewer decisions pending and preserve the historical pre-RC5 register. Record this return as received, reconciled, with insufficient provenance for independent approval.
- Queue 1015 semantics/wording and 1012 caveat for one final pack batch; consider 1005 service-principal nuance. Do not alter the frozen pack yet or invalidate the accepted digests.
- Await B, C and D. For any re-review, require exact frozen source commitment, code/help/primary source locators, actual review date, and affirmative only where the reviewer inspected the evidence. No tenant data or licensed CIS text.
