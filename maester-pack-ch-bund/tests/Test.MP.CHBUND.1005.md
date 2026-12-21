**Source:** [AR009-A1 2025-05-07, § 1.4.3.3, p. 11](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf). Requirement paraphrased in English; authoritative text is German.

The federal employee authentication methods table disallows Software OATH for the defined employee M365 context; privileged and emergency access are governed by AR015.

**Evidence strength:** partial. **Scope:** Tenant authentication methods policy; federal employee population is a subset.

Reads the migration state and the selected Graph v1.0 method configuration. Also requires the [Microsoft Authenticator OTP switch](https://learn.microsoft.com/en-us/graph/api/resources/microsoftauthenticatorauthenticationmethodconfiguration?view=graph-rest-beta) through Graph beta to be explicitly false. Beta property absence is unresolved evidence, not a pass; beta is subject to change.

**What a pass supports:** Migration is complete, third-party software OATH is disabled, and the separate Microsoft Authenticator OTP flag explicitly reports false.

**Limitations:** Configuration evidence only; does not establish effective authentication events, external identity-provider methods, or employee-population coverage. Enabled methods may be limited to identities outside the federal scope; review exceptions. Authenticator push and passwordless sign-in are distinct from its OTP code. The beta OTP property must be explicitly false to pass; if absent or unrecognised, review it manually. Do not disable Authenticator as a whole to obtain a pass.

**Non-pass:** An incomplete migration or enabled method is Investigate. Missing required modern method data or retrieval errors remain errors. This does not establish non-conformity of the federal employee population. Unresolved Authenticator OTP state is also Investigate.

#### Remediation action

Review Entra admin centre > Authentication methods > Policies > Software OATH. Identify affected users and approved alternatives, then pilot changes. Do not lock out emergency or other authorised identities.

#### Related links

- [Official source](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)

<!--- Results --->
%TestResult%
