# RC5 installed runtime retest

16 December 2026. Frozen code snapshot: [e403c97](https://github.com/ekston/maester-pack-ch-ikt/tree/e403c971f5ff7eea59d3b0cec92d7981a8d421d0). Offline acceptance [run 33](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49879511005) passed all four jobs. This protocol does not assume that the live response shapes match the fixtures.

## Run

Use a clean checkout of the frozen commit in a new project directory. Use the same authorised development tenant and the same local approved read-only connections/settings as the prior run. Do not change the tenant to force a verdict. Install from the local directories, not the moving branch or old installed pack.

```powershell
Import-Module Maester -RequiredVersion 3.0.0
Install-MtPack ./maester-pack-ch-ikt -Scope Project
Install-MtPack ./maester-pack-ch-bund -Scope Project
Install-MtPack ./maester-pack-ch-finma -Scope Project
Connect-Maester -Service Graph,ExchangeOnline
Invoke-Maester -Pack CHIKT,CHBUND,CHFINMA -SkipBuiltIn -OutputFolder ./dev-tenant-results
```

If running from an existing project, confirm the installed versions/digests before running. Do not add any scopes or new service connection solely to force a verdict. Six historically skipped checks may remain skipped for the documented reasons.

## Acceptance

- All three packs Ready; CH-IKT 0.1.2-rc.5 (26), CH-BUND 0.1.2-rc.3 (7), CH-FINMA 0.2.2-rc.2 (11).
- 44 unique Swiss test IDs, no execution errors. Compare digests with native scan from the frozen code commit.
- Compare changed results and detail text, not the aggregate pass count. CH-IKT 1001–1005, 1007–1009, 1011, 1014, 1018–1022; CH-BUND 1003–1005; CH-FINMA CA/PIM checks and 1004–1007 evidence-lead labels. For every skipped or investigate result, document reason and whether predicate was actually exercised.
- CH-IKT 1011: inventory reconciliation; 1018–1021: targeted matching policy only, explicit Android waiver; 1022: only EnableATPForSPOTeamsODB, no Safe Documents. Check actual Graph beta availability and response shape; any execution error is a blocker for investigation.
- CH-FINMA 1004–1007 must carry no reference-profile Control mapping. No statement of regulatory non-conformity or compliance.
- Keep raw result and affected-object files in approved storage, never commit them. Record only redacted aggregate counts, versions/digests, test IDs, status and sanitized diagnostic evidence in the repository.

This is technical acceptance, not independent source acceptance, proof of full predicate coverage or a publication decision.

**Outcome:** completed at 20:14 CET, 16 December; see [redacted acceptance record](runtime-acceptance-rc5-2026-12-16.md). No additional run requested against unchanged pack code.
