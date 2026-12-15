DE.CM-7 of the Swiss ICT minimum standard 2023 reads: "Monitor your system continuously to ensure that activities or access by unauthorised persons, devices and software are detected."

This test runs the built-in check [CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1) and reports the verdict under DE.CM-7. Link strength: **indicator**. Scope: Microsoft Entra ID applications.

**What a pass supports.** A pass indicates that ordinary user consent to third-party apps is restricted in Microsoft Entra ID.

**What it does not show.** Prevention is not continuous monitoring: this does not demonstrate detection of unauthorised activity or access. Indicator only; no Control mapping or measure coverage.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
