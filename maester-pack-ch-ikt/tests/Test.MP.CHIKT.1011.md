PR.AC-6 of the Swiss ICT minimum standard 2023 reads: "Ensure that digital identities are allocated to unambiguously authenticated individuals or processes."

Reads the pinned Maester shared mailbox inventory and checks corresponding Graph user IDs and accountEnabled values. CIS.M365.1.2.2 is a comparison only. Link strength: **partial**. Scope: Exchange Online shared mailboxes and their Entra ID accounts.

**What a pass supports.** Every enumerated Exchange Online shared mailbox resolves to exactly one Entra user with accountEnabled explicitly false.

**What it does not show.** Does not establish that other identities are individually assigned, or that delegated access and existing sessions are appropriate.

**Non-pass.** A fail means an explicitly enabled account was found in the complete matched inventory. No shared mailboxes is skipped; unresolved or malformed data is an error.

#### Remediation action

Review shared mailbox identities, permitted delegation and unresolved directory accounts.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
