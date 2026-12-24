PR.AC-1 of the Swiss ICT minimum standard 2023 reads: "Establish a clearly defined procedure for granting and managing permissions and access data for users, devices and processes."

This test runs the built-in check [DISA.V-270204](https://maester.dev/docs/tests/DISA.V-270204) and reports the verdict under PR.AC-1. Link strength: **partial**. Scope: Microsoft Entra ID user accounts, members and guests.

**What a pass supports.** A pass supports the lifecycle part of PR.AC-1 for Microsoft Entra ID user accounts: no enabled account has gone longer than the organisation's own period without an interactive sign-in.

**What it does not show.** It does not show that the procedure exists, only that its outcome holds today. The standard sets no period; the test is skipped until Chikt.InactiveDays is set. A native pass with an empty or incomplete enabled-user inventory becomes Investigate.

**Non-pass.** A native failure is Failed for the technical predicate only. A native pass with unresolved inventory is Investigate. Skipped means no verdict; retrieval errors remain errors.

#### Remediation action

Follow the remediation of [DISA.V-270204](https://maester.dev/docs/tests/DISA.V-270204).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
