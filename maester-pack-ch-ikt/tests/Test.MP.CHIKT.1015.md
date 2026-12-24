DE.CM-4 of the Swiss ICT minimum standard 2023 reads: "Ensure that malware can be detected."

This test runs the built-in check [CIS.M365.2.1.4](https://maester.dev/docs/tests/CIS.M365.2.1.4) and reports the verdict under DE.CM-4. Link strength: **partial**. Scope: Exchange Online mail with Defender for Office 365.

**What a pass supports.** A pass supports configuration evidence for DE.CM-4 in Exchange Online: the policy selected by the native check has Safe Attachments enabled, action Block and the expected quarantine policy.

**What it does not show.** Does not establish actual detonation, recipient coverage, policy precedence across the population, or malware detection outcomes. Needs Defender for Office 365 Plan 1 or higher; skipped without it.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.2.1.4](https://maester.dev/docs/tests/CIS.M365.2.1.4).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
