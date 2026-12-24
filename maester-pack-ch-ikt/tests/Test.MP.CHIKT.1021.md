PR.DS-1 of the Swiss ICT minimum standard 2023 reads: "Ensure that stored data is protected (against violations of confidentiality, integrity and availability)."

Reads targeted Android policies via Graph beta with explicit assignment, encryption and waiver checks. MT.1246 is a comparison only. Link strength: **partial**. Scope: Intune Android app protection policies.

**What a pass supports.** At least one returned targeted Android app protection policy has consistent inclusion-assignment signals without exclusions, explicitly requires app data encryption and explicitly does not waive it when device encryption is enabled.

**What it does not show.** Does not establish effective encryption or app and population coverage. Device encryption may be an accepted alternative; legacy default policies are not inspected. Every other returned assigned or ambiguous policy must be resolved before a pass; the test does not simulate effective assignments.

**Non-pass.** Investigate means no sufficiently evidenced matching policy was found. A missing encryption waiver or contradictory assignment signals cannot establish a pass. Collection failures are errors.

#### Remediation action

Review effective encryption and the approved treatment of managed and unmanaged devices.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
