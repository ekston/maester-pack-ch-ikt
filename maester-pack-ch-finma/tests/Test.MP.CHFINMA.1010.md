# Require managed devices when registering security information

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** An adversary with stolen credentials may attempt to register an attacker-controlled authentication method.

## Sources under review

- [CISA MS.AAD.3.8v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad38v1): Recommends (SHOULD) managed devices for MFA registration.
- [ASD ISM-1920 rev. 1 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Prevents self-enrolment into MFA from untrustworthy devices for systems handling sensitive data.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration.

**Scope:** Native CIS predicate checks an enabled all-users security-information registration CA policy with compliant device grant, optionally hybrid joined, OR combination and no other built-in grants.

**Limitations:** Does not prove actual enrolment coverage, device trustworthiness, no alternative grant or excluded condition, helpdesk enrolment, or the absence of malicious registrations. Other valid grant combinations may not match. ASD scope is sensitive data; all-user setting is a conservative reference.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Map enrolment and recovery journeys; review CA user-action policy and exclusions; pilot trusted device enrolment, then check actual registration events. Consider supervised identity proofing, verified bootstrap devices and temporary access credentials with narrowly controlled issuance. Review equivalent trusted enrolment flows and recovery.

#### Related links

- Reuses the native Maester check. [Maester comparison check CIS.M365.5.2.2.10](https://maester.dev/docs/tests/CIS.M365.5.2.2.10/)

<!--- Results --->
%TestResult%
