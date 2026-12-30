# Enable Microsoft 365 unified audit ingestion

**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 65. Confirm FINMA 2023/1 entity scope and proportionality in margins 2 and 19–21. Margin 65 concerns timely detection and logging; no universal product or retention duration is prescribed.

**Rationale:** Without audit ingestion, activity evidence for detection and response may be unavailable.

## Candidate sources (corroboration not established)

- [CISA MS.SECURITYSUITE.5.1v1 (March 2026)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/securitysuite.md#mssecuritysuite51v1): Specifically recommends enabling unified audit logging (supersedes MS.EXO.17.1).
- [CIS M365 Foundations v7.0.0 §3.1.1](https://www.cisecurity.org/benchmark/microsoft_365): Requires the Microsoft 365 audit log search to be enabled; the associated native check reads unified audit ingestion. Author-side licensed edition inspection only; independent licensed confirmation pending.
- [ASD Blueprint for Secure Cloud — Audit policies (accessed 22 December 2026)](https://blueprint.asd.gov.au/configuration/purview/audit/audit-policies/): Implementation/design example, not a second normative recommendation: Directs administrators to enable auditing before configuring audit policies; retention choices are outside this predicate.

Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved. Distinct publishers and substantive overlap; source lineage and exact built-in predicate still require independent review before admission to a release. The CIS requirement is referenced by identifier; verify against the official licensed benchmark v7.0.0. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Tenant-level unified audit ingestion flag from a uniquely established Exchange Online session with verified command module provenance.

**Limitations:** Does not prove event completeness, actual event arrival, SIEM forwarding, retention, monitoring or timely detection. If the Security & Compliance cmdlet shadows the EXO cmdlet or provenance is ambiguous, the result is Investigate; no fallback. Exactly one usable Boolean required.

**Interpretation:** Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Review the Purview Audit status and the underlying read of Get-AdminAuditLogConfig; enable ingestion through an approved change if missing, then verify representative events arrive and are searchable. Where an external SIEM is used, verify equivalent activity sources and end-to-end collection; do not assume it replaces all native audit events.

#### Related links

- Guarded authoritative Exchange Online read; native check is a comparison reference only. [Maester comparison check CIS.M365.3.1.1](https://maester.dev/docs/tests/CIS.M365.3.1.1/)

<!--- Results --->
%TestResult%
