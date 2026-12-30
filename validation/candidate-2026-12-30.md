# 30 December candidate acceptance checkpoint

Candidate only: CHFINMA 0.2.2-rc.6, Second Reading 0.8-preview.6 / catalogue 0.4.4. No new production release or independent endorsement is implied.

Local author checks performed against the published preview source tree plus candidate changes:

- PowerShell parser (66 files) and offline synthetic helper cases, including the revised 1001, 1003 and 1004 predicates: passed.
- Synthetic runtime acceptance summary, identity/digest and privacy regressions: passed (not a tenant run).
- Native Maester 3.0.0 scan: three valid packs, 44 exact test IDs, Low risk, no errors, warnings or findings. Candidate CHFINMA scan digest `sha256:b023dff3f1fde5edf606ce85aaa2c2ef686871b34879d9def79cf8e0e68775fe`. Retest if the pack changes.
- CHBUND/CHFINMA generator reproduction, Workbench build and JavaScript parse: passed.
- Remaining: pinned upstream CHIKT generation, full schema validation and real Chromium/Firefox/WebKit regressions in GitHub Actions; explicit versioned installation/lock verification after release with the normal trust policy. No tenant access or live revised-predicate execution performed. Earlier runtime evidence remains attributable only to the recorded versions.

The open-source community review policy is recorded in [ASSURANCE.md](../ASSURANCE.md). Do not equate synthetic fixtures, scan results, or subsequent absence of issue reports with regulatory conformity.
