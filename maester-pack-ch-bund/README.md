# Swiss federal Microsoft 365 directives – technical evidence for Maester

**Unpublished release candidate 0.1.2-rc.3.** Not made, reviewed, or endorsed by the Swiss Confederation. AR009 applies to its defined federal office automation tenants and providers. Outside that scope this is a voluntary reference, not a Swiss legal obligation.

This selected subset includes seven tests (one built-in wrapper and six Graph-based checks) mapped to four AR009/Annex 1 clauses. Each is partial evidence. No full-document coverage or compliance score is claimed. E031 and AR015 are research inputs for later increments; their requirements are not assessed by this scaffold.

## Try locally in a development tenant

```powershell
Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser
Install-Module ExchangeOnlineManagement -Scope CurrentUser
Install-MtPack ./maester-pack-ch-bund
Connect-Maester -Service Graph, ExchangeOnline
Invoke-Maester -Pack CHBUND -SkipBuiltIn
```

Review the manifest and code before installation; ensure both connections are to the same tenant. Graph reads use Policy.Read.All; Lockbox requires its licence and Exchange read access to Get-OrganizationConfig. No tenant writes are implemented. Do not use production until validation is complete. Report data should be treated as internal. Installation instructions follow the Maester 3.x pack documentation; the initial five tests were live validated; the two new B2B tests are not yet runtime validated.

## Evidence and limitations

See [coverage](docs/coverage.md), [evidence routes](docs/evidence-routes.md), [validation](docs/validation.md), and the individual test help files. The Graph tests report unexpected values as Investigate, not a federal non-compliance conclusion. The Lockbox wrapper preserves the built-in verdict. Exceptions, scope, and operational effectiveness require separate review.

Generate the catalogue-derived files using `python3 tools/generate.py`. The catalogue JSON is now the source for the generator. Sources are cited, not reproduced; English descriptions are paraphrases. MIT licence for original code, not for government source documents.

The B2B Direct Connect checks inspect the default policy and every paginated configured partner in both directions. They use a deliberately conservative sufficient condition (both complete populations blocked); a narrower policy is Investigate rather than an inferred violation. Annex 1 table 11 distinguishes Direct Connect from B2B collaboration and permits anonymous Teams meetings. No new Graph scopes are requested. The official German PDF text was retrieved; page-image retrieval failed, and source visual review remains a release gate.

RC2 replaces two dynamic local script-block invocations with a named helper. The evidence predicate and permissions are unchanged. Native scanner and offline tests must be rerun; confirm both directions in a targeted installed-pack run.

RC3 checks completed migration for SMS, voice and software OATH; the last also reads the separate Microsoft Authenticator OTP flag from the documented Graph beta API. No additional scope. Missing beta property produces Investigate; the check does not recommend disabling Authenticator push/passwordless. This is federal employee scope, not general Swiss law. Source: https://learn.microsoft.com/en-us/entra/identity/authentication/how-to-authentication-methods-manage and https://learn.microsoft.com/en-us/graph/api/resources/microsoftAuthenticatorAuthenticationMethodConfiguration?view=graph-rest-beta. Targeted live validation pending.
