PR.AC-7 of the Swiss ICT minimum standard 2023 reads: "Users, devices, and other assets are authenticated (e.g., single-factor, multi-factor) commensurate with the risk of the transaction (e.g., individuals' security and privacy risks and other organizational risks)."

This test runs the built-in check [CISA.MS.AAD.3.6](https://maester.dev/docs/tests/CISA.MS.AAD.3.6) and reports the verdict under PR.AC-7. Link strength: **partial**. Scope: Microsoft Entra ID highly privileged roles.

**What a pass supports.** A pass supports PR.AC-7 for the accounts with the highest risk in Microsoft Entra ID: Conditional Access requires a phishing-resistant authentication strength for highly privileged roles.

**What it does not show.** It does not show that the organisation classified these roles as high risk, and it covers only directory roles in Entra ID.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CISA.MS.AAD.3.6](https://maester.dev/docs/tests/CISA.MS.AAD.3.6).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
