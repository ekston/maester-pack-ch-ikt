# Installed runtime acceptance after the pre-listing batch — 21 December 2026

Pack content: `main` at [48a39c2](https://github.com/ekston/maester-pack-ch-ikt/tree/48a39c20aa5f79a5b83006dbda105a027e15a59d) (PR 4). Pack directories are unchanged from there to bdba379. Combined installed run at 12:25 CET, Maester 3.0.0, PowerShell 7.7.0, macOS, Graph and Exchange Online connected, 32.6 seconds.

Invocation: `Invoke-Maester -Pack @('CHIKT','CHBUND','CHFINMA') -SkipBuiltIn -OutputFolder ./test-results`. This confirms that `-Pack` accepts several codes in one call.

| Pack | Version | Passed | Failed | Investigate | Skipped |
|---|---|---:|---:|---:|---:|
| CH-IKT | 0.1.2-rc.5 | 4 | 4 | 12 | 6 |
| CH-BUND | 0.1.2-rc.3 | 4 | 0 | 3 | 0 |
| CH-FINMA | 0.2.2-rc.2 | 4 | 0 | 7 | 0 |
| Total | | 12 | 4 | 22 | 6 |

44 distinct IDs, 0 errors, 0 NotRun. All three packs were reported as Ready and Low risk.

The report's pack metadata carries the PR 4 manifest text: the CH-IKT "partial, none a direct one" description, CH-BUND without "Unreleased", and Homepage on all three. That shows the installed copies are the PR 4 files, not an older install.

## Comparison with RC5 (16 Dec)

Per-test results are identical to the [RC5 record](runtime-acceptance-rc5-2026-12-16.md):

- Failed: CHIKT 1006, 1011, 1012 and 1013.
- Skipped: CHIKT 1010, 1017, 1023, 1024, 1025 and 1026, for the same reasons as RC5. 1010 has no inactivity threshold set. 1017 has no feature update profiles. 1023 and 1024 have no assigned Defender Antivirus policies. 1025 and 1026 were run without a Security & Compliance connection.

No test or helper code changed in PR 4, so this result is expected. It is still not full predicate coverage.

## Digests

Native `Test-MtPack` digests at bdba379, which are the same pack content as 48a39c2:

- CH-IKT: sha256:d93208784eaab07567862a4c13b5477db36f0d3e7ee5fa3e2dc02b698074b6ee
- CH-BUND: sha256:67cd7ba3d7fcdbc3ed42535de6badc4ba6f798ef32bca9988fc687bcb353d4e4
- CH-FINMA: sha256:3dff08819405e5e898d370ee8d54f12f764728fda9ce5fa92cf7052771249ca6

The installed store digests (`Get-MtPack`) were not recorded for this run. The match is inferred from the manifest text in the report, not from comparing digests.

No raw report, tenant identifier, account or local path is committed.
