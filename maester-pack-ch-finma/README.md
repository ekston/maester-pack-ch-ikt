# CH-FINMA — Swiss financial-sector M365 reference hardening

> **Current candidate:** See [30 December owner decisions](../validation/finma-owner-review-2026-12-30.md) and [assurance policy](../ASSURANCE.md). Commissioned external review is no longer a publication gate; actual community corroboration is separate. The 1001, 1003 and 1004 native checks are comparisons only for the revised guarded predicates.

Corrective release candidate 0.2.2-rc.6; not yet released. An independent community project, not made, reviewed or endorsed by FINMA. It is not a FINMA compliance benchmark.

The pack helps architects identify hardening opportunities and discuss potential blind spots. It presents six provisional reference ambitions and five unadmitted evidence leads informed by FINMA Circular 2023/1, Operational risks and resilience – banks. Confirm entity scope (including securities firms and other specified entities), not all FINMA-supervised institutions. The leads are excluded from the reference framework because corroboration is unresolved. The control catalogue records which parts of the sources support each assertion, scope, alternatives and limitations. No claim is made about compliance with the circular or the prevalence of these settings among Swiss peers.

## Run in a development tenant

1. Install the candidate’s target version: `Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser`.
2. Install the local pack using the supported local-pack mechanism for your installed Maester version; consult [Maester pack documentation](https://maester.dev/) for the exact install command. The earlier public preview contains rc.5. Install this candidate from an explicitly verified commit or its eventual immutable release tag. Verify that CHFINMA is discoverable before running.
3. Connect to the development tenant: `Connect-Maester -Service Graph,ExchangeOnline`. Confirm both connections target the same tenant. Graph scopes include Policy.Read.All, Directory.Read.All, RoleManagement.Read.Directory, and SharePointTenantSettings.Read.All. Exchange: verify read access to Get-AdminAuditLogConfig, Get-RemoteDomain, Get-AcceptedDomain and Get-DkimSigningConfig. SharePoint settings are collected through Graph; no PnP registration or SharePoint write consent is required by this pack. Validate service roles and scopes before use.
4. Run `Invoke-Maester -Pack CHFINMA -SkipBuiltIn`. Remove `-SkipBuiltIn` if you also want the native benchmark results.

Conditional Access requires Entra ID P1; the PIM check requires P2 or Identity Governance. Missing licence or connection is not evidence of an absent control. If external PAM is in use, assess its effectiveness separately. Configure Maester's own `EmergencyAccessAccounts` setting as appropriate; the underlying CIS test has its own exception rules.

## Interpret the result

- Passed: the reference predicate matched, within its scope.
- Investigate: review the underlying deviation or unresolved evidence with the architect/control owner; do not infer non-compliance.
- Skipped/NotRun: evidence not obtained; follow the reason. Error: fix collection or execution, not the tenant configuration.

Six provisional ambitions provide partial evidence; five unmapped evidence leads (1004–1008) are not accepted reference recommendations. The Maester framework contains community reference objective identifiers, not FINMA margin numbers. The catalogue links to the actual circular. Reports may contain internal tenant information. There are no tenant writes.

Read [manual assessment worksheet](docs/manual-assessment.md), [outsourcing review](docs/outsourcing-2018-3.md), [withheld candidates](docs/admission-decisions.md), [coverage](docs/coverage.md), [manual evidence routes](docs/evidence-routes.md) and [validation gates](docs/validation.md) first. No aggregate regulatory score. No source text is reproduced verbatim beyond identifiers and titles; see linked originals. MIT licence for code.

The guarded forwarding check treats any enabled remote domain as an architectural review prompt. Approved exceptions belong in the assessment record. It requires a usable default remote domain and fails collection on incomplete data. Audit ingestion does not prove retention or event delivery. Sharing checks read tenant ceilings, not the access of a particular user or site. The SharePoint check reads the tenant ceiling directly through Graph. The OneDrive check targets internal-only sharing: only a disabled SharePoint ceiling establishes the inferred internal-only upper bound. All other known ceilings yield Investigate, not a detected OneDrive deviation. Confirm the OneDrive slider manually and record the direct evidence in the hybrid review; retain governed SharePoint/Teams collaboration and justified exceptions. Neither check assesses actual sharing links.

## Expansion RC

New reference checks: default-role third-party consent restriction (guarded Graph), device-code flow block, trusted security-information registration, and DKIM signing configuration (guarded Exchange read, no external DNS lookup). All are advisory. The selected stricter reference ambitions are not universal requirements, and approved alternative architecture is a legitimate outcome. Independent source lineage review, generator verification and runtime testing remain required.

RC2 adds the same conservative scope guard as CH-IKT for selected native CA/PIM passes. Exclusions and potentially narrowing conditions require review, not a regulatory failure. No new Graph scopes are intended; the guard reuses the pinned native collection endpoints.

The five evidence leads retain IDs for continuity; compare predicates by pack version because 1007 changed in RC4. Passed on a lead refers only to its technical predicate. Review the official CIS edition and recommendation lineage before admission.

## Owner-review RC4

All eleven owner decisions are recorded in the [review ledger](../validation/finma-owner-admission-review.md). 1007 and 1010 have revised hybrid evidence paths. Trusted registration uses the guarded native managed-device comparison; strong-authentication, controlled TAP and recovery alternatives require manual evidence. Existing classifications remain six provisional and five unadmitted. Independent lineage, full predicate coverage and fresh installed digest acceptance remain required. No tenant write, new permissions or publication.

## Corrective RC5

Three AI-assisted delta reviews corroborated the 1010 Graph metadata and unknown-scope defects. The guard recognises the documented annotation without accepting arbitrary alternate grants or populated unknown nested scope metadata. The 1007 local upper-bound predicate and all permissions are unchanged; native CIS.M365.7.2.4 is a separate, optional direct evidence route. Existing classifications remain six provisional and five unadmitted; no human independent admission or licensed CIS confirmation is claimed. See the [reconciliation](../validation/finma-owner-batch-review-reconciliation-2026-12-22.md). Fresh candidate acceptance required.
