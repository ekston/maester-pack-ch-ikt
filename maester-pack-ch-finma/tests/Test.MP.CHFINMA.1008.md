# Require authorised approval for ordinary user consent to third-party applications

**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** A malicious delegated consent grant can persist beyond the original user authentication event and expose data.

## Candidate sources (corroboration not established)

- [CISA MS.AAD.5.2v1, restrictive option](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad52v1-instructions): Explicitly offers administrator-only user consent as the most restrictive option; permits an alternative restricted low-risk consent model.
- [ASD ISM-2137 rev. 0 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Recommends that human users cannot consent to third-party OAuth apps; an authorised administrator grants consent.
- [ASD Blueprint for Secure Cloud — User consent settings (accessed 22 December 2026)](https://blueprint.asd.gov.au/configuration/entra-id/applications/enterprise-applications/consent-and-permissions/user-consent-settings/): Implementation/design example, not a second normative recommendation: Configures no user consent. Reinforces ASD implementation alignment, not a distinct independent publisher.
- [Government of Canada Security Playbook for Microsoft 365, third-party applications](https://www.canada.ca/en/government/system/digital-government/digital-government-innovations/cloud-services/security-playbook-microsoft-365.html): Supports default-deny third-party applications and administrative consent workflow; not exact tenant default-user consent predicate; references CIS.

Unadmitted evidence lead. CISA explicitly presents administrator-only consent as its restrictive option, not its sole recommendation; ASD recommends administrator-only consent. Exact recommendation alignment and independent development are not established. Microsoft implementation documentation is not corroboration. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Graph authorizationPolicy.defaultUserRolePermissions.permissionGrantPoliciesAssigned. A conservative match is an explicit empty collection or only the documented owned-resource DeveloperConsent policy; no other default-user grant policy is accepted.

**Limitations:** Does not inspect existing grants, assigned/custom roles, application-only permissions, permission-grant policy definitions or effective exceptions; owned-resource developer consent is distinct from ordinary third-party self-consent. Native CIS only checks two known permissive entries and may pass missing data; it is comparison only. Unknown entries trigger review. The exact owned-resource-only example is documented at https://learn.microsoft.com/en-us/microsoft-365/admin/misc/user-consent. The setting does not prove an accountable approval workflow or the existing grant inventory. Microsoft documents the developer-owned-resource exception separately from ordinary user consent.

**Interpretation:** Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Review default-user consent settings and establish accountable administrator approval. Verify existing grants and review privileged or developer-specific exceptions. Manually record evidence of functioning approval workflows, existing grants, role assignments, custom policies and application-only permissions; see https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/configure-user-consent?pivots=portal for implementation guidance. Where justified, consider limited low-risk verified-publisher consent with permission classification, approval and monitoring. Review existing grants, revoke excess privileges and investigate anomalous token use.

#### Related links

- Local guarded Graph read; [API documentation](https://learn.microsoft.com/en-us/graph/api/authorizationpolicy-get?view=graph-rest-1.0). Native check is a comparison reference only. [Maester comparison check CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1/)

<!--- Results --->
%TestResult%
