# Prefer just-in-time privileged directory access over standing assignments

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 78, 80. FINMA 2023/1 margin 2 and 19–21; confirm institution and tenant scope. Margins 78 and 80 do not apply to category 4/5 banks and securities firms under margin 20; margin 64 remains a relevant general cyber-risk anchor for in-scope institutions.

**Rationale:** Reducing standing privileges limits exposure when an administrative identity is compromised and supports task-based access.

## Independent corroboration

- [CISA MS.AAD.7.4v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/main/PowerShell/ScubaGear/baselines/aad.md): Discourages permanent active assignments for highly privileged roles, with stated emergency, service account and group-PIM exceptions.
- [ASD ISM-1649 rev. 1 (June 2025)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Calls for just-in-time administration of systems and resources.

Separate government publishers; substantive recommendations converge. Independent provenance review still required before release; Microsoft implementation docs do not count as corroboration.

**Scope:** Entra directory role assignments read by the CIS Maester check; native PIM reference implementation, not a test of all PAM approaches.

**Limitations:** The CIS predicate may be more restrictive than CISA exceptions. It does not verify approval quality, activation duration, application or Azure resource roles, group-PIM paths or external PAM effectiveness. Native 3.0.0 iterates returned assignments and can match an empty evaluated set; confirm collection completeness and actual privileged role population manually before relying on a pass.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict.

#### Remediation action

Review the finding with the control owner before any change. Inventory permanent privileged assignments, identify emergency and service exceptions, and consider eligible or time-limited access using PIM or equivalent PAM. Test recovery and approval workflows before changing assignments. Review third-party PAM, group-based just-in-time activation and documented emergency/service access. Verify time-bound access and compensating controls outside this test.

#### Related links

- Reuses the native Maester check. [Maester comparison check CIS.M365.5.3.1](https://maester.dev/docs/tests/CIS.M365.5.3.1/)

<!--- Results --->
%TestResult%
