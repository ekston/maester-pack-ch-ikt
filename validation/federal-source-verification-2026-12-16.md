# Federal primary-source check — 16 December 2026

Author-side source verification of the seven installed-accepted CH-BUND RC3 checks, not an independent reviewer sign-off or legal advice. Frozen pack code e403c97. No pack file changes.

## Version and scope

The [Federal Chancellery's AR009 publication page](https://www.bk.admin.ch/de/ar009-architekturrichtlinie-microsoft-365-im-ikt-standarddienst-bueroautomation) lists the 1.1 main directive and both 1.0 annexes together, with publication date 2 March 2026. The [German main document](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf) identifies version 1.1, approved 27 January 2026, effective 1 March 2026 (p. 1); §§1.1–1.2, p. 3, limit the directive to standard-service office automation type-1 tenants and appointed service providers and make its annexes integral. Appendix A, p. 13, describes the new Power Platform provisions. §2.1.4, p. 7, expressly requires the target architecture in Annex 1. The [German Annex 1](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf) cover identifies 7 May 2025 and main version 1.0. Its continued listing and express incorporation in 1.1 establish the published document relationship; do not change the annex edition to 1.1. Verified PDF page images (main pp. 1, 3, 11, 13; annex pp. 1, 10–11, 16–18) rather than relying on extracted table column order.

## Clause reconciliation

| Test | Primary source locator | Source verification and boundary |
|---|---|---|
| CHBUND.1001 | [AR009 1.1 p. 11 §2.11.1](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf#page=11) | Microsoft access requires a defined approval process (Customer Lockbox); logging and quarterly reporting are separate duties (§2.11.2–3). Enabled setting alone is partial. |
| CHBUND.1002 | [Annex 1 p. 18 §1.5.1.3.e](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf#page=18) | Guest directory access to own properties in the type-4 guest/type-1 host scenario. Default role is only a sufficient configuration observation, not effective individual grants; invited guests and anonymous meeting participants are distinct. |
| CHBUND.1003 | [Annex 1 pp. 10–11 §1.4.3.3 table 9](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf#page=11) | SMS disallowed for the employee context. Privileged and break-glass accounts refer to AR015. Global migrated-policy off state is sufficient evidence for the setting, not proof of every access path. |
| CHBUND.1004 | Same table | Voice calls disallowed; same population and configuration limitations. |
| CHBUND.1005 | Same table | Software OATH tokens disallowed. Third-party software OATH and Authenticator OTP are separate Graph implementation switches; checking both is a conservative technical interpretation, not a separate explicit product-setting requirement in the German text. Do not conflate OTP with passwordless or push. |
| CHBUND.1006 | [Annex 1 p. 16 §1.5 table 11](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf#page=16) | B2B Direct Connect is disallowed; inbound default and partner blocks are sufficient configuration evidence only. |
| CHBUND.1007 | Same table | Outbound direction separately observed. Neither direction alone assesses complete collaboration architecture. |

Table 9 explicitly distinguishes the employee methods and notes CBA for BA clients, permitted passwordless use, conditional FIDO2 use and narrow registration/SmartCard exceptions. The Annex 1 access matrix also contains a separate mobile VDI RAS access context; do not equate an Entra tenant method observation to every upstream authentication mechanism. Table 11 and §1.5.1 distinguish B2B Collaboration, Direct Connect, cross-tenant synchronisation, external access and anonymous meetings. The source mandates consideration of emerging multi-tenant organisation capabilities (p. 17), not general enablement. Confirm applicability, exceptions and technical semantics locally.

## Disposition

The locators, edition relationship, scope and selected source propositions are supported by the published German documents. Existing seven test IDs, partial classifications and conservative Investigate dispositions remain unchanged. This closes the author-side primary-source retrieval gap for the seven mappings, not the independent acceptance gate. Independent review should challenge the sufficiency of the selected predicates, translation, interpretation of the Authenticator OTP condition, population/exception assumptions, and untested policy branches. The manual prompts involving AR015, E031 and Annex 2 remain provisional and should be separately checked. No raw tenant evidence or copyrighted PDF copy committed.
