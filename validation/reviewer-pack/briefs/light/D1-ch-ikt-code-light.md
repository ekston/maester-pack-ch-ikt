# Review brief D1 (light) — CH-IKT predicate code, 26 tests

You are reviewing part of **Swiss Maester**, open-source test packs for the Microsoft 365 scanner [Maester](https://maester.dev) 3.0.0. A test reads a configuration setting and relates it to a Swiss source. A pass is technical evidence for one clause in one scope, never compliance.

**Your task:** Read the test and helper code for each ID below and answer: (1) Can it report **Passed** when the data is missing, empty, `null`, malformed, duplicated or only partly returned? (2) Does it change anything in the tenant (any `Set-`, `New-`, `Remove-`, `Update-` cmdlet or Graph POST/PATCH/PUT/DELETE)? (3) Does the test declare the permissions its code uses? For tests that wrap Conditional Access or PIM built-in checks, the helper [Get-MtChiktReferenceScopeReview](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Get-MtChiktReferenceScopeReview.ps1) must turn a pass into Investigate when exclusions could undermine it: check that it does. Leave the source columns `n.a.`; `Predicate verified` is the key column.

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

### MP.CHIKT.1001 — Conditional Access requires MFA for all users

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-7 (multi-factor authentication), strength partial
- **Scope:** Microsoft Entra ID accounts, sign-in to cloud apps
- **A pass means:** A pass supports the multi-factor part of PR.AC-7 for sign-ins to cloud apps through Microsoft Entra ID: an enabled Conditional Access policy requires MFA for all users.
- **Not shown:** It does not show that the strength of authentication was set against a risk assessment, which is what PR.AC-7 asks for, nor anything outside Entra ID.
- **Built-in check:** `CIS.M365.5.2.2.2` (find `Id = 'CIS.M365.5.2.2.2'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1001.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1001.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1002 — Highly privileged roles must use phishing-resistant MFA

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-7 (stronger authentication where the risk is higher), strength partial
- **Scope:** Microsoft Entra ID highly privileged roles
- **A pass means:** A pass supports PR.AC-7 for the accounts with the highest risk in Microsoft Entra ID: Conditional Access requires a phishing-resistant authentication strength for highly privileged roles.
- **Not shown:** It does not show that the organisation classified these roles as high risk, and it covers only directory roles in Entra ID.
- **Built-in check:** `CISA.MS.AAD.3.6` (find `Id = 'CISA.MS.AAD.3.6'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1002.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1002.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1003 — Legacy authentication is blocked

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-7 (authentication that cannot be bypassed with a weaker protocol), strength partial
- **Scope:** Microsoft Entra ID accounts, sign-in to cloud apps
- **A pass means:** A pass supports PR.AC-7 in that sign-ins cannot fall back to legacy protocols that skip multi-factor authentication: a Conditional Access policy blocks legacy authentication.
- **Not shown:** It does not show the risk assessment behind the authentication requirements.
- **Built-in check:** `CISA.MS.AAD.1.1` (find `Id = 'CISA.MS.AAD.1.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1003.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1003.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1004 — Sign-in risk and user risk policies are enabled

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-7 (authentication commensurate with the risk of the transaction), strength partial
- **Scope:** Microsoft Entra ID accounts with Identity Protection
- **A pass means:** A pass supports the risk-based part of PR.AC-7 for Microsoft Entra ID: Conditional Access acts on user risk and sign-in risk from Identity Protection.
- **Not shown:** It does not show that the risk levels chosen match the organisation's own risk assessment. Needs Entra ID P2; skipped without it.
- **Built-in check:** `CIS.M365.5.2.2.6` (find `Id = 'CIS.M365.5.2.2.6'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests)), `CIS.M365.5.2.2.7` (find `Id = 'CIS.M365.5.2.2.7'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1004.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1004.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1005 — Privileged directory roles are activated when needed, not assigned permanently

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-4 (least privilege), strength partial
- **Scope:** Microsoft Entra ID privileged directory roles
- **A pass means:** A pass supports the least-privilege part of PR.AC-4 for Microsoft Entra directory roles: privileged roles are held through Privileged Identity Management activation, apart from up to two emergency access accounts listed in EmergencyAccessAccounts.
- **Not shown:** It does not show separation of functions, that permission levels were defined, or anything about application or Azure resource roles. Needs Entra ID P2 or ID Governance; skipped without it.
- **Built-in check:** `CIS.M365.5.3.1` (find `Id = 'CIS.M365.5.3.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1005.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1005.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1006 — Privileged users hold finer-grained roles instead of Global Administrator

- **Class:** Indicator · **Priority:** 2 · **Focus:** Confirm indicator status and exclusion from the 108-measure count
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-4 (least privilege), strength indicator
- **Scope:** Microsoft Entra ID directory roles
- **A pass means:** A pass indicates that administrators mostly hold roles narrower than Global Administrator in Microsoft Entra ID.
- **Not shown:** Indicator only, not counted as coverage. The CISA check passes when Global Administrators are no more numerous than holders of other highly privileged roles; that ratio is CISA's, and the Swiss standard sets none. It does not show separation of functions.
- **Built-in check:** `CISA.MS.AAD.7.2` (find `Id = 'CISA.MS.AAD.7.2'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1006.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1006.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1007 — Conditional Access requires a managed device for access

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-3 (control over remote access), strength partial
- **Scope:** Microsoft Entra ID accounts, sign-in to cloud apps from outside the network
- **A pass means:** A pass supports PR.AC-3 for access to cloud apps: Conditional Access requires a compliant or Entra hybrid joined device, which limits remote access to managed devices.
- **Not shown:** It does not show the procedures PR.AC-3 asks for, and it does not cover VPN, remote desktop or on-premises remote access.
- **Built-in check:** `CIS.M365.5.2.2.9` (find `Id = 'CIS.M365.5.2.2.9'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1007.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1007.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1008 — The device code sign-in flow is blocked

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-3 (control over remote access), strength partial
- **Scope:** Microsoft Entra ID accounts, sign-in to cloud apps
- **A pass means:** A pass supports PR.AC-3 in that a remote party cannot get a user's session through the device code flow: Conditional Access blocks it.
- **Not shown:** It does not show the procedures PR.AC-3 asks for.
- **Built-in check:** `CIS.M365.5.2.2.12` (find `Id = 'CIS.M365.5.2.2.12'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1008.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1008.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1009 — SMS and voice call disabled in migrated authentication methods policy

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-7 (authentication commensurate with risk), strength partial
- **Scope:** Microsoft Entra ID authentication methods policy
- **A pass means:** The tenant authentication methods policy reports migrationComplete, and its SMS and voice call configurations explicitly report disabled.
- **Not shown:** Does not inspect email OTP, other authentication methods, actual sign-ins, external identity providers, or whether the institution's chosen authentication strength is proportionate to risk.
- **Built-in check:** [CIS.M365.5.2.3.5](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.5.2.3.5.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1009.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1009.ps1) · [Test-MtChiktMigratedSmsVoicePolicy](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktMigratedSmsVoicePolicy.ps1)

### MP.CHIKT.1010 — No enabled account has gone longer without sign-in than the organisation allows

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** Measure mapping and scope of the native predicate
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-1 (management of access data over the account lifecycle), strength partial
- **Scope:** Microsoft Entra ID user accounts, members and guests
- **A pass means:** A pass supports the lifecycle part of PR.AC-1 for Microsoft Entra ID user accounts: no enabled account has gone longer than the organisation's own period without an interactive sign-in.
- **Not shown:** It does not show that the procedure exists, only that its outcome holds today. The standard sets no period; the test is skipped until Chikt.InactiveDays is set.
- **Built-in check:** `DISA.V-270204` (find `Id = 'DISA.V-270204'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1010.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1010.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1011 — Sign-in blocked for all returned shared mailbox accounts

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure PR.AC-6 (identities allocated to individuals), strength partial
- **Scope:** Exchange Online shared mailboxes and their Entra ID accounts
- **A pass means:** Every enumerated Exchange Online shared mailbox resolves to exactly one Entra user with accountEnabled explicitly false.
- **Not shown:** Does not establish that other identities are individually assigned, or that delegated access and existing sessions are appropriate.
- **Built-in check:** [CIS.M365.1.2.2](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.1.2.2.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1011.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1011.ps1) · [Test-MtChiktSharedMailboxAccounts](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktSharedMailboxAccounts.ps1)

### MP.CHIKT.1012 — Unified audit logging and mailbox auditing are on

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** Measure mapping and scope of the native predicate
- **Claimed source:** ICT minimum standard 2023, measure PR.PT-1 (produce logs), strength partial
- **Scope:** Microsoft 365 unified audit log and Exchange Online mailboxes
- **A pass means:** A pass supports the producing-logs part of PR.PT-1 for Microsoft 365: the unified audit log records activity and mailbox auditing is enabled.
- **Not shown:** It does not show the log requirements PR.PT-1 asks the organisation to define, nor that anyone checks the logs.
- **Built-in check:** [CIS.M365.3.1.1](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.3.1.1.ps1), `CISA.MS.EXO.13.1` (find `Id = 'CISA.MS.EXO.13.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1012.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1012.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1013 — BitLocker full disk encryption is configured in Intune

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** Measure mapping and scope of the native predicate
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-1 (protection of stored data (confidentiality)), strength partial
- **Scope:** Windows devices managed by Intune
- **A pass means:** A pass supports the confidentiality part of PR.DS-1 for Windows devices managed by Intune: a policy configures BitLocker full disk encryption.
- **Not shown:** A policy is not the outcome: it does not show that each device is encrypted. It covers neither integrity nor availability of stored data, nor servers or cloud storage.
- **Built-in check:** `MT.1123` (find `Id = 'MT.1123'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1013.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1013.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1014 — Exchange malware-policy attachment filter and quarantine configuration (indicator)

- **Class:** Indicator · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure DE.CM-4 (mail protection configuration indicator), strength indicator
- **Scope:** Exchange Online mail flow
- **A pass means:** The returned malware-policy inventory includes an enabled default policy, and every policy identified as enabled by the Maester inventory helper has attachment file filtering enabled and the AdminOnlyAccessPolicy quarantine tag.
- **Not shown:** This is configuration metadata only, not proof that malware is detected, every recipient is covered, or messages are actually quarantined. The Maester helper infers enabled state from policy and rule metadata. No Control mapping or measure coverage.
- **Built-in check:** `CISA.MS.EXO.10.1` (find `Id = 'CISA.MS.EXO.10.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests)), [CISA.MS.EXO.10.2](https://github.com/maester365/maester/blob/3.0.0/tests/cisa/exchange/Test.CISA.MS.EXO.10.2.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1014.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1014.ps1) · [Test-MtChiktMalwarePolicyMetadata](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktMalwarePolicyMetadata.ps1)

### MP.CHIKT.1015 — The highest-priority Safe Attachments policy is enabled

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** Measure mapping and scope of the native predicate
- **Claimed source:** ICT minimum standard 2023, measure DE.CM-4 (malware can be detected), strength partial
- **Scope:** Exchange Online mail with Defender for Office 365
- **A pass means:** A pass supports DE.CM-4 for Exchange Online mail: attachments are detonated in Safe Attachments, which detects malware that signatures miss.
- **Not shown:** It covers mail only. Needs Defender for Office 365 Plan 1 or higher; skipped without it.
- **Built-in check:** `CIS.M365.2.1.4` (find `Id = 'CIS.M365.2.1.4'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1015.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1015.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1016 — Default-user app consent restriction (indicator)

- **Class:** Indicator · **Priority:** 2 · **Focus:** Confirm indicator status and exclusion from the 108-measure count; identical consent semantics with MP.CHFINMA.1008
- **Claimed source:** ICT minimum standard 2023, measure DE.CM-7 (unauthorised software), strength indicator
- **Scope:** Microsoft Entra ID applications
- **A pass means:** The explicit default-user permission-grant policy collection is empty or contains only the documented owned-resource DeveloperConsent policy.
- **Not shown:** This does not inspect existing grants, other role assignments or effective exceptions. Prevention is not continuous monitoring; indicator only, with no Control mapping or measure coverage.
- **Built-in check:** `CIS.M365.5.1.5.1` (find `Id = 'CIS.M365.5.1.5.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1016.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1016.ps1) · [Test-MtChiktConsentRestriction](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktConsentRestriction.ps1)

### MP.CHIKT.1017 — Windows feature update policies do not target end-of-support builds

- **Class:** Indicator · **Priority:** 2 · **Focus:** Confirm indicator status and exclusion from the 108-measure count
- **Claimed source:** ICT minimum standard 2023, measure PR.IP-12 (dealing with identified vulnerabilities), strength indicator
- **Scope:** Windows devices managed by Intune feature update policies
- **A pass means:** A pass indicates that Windows devices under Intune feature update policies are kept on builds that still receive security updates.
- **Not shown:** Indicator only, not counted as coverage: PR.IP-12 asks for a vulnerability handling procedure, which no tenant setting shows.
- **Built-in check:** `MT.1102` (find `Id = 'MT.1102'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1017.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1017.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1018 — Matching targeted iOS app data transfer policy exists

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-5 (data leakage prevention), strength partial
- **Scope:** Intune iOS app protection policies
- **A pass means:** At least one returned targeted iOS app protection policy has consistent inclusion-assignment signals, restricts outbound transfer and clipboard sharing, and blocks Save As and app backup.
- **Not shown:** Does not establish effective assignments, app coverage, exceptions, conflicts, allowed transfer routes or protection of all users. Legacy default policies are outside this observation.
- **Built-in check:** [MT.1239](https://github.com/maester365/maester/blob/3.0.0/tests/maester/intune/Test.MT.1239.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1018.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1018.ps1) · [Test-MtChiktTargetedMamPolicy](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktTargetedMamPolicy.ps1)

### MP.CHIKT.1019 — Matching targeted Android app data transfer policy exists

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-5 (data leakage prevention), strength partial
- **Scope:** Intune Android app protection policies
- **A pass means:** At least one returned targeted Android app protection policy has consistent inclusion-assignment signals, restricts outbound transfer and clipboard sharing, and blocks Save As and app backup.
- **Not shown:** Does not establish effective assignments, app coverage, exceptions, conflicts, allowed transfer routes or protection of all users. Legacy default policies are outside this observation.
- **Built-in check:** [MT.1245](https://github.com/maester365/maester/blob/3.0.0/tests/maester/intune/Test.MT.1245.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1019.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1019.ps1) · [Test-MtChiktTargetedMamPolicy](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktTargetedMamPolicy.ps1)

### MP.CHIKT.1020 — Matching targeted iOS app encryption policy exists

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-1 (stored-data confidentiality), strength partial
- **Scope:** Intune iOS app protection policies
- **A pass means:** At least one returned targeted iOS app protection policy has consistent inclusion-assignment signals and an explicit accepted app-data encryption mode.
- **Not shown:** Does not establish effective device encryption, app or population coverage, or protection while unlocked. Accepted modes differ; legacy default policies are not inspected.
- **Built-in check:** [MT.1240](https://github.com/maester365/maester/blob/3.0.0/tests/maester/intune/Test.MT.1240.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1020.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1020.ps1) · [Test-MtChiktTargetedMamPolicy](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktTargetedMamPolicy.ps1)

### MP.CHIKT.1021 — Matching targeted Android app encryption policy exists

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-1 (stored-data confidentiality), strength partial
- **Scope:** Intune Android app protection policies
- **A pass means:** At least one returned targeted Android app protection policy has consistent inclusion-assignment signals, explicitly requires app data encryption and explicitly does not waive it when device encryption is enabled.
- **Not shown:** Does not establish effective encryption or app and population coverage. Device encryption may be an accepted alternative; legacy default policies are not inspected.
- **Built-in check:** [MT.1246](https://github.com/maester365/maester/blob/3.0.0/tests/maester/intune/Test.MT.1246.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1021.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1021.ps1) · [Test-MtChiktTargetedMamPolicy](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktTargetedMamPolicy.ps1)

### MP.CHIKT.1022 — Collaboration Safe Attachments tenant setting is enabled

- **Class:** Partial technical evidence · **Priority:** 1 · **Focus:** Sufficiency of the guarded local read; missing, unknown, empty and malformed responses
- **Claimed source:** ICT minimum standard 2023, measure DE.CM-4 (malware detection capability), strength partial
- **Scope:** Microsoft 365 ATP policy for SharePoint, OneDrive and Teams
- **A pass means:** Exactly one returned Microsoft 365 ATP policy explicitly enables Safe Attachments for SharePoint, OneDrive and Teams.
- **Not shown:** Does not test Safe Documents, actual scanning, item-level coverage, licence eligibility for every user or malware detection effectiveness.
- **Built-in check:** [CIS.M365.2.1.5](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.2.1.5.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1022.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1022.ps1) · [Test-MtChiktCollaborationAttachments](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Test-MtChiktCollaborationAttachments.ps1)

### MP.CHIKT.1023 — Defender Antivirus real-time monitoring policy is configured

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** Measure mapping and scope of the native predicate
- **Claimed source:** ICT minimum standard 2023, measure DE.CM-4 (malware detection capability), strength partial
- **Scope:** Intune-managed Defender Antivirus policies for MDE-managed Windows devices
- **A pass means:** With native default EffectivePolicy and OnlyAssigned options, at least one evaluated policy enables real-time monitoring and none explicitly disables it.
- **Not shown:** Native settings can change the predicate. Does not prove effective coverage, exclusions or sensor state. Native check skips without applicable devices or policies.
- **Built-in check:** [MT.1153](https://github.com/maester365/maester/blob/3.0.0/tests/maester/defender/Test.MT.1153.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1023.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1023.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1024 — Defender Antivirus script scanning policy is configured

- **Class:** Partial technical evidence · **Priority:** 2 · **Focus:** Measure mapping and scope of the native predicate
- **Claimed source:** ICT minimum standard 2023, measure DE.CM-4 (malware detection capability), strength partial
- **Scope:** Intune-managed Defender Antivirus policies for MDE-managed Windows devices
- **A pass means:** With native default EffectivePolicy and OnlyAssigned options, at least one evaluated policy enables script scanning and none explicitly disables it.
- **Not shown:** Native settings can change the predicate. Does not prove effective coverage, exclusions or detection outcomes. Native check skips without applicable devices or policies.
- **Built-in check:** [MT.1152](https://github.com/maester365/maester/blob/3.0.0/tests/maester/defender/Test.MT.1152.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1024.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1024.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1025 — Enabled non-Copilot Purview DLP policy exists

- **Class:** Indicator · **Priority:** 2 · **Focus:** Confirm indicator status and exclusion from the 108-measure count
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-5 (data leakage prevention), strength indicator
- **Scope:** Microsoft Purview DLP policy metadata
- **A pass means:** At least one non-Copilot DLP policy has Mode Enable.
- **Not shown:** Policy presence does not demonstrate blocking rules, data coverage or effective enforcement. Indicator only; other DLP tools may be appropriate.
- **Built-in check:** [CIS.M365.3.2.1](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.3.2.1.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1025.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1025.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)

### MP.CHIKT.1026 — Enabled Teams DLP policy covers all accounts in policy metadata

- **Class:** Indicator · **Priority:** 2 · **Focus:** Confirm indicator status and exclusion from the 108-measure count
- **Claimed source:** ICT minimum standard 2023, measure PR.DS-5 (data leakage prevention), strength indicator
- **Scope:** Microsoft Purview DLP policy metadata for Teams
- **A pass means:** At least one enabled non-Copilot policy includes Teams, specifies All accounts without Teams location exceptions and is not administrative-unit scoped.
- **Not shown:** Does not prove restrictive rule actions or enforcement. Indicator only. Scoped policies or other controls may be appropriate.
- **Built-in check:** [CIS.M365.3.2.2](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.3.2.2.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1026.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/tests/Test.MP.CHIKT.1026.ps1) · [Invoke-MtChiktBuiltInCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1)
