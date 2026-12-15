# Expansion and evidence admission — working catalogue

15 December 2026 · Maester 3.0.0 · **Research only; no new tests admitted.**

This is a source-led work queue, not a benchmark, control verdict or maturity score. It is deliberately separate from released pack manifests and the Workbench assessment catalogue. The existing three packs retain 29 test IDs. The BACS ledger enumerates all 108 measures from the existing framework; 9 currently have scoped mapped tests (15 test IDs), 2 tests are indicators. A candidate or an existing mapping is not evidence that a measure is satisfied. All ledger assessments default to not-assessed.

## Admission process

1. Verify the precise source clause, applicable population and normative force. BACS is a general recommendation, not a blanket legal obligation. For federal directives distinguish MUST, SHOULD and permitted alternatives. FINMA references remain advisory until two genuinely independent recognised sources, including a vendor-independent source, support the specific ambition; establish provenance, relevance and proportionality.
2. Inspect pinned Maester 3.0.0 implementation, not just title. Identify exact observed fields, scope, policy precedence, missing data, licence and service prerequisites. Keep the upstream test's exact ID (and any parent ID for family rows). Test error, skip, empty, positive and negative paths. A skipped or NotRun result is no evidence.
3. Reuse one technical observation across several frameworks without counting it multiple times. Do not treat different tests with overlapping names as interchangeable: compare predicates. Keep actual setting, local policy, source clause, reference ambition, technical verdict and human decision separate. No tenant writes.
4. If no trustworthy predicate exists, retain a manual/hybrid action instead. Require approved scope, documentary evidence, owner and review date. Evidence of policy existence does not prove enforcement or effectiveness.
5. Admit only after independent review, then add a stable pack mapping/test if needed, update Workbench catalogue and run regressions. Do not silently alter historical IDs or promote a candidate on the strength of a green result.

## Files

- `candidates.json`: 27 provisional evidence routes; IDs are work queue IDs, not runnable Maester tests. Source links and candidate-specific gaps are provided. BACS pages 21, 23, 24, 26, 28 refer to printed pages of the May 2023 English standard. German authoritative text and the exact cited predicate require review. For Annex 2, extracted text was available but page-image verification failed; verify the current approved edition before admission. FINMA margin references and source independence are unverified candidates, not findings.
- `ch-ikt-ledger.json`: all 108 measure IDs, existing mappings and candidate links. No inference that a measure without a mapping is out of scope. A full clause-by-clause review remains outstanding.

## Suggested first tranche

Prioritise DLP and mobile data boundaries, endpoint and mobile malware, application consent/least privilege, logging, and the explicit federal Power BI and connector requirements. Review the existing CH-IKT DE.CM-7 app consent mapping: prevention alone is not continuous detection, so downgrade or replace its evidence classification if the source/predicate review confirms the mismatch. Similarly revisit PR.IP-12 and baseline indicators. The Workbench should ultimately expose admitted evidence links and clearly separate not assessed from unsupported, skipped, not applicable and accepted alternative.

## Running full Maester

`Invoke-Maester -Pack CHIKT, CHBUND, CHFINMA -OutputFolder ./full-assessment -PassThru`

No requirement to connect additional services merely to make the run green. Inspect permissions and approval before connecting Teams, Purview, Fabric, or SharePoint; use Graph read-only alternatives where possible. Reports are internal; never commit a tenant report or raw findings to this repository. Only public check IDs and provisional mappings appear here.
