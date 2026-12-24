# Swiss Maester 0.9.0-rc.1 (preview) — proposed release notes

**Maintainer draft. Do not publish until the [publication gates](PUBLICATION.md) are met.** At publication, replace the status line with the exact tested tag/commit and link the final CI and scoped local acceptance records. Use the immutable release tag, not a moving branch. The current proposed tag is `swiss-maester-v0.9.0-rc.1`.

## Selected Microsoft 365 configuration evidence for Swiss organisations

Swiss Maester extends the upstream [Maester](https://maester.dev/) testing engine with three independently maintained Swiss evidence packs. Second Reading is the optional, local companion for reviewing evidence and recording human decisions.

| Pack | Version | Test IDs | Scope |
| --- | --- | ---: | --- |
| CH-IKT | 0.1.2-rc.6 | 26 | Selected partial evidence and indicators for the Swiss ICT Minimum Standard 2023 |
| CH-BUND | 0.1.2-rc.4 | 7 | Selected evidence against federal M365 architecture directive AR009; voluntary reference outside its defined scope |
| CH-FINMA | 0.2.2-rc.5 | 11 | Six provisional reference ambitions and five unadmitted evidence leads; not a FINMA-mandated settings list |
| Second Reading | 0.8-preview.5 | 65 review prompts | Local evidence review linked to all 44 technical IDs, catalogue 0.4.3 |

This independent project is not endorsed by the Swiss authorities, FINMA or the Maester project. It is not a compliance certificate, a maturity score, exhaustive coverage or an assurance of operational effectiveness. Assess the applicable scope, the original guidance and approved alternative controls. The 44 IDs can share underlying observations; do not add them up as coverage.

## How to try it

1. Download and extract the complete source archive at this release tag. Follow the root README for the PowerShell 7 and Maester **3.0.0** local installation and authorised read-only tenant collection process. Review permissions and service prerequisites. Do not change tenant settings simply to achieve a pass.
2. Read the Maester HTML report. For human review, optionally open `workbench/index.html` or the identical standalone `Second-Reading-0.8-preview.5.html` release asset locally. Open Demo for fictional data; import actual reports only on your approved device.
3. Confirm review profiles and applicability, record evidence references, local decisions, alternatives and follow-ups, use Management summary for a compact screenshot/print report, then export a project JSON backup. Import subsequent reports for the same tenant into that project; a changed observation is a prompt for review, not a change to the recorded judgement.

Second Reading keeps Observed (imported verdict), Judged (human decision), and Follow-up (action/review) separate. It does not modify Maester results or automatically close actions. No login, account, telemetry or automatic upload; browser storage is optional and unencrypted by the application. Use approved evidence storage for actual reports and references. One tenant, single editor per project; not a formal approval or immutable audit system.

## Validation and limitations

The installed runtime checkpoint on 23 December used exactly Maester 3.0.0 and the three matching pack digests. It returned all 44 expected IDs exactly once, zero Error or NotRun, and seven Skipped. This confirms installed execution for that authorised development tenant, not all positive/negative paths, effectiveness or universal applicability. Some positive CA, PIM and MAM paths remain synthetic only. See the version-pinned runtime acceptance and source-admission documents under `validation/`. The independent recommendation-lineage review and licensed CIS source checks where relied upon remain open; no FINMA reference ambitions or evidence leads are promoted by this preview.

Second Reading uses the same catalogue and project schema/storage key as the accepted RC5 line. Actual reports and project data are private; CI uses synthetic fixtures. Regression results are not formal security or accessibility certification. Scoped actual desktop import/export and management print were accepted on 24 December, and the consolidated code checkpoint passed all seven CI jobs. See the scoped acceptance record under `validation/`; final main CI must still be recorded before publication.

**Distribution:** explicit GitHub pre-release only, not a new stable release or Maester Packs index listing. The documented local source-archive route is first; verify the explicitly tagged remote-install route after the required upstream cooldown before promoting it.

Report issues with synthetic or carefully redacted reproductions, never raw tenant reports, project backups or evidence.
