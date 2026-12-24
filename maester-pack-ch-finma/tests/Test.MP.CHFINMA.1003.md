# Prefer just-in-time privileged directory access over standing assignments

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 78, 80. FINMA 2023/1 margin 2 and 19–21; confirm institution and tenant scope. Margins 78 and 80 do not apply to category 4/5 banks and securities firms under margin 20; margin 64 remains a relevant general cyber-risk anchor for in-scope institutions.

**Rationale:** Reducing standing privileges limits exposure when an administrative identity is compromised and supports task-based access.

## Sources under review

- [CISA MS.AAD.7.4v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md): Discourages permanent active assignments for highly privileged roles, with stated emergency, service account and group-PIM exceptions.
- [ASD ISM-1649 rev. 1 (June 2025)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Calls for just-in-time administration of systems and resources.
- [ASD ISM-1649 rev. 0 (September 2021; December 2022 edition)](https://www.cyber.gov.au/sites/default/files/2023-09/information_security_manual_december_2022.pdf): Earlier just-in-time administration guidance predates the cited CISA revision.
- [UK NCSC Protecting system administration with PAM (15 August 2018)](https://www.ncsc.gov.uk/blog-post/protecting-system-administration-with-pam): Recommends privileged access on demand with limited duration; does not prescribe native Microsoft PIM.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository.

**Scope:** Entra directory role assignments read by the CIS Maester check; native PIM reference implementation, not a test of all PAM approaches.

**Limitations:** Native 3.0.0 accepts up to two listed emergency access users with permanent Global Administrator assignments and time-limited service principal assignments. The pack reports permanent assignments, including these native-accepted emergency accounts, as Investigate; approved emergency access should be retained. Empty or incomplete privileged inventories also require review. Does not verify approval quality, activation duration, application or Azure resource roles, group-PIM paths, or external PAM effectiveness. The CIS implementation differs from CISA 7.4, which allows stated emergency, service-account, group-PIM and alternative PAM exceptions.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Inventory permanent privileged assignments, identify emergency and service exceptions, and consider eligible or time-limited access using PIM or equivalent PAM. Test recovery and approval workflows before changing assignments. Review third-party PAM, group-based just-in-time activation and documented emergency/service access. Verify time-bound access and compensating controls outside this test. Microsoft recommends permanent active emergency Global Administrator assignments (https://learn.microsoft.com/en-gb/entra/identity/role-based-access-control/security-emergency-access); do not remove these merely to obtain a pass.

#### Related links

- Reuses the native Maester check. [Maester comparison check CIS.M365.5.3.1](https://maester.dev/docs/tests/CIS.M365.5.3.1/)

<!--- Results --->
%TestResult%
