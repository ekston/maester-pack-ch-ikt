DE.CM-4 of the Swiss ICT minimum standard 2023 reads: "Ensure that malware can be detected."

This test runs the built-in check [CIS.M365.2.1.5](https://maester.dev/docs/tests/CIS.M365.2.1.5) and reports its verdict under DE.CM-4. Link strength: **partial**. Scope: Microsoft 365 ATP policy for SharePoint, OneDrive and Teams.

**What a pass supports.** The single returned ATP policy matches collaboration Safe Attachments and two additional Safe Documents settings.

**What it does not show.** Failure may be due only to Safe Documents. Inspect individual fields. Does not prove actual scanning, coverage or detection effectiveness.

**What a fail means.** The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.

#### Remediation action

Review [CIS.M365.2.1.5](https://maester.dev/docs/tests/CIS.M365.2.1.5) and the organisation's policy before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
