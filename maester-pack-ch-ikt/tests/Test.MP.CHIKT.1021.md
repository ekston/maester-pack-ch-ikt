PR.DS-1 of the Swiss ICT minimum standard 2023 reads: "Ensure that stored data is protected (against violations of confidentiality, integrity and availability)."

This test runs the built-in check [MT.1246](https://maester.dev/docs/tests/MT.1246) and reports its verdict under PR.DS-1. Link strength: **partial**. Scope: Intune Android app protection policies.

**What a pass supports.** At least one assigned Android policy requires app-data encryption without waiving it when the device reports encryption.

**What it does not show.** Does not prove encryption on all devices or effective app coverage; device encryption or other architecture may be an accepted alternative.

**What a fail means.** The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.

#### Remediation action

Review [MT.1246](https://maester.dev/docs/tests/MT.1246) and the organisation's policy before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
