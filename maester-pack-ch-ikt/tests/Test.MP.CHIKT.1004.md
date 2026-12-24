PR.AC-7 of the Swiss ICT minimum standard 2023 reads: "Users, devices, and other assets are authenticated (e.g., single-factor, multi-factor) commensurate with the risk of the transaction (e.g., individuals' security and privacy risks and other organizational risks)."

This test runs the built-in checks [CIS.M365.5.2.2.6](https://maester.dev/docs/tests/CIS.M365.5.2.2.6), [CIS.M365.5.2.2.7](https://maester.dev/docs/tests/CIS.M365.5.2.2.7) and evaluates the reference predicate under PR.AC-7. Link strength: **partial**. Scope: Microsoft Entra ID accounts with Identity Protection.

**What a pass supports.** A pass supports the risk-based part of PR.AC-7 for Microsoft Entra ID: Conditional Access acts on user risk and sign-in risk from Identity Protection.

**What it does not show.** It does not show that the risk levels chosen match the organisation's own risk assessment. Needs Entra ID P2; skipped without it.

**Non-pass.** A native failure or a matched predicate with unresolved scope is reported as Investigate, not a finding against the Swiss measure. A skipped underlying check provides no verdict; execution or retrieval errors remain errors.

#### Remediation action

Follow the remediation of [CIS.M365.5.2.2.6](https://maester.dev/docs/tests/CIS.M365.5.2.2.6), [CIS.M365.5.2.2.7](https://maester.dev/docs/tests/CIS.M365.5.2.2.7).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
