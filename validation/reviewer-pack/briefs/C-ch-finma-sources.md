# Review brief C — CH-FINMA sources, ambitions and evidence leads (11 IDs)

## Context

Swiss Maester is three community test packs for [Maester](https://maester.dev) 3.0.0 that read Microsoft 365 configuration and relate it to Swiss sources: CH-IKT (ICT minimum standard 2023), CH-BUND (federal M365 directives AR009 and its Annex 1) and CH-FINMA (FINMA Circular 2023/1). The packs are a preview, not a compliance assessment. A pass is technical evidence for one stated clause within one stated scope, never conformity.

**Your scope:** the 11 CH-FINMA tests `MP.CHFINMA.1001`–`1011`: FINMA margin relevance, the two-recommendation corroboration rule, source editions, and admission of the four evidence leads 1004–1007. Code robustness is reviewed separately (brief D).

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

**1. A CSV** with exactly these columns, one row for each of `MP.CHFINMA.1001`–`MP.CHFINMA.1011`:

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

## Sources

- FINMA Circular 2023/1 *Operational risks and resilience – banks*, 7 December 2022, effective 1 January 2024: <https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en>. Confirm which institutions it applies to. It is not a general cyber circular, and the packs must not imply it covers insurers.
- CISA SCuBA M365 baselines: <https://cisagov.github.io/ScubaGear/> (the catalogue pins some links to commit `6e5a1a4`).
- Australian Signals Directorate ISM. The catalogue links the December 2026 edition (<https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access>, <https://www.cyber.gov.au/ism/2026-12/guidelines-for-email>) but cites revisions with earlier dates. Confirm each cited control and revision exists in the linked edition.
- CIS Microsoft 365 Foundations Benchmark v7.0.0 (20 May 2026), licensed. You do not have it. Use `validation/cis-m365-v7-crosscheck-2026-12-17.md`, an author-side comparison by section and page. Treat it as unverified and mark CIS-dependent columns `no` unless you have licensed access.

The pack's model is in `maester-pack-ch-finma/docs/source-acceptance.md` and `admission-decisions.md`. A row is a *provisional reference ambition* only if FINMA margins make the topic relevant **and** two independent, internationally recognised recommendations support the same predicate at the asserted specificity. Otherwise it is an *unadmitted evidence lead* with no framework mapping. FINMA prescribes none of these settings.

## Per ID

| ID | Margins | Cited recommendations | Check |
|---|---|---|---|
| 1001 | 64, 78, 80 | CISA MS.AAD.3.6v1; ASD ISM-1872 rev. 2, ISM-1682 rev. 4 | Phishing-resistant MFA for highly privileged roles. Do both ISM controls require phishing-resistant MFA for this population? Margin 78/80 proportionality exemptions: stated? |
| 1002 | 64 | CISA MS.AAD.1.1v1; ASD ISM-1919 rev. 1 | Block legacy authentication. |
| 1003 | 64, 78, 80 | CISA MS.AAD.7.4v1; ASD ISM-1649 rev. 1 | Just-in-time privileged access. Built-in check is CIS 5.3.1, which neither cited source is: does the predicate match CISA 7.4 and ISM-1649 at the same specificity? |
| 1004 | 65 | CISA MS.SECURITYSUITE.5.1v1; CIS v7.0.0 §3.1.1 | **Lead.** The cross-check finds CIS matches the predicate (`UnifiedAuditLogIngestionEnabled`). Admit or keep as lead? Is margin 65 about logging? |
| 1005 | 64, 76 | CISA MS.EXO.1.1v2; CIS v7.0.0 §6.2.1 | **Lead.** The cross-check finds CIS audits transport rules and outbound anti-spam, not remote domains, so CIS does not corroborate this predicate. Confirm what CISA EXO 1.1v2 requires, including its approved-domain exception. |
| 1006 | 64, 76, 78 | CISA MS.SHAREPOINT.1.1v1; CIS v7.0.0 §7.2.3 | **Lead.** CIS threshold matches; CISA is stricter (existing guests or internal). Is "no anonymous sharing" a defensible common minimum for two recommendations with different thresholds? |
| 1007 | 64, 76, 78 | CISA MS.SHAREPOINT.1.2v1; CIS v7.0.0 §7.2.4 (L2) | **Lead.** OneDrive limit inferred from the SharePoint ceiling. CIS requires internal-only on the OneDrive setting itself, so it supports direction only. |
| 1008 | 64 | CISA MS.AAD.5.2v1 (restrictive option); ASD ISM-2137 rev. 0 | User consent to third-party apps. Must share semantics with `MP.CHIKT.1016` (an indicator there). Consistent claims? |
| 1009 | 64 | CISA MS.AAD.3.9v1; ASD ISM-2140 rev. 0 | Block device-code flow by default. |
| 1010 | 64 | CISA MS.AAD.3.8v1; ASD ISM-1920 rev. 1 | Trusted devices for security-info registration. |
| 1011 | 64 | CISA MS.EXO.3.1v1; ASD ISM-0861 rev. 3 | DKIM for applicable sending domains. The catalogue gives ISM-0861 as "September 2022; December 2026 edition": which edition and revision is meant? |

Also answer:

- For each margin cited, what the margin actually says (paraphrase with margin number), and whether it makes the topic relevant without implying a prescription.
- Independence: do the cited CISA and ASD controls derive from each other or from the same Microsoft guidance? Unknown lineage is not independence.
- Should any of 1004–1007 be admitted now? For each, give the deciding fact. A withheld lead stays visible as an unadmitted lead.
