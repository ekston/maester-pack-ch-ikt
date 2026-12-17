# Review brief B — CH-BUND federal sources and populations (7 IDs)

## Context

Swiss Maester is three community test packs for [Maester](https://maester.dev) 3.0.0 that read Microsoft 365 configuration and relate it to Swiss sources: CH-IKT (ICT minimum standard 2023), CH-BUND (federal M365 directives AR009 and its Annex 1) and CH-FINMA (FINMA Circular 2023/1). The packs are a preview, not a compliance assessment. A pass is technical evidence for one stated clause within one stated scope, never conformity.

**Your scope:** the 7 CH-BUND tests `MP.CHBUND.1001`–`1007`: German source text, clause locators, defined populations and the interpretation of each rule. Code robustness is reviewed separately (brief D).

## Material

- Frozen source: download [d18dee6](https://github.com/ekston/maester-pack-ch-ikt/archive/d18dee6c8eb823638defd2c6d034ad98d4950798.zip) ([browse](https://github.com/ekston/maester-pack-ch-ikt/tree/d18dee6c8eb823638defd2c6d034ad98d4950798)). Review only this commit. Pack code is identical to the RC5 freeze `e403c97`.
- Pinned engine: [Maester 3.0.0](https://github.com/maester365/maester/tree/3.0.0). Built-in checks such as `CIS.M365.5.2.2.2` or `MT.1239` are implemented there, mostly under `tests/` and `powershell/public/`.
- For each test ID, read in this order: help file `maester-pack-*/tests/Test.<ID>.md`, test `Test.<ID>.ps1`, any helper it calls in `maester-pack-*/helpers/`, the pack's `tools/catalogue.json` entry, then the built-in check in Maester 3.0.0.
- Background: `validation/reviewer-pack/README.md`, `validation/reviewer-pack/checklist.csv` (one row per ID with priority and focus), `validation/review-reconciliation.md` (what earlier reviews found and what changed). `validation/review-register.json` predates RC5: treat it as history.

## Rules

- No tenant access, tenant data, reports or screenshots. Do not modify anything; return findings only.
- Use primary sources. Cite edition, clause or margin, page and URL for every source claim. If you cannot open a source, say so; do not reconstruct it from memory or secondary summaries, and do not invent a citation.
- Do not reproduce CIS benchmark text. Do not look for unofficial copies of licensed benchmarks.
- Microsoft documentation describes product behaviour; it is not normative corroboration.
- A passing configuration test does not establish compliance; do not argue from green results.
- Be sceptical. Prefer a precise "revise" or "withhold" with a reason over a polite "accept".
- You are an AI-assisted reviewer. Your output informs the maintainer's decision but is not recorded as independent sign-off.

## Deliverable

Return two parts.

**1. A CSV** with exactly these columns, one row for each of `MP.CHBUND.1001`–`MP.CHBUND.1007`:

`ID, Decision, Source edition verified, Scope and population verified, Independence verified, Predicate verified, Source locator, Reason, Proposed change, Reviewer, Date`

- Decision: `accept as scoped`, `revise`, `demote to indicator or manual`, or `withhold`.
- Verified columns: `yes`, `no` or `n.a.`. Use `no` when you could not check, and give the reason.
- Source locator: edition, clause or margin, page, URL.
- Proposed change: exact replacement wording or predicate change, or empty.
- Reviewer: your agent or model name, plus "AI-assisted". Date: ISO date.

**2. A short Markdown report:**

- Publication blockers: each with ID, defect, evidence and the precise change.
- Limitations acceptable in a labelled preview.
- Optional improvements.
- Could not verify: what, and what access would settle it.

No preamble, no summary of the project back to me.

## Sources (German originals are authoritative)

| Key | Document | Edition | URL |
|---|---|---|---|
| AR009 | Architekturvorgabe Microsoft 365 | 1.1, effective 1 March 2026 | <https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf> |
| AR009-A1 | AR009 Beilage 1 | 7 May 2025 | <https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf> |
| E031 | Einsatzrichtlinie Microsoft 365 | 2.2, effective 16 June 2025 | <https://www.bk.admin.ch/dam/de/sd-web/Sy45muQYu4qE/E031%20Einsatzrichtlinie%20Microsoft%20365%20DE%20V.2.2.pdf> |
| AR015 | Architekturvorgaben (privileged access) | 1.0, effective 1 April 2025 | <https://www.bk.admin.ch/dam/de/sd-web/Y4DBMIu1-CGY/ar015-architekturvorgaben.pdf> |

The maintainer's own check is `validation/federal-source-verification-2026-12-16.md`; verify it, do not rely on it. These directives bind the federal administration within their scope. They are not a general Swiss obligation, and the pack must not imply one.

## Per ID

| ID | Claimed locator | Rule as implemented | Check |
|---|---|---|---|
| 1001 | AR009 1.1 §2.11.1, p. 11 | Customer Lockbox enabled (built-in CIS.M365.1.3.6) | Locator and wording. Licence-dependent: is a skip without the right licence correctly described? |
| 1002 | AR009-A1 §1.5.1.3.e, p. 18 | Default guest role is "restricted guest" (`guestUserRoleId` = `2af84b1e-32c8-42b7-82bc-daa82404023b`) | Does the Annex require the most restrictive guest role, or only restriction? Confirm the role ID is Microsoft's restricted guest role. Which B2B collaboration types are in scope? |
| 1003, 1004 | AR009-A1 §1.4.3.3, p. 11 | SMS / voice disabled in the authentication methods policy, accepted only when `migrationComplete` | Does the table disallow these for the defined federal employee population? The test reads a tenant-wide policy: how should a tenant serving several populations be described? |
| 1005 | AR009-A1 §1.4.3.3, p. 11 | Third-party software OATH and Microsoft Authenticator OTP disabled; reads the Graph **beta** `isSoftwareOathEnabled` flag; a missing flag is Investigate | **Priority.** Does the Annex's condition cover Authenticator OTP, third-party software OATH, or both? Microsoft treats them as separate controls. Is relying on a beta property acceptable in a preview, and is it disclosed? |
| 1006, 1007 | AR009-A1 §1.5, p. 16 | B2B Direct Connect inbound (1006) / outbound (1007) blocked by default and for every configured partner, paginated | Direction is correct for each? How are partner entries that inherit the default (null values) treated? Does the Annex require blocking both directions, or something narrower? |

Also check:

- Is Annex 1 (2025 edition) incorporated by AR009 1.1, so the locators apply under the current version?
- Privileged and emergency accounts are governed by AR015, not this table. Do the helps say so where relevant?
- Does any help suggest a broader population (all users, all guests) than the source defines?
