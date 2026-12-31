# Swiss Maester 1.0 release preparation

**Draft for maintainer decision, 31 December 2026. Not a release authorisation.** The RC2 package trees must be preserved until the versioned remote-installation gate is complete. Do not publish or submit an index entry from this branch. This document supersedes historical publication instructions for the next release.

## Accepted baseline and open gates

The public preview is [swiss-maester-v0.9.0-rc.2](https://github.com/ekston/maester-pack-ch-ikt/releases/tag/swiss-maester-v0.9.0-rc.2), release source commit `e486db4a211db9772a7134aeac8f91155a1cbf06`. [Runtime and local acceptance](validation/candidate-2026-12-30.md) was recorded against `d1407d02cd28fbbe61db201893e612e1d21c98a8`; the final presentation-only header adjustment preserves the pack trees. The final release commit records seven passing CI jobs. The scoped operator run met all nine technical acceptance checks, 44 exact expected IDs, matching versions/digests, no Error or NotRun. That does not establish real-tenant exercise of every predicate, full scope coverage, or independent validation.

| Folder | Code | RC2 version | Expected IDs | RC2 expected digest |
| --- | --- | --- | ---: | --- |
| maester-pack-ch-ikt | CHIKT | 0.1.2-rc.6 | 26 | sha256:d0f0c269f5de6cb714e3e6b4b2e75ba8f645357b6c1cd67b469c4ce79b9e7e07 |
| maester-pack-ch-bund | CHBUND | 0.1.2-rc.4 | 7 | sha256:8b495afbddf7ddd8bd0ba5044ed47f12b8bc0c6bb16c3819ee9bdf849cae4011 |
| maester-pack-ch-finma | CHFINMA | 0.2.2-rc.7 | 11 | sha256:69042f838d1f91bbbc7f2f9b56d81050af420475a5e7886f2647c23d2edffb77 |

Second Reading 0.8-preview.7 / catalogue 0.4.5: 65 review prompts, 44 linked Swiss test IDs; some observations overlap. Keep raw reports, backups and internal evidence private.

- [x] Scoped runtime and companion acceptance recorded for RC2.
- [x] Static manifest preflight: three distinct IDs, GUIDs and codes; valid JSON manifest/guide pairs; MIT, exact Maester 3.0.0 constraint, no declared tenant writes, additional network or modules. This is not a fresh native scan or index acceptance.
- [ ] RC2 normal-trust, named-tag remote installation on clean project; compare Ready status and all digests.
- [ ] Maintainer confirms 1.0 scope, stable monorepo tag (proposed `swiss-maester-v1.0.0`) and per-pack versions. Decide whether to apply the below metadata refresh; if changed, revalidate.
- [ ] Final source edition/locator, classification, permissions, metadata, security and privacy checks; retain unresolved limitations and existing community assurance policy.
- [ ] On final candidate: deterministic generation, full CI, native scan, exact IDs, digest comparison; installed runtime acceptance for changed packs/digests, scoped local companion regression if behaviour changes. Do not force tenant settings to exercise branches. Verify reproducible standalone companion asset and checksum if attached.
- [ ] Owner authorises stable release; confirm actual tag, commit, version identities, release assets and publish time; do not move prior tags. Stable tag has its own trust cooldown; verify named-tag remote installs after it.
- [ ] Submit each pack separately via Maester Packs index; verify registry entries and code-based installs. Only then advertise registry installation for each verified pack.
- [ ] Update blog release status and links from the verified stable release/listings, then seek publication approval. Keep draft until then.

## RC2 remote-installation verification

Use PowerShell 7 in a fresh authorised private working directory. No tenant connection, no existing project, no custom lock override, no `-IncludeRecent` or trust-policy modifications. The normal 72-hour gate depends on Maester's immutability/first-seen rules; use the actual trust outcome, not a guessed deadline. If rejected for age, wait and retry normally. Do not overwrite the release or bypass the trust check.

```powershell
if ($env:MAESTER_PACK_LOCK) { throw 'Start a session without a custom pack-lock override.' }
$verifyDir = Join-Path ([System.IO.Path]::GetTempPath()) ("swiss-maester-remote-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $verifyDir | Out-Null
Set-Location $verifyDir
'{}' | Set-Content ./maester-config.json
Import-Module Maester -RequiredVersion 3.0.0
Install-MtPack ekston/maester-pack-ch-ikt/maester-pack-ch-ikt@swiss-maester-v0.9.0-rc.2 -Scope Project
Install-MtPack ekston/maester-pack-ch-ikt/maester-pack-ch-bund@swiss-maester-v0.9.0-rc.2 -Scope Project
Install-MtPack ekston/maester-pack-ch-ikt/maester-pack-ch-finma@swiss-maester-v0.9.0-rc.2 -Scope Project
Get-MtPack | Format-Table Code, Id, Version, Status, Reason
(Get-Content ./maester-packs.lock.json -Raw | ConvertFrom-Json).Packs |
  Where-Object { $_.Code -in @('CHIKT','CHBUND','CHFINMA') } |
  Format-Table Code, Version, Digest
```

Review each approval prompt. Stop if an install fails, a pack is not Ready, or any identity, version or digest differs. Record only code, version, digest and status in the new verification record; no credentials, tenant identifiers, local paths or raw lock. It is not necessary to connect to a tenant merely to verify installation. Retain the historical RC2 record. Repeat using the final approved stable tag and its new recorded expected manifest versions/digests; do not reuse the RC2 expectations if bytes change.

## Proposed final pack metadata

The following names, descriptions and guide summaries are proposed copy for the three package manifests/guide files. They are **not applied to RC2**. Any change in a pack directory (including README or guide) changes the digest. Keep the existing Id, Guid, Code, Publisher, licence, scopes, suites and settings. Capture new approved versions and digests, rerun native scans, CI and installed acceptance against each changed pack before publishing. Do not silently remove preview/provisional classifications just because the monorepo becomes 1.0.

| Code | Name | Description / guide summary |
| --- | --- | --- |
| CHIKT | Swiss ICT minimum standard 2023: Microsoft 365 evidence | Maps 26 Maester observations to selected Swiss ICT minimum standard measures and indicators. Nine of 108 measures have partial technical evidence; none has direct coverage. Six indicators do not count as coverage. No maturity score or compliance verdict. Independent community pack, not endorsed by BACS or BWL/FONES. |
| CHBUND | Swiss federal Microsoft 365 directives: selected evidence | Seven partial technical observations against four AR009/Annex 1 clauses within the directive's federal scope. Outside that scope, a voluntary architectural reference only. No compliance or maturity verdict; not endorsed by the Confederation. |
| CHFINMA | Swiss finance: M365 reference hardening and evidence | Eleven scoped observations informed by FINMA Circular 2023/1: six provisional reference ambitions and five unadmitted evidence leads. Supports architectural review and follow-up; not a regulatory test suite, FINMA endorsement or compliance verdict. Confirm entity scope, proportionality and alternative controls. |

Specific pack guide/README corrections to apply only with the versioned metadata batch:

- CHIKT: retain coverage counts and distinction between indicators and evidence. Replace blanket “default read-only scopes are enough” with “review and obtain approved read access for the declared pack scopes and applicable service roles; connection defaults or licences may differ”. Link the DLP rationale below through the root documentation; do not add a mandatory DLP toggle.
- CHBUND: replace unpublished/RC3-only language with precise final tag, version and recorded installed acceptance; keep all historical validation scoped to its dated checkpoint. Retain AR009 applicability, partial evidence and limits of the B2B sufficient condition. Reference the completed [federal source verification](validation/federal-source-verification-2026-12-16.md) rather than treating the older PDF page-image failure as current.
- CHFINMA: replace “not yet released” and stale rc.5 installation instructions with the final reviewed tag/version; clarify community feedback versus independent validation. Use “Second Reading (companion for Swiss Maester)” for manual exceptions. Preserve 1004–1008 as unadmitted leads, exact licence/scope and relevant alternative-control caveats.

## FINMA policy challenge: scope and disposition

A broad challenge of FINMA material, Microsoft guidance and possible Entra, Intune and M365 controls did not establish a new universally applicable configuration predicate with both sufficient source support and reliable technical evidence. This is not an exhaustive legal inventory, an independent audit or proof that no gap exists. Use the [assurance policy](ASSURANCE.md) for admission. In particular:

| Area | Disposition |
| --- | --- |
| Identity, managed devices, privileged access, mail and collaboration | Existing Swiss observations and native Maester checks cover selected technical signals; retain alternative-control and licence/scope limitations. Do not duplicate ordinary hardening purely to enlarge CHFINMA. |
| Critical data and DLP | [FINMA Guidance 03/2024, §2.3](https://www.finma.ch/en/news/2024/06/20240607-mm-am-cyberrisiken/) highlights gaps where protection was limited to customer or payment-card identifiers rather than all identified critical data. CHIKT 1025/1026 are indicators only; review critical-data inventory, channels/endpoints, exceptions, controls (including non-Microsoft systems), monitoring and tests via [CHFINMA manual assessment](maester-pack-ch-finma/docs/manual-assessment.md). Enabled policy is not adequate protection; absence of Purview alone is not failure. |
| Logging and retention | Existing audit-ingestion evidence cannot establish event coverage, retention, retrieval or SOC operation. External SIEM/archive may meet objectives; avoid a blanket native retention duration. |
| Outsourcing, foreign processing/access and resilience | [Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en) (including margin 79) and Circular 2018/3 require context, scope, risk assessment, contractual assurance and evidence; location and tenant settings are inputs, not a universal Swiss-only storage mandate or proof of an exit plan. Confirm which circular applies to the institution. |
| Trading communications and record retention | Circular 2013/8, margins 60–61, provides a conditional sector/activity-specific recordkeeping lead. A Teams recording or retention policy alone cannot establish covered trading communications, media, access, completeness and retention. Candidate for future scoped hybrid research, not a blanket pack check. |
| Microsoft compliance guidance | Useful implementation and evidence-discovery aid; vendor mappings and assessment templates do not establish legal applicability or independent predicate corroboration. Verify specific source edition and control contents before relying on them. |
| Emerging workloads, including Copilot, and sensitive data-plane privileged access | Potential future evidence leads only; require exact requirement, applicability, reproducible read-only signal, limitations and independent recommendation-level corroboration before adding tests. |

No new predicates or admissions proposed for this release. A smaller number of Swiss-specific observations is purposeful: use the wider native Maester suite for general hardening and the Swiss packs plus Second Reading for regulatory context and evidence. Neither the wider suite nor this project establishes FINMA compliance.

## Maester Packs index submission

Consult [the publishing documentation](https://maester.dev/docs/packs/writing-a-pack#publishing-your-pack), and the [publish portal](https://packs.maester.cloud/publish). The index uses the GitHub account with admin rights on a public repository. Current documented flow is one new pack per day, and subsequent releases are picked up automatically. Confirm live limits, owner eligibility, code availability, the actual release selected by Check and findings at submission; no assumptions that preview tags will be selected. The index's review and visibility are outside our control.

For each folder in the table, separately:
1. Sign in to the portal as the repository administrator.
2. Select `ekston/maester-pack-ch-ikt`, select the exact pack folder, and use **Check**. Review manifest identity/GUID/code, selected stable release/version, scanner and any warnings; stop if the version or risk differs from the approved release. Do not change identity to work around a collision.
3. Only after the maintainer's publication approval use **Publish** (registers that pack identity/code). Record submission and actual result, and wait for the scan/index listing. Respect the rate limit; do not submit multiple via a workaround.
4. In a separate clean project, install by verified index code, e.g. `Install-MtPack CHIKT -Scope Project`. Repeat with CHBUND and CHFINMA after each listing; compare exact identity, version, digest and readiness as above. No tenant connection.
5. Update README installation instructions and blog links only for confirmed listing/install results; never describe the project as endorsed or certified by Maester or FINMA.

Do not claim official index acceptance until the entries are actually visible and verified. A public GitHub release is distinct from inclusion in the index.
