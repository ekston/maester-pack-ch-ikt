# FINMA owner-batch review reconciliation — 22 December 2026

Reviewed source candidate: `f0f49f5bb5fd9bf7772d5679f3ff2195bfb55d3e`; comparison `7c7202e63f5fae29bbd04db1f399802dfdafa39a`; pinned Maester 3.0.0 (`c176c6631ed37fcd3bfbc8ae2182d45a05888a3c`). Three separate AI-assisted delta reviews received. They are not human sign-offs and none had licensed CIS access. The original [brief](finma-owner-batch-review-brief.md) and [owner decisions](finma-owner-admission-review.md) remain historical. The RC4 digest-based installed and Workbench acceptance records remain valid for RC4, not for the correction.

## Disposition

| Finding | Review agreement | Corrective RC5 decision |
|---|---|---|
| 1010 rejects documented Graph metadata | A/B/C, independently reproduced | Accept only the exact documented `authenticationStrength@odata.context` property (not a wildcard); real populated strength and unknown grant fields still trigger review. Add positive and negative fixtures. Microsoft beta [list policies example](https://learn.microsoft.com/en-us/graph/api/conditionalaccessroot-list-policies?view=graph-rest-beta). |
| 1010 unknown nested/parent scope | A/B/C; policy-level from B | Require review for populated unknown policy, user and application fields; enforce explicit all client types and review service-principal risk conditions. Tested with synthetic Graph objects. |
| Emergency access and multiple registration policies | A/B/C | Retain conservative Investigate. Explain approved exclusions must not be removed to force a pass; multiple enabled registration policies may strengthen protection. Not an effective-policy simulator. |
| 1007 comparison/evidence | A/B/C | Preserve the inferred Graph upper-bound read, versioned under the same ID; change comparison to native CIS.M365.7.2.4, recommend separately authorised direct OneDrive evidence (or admin-centre slider). No extra connection or pack permission. Governed external collaboration may leave the inference inconclusive. |
| 1006 source wording | A/B/C | No-Anyone threshold is a derived floor, not claim that every source endorses authenticated new guests. Record contradictory ASD design statements and label Blueprint configuration as implementation context, not another normative source. |
| Workbench stale warning and provenance | A/C (B verified migration) | Look at run that last observed the test; export carries same notice. Require exact pack ID, code, version and Ready status; migration from 0.4.2 remains supported. Separate installed RC4 baseline from candidate RC5 metadata. |
| Source and margin evidence | A/B/C | B visually checked printed numbers on a mirror and C on FINMA PDF; C checked carve-out text in a separate copy. All cited locators were found correct by reviewers. Do not assert a fresh maintainer legal review. Consider proposed mn.75/79 additions separately rather than changing applicability on secondary review alone. |
| Source independence | A/B/C | Owner approved an auditable lineage criterion 22 Dec: separate issuers, independently published substantive recommendations, no known adoption/cross-citation for that recommendation after review, disclose/count common upstream once, unresolved stays provisional/unadmitted. See APPROACH.md. Not proof of independent development; no automatic admissions. |

## Source review outcome (no promotion)

| IDs | Reconciliation |
|---|---|
| 1001 | Retain provisional. Source support credible; native strength display-name positive path remains open. |
| 1002, 1003 | Retain provisional. Source scope substantively supported; common vendor influence for 1002 and JIT/emergency/PAM exclusions remain explicit. Complete lineage review under new criterion and human sign-off. |
| 1004 | Unadmitted: audit prerequisite is implementation guidance; independent licensed CIS confirmation and EXO-qualified/event arrival evidence remain. |
| 1005 | Unadmitted: default remote domain implementation versus approved exceptions, second qualifying recommendation missing. |
| 1006, 1007 | Unadmitted: stricter source-derived floor versus exact threshold; source contradictions and CIS/Canada shared lineage, licensed review. Optional direct OneDrive evidence remains manual. |
| 1008 | Unadmitted: CISA permits the restricted low-risk alternative; two ASD publications count as one issuer. Do not treat an offered strict option as a requirement. |
| 1009 | Retain provisional; prioritise a scoped admission review under revised criterion (strongest corroboration), with sign-in/exception evidence. |
| 1010 | Retain provisional, corrected predicate. CISA supports the managed-device method; broader trusted-registration objective can be supported with different methods, not a device mandate. Live positive path/onboarding separate. |
| 1011 | Retain provisional; CISA/ASD potentially share NIST guidance, UK NCSC separate line to review, Swiss NCSC sender verification contextual only. End-to-end evidence remains manual. |

## Local validation before branch update

- Original RC4 and corrective RC5 registration helpers compared against synthetic native Maester registration test: documented annotation positive paths now pass, actual alternate strength stays Investigate, unknown policy/users/applications scope returns Investigate; malformed client-app scope, an emergency exclusion and OR terms of use still Investigate.
- 1007/1006 four known sharing ceiling cases reproduced; thresholds and no-tenant-read dependencies unchanged from RC4.
- 63 PowerShell files parsed and offline mocks passed; all 14 synthetic acceptance-summary/privacy cases passed. Native Maester 3.0.0 scan: 44 exact IDs, Low risk, all valid, no errors, warnings or findings. CHIKT and CHBUND digests unchanged; RC5 FINMA digest `sha256:bca6b02fed32599a50ac2f88aef1ca5c36d2b4a3bbef5b601d2560eafb49c991` after pack documentation edits.
- Deterministic FINMA and Workbench generation performed (65 prompts, 44 IDs). JavaScript predicate-warning logic tested under Node; Python browser tests syntax-checked. New file-URL browser fixtures added for stale warning, export, migration and invalid pack provenance; real browser suite, schema dependency and pinned CH-IKT Git checkout generation deferred to CI. No live tenant calls made for reconciliation.
- RC4 installed acceptance proved execution, not all positive paths. RC5 needs its own CI/native scan and fresh operator-authorised installed run and scoped desktop Workbench acceptance. No tenant controls or permissions may be changed to obtain a pass.

The original report is private, and this record contains no tenant data. No merge, public release, registry listing or compliance assertion authorised.
