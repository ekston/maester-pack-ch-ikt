# Swiss Maester evidence packs — implementation approach

> **Current decision, 30 December 2026:** [Release assurance and community review](ASSURANCE.md) supersedes the historical mandatory commissioned independent-review gate below. Historical checkpoints are preserved; author verification and transparent unresolved source limitations remain required. Do not wait for recruited reviewers or a minimum feedback count.

15 December 2026 | Working plan

## Objective

Build independent, versioned Maester packs that help Swiss organisations gather configuration evidence against specific Swiss sources. Publish an introductory article explaining what each source means, who it applies to, and how to interpret a result. Preserve the existing CH-IKT project and its evidence model.

## Delivery sequence

1. CH-BUND: AR009 main directive and annexes, E031, AR015 (type-1 overlay first). Start with exact testable settings and explicit manual evidence routes. Current initial scaffold: five checks.
2. CH-FINMA: identify in-scope entities and applicable versions of FINMA 2023/1 and 2018/3, classify regulatory outcomes and separate tenant observations from organisational obligations. Prefer reused tests; no assumption that a given configuration is required by FINMA without exact support.
3. CH-DSG: assess applicable DSG/DSV provisions and relevant security evidence, including logging conditions and legal scope. Do not equate configuration with lawful processing.
4. CH-SBA and CH-PRIVATIM: evaluate source applicability, licensing and incremental evidence value before creating further packs. Sector-specific ICT standards remain a separate decision.

## Common contract

Every catalogue item identifies document and version, clause, source URL and page, normative force, actor and applicability, assertion, evidence strength, read scope, prerequisites, expected values, handling of absent/ambiguous data, remediation, and limitations. Direct evidence addresses a specific requirement within a named scope, partial evidence supports only part, indicators are not coverage. No aggregate compliance percentage. Distinguish not applicable, not assessed, skipped, investigate, error, failed and passed. Never silently assume tenant type, identity population or an organisation's chosen threshold.

Automated tests collect evidence read-only. Prefer native Maester checks if their exact predicate matches; write custom checks only where a demonstrated gap exists. Keep source frameworks and pack versions independent, even when sharing a built-in check. Publish machine-readable catalogue, generated test help, coverage, manual evidence routes, install instructions, declared permissions, changelog, licence and validation record. Source reproduction only when licence permits; otherwise paraphrase and link.

## Release gates

- Source crosswalk and independent review; official originals prevail over summaries.
- Schema and PowerShell validation, fixture cases, installation and dev-tenant run; verify result semantics and least privilege.
- No package directory submission or blog publication until code and claims are reviewed. Use a separate repository per framework; release tags after evidence is captured.
- Track source versions; when changed, review mappings rather than silently upgrading.

## Decisions taken

CH-BUND first. Separate repository intended; no changes to CH-IKT. Start with a local, unpublished prototype, because a tenant run and new-repository creation are not available in this session. Five partial checks rather than inflated coverage. A nonmatching guest default or an enabled employee-prohibited method triggers investigation because scope may differ. Source precedence AR009 over AR015 for type-1 office automation; E031 usage matrix remains a separate evidence stream. Article will be introductory and link released packs only.

## Next milestone

Validate the five-test prototype in Maester 3.0. Review exact source inventory for AR009 and annexes, E031 and AR015 before expanding. Then produce FINMA mapping and revise the introductory article with verified release results.

## Revision: two assessment modes and admission gate (15 December 2026)

CH-IKT and CH-BUND prioritise source-aligned evidence of conformity with applicable measures or directives; a result still addresses only its stated scope. CH-FINMA, CH-DSG, CH-SBA and similar broad sources prioritise architectural guidance and a hardening ambition. Classify each individual control separately where the source is explicit. Never imply a whole-framework compliance verdict.

**Strict technical recommendations, conservative regulatory claims.** For derived settings require a documented regulatory outcome, at least two substantively corroborating recommendations from recognised sources meeting the auditable lineage rule below (at least one vendor-independent), scope alignment, proportionate rationale, alternatives, and a reliable evidence predicate. A second publisher alone is insufficient: review shared lineage before release. Product documentation establishes implementation, not an independent normative justification. A recommendation about a general goal does not corroborate an arbitrary numeric threshold. Keep source obligation, reference ambition, approved local policy and evidence strength as separate fields.

An advisory deviation is reported as Investigate, with the native verdict retained. Pass means a reference predicate matched; skip/error do not establish compliance or non-conformity. A local policy deviation is a different assessment and must not be inferred from a reference profile. No claim about empirical peer adoption without data.

Current increment: CH-FINMA 0.1.0 development scaffold, three reference controls (phishing-resistant MFA, legacy authentication, JIT privilege), a selected manual evidence crosswalk and three withheld proposals. FINMA 2018/3 remains pending. CH-BUND prototype unchanged and not released. Next milestone: independent source and runtime review of both packs, then extend crosswalks.

## Increment 0.3

CH-FINMA 0.2.0: four additional provisional wrappers for audit ingestion, forwarding and collaboration; seven total. Retention and DLP remain manual/hybrid; selected FINMA 2018/3 outsourcing evidence crosswalk added. CISA baseline renumbering documented. New service connections expand permission considerations; PnP may require write-capable permissions even though tests make no writes. Independence review and runtime validation are still release gates. CH-BUND unchanged.

## Companion: Assurance Workbench (v0.4 increment)

Use the Maester results JSON, not the presentation HTML, to import the technical snapshot. Combine it with a separately versioned, explicitly selected catalogue of manual/hybrid review prompts. Keep observed technical results, evidence outcomes, local policy and action status distinct. Support repeat import without resetting decisions. Scope to one tenant per portable project file. No central service or automatic upload in the prototype. See `workbench/README.md` for instructions and limitations.

The workbench is an adjunct to Maester and the packs, not a certification tool, immutable audit trail or replacement for the institution's evidence store. A later team edition would require explicit approval of hosting, access control, audit logging and collaboration design. First release gate: real report compatibility, independent source/ID review, privacy/security review and cross-browser tests.

## v0.5: validation and continuity of the companion

The Workbench is now 0.2 with explicitly pinned review IDs and migration from the 0.1 project catalogue. Reassessment includes overdue and due-review indicators, changed technical evidence, and reported pack versions. Decisions never become automatically invalid or accepted when a report changes. Upstream Maester parity fixtures expose non-unique and absent legacy custom test IDs; these rows are retained but excluded from decision linking. Regression tests cover projected upstream fixtures, preserved decisions, migration, and evidence acknowledgement. No tenant export or live PowerShell execution yet. The CH-BUND and CH-FINMA test catalogues are unchanged; do not expand the release claims before independent source and runtime validation. See `workbench/README.md` and `workbench/fixtures/README.md`.

## v0.6 release candidate

Pin Maester 3.0.0, correct manifest modules and metadata, replace the forwarding wrapper with guarded remote-domain collection, and make limitations of native predicates explicit. Workbench 0.3-rc.1 adds defensive input handling while retaining stable catalogue version 0.2.0. Structural schema-constraint, deterministic build and Chromium regression checks passed. PowerShell syntax/mock and live tenant checks, source independence review, real-export/desktop browser checks remain mandatory. See validation/README.md. Blog draft PR: https://github.com/ekston/blog/pull/87. New repositories cannot be created through the available GitHub connector; no stable public release has been made.

## v0.7 — least-privilege collaboration evidence

RC1 live run on 15 December 2026: 12 discovered, 4 passed, 6 investigated, 2 expected SharePoint skips, 0 errors. A subsequent read-only Graph request returned a recognised sharing ceiling. CH-FINMA RC2 removes PnP and uses the direct SharePoint tenant ceiling and the documented upper bound for OneDrive. The latter is inferred evidence only; more permissive bounds trigger manual review, not a detected deviation. Test IDs and reference objectives unchanged. Runtime retest, independent review, and framework integration remain open.

## v0.8 — consolidation decision

Use the existing CH-IKT repository as a monorepo staging target. Preserve the original v0.1.0 tag and pack identity; independent manifests, IDs, licensing and evidence semantics remain. Root contains shared tooling, with separate pack subdirectories. Repository migration branch holds the byte-identical CH-IKT tree from 12f460df806f5d0d05d53832938abaca79b92a5f. The overlay adds validated RCs and Workbench. CH-IKT help links must point to the preserved v0.1.0 tag or new subfolder after migration. Combined run 29 expected rows, with 1010 intentionally skipped or not run when local threshold unset; licence/permissions may create additional skips. Combined runtime, independent source review and release gating remain.

## Source-review refinement (16 December 2026)

Separate collection strength (direct read of a setting, inferred upper bound, policy metadata, incomplete/absent evidence) from normative link strength (direct clause evidence, partial, contextual indicator, unsupported). These dimensions are independent: a perfectly read tenant flag can be only an indicator of a governance outcome. A native Failed is a failed named technical predicate, not regulatory non-conformity. For unresolved applicability, alternative architectures or ambiguous evidence, use Investigate. Do not convert every technical failure mechanically or broaden a configuration observation into proof of effective enforcement. Recommendation lineage must be established at the specific assertion, not publisher level. Skipped means not assessed. The monorepo decision supersedes the historical separate-repository plan.

## Recommendation-level corroboration: owner decision (22 December 2026)

The owner approved an auditable lineage criterion superseding the requirement to prove independent development. For the same substantive recommendation and stated scope, verify exact editions and locators, separate issuers and independently published recommendations, and document searches for adoption or cross-citation of that recommendation. Disclose known shared upstream guidance and count a common line of recommendation only once. Absence of known cross-citation after documented review is not proof of historically independent development; record uncertainty rather than asserting it. Implementation examples, generic outcome statements, alternative thresholds and different populations must not be counted as exact normative corroboration without a justified scope derivation. At least two qualifying recommendations, one vendor-independent, remain required. Unresolved or unread evidence remains provisional or unadmitted. An independent human review records the disposition and any properly licensed source verification needed. No existing admission status changes automatically under the new rule.
