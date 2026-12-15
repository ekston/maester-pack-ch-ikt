DE.CM-7 of the Swiss ICT minimum standard 2023 reads: "Monitor your system continuously to ensure that activities or access by unauthorised persons, devices and software are detected."

This test runs the built-in check [CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1) and reports the verdict under DE.CM-7. Link strength: **partial**. Scope: Microsoft Entra ID applications.

**What a pass supports.** A pass supports the unauthorised-software part of DE.CM-7 for Microsoft Entra ID: users cannot grant third-party apps access to company data on their own.

**What it does not show.** This prevents rather than detects. It does not show the continuous monitoring that DE.CM-7 asks for.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
