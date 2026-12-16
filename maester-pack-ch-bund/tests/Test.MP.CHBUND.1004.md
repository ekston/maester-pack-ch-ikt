**Source:** [AR009-A1 2025-05-07, § 1.4.3.3, p. 11](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf). Requirement paraphrased in English; authoritative text is German.

The federal employee authentication methods table disallows Voice call for the defined employee M365 context; privileged and emergency access are governed by AR015.

**Evidence strength:** partial. **Scope:** Tenant authentication methods policy; federal employee population is a subset.

Reads the migration state and the selected Graph v1.0 method configuration. For software OATH, also reads the documented Microsoft Authenticator OTP switch through the Graph beta endpoint. Beta property absence is unresolved evidence, not a pass.

**What a pass supports:** Migration is complete and Voice call is disabled in the tenant authentication methods policy.

**Limitations:** Configuration evidence only; does not establish effective authentication events, external identity-provider methods, or employee-population coverage. Enabled methods may be limited to identities outside the federal scope; review exceptions.

**Non-pass:** An incomplete migration, enabled method or unresolved Authenticator OTP state is Investigate. Missing required modern method data or retrieval errors remain errors. This does not establish non-conformity of the federal employee population.

#### Remediation action

Review Entra admin centre > Authentication methods > Policies > Voice call. Identify affected users and approved alternatives, then pilot changes. Do not lock out emergency or other authorised identities.

#### Related links

- [Official source](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)

<!--- Results --->
%TestResult%
