# Configure DKIM signing for applicable Exchange sending domains

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** Domain-aligned email authentication reduces sender impersonation risk.

## Independent corroboration

- [CISA MS.EXO.3.1v1 (June 2023)](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/exo.html#msexo31v1): Recommends DKIM for domains to authenticate senders and message integrity.
- [ASD Gateway technology guides, email gateways (updated September 2026)](https://www.cyber.gov.au/publication/gateway-security-guidance-package-gateway-technology-guides): Recommends SPF, DKIM and DMARC for sending domains, including DKIM signing of authorised mail relays.

Separate US and Australian government guidance; verify recommendation-level provenance and exact native predicate independently before stable release. Microsoft documentation is implementation evidence only.

**Scope:** Exchange Online accepted-domain inventory and DKIM signing configuration; initial Microsoft and coexistence domains and explicitly sending-disabled domains are excluded. Checks only that the returned applicable domain configuration is enabled and reports Valid.

**Limitations:** No external DNS query, DKIM record/key inspection, message signature or DMARC alignment testing. Does not prove every organisational sending domain is in Exchange or that an external gateway signs messages. Missing or ambiguous domain metadata requires review; absence of applicable domains is skipped.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict.

#### Remediation action

Review the finding with the control owner before any change. Inventory all sending domains and gateways. Review DKIM signing status, verify actual DNS and aligned authentication on representative outbound messages, and stage changes with the messaging owner. An approved external signing gateway may provide equivalent protection. Review domain ownership, parked domains, DNS records and sample delivered-message authentication results alongside SPF and DMARC policy.

#### Related links

- Local Exchange configuration read; no DNS lookup. Native check is a comparison reference only. [Maester comparison check CIS.M365.2.1.9](https://maester.dev/docs/tests/CIS.M365.2.1.9/)

<!--- Results --->
%TestResult%
