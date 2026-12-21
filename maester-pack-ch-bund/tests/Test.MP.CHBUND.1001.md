**Source:** [AR009 1.1, § 2.11.1, p. 11](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf). Requirement paraphrased in English; authoritative text is German.

Federal office automation providers must use a defined approval process for Microsoft access to the M365 tenant (Customer Lockbox).

**Evidence strength:** partial. **Scope:** M365 organisation configuration exposed through Exchange Online.

Reuses [CIS.M365.1.3.6](https://maester.dev/docs/tests/CIS.M365.1.3.6).

**What a pass supports:** Customer Lockbox is enabled in the organisation configuration.

**Limitations:** Does not establish that approvals are appropriately authorised, that all applicable requests are logged, or that quarterly reporting occurs. Microsoft access outside Lockbox scope is not assessed.

**Non-pass:** A failed built-in check indicates the Lockbox setting was not confirmed enabled; inspect the underlying result. Missing licence or unavailable service may result in Skipped (no verdict). It is not a finding on the whole clause.

#### Remediation action

Review the Customer Lockbox configuration under Microsoft 365 admin centre > Settings > Org settings > Security & privacy. Agree the approval workflow and eligible service scope before changing settings.

#### Related links

- [Official source](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf)

<!--- Results --->
%TestResult%
