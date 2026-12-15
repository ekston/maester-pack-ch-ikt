PR.DS-1 of the Swiss ICT minimum standard 2023 reads: "Ensure that stored data is protected (against violations of confidentiality, integrity and availability)."

This test runs the built-in check [MT.1123](https://maester.dev/docs/tests/MT.1123) and reports the verdict under PR.DS-1. Link strength: **partial**. Scope: Windows devices managed by Intune.

**What a pass supports.** A pass supports the confidentiality part of PR.DS-1 for Windows devices managed by Intune: a policy configures BitLocker full disk encryption.

**What it does not show.** A policy is not the outcome: it does not show that each device is encrypted. It covers neither integrity nor availability of stored data, nor servers or cloud storage.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [MT.1123](https://maester.dev/docs/tests/MT.1123).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
