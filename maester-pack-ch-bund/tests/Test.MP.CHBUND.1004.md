**Source:** [AR009-A1 2025-05-07, § 1.4.3.3, p. 11](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf). Requirement paraphrased in English; authoritative text is German.

The federal employee authentication methods table disallows Voice call for the defined employee M365 context; privileged and emergency access are governed by AR015.

**Evidence strength:** partial. **Scope:** Tenant authentication methods policy; federal employee population is a subset.

Reads `state` from [`GET /v1.0/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/voice`](https://learn.microsoft.com/en-us/graph/api/voiceauthenticationmethodconfiguration-get?view=graph-rest-1.0); expected `disabled`.

**What a pass supports:** Voice call is disabled in the tenant authentication methods policy.

**Limitations:** Does not establish actual authentication events, legacy or federated authentication, or policy applicability to individual employees. If enabled, it may be limited to out-of-scope identities: investigate rather than fail the federal clause.

**Non-pass:** An unexpected known value is reported as Investigate: population-specific evidence and exceptions must be reviewed. Missing values are skipped; unexpected retrieval errors remain errors.

#### Remediation action

Review Entra admin centre > Authentication methods > Policies > Voice call. Identify affected users and approved alternatives, then pilot changes. Do not lock out emergency or other authorised identities.

#### Related links

- [Official source](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)

<!--- Results --->
%TestResult%
