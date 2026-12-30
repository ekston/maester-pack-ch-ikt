# Require trusted authentication-method registration

**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64. FINMA 2023/1 margin 64 is a general protective-measures anchor; confirm entity scope, risk, data and proportionality under margins 2 and 19–21. This is not a prescribed configuration.

**Rationale:** Unauthorised registration of new authentication methods can preserve access after credential compromise. Use trusted, controlled enrolment and recovery workflows.

## Sources under review

- [CISA MS.AAD.3.8v1 (June 2023)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md#msaad38v1): Recommends (SHOULD) managed devices for MFA registration.
- [ASD ISM-1920 rev. 1 (September 2026)](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access): Prevents self-enrolment into MFA from untrustworthy devices for systems handling sensitive data.
- [ASD ISM-1920 rev. 0 (June 2024)](https://www.cyber.gov.au/sites/default/files/2024-06/15.%20ISM%20-%20Guidelines%20for%20System%20Hardening%20%28June%202024%29.pdf#page=18): Historical scope of trusted source devices for MFA self-enrolment; postdates cited CISA revision.
- [ASD Blueprint for Secure Cloud — Register security info with strong auth (accessed 22 December 2026)](https://blueprint.asd.gov.au/configuration/entra-id/protection/conditional-access/policies/register-security-info/): Implementation/design example, not a second normative recommendation: Illustrates phishing-resistant authentication and TAP authentication strength with defined exclusions instead of mandatory device grant; alternative requires review.
- [NIST SP 800-63B-4 — Authenticator Event Management (accessed 22 December 2026)](https://pages.nist.gov/800-63-4/sp800-63b/events/): Authenticator binding assurance and lifecycle requirements support controlled registration and recovery; no managed-device mandate.

Separate authoritative publishers; recommendation-level independence and exact population/predicate alignment are not established. Microsoft implementation documentation is not independent corroboration. Owner-reviewed revision recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Guarded native CIS managed-device reference implementation: enabled broad all-user Register security information CA, compliant-device grant alone or compliant device OR hybrid-joined device. Other grant paths and onboarding/recovery alternatives require separate manual evidence. Hybrid join alone does not establish compliance.

**Limitations:** The observed configuration is not proof of actual enrolment coverage, device trustworthiness, approved identity proofing, helpdesk recovery, absence of malicious registration or effective policy evaluation. Unsupported or bypass-capable alternative grants and narrowing conditions require Investigate. A stronger AND policy or a legitimate alternative can fail the native comparison. ASD scope is sensitive data; all-user setting is a conservative reference. Verify actual onboarding impact, including expansion to Windows Hello for Business and macOS Platform SSO; TAP does not satisfy compliant-device grant itself. Multiple enabled registration policies and exclusions remain Investigate intentionally: additional policies may strengthen protection and the guard is not an effective-policy simulator. Pilot new devices before enforcement; compliance may not yet be established during first enrolment.

**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Map registration and recovery journeys; validate CA user-action policy scope and complete grant semantics. Pilot onboarding of new/replacement/guest devices and emergency recovery. Review registration events and record direct evidence and approved exceptions in the hybrid Workbench review. See https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-all-users-security-info-registration for implementation and rollout details. Do not remove approved emergency-access exclusions merely to obtain a Passed verdict; record scope and equivalent safeguards instead. Review controlled strong authentication, identity-verified and scoped/time-limited Temporary Access Pass, supervised first enrolment, guest and recovery workflows. Verify strength combinations, issuance, identity proofing, scope, exclusions, monitoring and recovery outcomes; record evidence and rationale separately from the automated verdict. Assess guest onboarding separately; TAP cannot be assumed to be available for guests.

#### Related links

- Reuses the native Maester check. [Maester comparison check CIS.M365.5.2.2.10](https://maester.dev/docs/tests/CIS.M365.5.2.2.10/)

<!--- Results --->
%TestResult%
