PR.AC-4 of the Swiss ICT minimum standard 2023 reads: "Define permission levels according to the principle of least privilege, as well as separation of functions."

This test runs the built-in check [CISA.MS.AAD.7.2](https://maester.dev/docs/tests/CISA.MS.AAD.7.2) and reports the verdict under PR.AC-4. Link strength: **indicator**. Scope: Microsoft Entra ID directory roles.

**What a pass supports.** A pass indicates that the native ratio of evaluated Global Administrator user principals to other highly privileged role user principals is no more than one, with at least one Global Administrator user observed.

**What it does not show.** Indicator only, not counted as coverage. The CISA check passes when Global Administrators are no more numerous than holders of other highly privileged roles; that ratio is CISA's, and the Swiss standard sets none. It does not show separation of functions. The role helper expands returned members of assigned groups; this is not an effective privilege or identity coverage assessment.

**Non-pass.** A native failure is Failed for the technical predicate only. A native pass with unresolved inventory is Investigate. Skipped means no verdict; retrieval errors remain errors.

#### Remediation action

Follow the remediation of [CISA.MS.AAD.7.2](https://maester.dev/docs/tests/CISA.MS.AAD.7.2).

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
