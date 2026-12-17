# Validation gates

Current status: generator ran and file/metadata consistency checked locally; PowerShell and a connected Maester development tenant were unavailable. No execution claims.

Before release:

1. Review source versions, each clause and its exceptions against the German originals; confirm the Annex 1 version still applies under AR009 1.1 and obtain Annex 2.
2. Inspect Maester 3.0 stable schema, metadata vocabulary and API conventions. Install from local folder and verify test discovery and report help links. On 3.1 preview, `Test-MtPack` can additionally validate the package.
3. In a development tenant, run each test with known settings and capture redacted evidence. Exercise enabled, disabled, missing/null, permission denied, missing licence, and missing connection cases. Test built-in pass/fail/skip/investigate/error propagation. Unexpected Graph values must never be reported as passing.
4. Verify Graph/Exchange target tenant consistency and that there are no write permissions or requests. Inspect actual report entries for source and limitation visibility.
5. Run independent source and code review; record Maester version, date, tenant type and known limitations. Only then tag a release and submit to Maester pack directory if desired.
