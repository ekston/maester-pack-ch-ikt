# Configure DKIM signing for applicable Exchange sending domains

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** Domain-aligned email authentication reduces sender impersonation risk.

## Sources under review

- [CISA MS.EXO.3.1v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/exo.md#msexo31v1): Recommends (SHOULD) DKIM for domains to authenticate senders and message integrity.
- [ASD ISM-0861 rev. 3 (September 2022; December 2026 edition)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-email): Recommends DKIM signing for outbound email from organisational domains, including subdomains.
- [ASD ISM-0861 rev. 3 (September 2022; December 2022 edition)](https://www.cyber.gov.au/sites/default/files/2023-09/information_security_manual_december_2022.pdf#page=123): Historical edition confirms the outbound DKIM recommendation before the cited CISA revision.
- [UK NCSC Create and manage a DKIM record (7 October 2019)](https://www.ncsc.gov.uk/collection/email-security-and-anti-spoofing/configure-anti-spoofing-controls-/create-and-manage-a-dkim-record): Recommends DKIM for sending domains and recognises gateway signing.
- [Swiss NCSC Week 17: Ongoing CEO scams targeting Swiss communes (29 April 2025)](https://www.bacs.admin.ch/en/25w17-en): Context only: sender verification mentions SPF, DKIM and DMARC; does not specifically recommend outbound DKIM signing.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration. Both sources cite NIST SP 800-177 Revision 1; potential common lineage must be reviewed. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Exchange Online accepted-domain inventory and DKIM signing configuration; initial Microsoft and coexistence domains and explicitly sending-disabled domains are excluded. Checks only that the returned applicable domain configuration is enabled and reports Valid.

**Limitations:** No external DNS query, DKIM record/key inspection, message signature or DMARC alignment testing. Does not prove every organisational sending domain is in Exchange or that an external gateway signs messages. Missing or ambiguous domain metadata requires review; absence of applicable domains is skipped. Sending subdomains absent from the returned Exchange inventory are not assessed.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Inventory all sending domains and gateways. Review DKIM signing status, verify actual DNS and aligned authentication on representative outbound messages, and stage changes with the messaging owner. Separately verify public DNS selectors/keys, representative delivered-message signatures and DMARC alignment for actual sending domains and external gateways. An approved external signing gateway may provide equivalent protection. Review domain ownership, parked domains, DNS records and sample delivered-message authentication results alongside SPF and DMARC policy.

#### Related links

- Local Exchange configuration read; no DNS lookup. Native check is a comparison reference only. [Maester comparison check CIS.M365.2.1.9](https://maester.dev/docs/tests/CIS.M365.2.1.9/)

<!--- Results --->
%TestResult%
