# Audit-log session-shadowing verification — 21 December 2026

**Author-side source inspection and synthetic reproduction only.** No development tenant was connected or modified, no pack files were changed, and no independent reviewer decision is implied.

## Scope

The [CIS cross-check](cis-m365-v7-crosscheck-2026-12-17.md) flagged the possibility that the Security & Compliance module's copy of `Get-AdminAuditLogConfig` might report unified auditing as disabled when imported after Exchange Online. Both Swiss tests reuse the native `CIS.M365.3.1.1` check, but their verdicts differ:

- CH-IKT 1012 additionally requires CISA mailbox auditing. The wrapper can return Failed if either native predicate fails; inspect the individual results.
- CH-FINMA 1004 is an unadmitted evidence lead. The helper maps a native Failed to Investigate, not Failed; source admission remains pending.

## Pinned upstream implementation

The upstream `3.0.0` tag resolves to `c176c6631ed37fcd3bfbc8ae2182d45a05888a3c`, matching this repository's generation pin.

1. [Connect-Maester](https://github.com/maester365/maester/blob/c176c6631ed37fcd3bfbc8ae2182d45a05888a3c/powershell/public/connect/Connect-Maester.ps1#L357-L488) normally connects EXO before IPPS, then attempts to restore the EXO `Get-AdminAuditLogConfig` function.
2. [Get-MtExo](https://github.com/maester365/maester/blob/c176c6631ed37fcd3bfbc8ae2182d45a05888a3c/powershell/public/services/exchange/Get-MtExo.ps1) also checks the connected non-EOP modules and qualifies the command to one exporting it. If none is found, it falls back to the unqualified command. It caches the response.
3. [Upstream regression tests](https://github.com/maester365/maester/blob/c176c6631ed37fcd3bfbc8ae2182d45a05888a3c/powershell/tests/functions/Get-MtExo.Tests.ps1#L12-L55) cover the selection of an eligible EXO module and the fallback.
4. [CIS.M365.3.1.1](https://github.com/maester365/maester/blob/c176c6631ed37fcd3bfbc8ae2182d45a05888a3c/tests/cis/Test.CIS.M365.3.1.1.ps1) uses that getter; absent usable configuration is skipped, while a returned non-true property fails.

## Synthetic reproduction

Ran a separate PowerShell 7 process with the pinned `Get-MtExo` function and synthetic modules, following the structure of the upstream regression. The EXO module returned True, an additional restricted EXO module did not export the command, and the last-imported IPPS module returned False. A fake connection inventory provided the module names and EOP/connection state. Cleared the synthetic cache between cases.

| Scenario | Observed value | Interpretation |
|---|---|---|
| Unqualified call after simulated IPPS import | False | Reproduces the shadowing scenario. |
| Pinned `Get-MtExo`, eligible EXO and IPPS modules connected | True | Upstream mitigation works in the synthetic case, even with an earlier restricted EXO module. |
| Pinned `Get-MtExo`, only a restricted EXO module and eligible IPPS module | False | Residual fallback risk when the EXO command is not available. |

All three assertions passed. This tests the actual getter with local mock modules, not the real Exchange command, connection or end-to-end Swiss predicates. The 16 Dec RC5 run used Graph and EXO without Security & Compliance; its CH-IKT 1012 Failed and CH-FINMA 1004 Investigate do not establish the shadowing defect.

## Development-tenant verification

During the next runtime acceptance, use a fresh PowerShell 7 session, Maester 3.0.0, and the authorised development tenant. Connect Graph + EXO first, and verify that the EXO session has the read role exposing `Get-AdminAuditLogConfig`. Record only a sanitised predicate outcome; never commit session information, UPNs, module paths or raw report data.

If the underlying audit-ingestion predicate is unexpectedly False, or if the optional Security & Compliance connection is used, verify that an eligible EXO module exports the command. Compare its module-qualified read to Maester's refreshed getter (not the unqualified command):

```powershell
$exo = Get-ConnectionInformation |
    Where-Object { $_.IsEopSession -ne $true -and $_.State -eq 'Connected' } |
    ForEach-Object { Get-Module -Name (Split-Path -Path $_.ModuleName -Leaf) } |
    Where-Object { $_ -and $_.ExportedCommands.ContainsKey('Get-AdminAuditLogConfig') } |
    Select-Object -First 1
if (-not $exo) { throw 'Cannot verify audit ingestion: no eligible Exchange Online cmdlet.' }

Clear-MtExoCache
$qualified = & "$($exo.Name)\Get-AdminAuditLogConfig" -ErrorAction Stop
$maester = Get-MtExo -Request AdminAuditLogConfig
# Compare UnifiedAuditLogIngestionEnabled locally; do not export session or raw objects.
```

If the qualified configuration is absent, inconsistent or differs from the getter, treat the audit-ingestion observation as unverified. Reconnect using the correct authorised EXO role in a fresh session, without IPPS if needed; do not change configuration or permissions solely for a green result. If the qualified and Maester reads agree that ingestion is disabled, the observed non-match may be genuine; CH-IKT 1012 can still be non-matching for the separate mailbox-auditing predicate.

**Decision:** the common connection-order defect is mitigated upstream at the pinned version. A residual fallback risk remains; confirm on a real development tenant before deciding on any pack-side guard. Keep the pack code, review register and digests frozen pending review.
