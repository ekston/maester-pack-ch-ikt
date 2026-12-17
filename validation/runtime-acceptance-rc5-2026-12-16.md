# RC5 installed runtime acceptance — 16 December 2026

Frozen code snapshot: [e403c97](https://github.com/ekston/maester-pack-ch-ikt/tree/e403c971f5ff7eea59d3b0cec92d7981a8d421d0). Combined installed run at 20:14:51 CET, Maester 3.0.0, PowerShell 7.7, macOS, Graph and Exchange Online connected. 30.875 seconds. All three packs Ready, Low risk; 44 distinct test IDs, no execution errors, no NotRun results. The earlier 20:07 run loaded legacy CH-IKT 0.1.0 only and is excluded.

| Pack | Version | Passed | Failed | Investigate | Skipped |
|---|---|---:|---:|---:|---:|
| CH-IKT | 0.1.2-rc.5 | 4 | 4 | 12 | 6 |
| CH-BUND | 0.1.2-rc.3 | 4 | 0 | 3 | 0 |
| CH-FINMA | 0.2.2-rc.2 | 4 | 0 | 7 | 0 |
| Total | | 12 | 4 | 22 | 6 |

All three installed store digests match the [native scan at run 33](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49879511005):

- CH-IKT: sha256:bb441f2aa7f9d3fa35bfddc68533aa05861e319cfa180b11438abda2e3187205
- CH-BUND: sha256:77a9d8a409ea6b0c20a81bd31bab8a2da909684096704c91c0cb90053d82efe6
- CH-FINMA: sha256:4590830db33ed9fa9a4e9afc04601c3fa4cf3f261ca18c73a15d96b10bed6e18

## Changed predicate acceptance

| IDs | Observed runtime behaviour |
|---|---|
| CHIKT.1001–1002, 1004–1005, 1007–1008 | Native reference nonmatches returned Investigate; not Swiss measure failures. |
| CHIKT.1003 / CHFINMA.1002 | Legacy authentication reference pass survived the scope guard. Other positive CA/PIM candidates remain unexercised. |
| CHIKT.1009 | Investigate, migration/SMS/voice reference text; no email OTP claim. |
| CHIKT.1011 | Failed, one of one shared mailbox accounts resolved and explicitly enabled. |
| CHIKT.1014 | Passed, guarded attachment filter/quarantine metadata; no Control mapping. |
| CHIKT.1016 / CHFINMA.1008 | Both Investigate, identical default-user grant-policy observation. |
| CHIKT.1018–1021 | All Investigate, targeted Graph beta policy collections returned zero. Live empty inventory path exercised; positive assignment, settings and populated pagination paths remain synthetic only. |
| CHIKT.1022 | Passed, explicit collaboration Safe Attachments true; Safe Documents not assessed. |
| CHBUND.1003–1005 | Investigate / Passed / Investigate; migration complete, SMS enabled, voice disabled, software OATH and Authenticator OTP enabled. Actual beta OTP read succeeded. |
| CHBUND.1006–1007 | Investigate / Passed, paginated partner review. |
| CHFINMA.1001,1003,1009–1010 | Investigate, reference nonmatches; no compliance verdict. |
| CHFINMA.1004–1007 | Investigate / Investigate / Passed / Passed, explicitly unadmitted evidence leads, empty Control arrays. |

Remaining CH-IKT failures: 1006 role distribution indicator, 1011 shared account state, 1012 combined audit configuration, 1013 BitLocker reference policy. No execution error. The 11-result shift from Failed to Investigate relative to the historical combined run reflects changed evidence semantics, not a measured security improvement.

Six skipped tests: 1010 approved local inactivity setting absent; 1017 feature-update profiles absent; 1023/1024 no assigned Defender Antivirus policies; 1025/1026 Security & Compliance not connected. No tenant modifications requested to force results. Runtime acceptance is not full predicate coverage, independent regulatory source verification or stable release approval. The report has no top-level Frameworks entries; individual Control arrays were checked, not a native framework aggregation verdict.

**Decision:** freeze the tested pack content; proceed with companion synchronisation and remaining independent source review. Any change to pack code requires a new technical acceptance decision. Final distribution digest may differ if documentation changes; verify final native scan and distinguish code-equivalent documentation changes. No raw tenant reports, identifiers, local paths or policy details committed.
