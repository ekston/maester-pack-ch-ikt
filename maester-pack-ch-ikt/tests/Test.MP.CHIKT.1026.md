PR.DS-5 of the Swiss ICT minimum standard 2023 reads: "Ensure that appropriate action has been taken to prevent data leaks."

This test runs the built-in check [CIS.M365.3.2.2](https://maester.dev/docs/tests/CIS.M365.3.2.2) and reports its verdict under PR.DS-5. Link strength: **indicator**. Scope: Microsoft Purview DLP policy metadata for Teams.

**What a pass supports.** At least one enabled non-Copilot policy includes Teams, specifies All accounts without Teams location exceptions and is not administrative-unit scoped.

**What it does not show.** Does not prove restrictive rule actions or enforcement. Indicator only. Scoped policies or other controls may be appropriate.

**What a fail means.** The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.

#### Remediation action

Review [CIS.M365.3.2.2](https://maester.dev/docs/tests/CIS.M365.3.2.2) and the organisation's policy before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
