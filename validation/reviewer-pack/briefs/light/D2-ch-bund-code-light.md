# Review brief D2 (light) — CH-BUND predicate code, 7 tests

You are reviewing part of **Swiss Maester**, open-source test packs for the Microsoft 365 scanner [Maester](https://maester.dev) 3.0.0. A test reads a configuration setting and relates it to a Swiss source. A pass is technical evidence for one clause in one scope, never compliance.

**Your task:** Read the test and helper code for each ID below and answer: (1) Can it report **Passed** when the data is missing, empty, `null`, malformed, duplicated or only partly returned? (2) Does it change anything in the tenant (any `Set-`, `New-`, `Remove-`, `Update-` cmdlet or Graph POST/PATCH/PUT/DELETE)? (3) Does the test declare the permissions its code uses? MP.CHBUND.1005 reads a Microsoft Graph **beta** property; a missing value must not pass. Leave the source columns `n.a.`; `Predicate verified` is the key column.

**Rules.** Use only the links below and official sources. Do not guess: if a link does not open or a source does not say something, write "could not verify". No tenant data. Do not copy CIS benchmark text. You are an AI-assisted reviewer; your answer informs a human decision.

## Answer format

1. A CSV block with exactly these columns, one row per ID listed below:

```
ID,Decision,Source edition verified,Scope and population verified,Independence verified,Predicate verified,Source locator,Reason,Proposed change,Reviewer,Date
```

- Decision: `accept as scoped`, `revise`, `demote to indicator or manual`, or `withhold`.
- Verified columns: `yes`, `no` or `n.a.` (`no` if you could not check).
- Source locator: document, edition, clause or margin, page, URL.
- Reason: one or two sentences. Proposed change: exact new wording, or empty.
- Reviewer: your model name plus "AI-assisted". Date: today, ISO format.

2. Then up to ten bullet points: **Blockers** (must fix before a public preview), **Limitations** (acceptable if stated), **Could not verify**.

Keep it short. No introduction.

## Tests

### MP.CHBUND.1001 — Customer Lockbox is enabled

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** AR009 locator and defined population; no wider Swiss obligation
- **Claimed source:** AR009 version 1.1, §2.11.1, page 11 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf)
- **Rule as read:** Federal office automation providers must use a defined approval process for Microsoft access to the M365 tenant (Customer Lockbox).
- **Scope:** M365 organisation configuration exposed through Exchange Online
- **Limits:** Does not establish that approvals are appropriately authorised, that all applicable requests are logged, or that quarterly reporting occurs. Microsoft access outside Lockbox scope is not assessed.
- **Built-in check:** `CIS.M365.1.3.6` (find `Id = 'CIS.M365.1.3.6'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1001.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1001.ps1) · [Invoke-MtChbundBuiltIn](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Invoke-MtChbundBuiltIn.ps1)

### MP.CHBUND.1002 — Default guest directory access is restricted to own objects

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** AR009 locator and defined population; no wider Swiss obligation
- **Claimed source:** AR009-A1 version 2025-05-07, §1.5.1.3.e, page 18 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)
- **Rule as read:** For the specified B2B collaboration scenario, guest access is limited to the guest’s own properties.
- **Scope:** Entra ID default guest role; type-1/type-4 B2B collaboration
- **Limits:** Does not inspect guest-specific directory role assignments, application permissions, resource sharing, or whether an external tenant is type 4. A different default requires review of the actual in-scope guests.
- **Built-in check:** none, local helper
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1002.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1002.ps1) · [Test-MtChbundGraphValue](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Test-MtChbundGraphValue.ps1)

### MP.CHBUND.1003 — SMS disabled in migrated authentication methods policy

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Software OATH / Authenticator OTP condition; migration guard; defined employee and guest populations
- **Claimed source:** AR009-A1 version 2025-05-07, §1.4.3.3, page 11 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)
- **Rule as read:** The federal employee authentication methods table disallows SMS for the defined employee M365 context; privileged and emergency access are governed by AR015.
- **Scope:** Tenant authentication methods policy; federal employee population is a subset
- **Limits:** Configuration evidence only; does not establish effective authentication events, external identity-provider methods, or employee-population coverage. Enabled methods may be limited to identities outside the federal scope; review exceptions.
- **Built-in check:** none, local helper
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1003.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1003.ps1) · [Test-MtChbundMigratedMethod](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Test-MtChbundMigratedMethod.ps1)

### MP.CHBUND.1004 — Voice call disabled in migrated authentication methods policy

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Software OATH / Authenticator OTP condition; migration guard; defined employee and guest populations
- **Claimed source:** AR009-A1 version 2025-05-07, §1.4.3.3, page 11 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)
- **Rule as read:** The federal employee authentication methods table disallows Voice call for the defined employee M365 context; privileged and emergency access are governed by AR015.
- **Scope:** Tenant authentication methods policy; federal employee population is a subset
- **Limits:** Configuration evidence only; does not establish effective authentication events, external identity-provider methods, or employee-population coverage. Enabled methods may be limited to identities outside the federal scope; review exceptions.
- **Built-in check:** none, local helper
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1004.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1004.ps1) · [Test-MtChbundMigratedMethod](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Test-MtChbundMigratedMethod.ps1)

### MP.CHBUND.1005 — Third-party software OATH and Authenticator OTP disabled in migrated authentication methods policy

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Software OATH / Authenticator OTP condition; migration guard; defined employee and guest populations
- **Claimed source:** AR009-A1 version 2025-05-07, §1.4.3.3, page 11 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)
- **Rule as read:** The federal employee authentication methods table disallows Software OATH for the defined employee M365 context; privileged and emergency access are governed by AR015.
- **Scope:** Tenant authentication methods policy; federal employee population is a subset
- **Limits:** Configuration evidence only; does not establish effective authentication events, external identity-provider methods, or employee-population coverage. Enabled methods may be limited to identities outside the federal scope; review exceptions. Authenticator push and passwordless sign-in are distinct from its OTP code. The beta OTP property is optional evidence: if absent or unrecognised, review it manually. Do not disable Authenticator as a whole to obtain a pass.
- **Built-in check:** none, local helper
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1005.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1005.ps1) · [Test-MtChbundMigratedMethod](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Test-MtChbundMigratedMethod.ps1)

### MP.CHBUND.1006 — B2B Direct Connect inbound is blocked by default and for every configured partner

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** AR009 locator and defined population; no wider Swiss obligation
- **Claimed source:** AR009-A1 version 2025-05-07, §1.5, page 16 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)
- **Rule as read:** AR009 Annex 1 section 1.5, table 11, disallows B2B Direct Connect for the federal office automation target architecture.
- **Scope:** Entra ID cross-tenant access policy, inbound B2B Direct Connect only
- **Limits:** Does not establish actual traffic, reciprocal tenant configuration, or the complete collaboration architecture. A narrower block, approved exception, incomplete data or different policy requires review; B2B collaboration, cross-tenant sync and anonymous meetings are distinct.
- **Built-in check:** none, local helper
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1006.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1006.ps1) · [Test-MtChbundDirectConnectBlock](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Test-MtChbundDirectConnectBlock.ps1)

### MP.CHBUND.1007 — B2B Direct Connect outbound is blocked by default and for every configured partner

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** AR009 locator and defined population; no wider Swiss obligation
- **Claimed source:** AR009-A1 version 2025-05-07, §1.5, page 16 — [PDF](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf)
- **Rule as read:** AR009 Annex 1 section 1.5, table 11, disallows B2B Direct Connect for the federal office automation target architecture.
- **Scope:** Entra ID cross-tenant access policy, outbound B2B Direct Connect only
- **Limits:** Does not establish actual traffic, reciprocal tenant configuration, or the complete collaboration architecture. A narrower block, approved exception, incomplete data or different policy requires review; B2B collaboration, cross-tenant sync and anonymous meetings are distinct.
- **Built-in check:** none, local helper
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1007.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/tests/Test.MP.CHBUND.1007.ps1) · [Test-MtChbundDirectConnectBlock](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-bund/helpers/Test-MtChbundDirectConnectBlock.ps1)
