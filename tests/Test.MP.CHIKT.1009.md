PR.AC-1 of the Swiss ICT minimum standard 2023 reads: "Establish a clearly defined procedure for granting and managing permissions and access data for users, devices and processes."

This test runs the built-in check [CIS.M365.5.2.3.5](https://maester.dev/docs/tests/CIS.M365.5.2.3.5) and reports the verdict under PR.AC-1. Link strength: **partial**. Scope: Microsoft Entra ID authentication methods policy.

**What a pass supports.** A pass supports the access-data part of PR.AC-1 for Microsoft Entra ID: SMS, voice call and email one-time passcode are disabled in the authentication methods policy.

**What it does not show.** It does not show the procedure for granting and managing permissions that PR.AC-1 asks for.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.5.2.3.5](https://maester.dev/docs/tests/CIS.M365.5.2.3.5).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
