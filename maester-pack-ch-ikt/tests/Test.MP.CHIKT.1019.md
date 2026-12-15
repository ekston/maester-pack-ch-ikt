PR.DS-5 of the Swiss ICT minimum standard 2023 reads: "Ensure that appropriate action has been taken to prevent data leaks."

This test runs the built-in check [MT.1245](https://maester.dev/docs/tests/MT.1245) and reports its verdict under PR.DS-5. Link strength: **partial**. Scope: Intune Android app protection policies.

**What a pass supports.** At least one assigned Android policy restricts outbound transfer and clipboard sharing, blocks Save As and app backup.

**What it does not show.** Does not establish all users, apps, exclusions, assignments or effective protection. Validate approved transfers and alternative controls.

**What a fail means.** The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.

#### Remediation action

Review [MT.1245](https://maester.dev/docs/tests/MT.1245) and the organisation's policy before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
