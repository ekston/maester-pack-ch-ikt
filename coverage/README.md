# Expansion and evidence admission — working catalogue

15 December 2026 · Maester 3.0.0 · **Research queue; selected candidates implemented in CH-IKT RC, not independently accepted.**

This is a source-led work queue, not a benchmark, control verdict or maturity score. It is deliberately separate from released pack manifests and the Workbench assessment catalogue. The three packs now contain 44 test IDs. The BACS ledger enumerates all 108 measures; 9 currently have scoped mapped tests (20 test IDs), 6 tests are indicators. A candidate or an existing mapping is not evidence that a measure is satisfied. All ledger assessments default to not-assessed.

## Admission process

1. Verify the precise source clause, applicable population and normative force. BACS is a general recommendation, not a blanket legal obligation. For federal directives distinguish MUST, SHOULD and permitted alternatives. FINMA references remain advisory until two genuinely independent recognised sources, including a vendor-independent source, support the specific ambition; establish provenance, relevance and proportionality.
2. Inspect pinned Maester 3.0.0 implementation, not just title. Identify exact observed fields, scope, policy precedence, missing data, licence and service prerequisites. Keep the upstream test's exact ID (and any parent ID for family rows). Test error, skip, empty, positive and negative paths. A skipped or NotRun result is no evidence.
3. Reuse one technical observation across several frameworks without counting it multiple times. Do not treat different tests with overlapping names as interchangeable: compare predicates. Keep actual setting, local policy, source clause, reference ambition, technical verdict and human decision separate. No tenant writes.
4. If no trustworthy predicate exists, retain a manual/hybrid action instead. Require approved scope, documentary evidence, owner and review date. Evidence of policy existence does not prove enforcement or effectiveness.
5. Implement provisional mappings in an RC when the primary source and pinned predicate support them; admit to stable only after independent review, update the Workbench catalogue and run regressions. Do not silently alter historical IDs or promote a candidate on the strength of a green result.

## Files

- `candidates.json`: 27 provisional evidence routes; IDs are work queue IDs, not runnable Maester tests. Seven research routes now link to eleven implemented RC checks; the remaining research and independent review gates are retained. Source links and candidate-specific gaps are provided. BACS pages 21, 23, 24, 26, 28 refer to printed pages of the May 2023 English standard. German authoritative text and the exact cited predicate require review. For Annex 2, extracted text was available but page-image verification failed; verify the current approved edition before admission. FINMA margin references and source independence are unverified candidates, not findings.
- `ch-ikt-ledger.json`: all 108 measure IDs, existing mappings and candidate links. No inference that a measure without a mapping is out of scope. A full clause-by-clause review remains outstanding.

## Suggested first tranche

Prioritise DLP and mobile data boundaries, endpoint and mobile malware, application consent/least privilege, logging, and the explicit federal Power BI and connector requirements. The CH-IKT DE.CM-7 app consent mapping has been downgraded to indicator because prevention alone is not continuous detection. Similarly revisit PR.IP-12 and baseline indicators. The Workbench should ultimately expose admitted evidence links and clearly separate not assessed from unsupported, skipped, not applicable and accepted alternative.

## Running full Maester

`Invoke-Maester -Pack CHIKT, CHBUND, CHFINMA -OutputFolder ./full-assessment -PassThru`

No requirement to connect additional services merely to make the run green. Inspect permissions and approval before connecting Teams, Purview, Fabric, or SharePoint; use Graph read-only alternatives where possible. Reports are internal; never commit a tenant report or raw findings to this repository. Only public check IDs and provisional mappings appear here.

The B2B Direct Connect checks (CHBUND.1006/1007), device-code block (CHFINMA.1009), and trusted registration (CHFINMA.1010) extend the baseline beyond the original 27 candidate routes. No additional Graph scopes are required for the new FINMA or BUND checks. The Defender policy checks require both device inventory and configuration read scopes. Native Defender device-count helper can turn a collection problem into a skipped check; inspect the reason and validate connectivity.

Independent review correction: 1014 now indicator; 1009 remapped to PR.AC-7. 44 total IDs unchanged. See validation/review-reconciliation.md.
