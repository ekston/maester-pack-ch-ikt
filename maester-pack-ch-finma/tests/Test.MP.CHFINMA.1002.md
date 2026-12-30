# Block legacy authentication that cannot enforce MFA

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 2 and 19–21; confirm institution and tenant scope. Margins 78 and 80 do not apply to category 4/5 banks and securities firms under margin 20; margin 64 remains a relevant general cyber-risk anchor for in-scope institutions.

**Rationale:** An authentication route that bypasses MFA can defeat stronger sign-in controls.

## Sources under review

- [CISA MS.AAD.1.1v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md): Calls for blocking legacy authentication protocols that lack MFA support.
- [ASD ISM-1919 rev. 1 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Calls for disabling protocols without MFA capability when MFA protects human access to online services. The control first appeared in June 2024 according to the independent review of OSCAL history.
- [UK NCSC Incident trends report (October 2018–April 2019), Office 365 remediation](https://www.ncsc.gov.uk/report/incident-trends-report): Incident-driven recommendation to block legacy authentication predates the cited CISA and ASD revisions. Common Microsoft guidance remains possible.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Entra ID user sign-ins to cloud resources, within the legacy-client policy predicate of the built-in check.

**Limitations:** Does not prove that every protocol or workload identity is protected, nor that all actual legacy sign-ins have stopped. The native policy predicate checks broad inclusion, not all exclusions or conditions. Separate protocol-specific settings, such as SMTP AUTH, are not assessed by this CA predicate. Legacy authentication is not synonymous with older protocols using modern authentication.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Inventory legacy clients using sign-in data, migrate them to modern authentication, test a legacy-client block in report-only mode, and enforce after validating dependencies and recovery access. Do not remove approved emergency-access exclusions merely to obtain a Passed verdict; record scope and equivalent safeguards instead. Review protocol-specific blocks, federation controls and approved temporary migration exceptions; validate effective protection with sign-in logs.

#### Related links

- Reuses the native Maester check. [Maester comparison check CISA.MS.AAD.1.1](https://maester.dev/docs/tests/CISA.MS.AAD.1.1/)

<!--- Results --->
%TestResult%
