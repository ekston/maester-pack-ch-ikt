# CIS M365 Foundations v7.0.0 cross-check — CH-FINMA 1004–1007

17 December 2026 · **Author-side check, not independent review.** It prepares the reviewer's decision on the four unadmitted evidence leads and does not admit them.

Source: CIS Microsoft 365 Foundations Benchmark v7.0.0, dated 20 May 2026, official licensed PDF. The maintainer confirmed v7.0.0 as the currently published edition on 17 December 2026. Page numbers are the benchmark's printed pages. The CIS terms prohibit hosting the benchmark on non-CIS sites and require permission from CIS Legal for reproducing recommendation text. This record therefore holds identifiers and paraphrase only. Keep the PDF out of this repository.

Pack code compared: [e403c97](https://github.com/ekston/maester-pack-ch-ikt/tree/e403c971f5ff7eea59d3b0cec92d7981a8d421d0), Maester 3.0.0.

| Test | Cited | Section in v7.0.0 | CIS audit point | Pack predicate | Does CIS corroborate the predicate? |
|---|---|---|---|---|---|
| 1004 | §3.1.1 | §3.1.1, p. 164, E3/E5 Level 1, Automated | `UnifiedAuditLogIngestionEnabled` is True | Native `CIS.M365.3.1.1` reads the same property through `Get-MtExo`. An empty or unusable result is skipped, not passed. | **Yes**, same property and threshold. |
| 1005 | §6.2.1 | §6.2.1, p. 430, E3/E5 Level 1, Automated | Two steps: no transport rule redirects to external domains, and every outbound anti-spam policy has `AutoForwardingMode` Off | Remote domains, `AutoForwardEnabled`. Any enabled domain prompts review. | **No.** Remote domains appear only in the section's description, not in its audit procedure. CIS and the pack test different controls for the same risk. |
| 1006 | §7.2.3 | §7.2.3, p. 468, E3/E5 Level 1, Automated | SharePoint tenant `SharingCapability` is New and existing guests or less permissive | Graph `sharingCapability`. Every value except `externalUserAndGuestSharing` passes, so the accepted set equals the CIS set. Unrecognised values are skipped. | **Yes**, same threshold. Graph's value names are assumed to correspond to the SharePoint PowerShell values; verify. |
| 1007 | §7.2.4 (L2) | §7.2.4, p. 471, E3/E5 **Level 2**, Automated | `OneDriveSharingCapability` is Disabled (internal only), read directly | The OneDrive bound is inferred from the SharePoint ceiling. Passes at existing guests or internal. | **Direction only.** CIS requires a stricter threshold on a setting the pack does not read. The pack's help already says it makes no CIS L2 assertion. |

## Findings for the reviewer

1. **1005: the CIS support text overstates.** The catalogue says CIS is "broader than the selected remote-domain predicate". In fact it audits other mechanisms and does not check remote domains at all. With CIS removed as corroboration, 1005 rests on CISA MS.EXO.1.1 alone, so the two-recommendation rule is not met at this predicate. Options: keep it as an unadmitted lead and correct the support text, or change the predicate to the outbound anti-spam `AutoForwardingMode`, which CIS audits. The second option changes behaviour and needs its own CISA alignment check.
2. **1007: CIS supports the direction, not the predicate.** It leaves CISA MS.SHAREPOINT.1.2 as the only source at the pack's threshold. Keep it as a lead unless a second source at the existing-guests threshold is found.
3. **1004 and 1006 match CIS at the predicate level.** Admission still depends on the reviewer's lineage and independence decision and on FINMA margin relevance.
4. **Lineage evidence is thin either way.** The References for all four CIS sections cite only Microsoft documentation, and §6.2.1 also cites a Microsoft Exchange team blog post. None cites CISA SCuBA. That shows no documented dependency between CIS and CISA here; it does not show independence.
5. **1004 and CH-IKT 1012 share a possible misleading native audit observation.** CIS notes a cmdlet shadowing issue when Security & Compliance is imported after Exchange Online. Follow-up on 21 Dec: pinned Maester 3.0.0 mitigates the normal case, but has an unqualified fallback if no eligible Exchange Online module exports the cmdlet. The Swiss wrapper for CH-FINMA 1004 turns a native Failed into Investigate; CH-IKT 1012 can fail. See the [source and synthetic verification](audit-log-session-verification-2026-12-21.md) for residual limitations and the read-only development-tenant check.

No pack change is made here; pack code stays frozen for the review. Accepted changes go into the final release candidate.
