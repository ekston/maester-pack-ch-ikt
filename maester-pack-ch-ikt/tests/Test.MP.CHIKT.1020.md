PR.DS-1 of the Swiss ICT minimum standard 2023 reads: "Ensure that stored data is protected (against violations of confidentiality, integrity and availability)."

Reads targeted iOS policies via Graph beta with explicit assignment and encryption-mode checks. MT.1240 is a comparison only. Link strength: **partial**. Scope: Intune iOS app protection policies.

**What a pass supports.** At least one returned targeted iOS app protection policy has consistent inclusion-assignment signals without exclusions and an explicit accepted app-data encryption mode.

**What it does not show.** Does not establish effective device encryption, app or population coverage, or protection while unlocked. Accepted modes differ; legacy default policies are not inspected. Every other returned assigned or ambiguous policy must be resolved before a pass; the test does not simulate effective assignments.

**Non-pass.** Investigate means no sufficiently evidenced matching policy was found. Missing or contradictory assignment signals cannot establish a pass. Collection failures are errors.

#### Remediation action

Review effective app and device encryption, population scope and the risk basis for the mode.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
