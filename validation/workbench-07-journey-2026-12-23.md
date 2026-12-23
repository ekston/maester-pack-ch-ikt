# Workbench 0.7 journey revision — 23 December 2026

**Development candidate; not a release or stable admission.** Branch based on documentation checkpoint `69b2b42346e5a5cf90249fee0a6b5faddddd0e7b`, whose tested runtime baseline is `6acf9e939dde24429da291c16ccd69cf3b9cb9d1`. PR #6 remains the unchanged, technically accepted pack/0.6-rc.4 candidate.

## User-facing changes

- Root README leads with purpose and applicability, Maester 3.0.0 installation, exact output file, interpreting verdicts/classification, optional local companion, and follow-up. Maintainer history remains accessible at exact former README and validation records. No new published tag or stable/admitted claims.
- Workbench sidebar navigation, first-use Overview and priority queue derived from existing records/links, compact project/profile/storage controls, separate Help and source context. Rename/design remains provisional.
- Evidence and test follow-up inspectors embedded beside the list, stacked in narrow windows, with linked observations and contextual reference pointers; row selection, draft discard guard, source text, explicit edit and save. Untouched prompts are not counted as recorded active actions. CSV preserves schema and filter contract, using Not recorded instead of an implicit Open for untouched tasks.
- Acknowledgement is explicit, not implied by saving an unrelated field. Older records retain their existing signatures and dates. Scope/applicability, alternative rationale, task status, imported observations and evidence outcomes remain distinct. Guards block exporting an unapplied draft as though it were saved.

## Preservation and tests

The three pack trees, manifests, IDs, digest inputs, 65 prompt IDs, catalogue 0.4.3, project schema v1, storage key, parser/sanitisation, migration, imported verdicts, tenant separation and privacy boundary are unchanged. No tenant calls or report collected. The generated standalone app retains the restrictive CSP and no automatic network requests.

Locally: deterministic build with all 44 linked IDs and 65 review IDs, JavaScript syntax and all browser-test Python sources parsed. Exact base Workbench sources matched GitHub blob hashes; local recursive file comparison showed changes only to README, Workbench source/generated output, two intentional acknowledgement-test adaptations, new journey test, and CI workflow (plus this record). Local browser execution was attempted via a separate headless browser profile but terminated before rendering; cross-browser verification therefore remains CI-dependent. No claim of actual new local desktop acceptance yet.

Existing browser fixtures remain, with regression/storage tests explicitly acknowledging only where the earlier test premise was an acknowledged snapshot. The new three-engine journey test checks first-use guidance, scope and priority semantics, persistent inspector, narrow view, cancelled navigation, draft export guard, explicit unchanged acknowledgement across owner-only edits, immutable imported verdicts and linked-review navigation. CI must pass all seven jobs before acceptance. Conduct a scoped actual local check with the already available private RC5 report and backup, not a fresh tenant run, if the new application is to replace 0.6-rc.4.
