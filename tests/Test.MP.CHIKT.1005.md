PR.AC-4 of the Swiss ICT minimum standard 2023 reads: "Define permission levels according to the principle of least privilege, as well as separation of functions."

This test runs the built-in check [CIS.M365.5.3.1](https://maester.dev/docs/tests/CIS.M365.5.3.1) and reports the verdict under PR.AC-4. Link strength: **partial**. Scope: Microsoft Entra ID privileged directory roles.

**What a pass supports.** A pass supports the least-privilege part of PR.AC-4 for Microsoft Entra directory roles: privileged roles are held through Privileged Identity Management activation, apart from up to two emergency access accounts listed in EmergencyAccessAccounts.

**What it does not show.** It does not show separation of functions, that permission levels were defined, or anything about application or Azure resource roles. Needs Entra ID P2 or ID Governance; skipped without it.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.5.3.1](https://maester.dev/docs/tests/CIS.M365.5.3.1).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
