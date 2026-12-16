PR.AC-7 of the Swiss ICT minimum standard 2023 reads: "Users, devices, and other assets are authenticated (e.g., single-factor, multi-factor) commensurate with the risk of the transaction (e.g., individuals' security and privacy risks and other organizational risks)."

Reads the Graph authentication methods policy migration state and SMS/voice method configurations. CIS.M365.5.2.3.5 is a comparison only; it does not test email OTP or migration state. Link strength: **partial**. Scope: Microsoft Entra ID authentication methods policy.

**What a pass supports.** The tenant authentication methods policy reports migrationComplete, and its SMS and voice call configurations explicitly report disabled.

**What it does not show.** Does not inspect email OTP, other authentication methods, actual sign-ins, external identity providers, or whether the institution's chosen authentication strength is proportionate to risk.

**Non-pass.** Investigate means the migration state or one method does not match the reference predicate. Missing or malformed data is an error. Review the actual applicable authentication paths; not a finding against the entire measure.

#### Remediation action

Review the modern and legacy authentication policy migration, affected populations, recovery, and alternative controls before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
