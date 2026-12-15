PR.IP-12 of the Swiss ICT minimum standard 2023 reads: "Develop and implement a procedure for dealing with identified vulnerabilities."

This test runs the built-in check [MT.1102](https://maester.dev/docs/tests/MT.1102) and reports the verdict under PR.IP-12. Link strength: **indicator**. Scope: Windows devices managed by Intune feature update policies.

**What a pass supports.** A pass indicates that Windows devices under Intune feature update policies are kept on builds that still receive security updates.

**What it does not show.** Indicator only, not counted as coverage: PR.IP-12 asks for a vulnerability handling procedure, which no tenant setting shows.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [MT.1102](https://maester.dev/docs/tests/MT.1102).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
