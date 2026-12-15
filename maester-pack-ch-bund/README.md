# Swiss federal Microsoft 365 directives – technical evidence for Maester

**Unpublished release candidate 0.1.1-rc.1.** Not made, reviewed, or endorsed by the Swiss Confederation. AR009 applies to its defined federal office automation tenants and providers. Outside that scope this is a voluntary reference, not a Swiss legal obligation.

This initial subset includes five tests (one built-in wrapper and four Graph reads) mapped to three AR009/Annex 1 clauses. Each is partial evidence. No full-document coverage or compliance score is claimed. E031 and AR015 are research inputs for later increments; their requirements are not assessed by this scaffold.

## Try locally in a development tenant

```powershell
Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser
Install-Module ExchangeOnlineManagement -Scope CurrentUser
Install-MtPack ./maester-pack-ch-bund
Connect-Maester -Service Graph, ExchangeOnline
Invoke-Maester -Pack CHBUND -SkipBuiltIn
```

Review the manifest and code before installation; ensure both connections are to the same tenant. Graph reads use Policy.Read.All; Lockbox requires its licence and Exchange read access to Get-OrganizationConfig. No tenant writes are implemented. Do not use production until validation is complete. Report data should be treated as internal. Installation instructions follow the Maester 3.x pack documentation; not yet executed.

## Evidence and limitations

See [coverage](docs/coverage.md), [evidence routes](docs/evidence-routes.md), [validation](docs/validation.md), and the individual test help files. The Graph tests report unexpected values as Investigate, not a federal non-compliance conclusion. The Lockbox wrapper preserves the built-in verdict. Exceptions, scope, and operational effectiveness require separate review.

Generate the catalogue-derived files using `python3 tools/generate.py`. The catalogue in this initial revision is embedded in the generator; JSON is a generated snapshot. Sources are cited, not reproduced; English descriptions are paraphrases. MIT licence for original code, not for government source documents.
