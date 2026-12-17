DE.CM-4 of the Swiss ICT minimum standard 2023 reads: "Ensure that malware can be detected."

Reads the pinned Maester ATP policy inventory and evaluates only EnableATPForSPOTeamsODB. CIS.M365.2.1.5 is a comparison only because it also evaluates Safe Documents. Link strength: **partial**. Scope: Microsoft 365 ATP policy for SharePoint, OneDrive and Teams.

**What a pass supports.** Exactly one returned Microsoft 365 ATP policy explicitly enables Safe Attachments for SharePoint, OneDrive and Teams.

**What it does not show.** Does not test Safe Documents, actual scanning, item-level coverage, licence eligibility for every user or malware detection effectiveness.

**Non-pass.** A fail means the observed collaboration setting is explicitly false. Missing, malformed or non-singleton policy data is an error; unavailable licence or service can be skipped by Maester.

#### Remediation action

Review collaboration Safe Attachments, service prerequisites, licence coverage and actual malware detection evidence.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
