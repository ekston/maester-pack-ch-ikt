# Validation

> **30 December:** [Current release assurance](../../ASSURANCE.md) supersedes prior mandatory commissioned review; reproducible checks and transparent source limitations remain required.

RC1 executed in one development tenant using Maester 3.0.0: five FINMA Graph/Exchange tests ran without errors, two SharePoint tests skipped. RC2 sharing wrappers passed the combined live v0.7 and v0.8 runs. RC 0.2.2 adds four provisional checks requiring new validation.

Before publication:

1. Confirm the current German circular and any amendments; review applicability and all eleven mappings independently. Verify source independence at recommendation level, not simply publisher count. Pin SCuBA source revision/commit, confirm ISM revision IDs and verify CIS v7.0.0 clauses against the official benchmark. For the CISA/CIS pairs, establish source lineage at the recommendation level; hold any row without genuinely independent support. No empirical claim about Swiss peer adoption.
2. Validate manifest and metadata against Maester 3.0 schema; verify discovery, permissions, and runtime result semantics, particularly that Investigate does not create a failed or passed assertion.
3. Test fixture outcomes: underlying Passed -> Passed, Failed -> Investigate (retain original verdict), Investigate -> Investigate, Skipped/NotRun -> Skipped, missing row/unknown/Error -> Error. Check details remain visible in reports and no duplicate result is produced.
4. Exercise real known states, exclusions, emergency accounts, external PAM and missing licences/permissions in a development tenant. Verify the exact role set and limitations of the underlying CIS PIM predicate.
5. Review article and source references; tag release only after review and successful validation.

## New fixture and tenant cases

- Audit ingestion true/false/missing; separately generate a safe test event and verify it arrives.
- Forwarding: default enabled, approved exact domain, unapproved domain, wildcard and empty result. Confirm the underlying predicate and approval setting semantics.
- Graph sharing ceiling: test all four recognised values, missing/unknown values and request errors. SharePoint passes for the three non-anonymous ceilings. OneDrive passes only if the SharePoint ceiling is internal-only (disabled); otherwise investigate the separate setting without asserting a deviation. Confirm OneDrive slider locally in a dev tenant.
- Missing Graph or Exchange connection, permission denied and cross-tenant connection: verify skipped or error, never pass. Verify Graph SharePointTenantSettings.Read.All.
- Verify the named service and permission metadata against Maester 3.0 stable (public docs can describe newer preview builds).

- Consent: explicit empty list, documented owned-resource policy, permissive or custom policy, null/missing field and permission error.
- Device code and trusted registration: review native scope/conditions, exclusions, all grant paths, alternative registration and actual usage. Test compliant-only OR, compliant/hybrid-join OR, terms/custom factors/authentication strength OR, malformed grants, filters/exclusions, narrowing conditions, stronger AND, alternative-only and absent data, and misleading names. Native non-match remains Investigate; review strong-authentication/TAP and recovery separately. Confirm actual onboarding behaviour in a development tenant.
- DKIM: explicit sending inventory and exclusions, matching configuration, missing/invalid/disabled/duplicate configuration, no applicable domains and collection errors. Separately verify DNS and actual aligned signatures; no external network lookup in the pack.
