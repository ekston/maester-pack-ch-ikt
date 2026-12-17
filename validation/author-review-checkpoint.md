# Author-side publication checkpoint — 16 December 2026

Code checkpoint: [321e3ee](https://github.com/ekston/maester-pack-ch-ikt/commit/321e3eed87a1c05ed8118330d33840905282d5dd). All four [offline acceptance jobs, run 11](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49803867771) succeeded. Native Test-MtPack returned IsValid true, Low risk, no errors, warnings or findings, and the exact 44 IDs across three packs. This is not independent code or regulatory approval.

## Source checks

- AR009 v1.1 (effective 1 March 2026), §2.11.1: approval process for Microsoft tenant access (Customer Lockbox). Logs and quarterly reporting under §2.11.2–3 are separate evidence routes.
- AR009 Annex 1 (7 May 2025), §1.4.3 point 3, table 9, pp.10–11: SMS, voice and software OATH prohibited for federal employees; privileged and emergency access refer to AR015, and separate guest rules apply. The M365 authentication methods policy is not a proof of all effective authentication paths.
- Annex 1 §1.5 table 11, pp.16–17: B2B Direct Connect prohibited; B2B Collaboration, Cross-Tenant Sync, external Teams access and anonymous meetings are distinct. The inbound/outbound default and partner enumeration is a conservative sufficient test, not an assertion about other collaboration types.
- Annex 1 §1.5.1 point 3(e), p.18: guest access limited to own properties in the specified type-1/type-4 relationship. Tenant directory role setting is partial evidence, not a resource-level access review.

Sources: [AR009 v1.1](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf), [Annex 1](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf). Extracted German official text checked. Page-image retrieval failed, so visual/table confirmation remains an independent review gate. These findings are not independent sign-off.

For FINMA 1004/1005, ASD's 2023 Business Continuity in a Box: Continuity of Communications, Appendix C p.36, discusses unified audit logging and automatic forwarding. The introduction explicitly credits CISA contributions; additionally, forwarding guidance concerns outbound spam policy rather than the exact remote-domain predicate. It is therefore not an independent second source for these assertions. General ASD logging and UK NCSC sharing advice do not establish a specific native M365 flag or OneDrive ceiling. Retain the existing stable-admission blockers for 1004–1007; do not count this document as corroboration.

[ASD continuity guidance](https://www.cyber.gov.au/sites/default/files/2023-11/ACSC_Business_Continuity_in_a_Box_Communications.pdf).

## Publication mechanics

Maester 3.0.0 resolves the repository release before reading the selected subfolder, so a monorepo release tag is shared across all three packs. Each manifest has its own version. Automatic selection excludes GitHub drafts and prereleases; an explicit tag is required for the labelled preview. The 72-hour cooldown applies; immutable releases use publication time, other refs use first-seen time. A bare repository source may still select the historical standalone CH-IKT release. Never move that tag. Remote preview installation must be exercised against an actual release before registry listing; until then use the commit-pinned source archive and local folders.

Sources: [source syntax](https://github.com/maester365/maester/blob/3.0.0/powershell/internal/packs/ConvertFrom-MtPackSource.ps1), [release resolver](https://github.com/maester365/maester/blob/3.0.0/powershell/internal/packs/Resolve-MtPackGitHubSource.ps1).

The [44-row review register](review-register.json) is prepopulated from the exact source catalogues. Every reviewer decision is pending; the author review does not substitute for independent acceptance. No tenant report is included.

The corrected baseline subsequently passed combined installed-pack execution; see [runtime acceptance](runtime-acceptance-2026-12-16.md).
