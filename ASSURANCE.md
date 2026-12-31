# Release assurance and community review

**Current policy — owner decision, 30 December 2026.** This supersedes the earlier mandatory commissioned independent-review release gate. The objective is a self-contained, testable open-source project, not a certification exercise.

## What publication means

- The maintainer checks source editions, exact locators, recommendation scope/lineage, applicability, architecture rationale, alternatives, read-only permissions and evidence semantics. Keep the existing recommendation-level corroboration criterion (two substantive recommendations, at least one vendor-independent; count shared lineage once). Unresolved evidence remains provisional or an unadmitted evidence lead, not an independently validated reference ambition.
- Test changes reproducibly: deterministic generation, PowerShell mocks including positive/adversarial cases, native Maester 3.0.0 pack scan and exact IDs, release installation verification, Workbench browser/security/privacy checks. Record what was actually exercised, what was synthetic, and what remains untested in a real tenant. Existing acceptance records apply only to their stated versions/digests; do not change tenant settings solely to exercise a test.
- Publish a versioned release when the maintainer's checks are satisfactory for its declared scope and maturity. Do not wait for recruited reviewers, a quota of feedback or an external endorsement. Known correctness, security, privacy, or unaddressed release-test failures are still release blockers. Use an explicit RC when validation remains scoped; a 1.0 is a maintainer readiness decision rather than proof of complete coverage.
- The source register must distinguish author verification, substantive corroboration versus unresolved lineage, and actual community confirmation. No independent verification claim until there is independent evidence. No FINMA conformity claim or certification. Neither a pass nor an absence of issue reports proves effective control operation.

## Community participation

Real-world users can challenge a configuration result, source interpretation, scope, or missing evidence through [GitHub issues](https://github.com/ekston/maester-pack-ch-ikt/issues/new/choose). Report the exact pack and Maester version, test ID, minimally described fictional/sanitised configuration, expected and observed result, reproducible steps and relevant official source. Include whether the finding is based on actual usage or a synthetic example.

Never attach an actual Maester JSON/HTML export, assessment project, tenant identifiers, account names, tokens, tenant-specific policy details or business data. Use a small synthetic reproduction instead. For a vulnerability or potential data leak, do not publish exploit details or sensitive evidence; request a private disclosure channel from the maintainer.

Maintainers triage technical defects, source/architectural challenges, and environment/permission cases separately; document evidence and dispositions, revise affected predicates or classification with regressions, and publish new immutable versions. Community findings are valuable ongoing assurance, not a gate requiring an arbitrary number of participants.

## Current candidate

CHFINMA 0.2.2-rc.7 and Second Reading 0.8-preview.7 / catalogue 0.4.5 implement the [30 December owner decision](validation/finma-owner-review-2026-12-30.md). CHIKT and CHBUND remain unchanged. Six provisional reference ambitions and five unadmitted evidence leads remain; no source admission is silently promoted. The [RC2 preview](https://github.com/ekston/maester-pack-ch-ikt/releases/tag/swiss-maester-v0.9.0-rc.2) is published; preserve the tag. Scoped acceptance is documented in the [30 December checkpoint](validation/candidate-2026-12-30.md). Use the explicit reviewed release rather than a moving branch. Normal-trust remote installation, stable-release approval and index listing remain open; see [1.0 release preparation](RELEASE-PREPARATION-1.0.md).
