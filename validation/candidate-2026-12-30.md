# 30 December candidate acceptance checkpoint

Candidate only: CHFINMA 0.2.2-rc.6, Second Reading 0.8-preview.6 / catalogue 0.4.4. No new production release or independent endorsement is implied.

Local author checks performed against the published preview source tree plus candidate changes:

- PowerShell parser (66 files) and offline synthetic helper cases, including the revised 1001, 1003 and 1004 predicates: passed.
- Synthetic runtime acceptance summary, identity/digest and privacy regressions: passed (not a tenant run).
- Native Maester 3.0.0 scan: three valid packs, 44 exact test IDs, Low risk, no errors, warnings or findings. Candidate CHFINMA scan digest `sha256:3bb5ef76988f74f4b40aef3d66effdbaa0c203c9656ac8807707a39871cbca68`. Retest if the pack changes.
- CHBUND/CHFINMA generator reproduction, Workbench build and JavaScript parse: passed.
- GitHub Actions [run 52764988316](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/52764988316) passed all seven jobs at `297a7d6b3b5289c01fd099d19861d02e1187ea7c`, including pinned CHIKT generation, full schema validation, native scan and Chromium/Firefox/WebKit regressions. The subsequent documentation-only changes alter the CHFINMA pack digest; the native scan was repeated locally. Require green CI on the final candidate.
- Remaining: explicit versioned installation/lock verification after release with the normal trust policy. No tenant access or live revised-predicate execution performed. Earlier runtime evidence remains attributable only to the recorded versions.

The open-source community review policy is recorded in [ASSURANCE.md](../ASSURANCE.md). Do not equate synthetic fixtures, scan results, or subsequent absence of issue reports with regulatory conformity.
