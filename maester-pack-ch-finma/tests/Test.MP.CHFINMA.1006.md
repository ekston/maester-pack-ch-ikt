# Disable anonymous SharePoint sharing at tenant level

**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 76, 78. Confirm entity scope and FINMA 2023/1 margins 2, 19–21. Margin 64 applies as a general anchor; margins 76–78 are exempt for category 4/5 banks and securities firms under margin 20. Confirm whether M365 holds or processes critical data.

**Rationale:** Anonymous links weaken accountability and can be forwarded to unintended recipients. The no-Anyone threshold is a derived minimum floor shared by the stricter configurations, not endorsement of every authenticated-external-sharing option.

## Candidate sources (corroboration not established)

- [CISA MS.SHAREPOINT.1.1v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/sharepoint.md#mssharepoint11v1): Recommends existing guests or internal only; both exclude anonymous Anyone links.
- [CIS M365 Foundations v7.0.0 §7.2.3](https://www.cisecurity.org/benchmark/microsoft_365): Allows new and existing guests, existing guests, or internal only; all exclude Anyone links. Author-side licensed edition inspection only; independent licensed confirmation pending.
- [ASD Blueprint for Secure Cloud — SharePoint sharing design (accessed 22 December 2026)](https://blueprint.asd.gov.au/design/shared-services/sharepoint-online/sharing/): Cloud-native design permits new and existing authenticated guests with domain restrictions; hybrid design and headline decision are internal-only. Distinguish these contexts; implementation example, not a second normative source.
- [ASD Blueprint for Secure Cloud — Sharing configuration (accessed 22 December 2026)](https://blueprint.asd.gov.au/configuration/sharepoint-online/policies/sharing/): Implementation/design example, not a second normative recommendation: As-built configuration specifies internal-only sharing, a stricter option. Domain restrictions are not part of this predicate.
- [Government of Canada Security Playbook for Microsoft 365 §2.3.4](https://www.canada.ca/en/government/system/digital-government/digital-government-innovations/cloud-services/security-playbook-microsoft-365.html): Existing guests or pre-approved external collaborators; stricter than no-anonymous minimum; explicitly references CIS §7.2.3, not automatically independent of CIS.

Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved. Distinct publishers and substantive overlap; source lineage and exact built-in predicate still require independent review before admission to a release. The CIS requirement is referenced by identifier; verify against the official licensed benchmark v7.0.0. Microsoft documentation establishes the implementation semantics, not an independent hardening recommendation: https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** SharePoint tenant sharing ceiling, read directly via Microsoft Graph v1.0 /admin/sharepoint/settings. Allows authenticated new guests under the common minimum.

**Limitations:** Does not inspect individual sites, existing links, recipient authorisation, guest lifecycle, Teams shared channels, or sensitive-data protection. CISA is stricter than this common minimum. Missing or unrecognised values are skipped, not a pass. A tenant allowing authenticated new guests can match this observation while not meeting the stricter CISA recommendation.

**Interpretation:** Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Review SharePoint Admin Center, Policies > Sharing. Restrict the tenant ceiling and decide site-level restrictions and guest provisioning; test access and existing links before changing production. For sensitive sites consider existing-guests-only or internal-only, with controlled provisioning and explicit exception paths. Review business need for anonymous publishing outside sensitive collaboration.

#### Related links

- Direct Graph read; [API documentation](https://learn.microsoft.com/en-us/graph/api/sharepointsettings-get?view=graph-rest-1.0). Native check is a comparison reference only. [Maester comparison check CIS.M365.7.2.3](https://maester.dev/docs/tests/CIS.M365.7.2.3/)

<!--- Results --->
%TestResult%
