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

## Corrective CHFINMA rc.7 / Second Reading 0.8-preview.7 (catalogue 0.4.5)

Operator's privacy-filtered rc.6 acceptance at `8cd8057401f644d2292b2611f75d2d9a230927dd` matched all expected versions, scan/installed digests and 44 exact test IDs; the only failed acceptance criterion was one CHFINMA Error, identified as `MP.CHFINMA.1003` (`TestError`). No NotRun or unknown verdicts. The other 43 observations are not a compliance finding.

Reproduced a concrete `CommandNotFoundException` in 1003 offline using the real pinned Maester 3.0.0 module and synthetic Graph reads. The upstream emergency-account resolver is private, not exported to external packs; the earlier synthetic mock concealed this dependency. The correction resolves individual declared users via exported read-only Graph commands by exact ID or UPN. Groups do not establish individual exceptions; ambiguous, missing, malformed or inaccessible declarations require manual review. No intent, source classification, or test IDs changed.

The revised external-module synthetic regression, native scan (all 44 IDs, valid, Low risk, no warnings/findings), and offline tests passed locally. CHFINMA rc.7 scan digest `sha256:69042f838d1f91bbbc7f2f9b56d81050af420475a5e7886f2647c23d2edffb77`. Require final green CI and corrected installed/runtime acceptance; do not assume the rc.6 user-side error is fixed until rerun. CHIKT/CHBUND content and digests remain unchanged. No raw tenant data used in diagnosis.

## Final operator acceptance — 30 December 2026

The operator supplied the allowlisted acceptance summary for `d1407d02cd28fbbe61db201893e612e1d21c98a8`: all nine runtime checks passed, all three installed versions/digests matched, 44 exact expected IDs, zero Error and zero NotRun. This establishes scoped technical execution only. [All seven CI jobs](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/52781158926) passed at the same commit. The operator subsequently confirmed local Second Reading import of the new report, project export and reopen/restore. No raw tenant report or project export was shared.

The only subsequent user-requested adjustment is the visible header wording, “Companion for Swiss Maester”, with aligned README wording. No pack, catalogue, import/export, storage or predicate changes; prior digest and operator acceptance remain applicable to their unchanged functionality. Require final CI; publish a distinct immutable preview and verify named-tag remote installs after the normal trust-policy cooldown.
