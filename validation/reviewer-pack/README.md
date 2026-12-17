# Reviewer pack — targeted re-review of 44 test IDs

17 December 2026. For an independent reviewer of the three Swiss Maester packs. Nothing here is a compliance claim.

## What to review

Pack code is frozen at [e403c97](https://github.com/ekston/maester-pack-ch-ikt/tree/e403c971f5ff7eea59d3b0cec92d7981a8d421d0): CH-IKT 0.1.2-rc.5 (26 IDs), CH-BUND 0.1.2-rc.3 (7), CH-FINMA 0.2.2-rc.2 (11), Maester 3.0.0 exact. Review the source archive of the commit that adds this folder. Its pack folders match e403c97 except one CH-IKT changelog entry. Do not review a moving branch.

Read in this order:

1. [Reviewer brief](../independent-review.md), especially *Final targeted re-review*.
2. [Review reconciliation](../review-reconciliation.md): what earlier reviews found and what changed.
3. [RC5 runtime acceptance](../runtime-acceptance-rc5-2026-12-16.md) and [federal source verification](../federal-source-verification-2026-12-16.md).
4. For CH-FINMA 1004–1007, the [author-side CIS v7.0.0 cross-check](../cis-m365-v7-crosscheck-2026-12-17.md). Verify it against your own licensed copy.

[review-register.json](../review-register.json) was prepared at 321e3ee, before RC5. Treat it as history and do not record decisions in it.

Scoped briefs, each self-contained and pinned to d18dee6: [A CH-IKT sources](briefs/A-ch-ikt-sources.md), [B CH-BUND sources](briefs/B-ch-bund-sources.md), [C CH-FINMA sources](briefs/C-ch-finma-sources.md), [D predicate code](briefs/D-predicate-code.md). All return the same CSV columns. For smaller agents, [light briefs](briefs/light/) hold the facts inline with pinned public links, and split the code review per pack. `python3 validation/reviewer-pack/build_briefs.py --zip OUTDIR` regenerates them and builds self-contained zip bundles for capable agents; keep the zips out of the repository.

## Checklist

[checklist.csv](checklist.csv) has one row per test ID, with the claim class, source locator, built-in checks, help file and what changed since the register. Read each row's help file and test at the frozen commit, not the summary.

**Priority 1 (27 rows)** covers the tests and help changed in RC5, every predicate behind the CA/PIM scope guard, CH-BUND 1003–1005 and the four CH-FINMA evidence leads (1004–1007). **Priority 2 (17 rows)** needs a decision too, usually a reconfirmation.

- **Decision:** accept as scoped, revise, demote to indicator or manual, or withhold. A blank decision means unreviewed.
- **Verified columns:** yes, no or n.a. Answer *no* when you could not check, and say why under Reason.
- **Source locator:** edition, clause or margin, page, and URL. For CIS, the benchmark edition and recommendation number from the official licensed document. Do not paste licensed CIS text beyond short excerpts.
- **Proposed change:** the exact wording or predicate change, if any.

Use no tenant data, reports or screenshots.

## Return

Send back the completed CSV and a short blocker list in three groups: publication blockers, limitations acceptable in a labelled preview, optional improvements. Give your name, role and date. State any involvement in writing the packs. AI-assisted output can support a review but is not recorded as independent sign-off.

## After return

The maintainer transcribes the decisions into the review register, batches accepted changes into the final release candidate and re-runs all gates on the frozen release commit. A withheld CH-FINMA evidence lead stays an unadmitted lead in the preview.

To regenerate the checklist from the pack catalogues: `python3 validation/reviewer-pack/build.py`.
