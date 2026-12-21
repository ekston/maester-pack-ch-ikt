# Swiss ICT minimum standard 2023: technical evidence for Maester

Maps Maester checks to the Swiss [IKT-Minimalstandard 2023](https://www.bacs.admin.ch/en/ict-minimum-standard) (ICT minimum standard). A result is technical evidence for one clause of one measure within a named scope. It is not a statement that an organisation meets the standard.

**Not made, reviewed or endorsed by the Federal Office for Cybersecurity (BACS) or the Federal Office for National Economic Supply (BWL/FONES).** Results are inputs to your own assessment, for example in the BACS assessment tool. They are not a maturity score.

## What it covers

This pack is a mapping aid, not an assessment. 9 of the standard's 108 measures have at least one partial test: PR.AC-1, PR.AC-3, PR.AC-4, PR.AC-6, PR.AC-7, PR.DS-1, PR.DS-5, PR.PT-1, DE.CM-4. No test is a direct link. Six tests are indicators and count as no coverage. See [docs/coverage.md](docs/coverage.md) for every test, the clause it answers, its strength and its scope.

**A measure with a test is not a measure that is covered.** Most measures are processes: a tenant setting shows that a control exists, not that the process behind it works.

**Reading the report.** A pass count is not a score and does not map to the standard's 0 to 4 maturity scale. Several tests on one measure are not additive: the PR.AC-7 tests all evidence that MFA is enforced, not that authentication is commensurate with risk. If you also run the default Maester suite, the wrapped built-in checks appear twice, once under their own ID and once under MP.CHIKT.

Link strength, copied from the [NSM GP-IKT pack](https://github.com/alventech/maester-pack-nsm-gp-ikt):

- **Direct**: the setting read is what the clause asks for, within the test's scope.
- **Partial**: evidence for part of the clause, or a policy without its outcome on devices or accounts.
- **Indicator**: points in a direction. No `Control`, tag `CHIKT-Indicator`, not counted.

Most tests reuse native Maester checks through `Invoke-MtTest -Id`; guarded local checks are used where the native predicate is insufficient. A native Failed is a failure of the specific benchmark predicate, not a finding against the Swiss measure. A test is skipped, not failed, when a built-in check is skipped for a missing licence or connection.

## What it does not cover

- The 41 measures in organisational categories (business environment, governance, risk strategy, supply chain, training, detection processes, and all of Respond and Recover except analysis and mitigation). See [docs/evidence-routes.md](docs/evidence-routes.md) for where evidence for every category has to come from.
- Sector standards (electricity, gas, water, transport and others).
- FINMA circulars, the revised Data Protection Act (nDSG), the Information Security Act (ISG) or any other Swiss regulation.
- On-premises Active Directory, servers, network devices and OT.
- Maturity scoring (the standard's 0 to 4 scale).

Related packs that go deeper on single measures: [EntraOps](https://packs.maester.cloud) for privileged access (PR.AC-4), the CIS Intune packs by Joe Loveless for device settings (PR.PT-2, PR.DS-1, DE.CM-4), CAInventory for Conditional Access (PR.AC-3, PR.AC-7).

## Permissions

Read-only. The pack writes nothing to the tenant. Graph and Exchange Online are the primary connections; the two DLP indicators additionally use optional Security & Compliance PowerShell.

- Microsoft Graph: the scopes in `maester-pack.json` under `Uses.GraphScopes`. Maester's default `Connect-Maester` scopes cover them; confirmed in a run against a development tenant on Maester 3.0.0 (15 Dec 2026). Do not run with `-IncludePreview` unless you connected with `Connect-Maester -IncludePreview`: Maester then demands its preview scopes.
- Exchange Online: MP.CHIKT.1012 runs `Get-AdminAuditLogConfig` and `Get-OrganizationConfig`. Microsoft documents the Audit Logs or View-Only Audit Logs role for audit cmdlets. Ran without error in the same development-tenant run.

## Settings

| Setting | Used by | Default |
| --- | --- | --- |
| `Chikt.InactiveDays` | MP.CHIKT.1010 (PR.AC-1) | none: the test is skipped until you set it. The standard sets no period. |

```json
{ "GlobalSettings": { "Chikt.InactiveDays": 90 } }
```

## Source and licence

The IKT-Minimalstandard 2023 (version May 2023) was published by the Federal Office for National Economic Supply (BWL/FONES); BACS has been responsible since March 2024. It is licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The test pages quote the official English measure text unchanged. The framework file holds measure IDs only.

The German PDF counts 108 measures; the English PDF says 106 but lists 108. This pack uses 108.

Pack code: MIT. `helpers/Invoke-MtChiktBuiltInCheck.ps1` is adapted from the [NIS2 pack](https://github.com/julien-ly/maester-pack-nis2) by Julien Ly, MIT (see `NOTICE-nis2-helper.txt`).

## Expansion RC 0.1.2-rc.1

Nine additional wrappers cover mobile data transfer, app encryption, collaboration malware, Windows antivirus and optional Purview DLP indicators. MP.CHIKT.1016 now indicates prevention rather than providing mapped detection evidence. All prior IDs are retained. Seven new checks are partial evidence; two are indicators. See [expansion review](docs/expansion-review.md) for the precise predicates and limitations. The Workbench catalogue is frozen until the pack baseline is reviewed. Live validation and independent review are outstanding.

### Consent indicator correction (0.1.2-rc.2)

MP.CHIKT.1016 now uses the same guarded default-role consent predicate as CH-FINMA.1008, with a separate local helper so either pack installs independently. It remains an indicator only. The narrower native CIS predicate is retained as a comparison. No new permissions or tenant writes. See validation gates before release.

### Source-review correction (0.1.2-rc.3)

1019–1026 and other existing IDs unchanged. MP.CHIKT.1009 now checks migration state and SMS/voice only, mapped to PR.AC-7; email OTP is explicitly out of scope. 1014 is an unmapped indicator of attachment-filter/quarantine metadata with an empty/default-policy guard. No new scopes. Six indicators and 20 partial tests; nine measures remain mapped. Code changes reopen targeted live acceptance. See the review reconciliation.

RC4 adds conservative scope and empty privileged-inventory guards to selected native checks. Native reference failures for these checks become Investigate; native verdict retained. An exclusion is not necessarily a misconfiguration; the guard deliberately asks for manual assessment rather than attempting effective CA simulation.

## Maintenance

No maintenance or support commitment; updates happen when they happen. The pack is pinned to Maester 3.0.0. A Maester release that renames a wrapped built-in check turns that test into an error, not a pass, until the pack is updated. A revision of the standard (for example one aligned with NIST CSF 2.0) would need a new framework key and is not planned here.
