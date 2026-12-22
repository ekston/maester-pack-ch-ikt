# Targeted independent review — FINMA owner-review batch

**Candidate:** commit `f0f49f5bb5fd9bf7772d5679f3ff2195bfb55d3e` (CH-FINMA 0.2.2-rc.4; Workbench catalogue 0.4.2; Maester 3.0.0). Compare against `7c7202e63f5fae29bbd04db1f399802dfdafa39a`. All eleven owner decisions are in [the decision register](finma-owner-admission-review.md); nine scoped approvals and two revisions, not independent admission. The six provisional reference ambitions and five unadmitted evidence leads remain unchanged as classifications.

Do not start another 44-ID review from scratch. Review the **delta** and outstanding admission gates; do not treat earlier independent reviews, owner approval or successful runtime as proof of source independence. Use independent reviewers with relevant identity/M365 architecture and assurance experience. An AI-assisted source review needs a reasoning model and Internet access to verify exact editions and lineage; a licensed CIS benchmark reader is required for authoritative CIS clause verification. A technical review can be based on pinned source and synthetic data, with PowerShell 7 and Maester 3.0.0 if executing native tests. No tenant report, credentials or customer data are required.

## Source admission (all eleven CHFINMA rows)

Read the candidate `maester-pack-ch-finma/tools/catalogue.json`, generated help, owner register and source-acceptance ledger. For each ID:

1. Confirm the FINMA margin locator and its applicability (including category 4/5 carve-outs); classify regulatory relevance separately from technical recommendation.
2. Open the exact source edition and clause; verify each additional source's stated support, scope and exceptions, not just its title. Distinguish supporting implementation guidance from normative recommendations. Where a historical source predates another, establish whether the recommendations have shared lineage or cite common guidance; chronology alone is insufficient. Count common-lineage sources once.
3. Independently verify the CIS v7.0.0 clauses where relevant using a properly licensed copy; provide clause identifiers, a paraphrased scope and verdict, not restricted benchmark text. Note any inability to inspect an exact edition instead of asserting confirmation. CIS 1005 is contextual only; 1007's inference is not the same as a direct OneDrive property.
4. Judge the scoped ambition and alternatives, not an implied FINMA obligation. Decide **admit as scoped / revise / remain provisional or unadmitted**. State blockers, evidence links and whether licensed or visual verification was performed.

Pay particular attention to the narrower 1007 ambition (ASD and Canadian playbook; Canada cites CIS), 1010 managed-device implementation versus controlled strong-authentication/TAP/recovery alternatives, 1004 audit flag versus operational effectiveness, and 1011 Exchange configuration versus end-to-end DNS and DMARC alignment.

## Predicate and hybrid-evidence delta (1007, 1010)

Use the pinned native CIS registration test in Maester commit `c176c6631ed37fcd3bfbc8ae2182d45a05888a3c`. Compare the two changed helpers, wrapper, offline mocks, Workbench template/catalogue and browser tests.

- 1007: all four known sharingCapability values; only disabled supports internal-only via documented inferred bound. Other known values Investigate, not a detected OneDrive deviation. Missing/malformed evidence or collection errors never pass. Confirm 1006 is unchanged and no additional permissions are requested. Direct OneDrive evidence and approved exceptions are manual decisions.
- 1010: compliant-only OR, compliant-or-hybrid-joined, OR with other built-in or non-built-in grants (terms, custom factors, strength, unknown populated fields), exclusions/filters/additional conditions, invalid/missing inventory and misleading names. Stronger AND and legitimate strong-authentication/TAP workflows can be valid alternatives but must not be automatically marked Passed by this native comparator. Inspect actual onboarding/recovery caveats, scope, and the handling of multiple policies. No tenant modifications to force a verdict.
- Workbench: old/unknown pack versions cannot count as evidence of the revised predicate; imported verdicts remain as reported; direct evidence, scope, rationale and alternatives are separate manual records. Migrating 0.4.0/0.4.1 projects must retain records, decisions and run history. Confirm no new uploads, external requests, or tenant writes.
- Review CI and native scan results at the candidate commit; distinguish synthetic exercise from live positive/negative-path coverage.

## Return

Provide one row per FINMA ID: ID, source edition/locator verified?, margin verified?, independently supported recommendation and scope?, predicate/limits, classification decision, remaining blocker, source links, reviewer and date. Include contradictory or unread evidence explicitly. For the changed predicates add concrete adversarial cases and their observed/expected verdict. Do not disclose licensed material, private tenant data or unnecessary reviewer/model identifiers in committed repository artefacts.
