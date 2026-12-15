PR.AC-4 of the Swiss ICT minimum standard 2023 reads: "Define permission levels according to the principle of least privilege, as well as separation of functions."

This test runs the built-in check [CISA.MS.AAD.7.2](https://maester.dev/docs/tests/CISA.MS.AAD.7.2) and reports the verdict under PR.AC-4. Link strength: **indicator**. Scope: Microsoft Entra ID directory roles.

**What a pass supports.** A pass indicates that administrators mostly hold roles narrower than Global Administrator in Microsoft Entra ID.

**What it does not show.** Indicator only, not counted as coverage. The CISA check passes when Global Administrators are no more numerous than holders of other highly privileged roles; that ratio is CISA's, and the Swiss standard sets none. It does not show separation of functions.

**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.

#### Remediation action

Follow the remediation of [CISA.MS.AAD.7.2](https://maester.dev/docs/tests/CISA.MS.AAD.7.2).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
