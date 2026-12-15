# Require authorised approval for ordinary user consent to third-party applications

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** A malicious delegated consent grant can persist beyond the original user authentication event and expose data.

## Independent corroboration

- [CISA MS.AAD.5.2v1, restrictive option](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad52v1-instructions): Explicitly offers administrator-only user consent as the most restrictive option; permits an alternative restricted low-risk consent model.
- [ASD ISM-2137 rev. 0 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Recommends that human users cannot consent to third-party OAuth apps; an authorised administrator grants consent.

Separate US and Australian government guidance; verify recommendation-level provenance and exact native predicate independently before stable release. Microsoft documentation is implementation evidence only.

**Scope:** Graph authorizationPolicy.defaultUserRolePermissions.permissionGrantPoliciesAssigned. A conservative match is an explicit empty collection or only the documented owned-resource DeveloperConsent policy; no other default-user grant policy is accepted.

**Limitations:** Does not inspect existing grants, assigned/custom roles, application-only permissions, permission-grant policy definitions or effective exceptions; owned-resource developer consent is distinct from ordinary third-party self-consent. Native CIS only checks two known permissive entries and may pass missing data; it is comparison only. Unknown entries trigger review.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict.

#### Remediation action

Review the finding with the control owner before any change. Review default-user consent settings and establish accountable administrator approval. Verify existing grants and review privileged or developer-specific exceptions. Where justified, consider limited low-risk verified-publisher consent with permission classification, approval and monitoring. Review existing grants, revoke excess privileges and investigate anomalous token use.

#### Related links

- Local guarded Graph read; [API documentation](https://learn.microsoft.com/en-us/graph/api/authorizationpolicy-get?view=graph-rest-1.0). Native check is a comparison reference only. [Maester comparison check CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1/)

<!--- Results --->
%TestResult%
