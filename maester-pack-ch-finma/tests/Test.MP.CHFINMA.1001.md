# Require phishing-resistant MFA for highly privileged roles

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 78, 80. FINMA 2023/1 margin 2 and 19–21; confirm institution and tenant scope. Margins 78 and 80 do not apply to category 4/5 banks and securities firms under margin 20; margin 64 remains a relevant general cyber-risk anchor for in-scope institutions.

**Rationale:** Credential compromise can allow privileged access to tenant resources and critical data. Stronger authentication reduces phishing exposure.

## Sources under review

- [CISA MS.AAD.3.6v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md): Requires phishing-resistant MFA for its defined highly privileged role population.
- [ASD ISM-1872 rev. 2 and ISM-1682 rev. 4 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Requires phishing-resistant MFA for human users of online services and systems; the administrator subset is within that objective.
- [ASD ISM-1682 rev. 0 (September 2021; June 2022 edition)](https://www.cyber.gov.au/sites/default/files/2023-03/Information%20Security%20Manual%20%28June%202022%29.pdf): Historical guidance on verifier impersonation resistance predates the cited CISA revision.
- [ASD ISM-1682 rev. 1 (March 2023)](https://www.cyber.gov.au/sites/default/files/2023-03/15.%20ISM%20-%20Guidelines%20for%20System%20Hardening%20%28March%202023%29.pdf): Historical phishing-resistant MFA guidance predates the cited June 2023 CISA revision; not proof of independent development.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Direct enabled Conditional Access policy requiring the documented built-in phishing-resistant strength ID and exact inclusion of the pinned CISA highly privileged role IDs, broad application and client scope, no narrowing conditions or bypassing OR grants.

**Limitations:** Configuration evidence only; custom strengths, complementary policies and approved emergency exclusions remain manual. Does not establish effective coverage, actual sign-ins, workload identity protection, all privileged populations or protection outside the tenant. The native CISA display-name comparison may disagree; it does not override the stable-ID predicate. Author validation and authorised positive-path collection remain distinct.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. In Entra Conditional Access, stage a policy requiring phishing-resistant authentication strength for the applicable privileged roles and resources. Validate role coverage, exclusions, credential enrolment, recovery and report-only sign-in results before enforcement. Do not remove approved emergency-access exclusions merely to obtain a Passed verdict; record scope and equivalent safeguards instead. Evaluate equivalent phishing-resistant controls, emergency-access arrangements and federated authentication assurance; verify sign-in outcomes and exclusions.

#### Related links

- Direct CA predicate by stable strength ID and exact role inclusion; native display-name check is a separate comparator. [Maester comparison check CISA.MS.AAD.3.6](https://maester.dev/docs/tests/CISA.MS.AAD.3.6/)

<!--- Results --->
%TestResult%
