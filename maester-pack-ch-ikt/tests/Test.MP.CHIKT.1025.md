PR.DS-5 of the Swiss ICT minimum standard 2023 reads: "Ensure that appropriate action has been taken to prevent data leaks."

This test runs the built-in check [CIS.M365.3.2.1](https://maester.dev/docs/tests/CIS.M365.3.2.1) and reports its verdict under PR.DS-5. Link strength: **indicator**. Scope: Microsoft Purview DLP policy metadata.

**What a pass supports.** At least one non-Copilot DLP policy has Mode Enable.

**What it does not show.** Policy presence does not demonstrate blocking rules, data coverage or effective enforcement. Indicator only; other DLP tools may be appropriate.

**What a fail means.** The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.

#### Remediation action

Review [CIS.M365.3.2.1](https://maester.dev/docs/tests/CIS.M365.3.2.1) and the organisation's policy before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
