# Release validation — 15 December 2026

Target: Maester 3.0.0 (exact version), CH-BUND 0.1.1-rc.1, CH-FINMA 0.2.1-rc.2, Workbench 0.3-rc.1. Unpublished. Do not treat this package as a stable production release.

## Reproduce completed checks

Install Python `jsonschema` and `playwright`, and Chromium. From the project root:

```
python validation/validate.py
python workbench/smoke-test.py
python workbench/regression-test.py
python workbench/security-test.py
```

The local schema files are constraint projections of the upstream manifest and guide schemas (descriptive metadata removed), retrieved from the 3.0.0 tag, not independent validation by Maester. Source blobs: [manifest](https://github.com/maester365/maester/blob/3.0.0/website/public/schemas/maester-pack-1.0.json) `11b13d1da39fb3204811bf174c19cd6a19fb34d2`; [guide](https://github.com/maester365/maester/blob/3.0.0/website/public/schemas/maester-pack-guide-1.0.json) `c6ac560b1944f44bd4a9221bd2e1c9c47ddbf2ad`. Browser tests use synthetic data and upstream fixture projections. Chromium tests use set_content, not a file URL.

## Outstanding acceptance procedure

1. On a development machine, run `pwsh -NoProfile -File validation/offline-powershell.ps1`. This new mock harness was not executed in the authoring environment (PowerShell unavailable). Correct any syntax or mock failures. Mocks do not establish native-engine behaviour.
2. Install Maester 3.0.0, verify module version and local-pack installation syntax with `Get-Help Install-MtPack -Full`. Follow the pack-specific connection instructions only in an authorised development tenant. Verify every service connection targets that same tenant; Graph SharePointTenantSettings.Read.All replaces the PnP dependency. Verify both new sharing checks without connecting SharePointOnline.
3. Run `Invoke-MtTest -Path ./maester-pack-ch-bund` and `Invoke-MtTest -Path ./maester-pack-ch-finma`. Verify all expected IDs, metadata, help text and actual pass/investigate/skip/error behaviour. Then install and use `Invoke-Maester -Pack CHBUND -SkipBuiltIn` and `Invoke-Maester -Pack CHFINMA -SkipBuiltIn` to verify report discovery and JSON export. Check against known states in a disposable tenant; do not weaken a production control to test it. Follow each pack's docs/validation.md.
4. Independently review official source clauses, applicability, corroboration and source lineage. All FINMA admissions remain provisional. Compare exact native predicates to the selected recommendation, including omissions and potential empty-result passes. Do not infer that a native pass establishes completeness. Review Graph endpoints, service permissions and exception handling.
5. Open workbench/index.html directly in desktop Safari, Firefox and Chromium; use actual redacted exports. Import two runs of the same tenant, edit a manual item, export/reopen, and confirm evidence drift, different-tenant rejection and no unexpected network requests. Perform a separate security/privacy review.
6. Record actual versions, checks performed, findings, test date, reviewer, and redacted evidence location. Do not include secrets or real customer data in public repositories. Only after gates pass, create separate pack repositories and stable tags, publish Workbench, and update article links in draft PR #87. No production changes or publication have occurred.

## Release-source review

All eight native comparison test IDs exist in the upstream 3.0.0 tag. CISA.MS.EXO.1.1 at that tag lacks the later exception parameter and can pass an empty remote-domain response; the candidate now implements a guarded local check. CIS.M365.5.3.1 may pass an empty evaluated role set; manual completeness review remains necessary. The native CA checks evaluate policy predicates, not effective coverage. RC1 live run discovered all 12 IDs and produced 4 Passed, 6 Investigate, 2 expected SharePoint skips, 0 errors. A subsequent Graph read returned existingExternalUserSharingOnly; this validates the API access path, not execution of RC2. RC2 has new guarded sharing logic and requires runtime retest.

## v0.8 integration gate (supersedes separate-repository plan)

The v0.7 live acceptance of CH-BUND and CH-FINMA is recorded in a redacted validation summary. The CH-IKT repository's original v0.1.0 release documents a separate 3.0.0 development-tenant run; it is not a combined-run claim. The monorepo preserves the CH-IKT code, adjusts subfolder help metadata, and adds 21 new CH-IKT review prompts. Run `python validation/validate.py` against the complete checkout; CH-IKT uses its original generator requiring a pinned upstream test tree, so the integrated validator checks its paired files, framework IDs, and indicator boundaries rather than regenerating it. Review the original licence and NOTICE.

Before stable release, test the combined installed-pack run with `-Pack CHIKT,CHBUND,CHFINMA -SkipBuiltIn`; expect up to 29 distinct test rows, allowing for expected skip/not-run on 1010 without a locally approved inactivity threshold, other licence/applicability gates, and previews. Do not invent a default. Review report package versions, test IDs and result semantics. In Workbench, select all applicable profiles and verify CH-IKT indicator links do not imply coverage. The upstream 3.0.0 custom-framework summary limitation remains. Keep tenant data out of Git. Original standalone release tag remains intact. Publish individual directory sources only after verifying Maester's version/tag and directory submission semantics for a monorepo.

## Expanded baseline acceptance (44 test IDs)

Current development branch: CH-IKT 0.1.2-rc.1 (26), CH-BUND 0.1.2-rc.1 (7), CH-FINMA 0.2.2-rc.1 (11). Maester 3.0.0 exact. All 44 test/help pairs exist. The original 29 IDs completed a combined live run; the 15 new checks have not been runtime validated. The blog and Workbench catalogue are deliberately unchanged. Before the next tenant run, run `python3 validation/validate.py` (requires jsonschema) and `pwsh -NoProfile -File validation/offline-powershell.ps1` from the complete checkout; resolve failures rather than skipping checks. Verify CH-IKT generator reproducibility against the pinned Maester source. Graph/Exchange first; optional SecurityCompliance for DLP indicators only after reviewing access. Exchange DKIM read commands need permission. No PnP, Fabric or DNS connections required. No stable release until independent source review and runtime gates pass. The FINMA circular text was retrieved but page image access failed during this increment; retain official source visual review as a gate.

## Automated acceptance (added to the consolidation branch)

The pinned upstream Maester commit is `c176c6631ed37fcd3bfbc8ae2182d45a05888a3c` (3.0.0). A read-only GitHub Actions job runs schema/structure, CH-IKT deterministic generation against this checkout, and PowerShell parser/mock tests. No tenant connection, credentials, publication or deployment. The jobs report independently, so a generator difference does not suppress the PowerShell result. These are required acceptance checks, not evidence that the tests have already passed. Review the Actions run before a tenant run. Locally, clone Maester at the pinned commit, run `python3 validation/check-generation.py /path/to/maester` and the existing two offline commands. The four new FINMA CISA links are pinned to SCuBA v2.0.0 commit `6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d`; the DKIM corroboration now references ASD ISM-0861 directly. No independent review or tenant acceptance is claimed.

## Expanded baseline live acceptance and follow-up

The 44-ID installed-pack baseline at commit `da1c7ac` was executed in a development tenant, with no execution errors. Six tests lacked a verdict (local inactivity threshold, absent applicable update/antivirus policies or optional Security & Compliance connection). This is runtime validation of the run, not full predicate coverage. A discrepancy between the old CH-IKT consent indicator and the guarded CH-FINMA predicate motivated RC2: the old native predicate tests only two named assignments. The corrected indicator shares the guarded predicate and remains unmapped; the exact local consent policy definitions must still be reviewed. CI and a targeted live retest of CH-IKT.1016 are required for the changed code. No raw tenant data or identities are recorded here.

## 16 December acceptance checkpoint

Consent RC2 passed all three offline acceptance jobs ([run 5](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49792781166)). See [FINMA source acceptance ledger](../maester-pack-ch-finma/docs/source-acceptance.md) for the outstanding recommendation-level review and six unexercised predicates. No stable admission or publication yet.

## Native pack scan — 16 December

Run 9 validated all three manifests and 44 IDs with no errors or warnings. CH-IKT and CH-FINMA were Low risk, no findings. CH-BUND was Medium due to two DynamicCode findings (invoking a locally defined script block). RC2 replaces those calls with a named function without changing the predicate. Native scan, offline tests and targeted installed-pack B2B checks remain required for RC2. No tenant writes or new permissions.

16 December follow-up: code checkpoint 321e3ee passed all four jobs, including native scan Low risk and no findings for all packs. See [author review checkpoint](author-review-checkpoint.md) and [44-row register](review-register.json). Targeted installed-pack retests of CHIKT.1016 and CHBUND.1006/1007, independent review and release selection remain open.

## Final combined runtime checkpoint — 16 December

The corrected 44-ID baseline at 04190ed completed without execution errors; the three installed content digests match the native scan. See [runtime acceptance](runtime-acceptance-2026-12-16.md). This supersedes earlier runtime instructions and closes the targeted retest gate; six unexercised predicates are explicit preview limitations. Independent source review, companion and publication remain outstanding.

## 22 December FINMA owner-review candidate

See [owner review](finma-owner-admission-review.md): 11/11 decisions recorded. RC4 implements 1007 internal-only OneDrive inference and 1010 guarded trusted registration, plus source/caveat and hybrid evidence updates. Retains all 44 IDs and all admission classifications. Catalogue 0.4.2 introduces a version warning for old/unknown reports of revised predicates and migrations from 0.4.0/0.4.1. Run structure, generation, PowerShell, native pack scan and all browser CI gates before fresh installed digest acceptance. Prior checkpoint 7c7202e is historical. Independent source admission and full predicate coverage remain open.

## Corrective FINMA RC5

After three targeted reviews of f0f49f5, see [reconciliation](finma-owner-batch-review-reconciliation-2026-12-22.md). The RC4 run and browser acceptance are historical. RC5 passed all seven CI jobs, native scan and [installed acceptance](runtime-acceptance-finma-rc5-2026-12-23.md) at `6acf9e9`. [Scoped actual local browser check](workbench-local-acceptance-rc5-2026-12-23.md) met. Source admission is not closed.
