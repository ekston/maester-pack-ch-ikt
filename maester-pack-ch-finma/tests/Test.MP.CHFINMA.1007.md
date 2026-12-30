# Prefer internal-only OneDrive sharing (hybrid evidence)

**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 76, 78. Confirm entity scope and FINMA 2023/1 margins 2, 19–21. Margin 64 applies as a general anchor; margins 76–78 are exempt for category 4/5 banks and securities firms under margin 20. Confirm whether M365 holds or processes critical data.

**Rationale:** Personal workspaces and governed collaboration spaces have different risk profiles. Restrict external sharing from OneDrive by default and route legitimate external collaboration through governed SharePoint and Teams.

## Candidate sources (corroboration not established)

- [CISA MS.SHAREPOINT.1.2v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/sharepoint.md#mssharepoint12v1): Recommends existing guests or internal only.
- [CIS M365 Foundations v7.0.0 §7.2.4 (L2)](https://www.cisecurity.org/benchmark/microsoft_365): Level 2 internal-only OneDrive setting via a direct OneDriveSharingCapability read (author-side licensed inspection; independent licensed confirmation pending). The local test does not directly read that property.
- [ASD Blueprint for Secure Cloud — OneDrive sharing (accessed 22 December 2026)](https://blueprint.asd.gov.au/design/shared-services/onedrive/sharing/): Implementation/design example, not a second normative recommendation: Recommends internal-only OneDrive, distinguishing personal storage from collaboration.
- [Government of Canada Security Playbook for Microsoft 365 §2.3.4 (accessed 22 December 2026)](https://www.canada.ca/en/government/system/digital-government/digital-government-innovations/cloud-services/security-playbook-microsoft-365.html): Recommends restricting OneDrive sharing to internal users; references CIS, so do not count this as independent development without lineage review. Independent reviews did not locate an explicit §7.2.4 citation in the extracted reference list; treat CIS and Canada as potentially common lineage.

Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved. Distinct publishers and substantive overlap; source lineage and exact built-in predicate still require independent review before admission to a release. The CIS requirement is referenced by identifier; verify against the official licensed benchmark v7.0.0. Microsoft documentation establishes the implementation semantics, not an independent hardening recommendation: https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off. Owner-reviewed revision recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** OneDrive internal-only reference ambition. Graph reads the SharePoint tenant ceiling as an inferred upper bound; only disabled establishes an internal-only OneDrive ceiling. More-permissive SharePoint settings require direct manual OneDrive evidence. Where SharePoint supports governed external collaboration, this inference will normally remain Investigate even if OneDrive is internal-only.

**Limitations:** The separate OneDrive setting is not read. Existing-guests-only, new/existing-guests and Anyone SharePoint ceilings leave OneDrive unknown; Investigate is unresolved evidence, not a detected OneDrive deviation. Missing or unrecognised Graph values are skipped. Does not establish actual file access, links, guest lifecycle, data classification or DLP. CISA permits existing guests; CIS L2, ASD and Canada support the stricter selected ambition; independent review remains open. ASD OneDrive guidance is internal-only; its SharePoint design page contains conflicting internal-only and restricted-guest examples. Treat these as implementation/design context rather than a second normative recommendation.

**Interpretation:** Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Obtain the direct OneDrive slider in SharePoint Admin Center > Policies > Sharing (or separately validated authorised read-only direct property) if inference is inconclusive. Record value, collection date, scope and evidence reference in the hybrid Workbench review. Internal-only supports the ambition; more-permissive direct evidence requires exception review. Never overwrite the imported technical verdict. If a separately authorised SharePoint Online connection is already available, prefer direct OneDriveSharingCapability evidence from the native Maester CIS.M365.7.2.4 check (Disabled), or the admin-centre setting; the pack neither connects to SharePoint Online nor requests new permissions. Document justified OneDrive external-sharing exceptions, risk assessment, ownership and equivalent protections. Preserve governed external collaboration in SharePoint and Teams; do not restrict SharePoint solely to produce a pass.

#### Related links

- Inferred upper-bound evidence; [documented service constraint](https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off). Native check is a comparison reference only. [Maester comparison check CIS.M365.7.2.4](https://maester.dev/docs/tests/CIS.M365.7.2.4/)

<!--- Results --->
%TestResult%
