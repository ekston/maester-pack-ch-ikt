# Independent reviewer brief

Review the commit-pinned source of all three Swiss Maester packs. Act as a sceptical senior M365 security architect and Swiss regulatory specialist. Do not approve on the basis of a green CI or tenant result. Use the authoritative source text, official benchmark editions, and pinned Maester 3.0.0 implementations. No tenant report or actual tenant access is necessary for source review. Do not reproduce licensed CIS benchmark text beyond permitted excerpts.

## Review deliverable

For each of 44 test IDs, return: ID; source edition and clause; applicable population; normative force (binding within scope, recommendation, derived ambition, indicator); native or local predicate; evidence strength; pass/failure/skip/error caveats; relevant alternative; review decision (accept as scoped, revise, demote to indicator/manual, withhold); reason and source link.

For CH-IKT, inspect the 108-measure ledger and check that indicators are excluded. A mapped test is not measure satisfaction. For CH-BUND, verify AR009 and Annex 1 German text, including B2B Direct Connect direction, partner inheritance, and exact policy scope. For FINMA, confirm each margin and exemption, whether it is relevant to the ambition, and two independent internationally recognised recommendations at the asserted specificity. Explicitly investigate source lineage for 1004–1007 and verify the official licensed CIS clauses. Microsoft implementation guidance is not normative corroboration. Unknown lineage is not evidence of independence. If insufficient, withhold stable automated admission and retain a manual/hybrid evidence lead.

Test the evidence predicate against omitted, unknown, empty, malformed, duplicated, excluded, and alternate-policy scenarios. Verify no tenant writes, no unlisted network calls, correct permissions and service applicability. Check overlap between packs and that 1016/1008 share identical collection semantics. Confirm technical evidence, reference ambition, local policy and reviewer decision remain distinct.

Return a prioritised blocker list with precise proposed changes; separate publication blockers, limitations acceptable in a labelled preview, and optional improvements. Record reviewer and date. Do not publish or modify the tenant.

Use [review-register.json](review-register.json) for the prepopulated 44 records and record decisions without changing the underlying evidence claims. See the [author review checkpoint](author-review-checkpoint.md) for the code/source freeze and limitations.
