# Independent review reconciliation — first tranche

16 December 2026. Three AI-assisted narrative reviews and a 44-row register were received. Two reviewers report no access to frozen implementations; their conditional findings are not verified defects. The detailed register includes native source inspection but incomplete official PDF images and licensed CIS access. Do not represent these as independent human sign-off. The register source commit 321e3ee and tested 04190ed have identical pack code; documentation changed, not the predicates.

## Confirmed and implemented

- 1009: [native CIS implementation](https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.5.2.3.5.ps1) checks only SMS and voice. Former help also claimed email OTP. Corrected scope, mapped to authentication risk PR.AC-7, added explicit migration check per [Microsoft Graph](https://learn.microsoft.com/en-us/graph/api/resources/authenticationmethodspolicy?view=graph-rest-1.0). Unknown/missing data errors, nonmatching reference Investigate. No new scopes.
- 1014: [attachment-filter helper](https://github.com/maester365/maester/blob/3.0.0/powershell/internal/checks/cisa/exchange/Test-MtCisaAttachmentFilter.ps1) and [quarantine check](https://github.com/maester365/maester/blob/3.0.0/tests/cisa/exchange/Test.CISA.MS.EXO.10.2.ps1) inspect file filtering and quarantine tag, can pass an empty collection, and do not establish malware detection. Corrected to guarded configuration indicator; no Control mapping. Uses exported pinned Maester inventory; explicitly states inference of enabled state. No claim of mail-flow evidence.
- Evidence collection strength and normative link strength distinguished in APPROACH.md. Workbench integration pending.

## Review findings not accepted as stated

- IKT measure IDs use NIST CSF-style IDs (PR.AC-7 etc.), not M1.x/M4.x. Circular 2023/1 is Operational risks and resilience – banks, not a general Cyber risks circular covering insurers. Some reviewers proposed incorrect mappings (1001 as asset inventory) despite not reading the code. Use the official primary text instead.
- Customer Lockbox already partial; BUND Direct Connect enumerates both directions and paginated partners, not default-only; consent 1016 already has no Control. FINMA titles/help already describe reference ambitions, and applicability of margin 78/80 exceptions is explicitly stated in relevant rows. Improve visibility, not invent a missing disclaimer. SharePoint sites and OneDrive cannot exceed the organisation-level sharing ceiling ([Microsoft](https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off)); a restrictive ceiling is sufficient evidence of that bound, not effective item access. 1007 explicitly returns Investigate when the bound cannot establish the stricter setting.
- Do not blindly convert every CH-IKT native Failed into a regulatory failure or an Investigate. Preserve actual technical predicate and explicitly distinguish nonconformity, ambiguous scope and reference deviation. Revisit native wrappers with broad or misleading pass titles before preview.

## Remaining work before publication

- Audit CA scope/exclusions and PIM empty-result behaviour in both packs; implement a bounded guarded evidence predicate or narrow/demote claims. Verify managed-device and auth-strength semantics.
- CH-BUND 1003–1005 migration-state guards and software OATH/Authenticator OTP behaviour, authoritative German table verification. No new population assumptions. Confirm Annex 1 applies under AR009 1.1.
- FINMA 1004–1007: licensed CIS edition and independent lineage unresolved; do not admit as stable ambitions. Explicitly classify as unadmitted preview evidence leads, not corroborated objectives; retain IDs. Review applicability text and source revisions for all rows. Separate technical scope and regulatory relevance.
- Revisit 1011, 1018–1021, 1022 evidence strength and combined Safe Documents licence predicate; review alternatives and wording, retain explicit manual evidence routes.
- Batch corrections and then rerun all offline gates and changed live predicates. Workbench and blog still pending. No raw tenant data or pasted review reports committed.

## Federal authentication correction

CHBUND.1003–1005 now require migrationComplete before a matching modern policy is accepted. Microsoft documents Authenticator OTP and third-party software OATH as separate controls; 1005 additionally reads the beta isSoftwareOathEnabled flag (not exposed by documented v1.0 resource). Missing flag is Investigate, not pass. Beta service availability and official Annex 1 interpretation remain review gates. No new Graph scope. See [migration documentation](https://learn.microsoft.com/en-us/entra/identity/authentication/how-to-authentication-methods-manage) and [beta resource](https://learn.microsoft.com/en-us/graph/api/resources/microsoftAuthenticatorAuthenticationMethodConfiguration?view=graph-rest-beta).

## Scope guard tranche

Pinned native CIS scope helper explicitly ignores user/group and all-app exclusions; CISA legacy and privileged MFA predicates also ignore several narrowing conditions. Both packs now share a conservative post-pass guard for eight CA predicates and PIM. Potentially matching policies with exclusions (including legitimate emergency access) return Investigate, not automatic failure. Candidate detection deliberately over-approximates native matches, so unrelated candidates can cause review; no claim of effective policy simulation. Native result text retained. Empty or incomplete privileged inventory cannot establish a pass. Selected CH-IKT native reference non-matches become Investigate, not Swiss clause failures. Further review should test guard candidate completeness, metadata shape, actual policy scope and alternative designs. Mocks added; CI and actual runtime pending.

## FINMA admission boundary

1004–1007 are now unmapped evidence leads, not admitted reference ambitions. Their observations remain accessible without counting towards reference-profile coverage. Seven provisional ambitions remain; no stable admission inferred. The source and exact clause review still needs access to the official CIS benchmark. No tenant data used.

Follow-up: checked all six pinned CIS CA predicate implementations. Corrected registration user-action URN, ignored unrelated session-only policies, restricted device-code candidates to that flow, and verified built-in MFA IDs against [Microsoft Graph documentation](https://learn.microsoft.com/en-us/graph/api/authenticationstrengthroot-list-policies?view=graph-rest-1.0). Custom strength combinations remain a manual review. Updated FINMA framework version 0.2.2 for changed membership and lead runtime labels. Added targeted mocks. No new permissions.
