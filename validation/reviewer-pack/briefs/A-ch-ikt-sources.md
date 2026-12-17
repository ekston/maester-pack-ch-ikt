# Review brief A — CH-IKT sources and claims (26 IDs)

## Context

Swiss Maester is three community test packs for [Maester](https://maester.dev) 3.0.0 that read Microsoft 365 configuration and relate it to Swiss sources: CH-IKT (ICT minimum standard 2023), CH-BUND (federal M365 directives AR009 and its Annex 1) and CH-FINMA (FINMA Circular 2023/1). The packs are a preview, not a compliance assessment. A pass is technical evidence for one stated clause within one stated scope, never conformity.

**Your scope:** the 26 CH-IKT tests `MP.CHIKT.1001`–`1026`: measure mapping, claim strength, scope and the help wording. Code robustness is reviewed separately (brief D), but report any predicate defect you notice.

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

**1. A CSV** with exactly these columns, one row for each of `MP.CHIKT.1001`–`MP.CHIKT.1026`:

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

## Source

ICT minimum standard 2023 (IKT-Minimalstandard), May 2023 edition, published by BACS/BWL: <https://www.bacs.admin.ch/en/ict-minimum-standard>. It uses NIST CSF 1.1-style measure IDs such as `PR.AC-7`; it has 108 measures. The pack's framework file is `maester-pack-ch-ikt/tests/frameworks/ch-ikt-2023.json`; coverage is in `maester-pack-ch-ikt/docs/coverage.md`. The standard is a recommended standard, not a general legal obligation.

## Questions for every ID

1. Is the measure ID correct for the claimed clause, and does the help name the right part of it (the `clause` field)?
2. Does the predicate support the stated part of the measure within the stated scope, and nothing more? Is "partial" the right strength, or should it be an indicator?
3. Does the help state what a pass does not show, and how Skipped, Investigate, Failed and Error should be read?

## Specific points

| IDs | Measure | Check |
|---|---|---|
| 1001–1004, 1009 | PR.AC-7 | Authentication commensurate with risk. 1004 combines sign-in and user risk policies (CIS 5.2.2.6/7). 1009 reads SMS/voice only from the migrated authentication methods policy; email OTP was removed from its claim. Is PR.AC-7 the right home for each? |
| 1005 (partial), 1006 (indicator) | PR.AC-4 | Least privilege via PIM activation and fine-grained admin roles. Is 1006 correctly an indicator? Does 1005's empty-result handling avoid a pass when PIM data is absent? |
| 1007, 1008 | PR.AC-3 | Managed device required, device-code flow blocked. Is PR.AC-3 (remote access) a defensible mapping, or is PR.AC-7 or PR.AC-1 better? |
| 1010 | PR.AC-1 | Inactive accounts. Uses the organisation's `Chikt.InactiveDays` setting with no default and skips without it. Is skipping the right behaviour? |
| 1011 | PR.AC-6 | Sign-in blocked for all *returned* shared mailbox accounts. Does "returned" make inventory incompleteness visible enough? Is PR.AC-6 (identities bound to credentials) the right measure? |
| 1012 | PR.PT-1 | Unified audit (CIS 3.1.1) and mailbox auditing (CISA EXO 13.1). CIS notes the audit flag reads False if Security & Compliance PowerShell is imported after Exchange Online; the manifest lists SecurityCompliance. Is a false Failed possible under Maester 3.0.0's connection order? |
| 1013, 1023, 1024, 1017 | PR.DS-1, DE.CM-4, PR.IP-12 | Intune policy *configured* is not policy deployed or devices compliant. Does each help make that clear? Is 1013 rightly partial while 1017 is an indicator? |
| 1014 (indicator), 1015, 1022 | DE.CM-4 | 1014 was demoted to indicator: the attachment filter and quarantine checks do not show malware detection and can pass an empty collection. 1015 checks the highest-priority Safe Attachments policy only. 1022 isolates collaboration Safe Attachments from Safe Documents. Are the strengths right? |
| 1016 (indicator) | DE.CM-7 | User consent restriction. Prevention does not establish detection, hence indicator. Must use identical semantics to `MP.CHFINMA.1008`. |
| 1018–1021 | PR.DS-5, PR.DS-1 | Targeted iOS/Android app protection (MAM) data transfer and encryption. Requires explicit, consistent assignment signals and explicit settings, including the Android encryption waiver. Positive populated cases were only exercised synthetically. Is "matching targeted policy exists" a sufficient partial claim? |
| 1025, 1026 (indicators) | PR.DS-5 | DLP policy presence. Presence is not effectiveness; confirm indicator status. |

Confirm that the six indicators (1006, 1014, 1016, 1017, 1025, 1026) carry no `Control` mapping and are excluded from the "9 of 108 measures" count, and that the count is still correct.
