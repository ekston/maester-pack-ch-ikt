# Disable automatic forwarding at the remote-domain boundary

**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.** Not a FINMA requirement or approved institutional policy.

**Regulatory relevance:** [FINMA Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en), margin nos. 64, 76. Confirm entity scope and FINMA 2023/1 margins 2, 19–21. Margin 64 applies as a general anchor; margins 76–78 are exempt for category 4/5 banks and securities firms under margin 20. Confirm whether M365 holds or processes critical data.

**Rationale:** Automatic forwarding can persist after account compromise and disclose confidential correspondence.

## Candidate sources (corroboration not established)

- [CISA MS.EXO.1.1v2 (March 2025)](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/exo.md#msexo11v2): Disables automatic external forwarding, with specifically approved domains permitted.
- [CIS M365 Foundations v7.0.0 §6.2.1](https://www.cisecurity.org/benchmark/microsoft_365): Contextual comparator only: forwarding mechanisms audited differ from the local remote-domain predicate.
- [ASD Blueprint for Secure Cloud — Remote domains (accessed 22 December 2026)](https://blueprint.asd.gov.au/configuration/exchange-online/mail-flow/remote-domains/): Implementation/design example, not a second normative recommendation: Disables automatic forwarding on the default wildcard remote domain; does not establish that every specific-domain exception must be disabled.
- [Irish DPC Guidance for Organisations on Phishing and Social Engineering Attacks (October 2019), p. 5](https://www.dataprotection.ie/sites/default/files/uploads/2020-04/Guidance_for_Organisations_on_Phishing_and_Social_Engineering_Attacks_Oct19.pdf#page=5): Recommends preventing automatic external email forwarding by users as a phishing mitigation; supports default-off objective. No demonstrated adoption in bounded review; not a Microsoft-specific configuration.

Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved. Distinct publishers and substantive overlap; source lineage and exact built-in predicate still require independent review before admission to a release. The CIS requirement is referenced by identifier; verify against the official licensed benchmark v7.0.0. Maester 3.0.0 native CISA check treats empty output as passing and does not support the later AllowedForwardingDomains exception parameter. The local guarded read therefore tests the stricter default-off ambition and treats exceptions as review prompts. Owner approval of scoped ambition recorded 22 December 2026; additional sources are supporting or historical lineage evidence, not independent admission. See validation/finma-owner-admission-review.md in the repository. DPC October 2019 is a substantive public source lead; FBI/CISA coordinated guidance counts once. Owner re-reviewed 30 December 2026. Publish author-verified evidence and unresolved source/lineage limits transparently; community feedback is ongoing, not a publication prerequisite. No admission upgrade by owner decision alone.

**Scope:** Exchange Online remote-domain settings. The reference ambition is all domains disabled; any enabled domain prompts review, including an approved exception.

**Limitations:** Does not inspect mailbox forwarding, inbox rules, transport rules, outbound spam policies, connectors or other systems. A documented approved domain may be appropriate. No data is returned as a pass without a usable default remote domain.

**Interpretation:** Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.

#### Remediation action

Review the finding with the control owner before any change. Review the default and other remote domains in Exchange Admin Center, Mail flow. Verify business justification for any enabled domain and the separate outbound spam policies, transport and inbox rules. Allow documented operational exceptions only after validating domain ownership, business need and equivalent monitoring; examine other forwarding mechanisms separately. Equivalent enforcement through outbound anti-spam policies or other mechanisms needs separate assessment; remote-domain restrictions do not cover every administrator-configured forwarding path.

#### Related links

- Local guarded read; native check is a comparison reference only. [Maester comparison check CISA.MS.EXO.1.1](https://maester.dev/docs/tests/CISA.MS.EXO.1.1/)

<!--- Results --->
%TestResult%
