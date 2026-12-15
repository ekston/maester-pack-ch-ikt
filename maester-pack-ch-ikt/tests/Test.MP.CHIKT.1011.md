PR.AC-6 of the Swiss ICT minimum standard 2023 reads: "Ensure that digital identities are allocated to unambiguously authenticated individuals or processes."

This test runs the built-in check [CIS.M365.1.2.2](https://maester.dev/docs/tests/CIS.M365.1.2.2) and reports the verdict under PR.AC-6. Link strength: **partial**. Scope: Exchange Online shared mailboxes and their Entra ID accounts.

**What a pass supports.** A pass supports PR.AC-6 for Exchange Online: the accounts behind shared mailboxes cannot sign in, so they cannot become identities shared by several people.

**What it does not show.** It does not show that every other identity belongs to one authenticated individual or process.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CIS.M365.1.2.2](https://maester.dev/docs/tests/CIS.M365.1.2.2).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
