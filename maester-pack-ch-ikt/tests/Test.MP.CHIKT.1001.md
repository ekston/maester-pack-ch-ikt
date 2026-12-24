PR.AC-7 of the Swiss ICT minimum standard 2023 reads: "Users, devices, and other assets are authenticated (e.g., single-factor, multi-factor) commensurate with the risk of the transaction (e.g., individuals' security and privacy risks and other organizational risks)."

This test runs the built-in check [CIS.M365.5.2.2.2](https://maester.dev/docs/tests/CIS.M365.5.2.2.2) and evaluates the reference predicate under PR.AC-7. Link strength: **partial**. Scope: Microsoft Entra ID accounts, sign-in to cloud apps.

**What a pass supports.** A pass supports the multi-factor part of PR.AC-7 for sign-ins to cloud apps through Microsoft Entra ID: an enabled Conditional Access policy requires MFA for all users.

**What it does not show.** It does not show that the strength of authentication was set against a risk assessment, which is what PR.AC-7 asks for, nor anything outside Entra ID.

**Non-pass.** A native failure or a matched predicate with unresolved scope is reported as Investigate, not a finding against the Swiss measure. A skipped underlying check provides no verdict; execution or retrieval errors remain errors.

#### Remediation action

Follow the remediation of [CIS.M365.5.2.2.2](https://maester.dev/docs/tests/CIS.M365.5.2.2.2).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
