# Review brief D3 (light) — CH-FINMA predicate code, 11 tests

You are reviewing part of **Swiss Maester**, open-source test packs for the Microsoft 365 scanner [Maester](https://maester.dev) 3.0.0. A test reads a configuration setting and relates it to a Swiss source. A pass is technical evidence for one clause in one scope, never compliance.

**Your task:** Read the test and helper code for each ID below and answer: (1) Can it report **Passed** when the data is missing, empty, `null`, malformed, duplicated or only partly returned? (2) Does it change anything in the tenant (any `Set-`, `New-`, `Remove-`, `Update-` cmdlet or Graph POST/PATCH/PUT/DELETE)? (3) Does the test declare the permissions its code uses? For tests that wrap Conditional Access or PIM built-in checks, the helper [Get-MtChfinmaReferenceScopeReview](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Get-MtChfinmaReferenceScopeReview.ps1) must turn a pass into Investigate when exclusions could undermine it: check that it does. Leave the source columns `n.a.`; `Predicate verified` is the key column.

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

### MP.CHFINMA.1001 — Require phishing-resistant MFA for highly privileged roles

- **Class:** Provisional reference ambition · **Priority:** 1 · **Focus:** Recommendation lineage and edition, separate from binding sources; CA/PIM scope guard, exclusions and empty results
- **FINMA 2023/1 margins:** 64, 78, 80 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.AAD.3.6v1 (June 2023) — [link](https://github.com/cisagov/ScubaGear/blob/main/PowerShell/ScubaGear/baselines/aad.md): Requires phishing-resistant MFA for its defined highly privileged role population.
  - ASD ISM-1872 rev. 2 and ISM-1682 rev. 4 (September 2026) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Requires phishing-resistant MFA for human users of online services and systems; the administrator subset is within that objective.
- **Scope:** Entra ID highly privileged roles and Conditional Access policy as evaluated by the underlying CISA check.
- **Limits:** Does not establish complete effective policy coverage, actual authentication events, workload identity protection, the complete privileged population, or protection of critical data outside the tenant.
- **Built-in check:** `CISA.MS.AAD.3.6` (find `Id = 'CISA.MS.AAD.3.6'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1001.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1001.ps1) · [Invoke-MtChfinmaReferenceCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1)

### MP.CHFINMA.1002 — Block legacy authentication that cannot enforce MFA

- **Class:** Provisional reference ambition · **Priority:** 1 · **Focus:** Recommendation lineage and edition, separate from binding sources; CA/PIM scope guard, exclusions and empty results
- **FINMA 2023/1 margins:** 64 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.AAD.1.1v1 (June 2023) — [link](https://github.com/cisagov/ScubaGear/blob/main/PowerShell/ScubaGear/baselines/aad.md): Calls for blocking legacy authentication protocols that lack MFA support.
  - ASD ISM-1919 rev. 1 (September 2026) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Calls for disabling protocols without MFA capability when MFA protects human access to online services.
- **Scope:** Entra ID user sign-ins to cloud resources, within the legacy-client policy predicate of the built-in check.
- **Limits:** Does not prove that every protocol or workload identity is protected, nor that all actual legacy sign-ins have stopped. The native policy predicate checks broad inclusion, not all exclusions or conditions.
- **Built-in check:** `CISA.MS.AAD.1.1` (find `Id = 'CISA.MS.AAD.1.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1002.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1002.ps1) · [Invoke-MtChfinmaReferenceCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1)

### MP.CHFINMA.1003 — Prefer just-in-time privileged directory access over standing assignments

- **Class:** Provisional reference ambition · **Priority:** 1 · **Focus:** Recommendation lineage and edition, separate from binding sources; CA/PIM scope guard, exclusions and empty results
- **FINMA 2023/1 margins:** 64, 78, 80 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.AAD.7.4v1 (June 2023) — [link](https://github.com/cisagov/ScubaGear/blob/main/PowerShell/ScubaGear/baselines/aad.md): Discourages permanent active assignments for highly privileged roles, with stated emergency, service account and group-PIM exceptions.
  - ASD ISM-1649 rev. 1 (June 2025) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Calls for just-in-time administration of systems and resources.
- **Scope:** Entra directory role assignments read by the CIS Maester check; native PIM reference implementation, not a test of all PAM approaches.
- **Limits:** The CIS predicate may be more restrictive than CISA exceptions. It does not verify approval quality, activation duration, application or Azure resource roles, group-PIM paths or external PAM effectiveness. Native 3.0.0 iterates returned assignments and can match an empty evaluated set; confirm collection completeness and actual privileged role population manually before relying on a pass.
- **Built-in check:** `CIS.M365.5.3.1` (find `Id = 'CIS.M365.5.3.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1003.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1003.ps1) · [Invoke-MtChfinmaReferenceCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1)

### MP.CHFINMA.1004 — Enable Microsoft 365 unified audit ingestion

- **Class:** Unadmitted evidence lead · **Priority:** 1 · **Focus:** Official licensed CIS v7.0.0 clause and source lineage; withhold stable admission without them
- **FINMA 2023/1 margins:** 65 · **Admission:** unadmitted-evidence-lead
- **Cited recommendations:**
  - CISA MS.SECURITYSUITE.5.1v1 (March 2026) — [link](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/securitysuite.html#mssecuritysuite51v1): Specifically recommends enabling unified audit logging (supersedes MS.EXO.17.1).
  - CIS M365 Foundations v7.0.0 §3.1.1 — [link](https://www.cisecurity.org/benchmark/microsoft_365): Requires the Microsoft 365 audit log search to be enabled; the associated native check reads unified audit ingestion.
- **Scope:** Tenant-level unified audit ingestion flag via Exchange Online.
- **Limits:** Does not prove event completeness, actual event arrival, SIEM forwarding, retention, monitoring, or timely detection. See manual logging worksheet.
- **Built-in check:** [CIS.M365.3.1.1](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.3.1.1.ps1)
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1004.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1004.ps1) · [Invoke-MtChfinmaReferenceCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1)

### MP.CHFINMA.1005 — Disable automatic forwarding at the remote-domain boundary

- **Class:** Unadmitted evidence lead · **Priority:** 1 · **Focus:** Official licensed CIS v7.0.0 clause and source lineage; withhold stable admission without them
- **FINMA 2023/1 margins:** 64, 76 · **Admission:** unadmitted-evidence-lead
- **Cited recommendations:**
  - CISA MS.EXO.1.1v2 (March 2025) — [link](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/exo.html#msexo11v2): Disables automatic external forwarding, with specifically approved domains permitted.
  - CIS M365 Foundations v7.0.0 §6.2.1 — [link](https://www.cisecurity.org/benchmark/microsoft_365): Recommends blocking external forwarding mechanisms; broader than the selected remote-domain predicate.
- **Scope:** Exchange Online remote-domain settings. The reference ambition is all domains disabled; any enabled domain prompts review, including an approved exception.
- **Limits:** Does not inspect mailbox forwarding, inbox rules, transport rules, outbound spam policies, connectors or other systems. A documented approved domain may be appropriate. No data is returned as a pass without a usable default remote domain.
- **Built-in check:** `CISA.MS.EXO.1.1` (find `Id = 'CISA.MS.EXO.1.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1005.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1005.ps1) · [Test-MtChfinmaRemoteDomainForwarding](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Test-MtChfinmaRemoteDomainForwarding.ps1)

### MP.CHFINMA.1006 — Disable anonymous SharePoint sharing at tenant level

- **Class:** Unadmitted evidence lead · **Priority:** 1 · **Focus:** Official licensed CIS v7.0.0 clause and source lineage; withhold stable admission without them
- **FINMA 2023/1 margins:** 64, 76, 78 · **Admission:** unadmitted-evidence-lead
- **Cited recommendations:**
  - CISA MS.SHAREPOINT.1.1v1 (June 2023) — [link](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/sharepoint.html#mssharepoint11v1): Recommends existing guests or internal only; both exclude anonymous Anyone links.
  - CIS M365 Foundations v7.0.0 §7.2.3 — [link](https://www.cisecurity.org/benchmark/microsoft_365): Allows new and existing guests, existing guests, or internal only; all exclude Anyone links.
- **Scope:** SharePoint tenant sharing ceiling, read directly via Microsoft Graph v1.0 /admin/sharepoint/settings. Allows authenticated new guests under the common minimum.
- **Limits:** Does not inspect individual sites, existing links, recipient authorisation, guest lifecycle, Teams shared channels, or sensitive-data protection. CISA is stricter than this common minimum. Missing or unrecognised values are skipped, not a pass.
- **Built-in check:** `CIS.M365.7.2.3` (find `Id = 'CIS.M365.7.2.3'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1006.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1006.ps1) · [Test-MtChfinmaSharingCeiling](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Test-MtChfinmaSharingCeiling.ps1)

### MP.CHFINMA.1007 — Restrict OneDrive sharing to existing guests or internal users

- **Class:** Unadmitted evidence lead · **Priority:** 1 · **Focus:** Official licensed CIS v7.0.0 clause and source lineage; withhold stable admission without them
- **FINMA 2023/1 margins:** 64, 76, 78 · **Admission:** unadmitted-evidence-lead
- **Cited recommendations:**
  - CISA MS.SHAREPOINT.1.2v1 (June 2023) — [link](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/sharepoint.html#mssharepoint12v1): Recommends existing guests or internal only.
  - CIS M365 Foundations v7.0.0 §7.2.4 (L2) — [link](https://www.cisecurity.org/benchmark/microsoft_365): Recommends internal-only OneDrive sharing; that stronger setting also satisfies the chosen ceiling.
- **Scope:** Upper bound on OneDrive tenant sharing, inferred from the SharePoint ceiling read through Microsoft Graph. Microsoft documents that OneDrive cannot be more permissive than SharePoint.
- **Limits:** The separate OneDrive configuration is not read. If SharePoint is limited to existing guests or internal users, OneDrive must be at least as restrictive under documented service semantics. If SharePoint is more permissive, the OneDrive setting remains unknown; investigate it manually, do not infer a deviation. No assertion about actual file access, existing links, guest authorisation or CIS L2 internal-only configuration. Missing or unrecognised Graph values are skipped.
- **Built-in check:** `CISA.MS.SHAREPOINT.1.2` (find `Id = 'CISA.MS.SHAREPOINT.1.2'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1007.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1007.ps1) · [Test-MtChfinmaSharingCeiling](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Test-MtChfinmaSharingCeiling.ps1)

### MP.CHFINMA.1008 — Require authorised approval for ordinary user consent to third-party applications

- **Class:** Provisional reference ambition · **Priority:** 2 · **Focus:** Recommendation lineage and edition; identical consent semantics with MP.CHIKT.1016
- **FINMA 2023/1 margins:** 64 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.AAD.5.2v1, restrictive option — [link](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad52v1-instructions): Explicitly offers administrator-only user consent as the most restrictive option; permits an alternative restricted low-risk consent model.
  - ASD ISM-2137 rev. 0 (September 2026) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Recommends that human users cannot consent to third-party OAuth apps; an authorised administrator grants consent.
- **Scope:** Graph authorizationPolicy.defaultUserRolePermissions.permissionGrantPoliciesAssigned. A conservative match is an explicit empty collection or only the documented owned-resource DeveloperConsent policy; no other default-user grant policy is accepted.
- **Limits:** Does not inspect existing grants, assigned/custom roles, application-only permissions, permission-grant policy definitions or effective exceptions; owned-resource developer consent is distinct from ordinary third-party self-consent. Native CIS only checks two known permissive entries and may pass missing data; it is comparison only. Unknown entries trigger review.
- **Built-in check:** `CIS.M365.5.1.5.1` (find `Id = 'CIS.M365.5.1.5.1'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1008.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1008.ps1) · [Test-MtChfinmaConsentRestriction](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Test-MtChfinmaConsentRestriction.ps1)

### MP.CHFINMA.1009 — Block device-code authentication by default

- **Class:** Provisional reference ambition · **Priority:** 1 · **Focus:** Recommendation lineage and edition, separate from binding sources; CA/PIM scope guard, exclusions and empty results
- **FINMA 2023/1 margins:** 64 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.AAD.3.9v1 (February 2025) — [link](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad39v1): Recommends blocking device-code authentication.
  - ASD ISM-2140 rev. 0 (September 2026) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Recommends disabling device-code flow unless required, with authorised user and managed device restrictions for exceptions.
- **Scope:** Native CIS predicate requires at least one enabled Conditional Access policy covering the evaluated user/resource scope, targeting device-code flow and blocking access.
- **Limits:** A match is configuration evidence, not proof of effective enforcement or no device-code sign-ins. The native predicate is more restrictive than scoped exception approaches. Review exclusions, actual sign-in events and policy evaluation; no assertion about workload identities.
- **Built-in check:** `CIS.M365.5.2.2.12` (find `Id = 'CIS.M365.5.2.2.12'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1009.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1009.ps1) · [Invoke-MtChfinmaReferenceCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1)

### MP.CHFINMA.1010 — Require trusted devices when registering security information

- **Class:** Provisional reference ambition · **Priority:** 1 · **Focus:** Recommendation lineage and edition, separate from binding sources; CA/PIM scope guard, exclusions and empty results
- **FINMA 2023/1 margins:** 64 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.AAD.3.8v1 (June 2023) — [link](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad38v1): Recommends managed devices for MFA registration.
  - ASD ISM-1920 rev. 1 (September 2026) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Prevents self-enrolment into MFA from untrustworthy devices for systems handling sensitive data.
- **Scope:** Native CIS predicate checks an enabled all-users security-information registration CA policy with compliant device grant, optionally hybrid joined, OR combination and no other built-in grants.
- **Limits:** Does not prove actual enrolment coverage, device trustworthiness, no alternative grant or excluded condition, helpdesk enrolment, or the absence of malicious registrations. Other valid grant combinations may not match. ASD scope is sensitive data; all-user setting is a conservative reference.
- **Built-in check:** `CIS.M365.5.2.2.10` (find `Id = 'CIS.M365.5.2.2.10'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1010.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1010.ps1) · [Invoke-MtChfinmaReferenceCheck](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1)

### MP.CHFINMA.1011 — Configure DKIM signing for applicable Exchange sending domains

- **Class:** Provisional reference ambition · **Priority:** 2 · **Focus:** Recommendation lineage and edition, separate from binding sources
- **FINMA 2023/1 margins:** 64 · **Admission:** provisional
- **Cited recommendations:**
  - CISA MS.EXO.3.1v1 (June 2023) — [link](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/exo.md#msexo31v1): Recommends DKIM for domains to authenticate senders and message integrity.
  - ASD ISM-0861 rev. 3 (September 2022; December 2026 edition) — [link](https://www.cyber.gov.au/ism/2026-12/guidelines-for-email): Recommends DKIM signing for outbound email from organisational domains, including subdomains.
- **Scope:** Exchange Online accepted-domain inventory and DKIM signing configuration; initial Microsoft and coexistence domains and explicitly sending-disabled domains are excluded. Checks only that the returned applicable domain configuration is enabled and reports Valid.
- **Limits:** No external DNS query, DKIM record/key inspection, message signature or DMARC alignment testing. Does not prove every organisational sending domain is in Exchange or that an external gateway signs messages. Missing or ambiguous domain metadata requires review; absence of applicable domains is skipped.
- **Built-in check:** `CIS.M365.2.1.9` (find `Id = 'CIS.M365.2.1.9'` under [Maester 3.0.0 tests](https://github.com/maester365/maester/tree/3.0.0/tests))
- **Files:** [help](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1011.md) · [test](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/tests/Test.MP.CHFINMA.1011.ps1) · [Test-MtChfinmaDkimConfiguration](https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/d18dee6c8eb823638defd2c6d034ad98d4950798/maester-pack-ch-finma/helpers/Test-MtChfinmaDkimConfiguration.ps1)
