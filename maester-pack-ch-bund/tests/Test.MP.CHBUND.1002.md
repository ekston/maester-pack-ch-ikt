**Source:** [AR009-A1 2025-05-07, § 1.5.1.3.e, p. 18](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf). Requirement paraphrased in English; authoritative text is German.

For the specified B2B collaboration scenario, guest access is limited to the guest’s own properties.

**Evidence strength:** partial. **Scope:** Entra ID default guest role; type-1/type-4 B2B collaboration.

Reads `guestUserRoleId` from [`GET /v1.0/policies/authorizationPolicy`](https://learn.microsoft.com/en-us/graph/api/authorizationpolicy-get?view=graph-rest-1.0); expected `2af84b1e-32c8-42b7-82bc-daa82404023b`.

**What a pass supports:** The default guest role is Restricted Guest User.

**Limitations:** Does not inspect guest-specific directory role assignments, application permissions, resource sharing, or whether an external tenant is type 4. A different default requires review of the actual in-scope guests.

**Non-pass:** An unexpected known value is reported as Investigate: population-specific evidence and exceptions must be reviewed. Missing values are skipped; unexpected retrieval errors remain errors.

#### Remediation action

In Entra admin centre > External Identities > External collaboration settings, review the most restrictive guest access option. Validate workload and collaboration impacts; review explicit role assignments separately.

#### Related links

- [Official source](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)

<!--- Results --->
%TestResult%
