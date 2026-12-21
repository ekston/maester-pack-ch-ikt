# Infer OneDrive sharing upper bound from SharePoint

**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 76, 78. Confirm entity scope and FINMA 2023/1 margins 2, 19–21. Margin 64 applies as a general anchor; margins 76–78 are exempt for category 4/5 banks and securities firms under margin 20. Confirm whether M365 holds or processes critical data.

**Rationale:** Personal workspaces can expose sensitive files via uncontrolled sharing.

## Candidate sources (corroboration not established)

- [CISA MS.SHAREPOINT.1.2v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/sharepoint.md#mssharepoint12v1): Recommends existing guests or internal only.
- [CIS M365 Foundations v7.0.0 §7.2.4 (L2)](https://www.cisecurity.org/benchmark/microsoft_365): Recommends internal-only OneDrive sharing; that stronger setting also satisfies the chosen ceiling.

Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved. Distinct publishers and substantive overlap; source lineage and exact built-in predicate still require independent review before admission to a release. The CIS requirement is referenced by identifier; verify against the official licensed benchmark v7.0.0. Microsoft documentation establishes the implementation semantics, not an independent hardening recommendation: https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off.

**Scope:** Upper bound on OneDrive tenant sharing, inferred from the SharePoint ceiling read through Microsoft Graph. Microsoft documents that OneDrive cannot be more permissive than SharePoint.

**Limitations:** The separate OneDrive configuration is not read. If SharePoint is limited to existing guests or internal users, OneDrive must be at least as restrictive under documented service semantics. If SharePoint is more permissive, the OneDrive setting remains unknown; investigate it manually, do not infer a deviation. No assertion about actual file access, existing links, guest authorisation or CIS L2 internal-only configuration. Missing or unrecognised Graph values are skipped.

**Interpretation:** Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. If the upper bound is inconclusive, read the OneDrive slider in SharePoint Admin Center > Policies > Sharing and record its value in the Workbench; do not change it solely to satisfy this check. Decide whether external collaboration belongs in managed SharePoint sites. Consider internal-only OneDrive and approved SharePoint sites for external collaboration; assess exceptions for valid use cases and equivalent data controls.

#### Related links

- Inferred upper-bound evidence; [documented service constraint](https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off). Native check is a comparison reference only. [Maester comparison check CISA.MS.SHAREPOINT.1.2](https://maester.dev/docs/tests/CISA.MS.SHAREPOINT.1.2/)

<!--- Results --->
%TestResult%
