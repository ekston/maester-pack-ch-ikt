# Review brief D — predicate robustness, permissions and safety (all 44 IDs)

## Context

Swiss Maester is three community test packs for [Maester](https://maester.dev) 3.0.0 that read Microsoft 365 configuration and relate it to Swiss sources: CH-IKT (ICT minimum standard 2023), CH-BUND (federal M365 directives AR009 and its Annex 1) and CH-FINMA (FINMA Circular 2023/1). The packs are a preview, not a compliance assessment. A pass is technical evidence for one stated clause within one stated scope, never conformity.

**Your scope:** the PowerShell code of all three packs: how each predicate behaves under bad or missing data, permissions, read-only behaviour and shared helpers. Source interpretation is reviewed separately (briefs A–C).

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

**1. A CSV** with exactly these columns, one row for each of all 44 IDs (`MP.CHIKT.1001`–`1026`, `MP.CHBUND.1001`–`1007`, `MP.CHFINMA.1001`–`1011`); use `accept as scoped` where you found no code defect:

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

## Files

- Tests: `maester-pack-*/tests/Test.MP.*.ps1`. Helpers: `maester-pack-*/helpers/*.ps1`. Manifests: `maester-pack-*/maester-pack.json` (`Uses.Services`, `Uses.GraphScopes`, per-test `Permission`).
- Offline mocks: `validation/offline-powershell.ps1`. Native scan: `validation/native-pack-scan.ps1`. CI: `.github/workflows/offline-acceptance.yml`.
- Built-in checks: Maester 3.0.0 source (link above).

## Questions

1. **Bad data.** For every predicate, what happens with: no response, an empty collection, `$null` properties, unrecognised enum values, duplicated items, paged results (`@odata.nextLink`), partial permission failures. None may produce **Passed**. State the outcome (Skipped, Investigate, Failed, Error) for each and whether the help describes it.
2. **CA/PIM scope guard.** `maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1` and `Get-MtChiktReferenceScopeReview.ps1`, and the CH-FINMA equivalents (`Invoke-MtChfinmaReferenceCheck.ps1`, `Get-MtChfinmaReferenceScopeReview.ps1`), re-examine a native pass for these built-in checks: `CIS.M365.5.2.2.2`, `CISA.MS.AAD.3.6`, `CISA.MS.AAD.1.1`, `CIS.M365.5.2.2.6`, `.7`, `.9`, `.10`, `.12` and `CIS.M365.5.3.1`. The native checks ignore user, group and all-app exclusions. Check candidate detection for each ID, the hard-coded authentication strength IDs against Microsoft Graph documentation, the treatment of OR-combined grants, client-app conditions, session-only policies, report-only policies, and emergency-access exclusions (which should give Investigate, not Failed). Does any path still pass a policy that a scope exclusion undermines?
3. **Aggregation.** In `Invoke-MtChiktBuiltInCheck`, several built-in IDs must all pass. Check precedence of Failed, Error, Investigate and Skipped/NotRun, and that a thrown error is not swallowed.
4. **Guarded local reads.** CH-IKT 1009, 1011, 1014, 1018–1022; CH-BUND 1003–1005 (`Test-MtChbundMigratedMethod.ps1`, including the Graph beta read in 1005); CH-FINMA 1005–1007 (`Test-MtChfinmaRemoteDomainForwarding.ps1`, `Test-MtChfinmaSharingCeiling.ps1`). Check every branch that can return `$true`.
5. **Read-only.** Confirm there is no tenant write: no `Set-`, `New-`, `Remove-`, `Update-`, `Enable-`, `Disable-` cmdlets, and no Graph POST, PATCH, PUT or DELETE. Confirm no network call outside Graph, Exchange Online and Security & Compliance via Maester's connection.
6. **Permissions.** Does each test's declared `Permission` and each manifest's `Uses` cover exactly what the code calls, including Exchange cmdlets and the beta endpoint? Flag anything over- or under-declared.
7. **Shared semantics.** `MP.CHIKT.1016` and `MP.CHFINMA.1008` must evaluate user consent identically. `MP.CHIKT.1012` and `MP.CHFINMA.1004` both use `CIS.M365.3.1.1`: is a false Failed possible when Security & Compliance PowerShell is imported after Exchange Online?
8. **Tests of the tests.** Do the offline mocks cover the negative and malformed cases above? List missing cases by ID.

In the CSV, `Predicate verified` is the key column; leave source columns `n.a.`.
