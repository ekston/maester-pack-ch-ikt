PR.PT-1 of the Swiss ICT minimum standard 2023 reads: "Define requirements for audits and log records. Produce and check the regular logs in accordance with those requirements and policies."

This test runs the built-in checks [CIS.M365.3.1.1](https://maester.dev/docs/tests/CIS.M365.3.1.1), [CISA.MS.EXO.13.1](https://maester.dev/docs/tests/CISA.MS.EXO.13.1) and reports the verdict under PR.PT-1. Link strength: **partial**. Scope: Microsoft 365 unified audit log and Exchange Online mailboxes.

**What a pass supports.** A pass supports the producing-logs part of PR.PT-1 for Microsoft 365: the unified audit log records activity and mailbox auditing is enabled.

**What it does not show.** It does not show the log requirements PR.PT-1 asks the organisation to define, nor that anyone checks the logs. Relies on the pinned Maester Exchange Online cmdlet resolution; ambiguous Exchange/Security & Compliance connections require review.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.3.1.1](https://maester.dev/docs/tests/CIS.M365.3.1.1), [CISA.MS.EXO.13.1](https://maester.dev/docs/tests/CISA.MS.EXO.13.1).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
