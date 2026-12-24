PR.AC-3 of the Swiss ICT minimum standard 2023 reads: "Establish procedures by which to manage remote access."

This test runs the built-in check [CIS.M365.5.2.2.12](https://maester.dev/docs/tests/CIS.M365.5.2.2.12) and evaluates the reference predicate under PR.AC-3. Link strength: **partial**. Scope: Microsoft Entra ID accounts, sign-in to cloud apps.

**What a pass supports.** A pass supports PR.AC-3 in that a remote party cannot get a user's session through the device code flow: Conditional Access blocks it.

**What it does not show.** It does not show the procedures PR.AC-3 asks for.

**Non-pass.** A native failure or a matched predicate with unresolved scope is reported as Investigate, not a finding against the Swiss measure. A skipped underlying check provides no verdict; execution or retrieval errors remain errors.

#### Remediation action

Follow the remediation of [CIS.M365.5.2.2.12](https://maester.dev/docs/tests/CIS.M365.5.2.2.12).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
