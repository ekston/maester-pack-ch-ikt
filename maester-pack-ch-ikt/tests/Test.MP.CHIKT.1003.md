PR.AC-7 of the Swiss ICT minimum standard 2023 reads: "Users, devices, and other assets are authenticated (e.g., single-factor, multi-factor) commensurate with the risk of the transaction (e.g., individuals' security and privacy risks and other organizational risks)."

This test runs the built-in check [CISA.MS.AAD.1.1](https://maester.dev/docs/tests/CISA.MS.AAD.1.1) and reports the verdict under PR.AC-7. Link strength: **partial**. Scope: Microsoft Entra ID accounts, sign-in to cloud apps.

**What a pass supports.** A pass supports PR.AC-7 in that sign-ins cannot fall back to legacy protocols that skip multi-factor authentication: a Conditional Access policy blocks legacy authentication.

**What it does not show.** It does not show the risk assessment behind the authentication requirements.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CISA.MS.AAD.1.1](https://maester.dev/docs/tests/CISA.MS.AAD.1.1).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
