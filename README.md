# Swiss Maester — evidence packs and Assurance Workbench

A community project for Swiss Microsoft 365 architects and security teams. Independent, selectable Maester packs, with a common offline assessment companion. Not endorsed by BACS, BWL/FONES, the Confederation or FINMA. No pack or report certifies compliance.

| Pack | Code | Assessment mode | Current version | Tests |
| --- | --- | --- | --- | ---: |
| [CH-IKT](maester-pack-ch-ikt/) | CHIKT | Evidence against ICT minimum standard 2023 | 0.1.2-rc.6 | 26 |
| [CH-BUND](maester-pack-ch-bund/) | CHBUND | Selected federal M365 architecture requirements | 0.1.2-rc.4 | 7 |
| [CH-FINMA](maester-pack-ch-finma/) | CHFINMA | Advisory architecture and reference hardening | 0.2.2-rc.5 | 11 |

**Unpublished review candidate, not a stable public release.** New pack digests require fresh installed validation; previous RC5 acceptance is historical. The original standalone CH-IKT v0.1.0 tag remains available. Each pack retains its own GUID, ID, code, test IDs, source catalogue, permissions and licence. Overlapping test predicates are intentional: the same observation can support different objectives. Do not add up the rows as independent coverage or calculate a compliance percentage.

## Run locally (Maester 3.0.0)

From the repository root in PowerShell 7, with the complete source checkout:

```powershell
Import-Module Maester -RequiredVersion 3.0.0
Install-MtPack ./maester-pack-ch-ikt -Scope Project
Install-MtPack ./maester-pack-ch-bund -Scope Project
Install-MtPack ./maester-pack-ch-finma -Scope Project
Connect-Maester -Service Graph,ExchangeOnline
Invoke-Maester -Pack CHIKT,CHBUND,CHFINMA -SkipBuiltIn -OutputFolder ./dev-tenant-results
```

Review each manifest and Maester approval prompt; verify the same authorised tenant for both services. Install only the packs you need. For CH-IKT, declare the organisation's approved inactivity threshold in the local config if you want test 1010 assessed; it has no default and can be skipped/not run. Licence, applicability and permission gates can lead to further skips. Do not enable preview scopes solely to obtain a green result. No SharePoint/PnP connection is required by CH-FINMA; native CIS.M365.7.2.4 may be collected separately as direct OneDrive evidence if already authorised. The pack tests are intended to read only; the default Maester connection can request more read scopes than the selected packs need.

## Follow up

Open [workbench/index.html](workbench/index.html) locally in a browser and import the Maester JSON (not HTML). Select applicable profiles, assess manual and hybrid evidence and assign actions. Optionally remember the current assessment locally on an approved browser/device; export a JSON backup for portability and recovery. No server or uploads. Workbench catalogue 0.4.3 has 65 starter prompts and links all 44 tested IDs, with explicit indicator and evidence-lead classifications. Older project versions migrate without changing saved decisions. The previous candidate passed all three browser engines in the actual-file-URL regression ([run 45](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49884438162)). RC4 and catalogue 0.4.2 passed scoped acceptance at f0f49f5; subsequent reviews identified 1010 and historical-verdict warning defects. Corrective RC5 and catalogue 0.4.3 require fresh CI and installed/local desktop acceptance. Older report passes for revised predicates do not establish the new ambition. The prompts are not an exhaustive measure catalogue or a replacement for the BACS assessment tool. Keep original reports and authoritative evidence in the organisation's own approved store.

## Development and review

See [APPROACH.md](APPROACH.md) for assessment semantics, [validation/README.md](validation/README.md) for release gates, [PUBLICATION.md](PUBLICATION.md) and [RUNBOOK.md](RUNBOOK.md) for the publication status and remaining steps, and the individual pack documentation for precise scope. The source-aligned and advisory modes deliberately differ. CH-IKT retains all original IDs; 1016 is now an indicator, and nine new wrappers expand technical evidence. No customer or development tenant raw reports should be committed.

Expansion RC: 44 Swiss test rows (26 CH-IKT, 7 CH-BUND, 11 CH-FINMA). The two new DLP indicators may skip without the optional SecurityCompliance connection. See [coverage](coverage/) and the CH-IKT expansion review for source and predicate limits.

CH-FINMA RC adds four reference checks, including two guarded local reads. No additional Graph scopes or DNS/network access; Exchange read roles for the DKIM inventory are needed. Independent review and runtime gates remain.

CH-IKT RC2 aligns the consent indicator with the guarded FINMA default-role predicate. No ID or coverage-count changes; targeted live retest required.

For taking over development, see [HANDOVER.md](HANDOVER.md). For release preparation and review, see [publication checklist](PUBLICATION.md) and [independent reviewer brief](validation/independent-review.md). The current source is a development candidate, not a published stable release.

Source-review RC3 changes two CH-IKT checks (1009 and 1014); prior 04190ed remains the tested baseline. RC3 targeted runtime acceptance pending.

Shared scope guard added to CH-IKT RC4 and CH-FINMA RC2; see the publication checklist for current versions.

CH-FINMA RC3 contains six provisional ambitions and five explicitly unadmitted evidence leads, with no framework Control mappings for the latter. All 44 test IDs remain.

CH-IKT RC5 adds guarded shared-mailbox, targeted MAM and collaboration Safe Attachments checks. [Offline acceptance run 33](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49879511005) passed; [Combined installed runtime acceptance](validation/runtime-acceptance-rc5-2026-12-16.md) passed with 44 unique IDs, all three digests matching and zero execution errors. Independent source review and local desktop real-report acceptance remain.

CH-FINMA RC4 incorporates the completed [owner review](validation/finma-owner-admission-review.md), including internal-only OneDrive and trusted registration hybrid routes. No promotion of provisional or unadmitted controls; independent source admission remains open.
