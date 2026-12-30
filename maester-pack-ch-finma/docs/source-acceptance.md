# Reference-source acceptance ledger

> **30 December 2026:** The [owner record](../../validation/finma-owner-review-2026-12-30.md) and [assurance policy](../../ASSURANCE.md) supersede the mandatory external reviewer gate. Earlier dispositions remain historical; no classifications or independent assurance claims are upgraded.

Updated 22 December 2026. This is an owner/author-side review ledger, not independent approval. Six reference objectives remain provisional; five (1004–1008) are unadmitted evidence leads, excluded from the reference framework. A successful runtime result does not establish source independence.

Owner review completed 22 December: nine scoped approvals and two revisions. See the [decision register](../../validation/finma-owner-admission-review.md). RC4 incorporates the sources and scoped reference ambitions without promoting a control. Historical sources may demonstrate temporal precedence, not absence of common influence.

| Objective | Sources reviewed by owner (additional sources in catalogue/help) | Remaining release gate |
|---|---|---|
| MP.CHFINMA.1001 | CISA MS.AAD.3.6v1 (June 2023); ASD ISM-1872 rev. 2 and ISM-1682 rev. 4 (September 2026); ASD ISM-1682 rev. 0 (September 2021; June 2022 edition); ASD ISM-1682 rev. 1 (March 2023) | Independent recommendation-level lineage; native strength display-name and positive path.  Provisional. |
| MP.CHFINMA.1002 | CISA MS.AAD.1.1v1 (June 2023); ASD ISM-1919 rev. 1 (September 2026); UK NCSC Incident trends report (October 2018–April 2019), Office 365 remediation | Independent lineage and alternative-control scope.  Provisional. |
| MP.CHFINMA.1003 | CISA MS.AAD.7.4v1 (June 2023); ASD ISM-1649 rev. 1 (June 2025); ASD ISM-1649 rev. 0 (September 2021; December 2022 edition); UK NCSC Protecting system administration with PAM (15 August 2018) | Independent lineage; positive PIM path and emergency/service/PAM exceptions.  Provisional. |
| MP.CHFINMA.1004 | CISA MS.SECURITYSUITE.5.1v1 (March 2026); CIS M365 Foundations v7.0.0 §3.1.1; ASD Blueprint for Secure Cloud — Audit policies (accessed 22 December 2026) | Independent licensed CIS and lineage; qualified EXO read and operational evidence.  Unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1005 | CISA MS.EXO.1.1v2 (March 2025); CIS M365 Foundations v7.0.0 §6.2.1; ASD Blueprint for Secure Cloud — Remote domains (accessed 22 December 2026) | Independent lineage; CIS contextual only, ASD default boundary; approved exceptions.  Unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1006 | CISA MS.SHAREPOINT.1.1v1 (June 2023); CIS M365 Foundations v7.0.0 §7.2.3; ASD Blueprint for Secure Cloud — SharePoint sharing design (accessed 22 December 2026); ASD Blueprint for Secure Cloud — Sharing configuration (accessed 22 December 2026) | Independent licensed CIS and lineage; retain authenticated new guests and site evidence.  Unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1007 | CISA MS.SHAREPOINT.1.2v1 (June 2023); CIS M365 Foundations v7.0.0 §7.2.4 (L2); ASD Blueprint for Secure Cloud — OneDrive sharing (accessed 22 December 2026); Government of Canada Security Playbook for Microsoft 365 §2.3.4 (accessed 22 December 2026) | Independent licensed CIS and lineage; hybrid internal-only predicate and direct evidence review.  Unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1008 | CISA MS.AAD.5.2v1, restrictive option; ASD ISM-2137 rev. 0 (September 2026); ASD Blueprint for Secure Cloud — User consent settings (accessed 22 December 2026) | Independent lineage; restricted low-risk alternative, developer-owned resource exception, approval workflow and existing grants.  Unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1009 | CISA MS.AAD.3.9v1 (February 2025); ASD ISM-2140 rev. 0 (September 2026); Swiss NCSC Week 48: Device code phishing (1 December 2026) | Independent lineage; documented operational exceptions, scope/device/sign-in evidence.  Provisional. |
| MP.CHFINMA.1010 | CISA MS.AAD.3.8v1 (June 2023); ASD ISM-1920 rev. 1 (September 2026); ASD ISM-1920 rev. 0 (June 2024); ASD Blueprint for Secure Cloud — Register security info with strong auth (accessed 22 December 2026); NIST SP 800-63B-4 — Authenticator Event Management (accessed 22 December 2026) | Independent lineage and guarded managed-device reference; alternative grant, onboarding and recovery evidence.  Provisional. |
| MP.CHFINMA.1011 | CISA MS.EXO.3.1v1 (June 2023); ASD ISM-0861 rev. 3 (September 2022; December 2026 edition); ASD ISM-0861 rev. 3 (September 2022; December 2022 edition); UK NCSC Create and manage a DKIM record (7 October 2019); Swiss NCSC Week 17: Ongoing CEO scams targeting Swiss communes (29 April 2025) | Independent lineage; external gateway, DNS, delivered signature and DMARC alignment evidence.  Provisional. |

## Corroboration rules

The four CISA/CIS pairs (1004–1007) are not independently accepted merely because two organisations publish similar recommendations. ASD Blueprint adds specific configuration support; source lineage still requires independent review. CIS is an author-side licensed comparison only, and Canada references CIS. Distinguish broad outcomes, functional settings, stricter options and exact predicate alignment; do not count multiple publications from the same lineage as independent sources.

Useful supporting material (not new admitted sources):
- [ASD Assessment evidence guide for enterprise IT](https://www.cyber.gov.au/essentials/publication/assessment-evidence-guide-for-enterprise-it): central security-event collection, protection and retention. Supports audit objective but not a particular Purview flag.
- [UK NCSC Using SaaS securely](https://www.ncsc.gov.uk/collection/cloud/using-cloud-services-securely/using-saas-securely): sharing access should be managed according to sensitivity and trusted recipients. Supports scoped sharing review, not a universal OneDrive ceiling.

For each row, independent reviewer records source edition and clause, whether guidance derives from the other recommendation, scope and exceptions, predicate limitations, decision and date. If independence cannot be established, retain the evidence as a manual/hybrid review lead rather than a stable reference assertion.

## Runtime acceptance

44 IDs were discovered in the installed-pack run of 15 December (Maester 3.0.0); zero execution errors. The consent correction passed all three offline CI jobs at commit 9326bec ([run 5](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49792781166)). Targeted live retest remains outstanding.

Unexercised CH-IKT predicates: 1010 requires an approved inactivity threshold; 1017 requires applicable feature-update policies; 1023/1024 require applicable endpoint policies and devices; 1025/1026 require authorised SecurityCompliance access. Do not create or weaken tenant controls merely to force a verdict. Use synthetic fixtures or a suitable disposable environment, record applicability and retain skip semantics.

No raw tenant report, customer details or tenant identifiers are included.

## Targeted review reconciliation (22 December 2026)

Three AI-assisted reviews of f0f49f5 confirm the cited margin locators with visual review by two reviewers; category carve-outs were checked by those reviewers against printed or extracted circular text, not reverified by the maintainer. ASD Blueprint configuration pages are implementation examples, not separate normative recommendations. For 1006, the reviewed design page has contradictory internal-only and restricted guest-sharing statements; the selected no-Anyone floor is derived from stricter examples. For 1007, CIS.M365.7.2.4 is the preferred comparison/direct evidence route, not a new service dependency. Canada points to CIS; its exact clause citation remains unresolved. Swiss NCSC on 1011 is context, not specific outbound-signing support. No licensed CIS inspection took place in these reviews. Keep the six provisional/five unadmitted classifications; see [reconciliation](../../validation/finma-owner-batch-review-reconciliation-2026-12-22.md).

The owner approved the [auditable recommendation-level lineage rule](../../APPROACH.md#recommendation-level-corroboration-owner-decision-22-december-2026) on 22 December 2026. This supersedes proof of independent development, not the substantive two-source, scope, evidence and human-review gates. No row is promoted by this change.
