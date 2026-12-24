PR.DS-5 of the Swiss ICT minimum standard 2023 reads: "Ensure that appropriate action has been taken to prevent data leaks."

Reads targeted Android policies via Graph beta with explicit assignment and setting checks. MT.1245 is a comparison only. Link strength: **partial**. Scope: Intune Android app protection policies.

**What a pass supports.** At least one returned targeted Android app protection policy has consistent inclusion-assignment signals without exclusions, restricts outbound transfer and clipboard sharing, and blocks Save As and app backup.

**What it does not show.** Does not establish effective assignments, app coverage, exceptions, conflicts, allowed transfer routes or protection of all users. Legacy default policies are outside this observation. Every other returned assigned or ambiguous policy must be resolved before a pass; the test does not simulate effective assignments.

**Non-pass.** Investigate means no sufficiently evidenced matching policy was found. Missing or contradictory assignment signals cannot establish a pass. Collection failures are errors.

#### Remediation action

Review app and population assignments, allowed data destinations and alternative controls.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
