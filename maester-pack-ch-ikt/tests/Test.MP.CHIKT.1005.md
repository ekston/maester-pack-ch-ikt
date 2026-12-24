PR.AC-4 of the Swiss ICT minimum standard 2023 reads: "Define permission levels according to the principle of least privilege, as well as separation of functions."

This test runs the built-in check [CIS.M365.5.3.1](https://maester.dev/docs/tests/CIS.M365.5.3.1) and evaluates the reference predicate under PR.AC-4. Link strength: **partial**. Scope: Microsoft Entra ID privileged directory roles.

**What a pass supports.** A pass supports the least-privilege part of PR.AC-4 for the evaluated Microsoft Entra directory role inventory: users and groups activate roles through PIM, while service principals may hold time-limited assignments. Permanent emergency access assignments accepted by the native check require manual review in this pack.

**What it does not show.** It does not show separation of functions, that permission levels were defined, or anything about application or Azure resource roles. Needs Entra ID P2 or ID Governance; skipped without it. Keep approved emergency access; Investigate is not a reason to remove it.

**Non-pass.** A native failure or a matched predicate with unresolved scope is reported as Investigate, not a finding against the Swiss measure. A skipped underlying check provides no verdict; execution or retrieval errors remain errors.

#### Remediation action

Follow the remediation of [CIS.M365.5.3.1](https://maester.dev/docs/tests/CIS.M365.5.3.1).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
