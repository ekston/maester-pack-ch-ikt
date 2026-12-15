**Source:** [AR009-A1 2025-05-07, § 1.5, p. 16](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf). Requirement paraphrased in English; authoritative text is German.

AR009 Annex 1 section 1.5, table 11, disallows B2B Direct Connect for the federal office automation target architecture.

**Evidence strength:** partial. **Scope:** Entra ID cross-tenant access policy, outbound B2B Direct Connect only.

Reads [Graph cross-tenant default and paginated partner policies](https://learn.microsoft.com/en-us/graph/api/resources/crosstenantaccesspolicy-overview?view=graph-rest-1.0) and resolves null partner settings against the default.

**What a pass supports:** The outbound default and each enumerated partner effective setting explicitly block AllUsers and AllApplications (a conservative sufficient condition).

**Limitations:** Does not establish actual traffic, reciprocal tenant configuration, or the complete collaboration architecture. A narrower block, approved exception, incomplete data or different policy requires review; B2B collaboration, cross-tenant sync and anonymous meetings are distinct.

**Non-pass:** An unexpected or narrower configuration is Investigate; malformed or incomplete responses and retrieval errors remain errors. No entire-clause failure inferred.

#### Remediation action

Review Entra external identities > cross-tenant access settings. Confirm default and partner B2B Direct Connect settings and documented exceptions before changing access.

#### Related links

- [Official source](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)

<!--- Results --->
%TestResult%
