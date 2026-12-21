# Block device-code authentication by default

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** Device-code phishing can induce a user to authorise an attacker-controlled session.

## Sources under review

- [CISA MS.AAD.3.9v1 (February 2025)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad39v1): Recommends (SHOULD) blocking device-code authentication.
- [ASD ISM-2140 rev. 0 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Recommends disabling device-code flow unless required, with authorised user and managed device restrictions for exceptions.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration.

**Scope:** Native CIS predicate requires at least one enabled Conditional Access policy covering the evaluated user/resource scope, targeting device-code flow and blocking access.

**Limitations:** A match is configuration evidence, not proof of effective enforcement or no device-code sign-ins. The native predicate is more restrictive than scoped exception approaches. Review exclusions, actual sign-in events and policy evaluation; no assertion about workload identities. The guard does not establish that an exception meets both ASD conditions (authorised users and managed devices).

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Inventory device-code usage and dependencies, stage a blocking policy in report-only, validate exceptions and recovery paths, then enforce via approved change. Document operational need for input-constrained devices, restrict use to authorised identities and trusted devices where feasible, and verify equivalent monitoring.

#### Related links

- Reuses the native Maester check. [Maester comparison check CIS.M365.5.2.2.12](https://maester.dev/docs/tests/CIS.M365.5.2.2.12/)

<!--- Results --->
%TestResult%
