# Reference-source acceptance ledger

21 December 2026. This is an author-side review ledger, not independent approval. Six reference objectives remain provisional; five (1004–1008) are unadmitted evidence leads, excluded from the reference framework. A successful runtime result does not establish source independence.

| Objective | Source pair | Remaining release gate |
|---|---|---|
| MP.CHFINMA.1001 | CISA MS.AAD.3.6v1 (June 2023) + ASD ISM-1872 rev. 2 and ISM-1682 rev. 4 (September 2026) | Confirm exact recommendation scope, source lineage and alternatives independently. |
| MP.CHFINMA.1002 | CISA MS.AAD.1.1v1 (June 2023) + ASD ISM-1919 rev. 1 (September 2026) | Confirm exact recommendation scope, source lineage and alternatives independently. |
| MP.CHFINMA.1003 | CISA MS.AAD.7.4v1 (June 2023) + ASD ISM-1649 rev. 1 (June 2025) | Confirm exact recommendation scope, source lineage and alternatives independently. |
| MP.CHFINMA.1004 | CISA MS.SECURITYSUITE.5.1v1 (March 2026) + CIS M365 Foundations v7.0.0 §3.1.1 | Obtain official licensed CIS clause and establish recommendation-level lineage; unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1005 | CISA MS.EXO.1.1v2 (March 2025) + CIS M365 Foundations v7.0.0 §6.2.1 | Obtain official licensed CIS clause and establish recommendation-level lineage; unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1006 | CISA MS.SHAREPOINT.1.1v1 (June 2023) + CIS M365 Foundations v7.0.0 §7.2.3 | Obtain official licensed CIS clause and establish recommendation-level lineage; unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1007 | CISA MS.SHAREPOINT.1.2v1 (June 2023) + CIS M365 Foundations v7.0.0 §7.2.4 (L2) | Obtain official licensed CIS clause and establish recommendation-level lineage; unadmitted evidence lead; no Control mapping. |
| MP.CHFINMA.1008 | CISA MS.AAD.5.2v1, restrictive option + ASD ISM-2137 rev. 0 (September 2026) | Unadmitted evidence lead; no Control mapping. CISA explicitly allows an alternative. Confirm exact recommendation scope and lineage independently. |
| MP.CHFINMA.1009 | CISA MS.AAD.3.9v1 (February 2025) + ASD ISM-2140 rev. 0 (September 2026) | Confirm exact recommendation scope, source lineage and alternatives independently. |
| MP.CHFINMA.1010 | CISA MS.AAD.3.8v1 (June 2023) + ASD ISM-1920 rev. 1 (September 2026) | Confirm exact recommendation scope, source lineage and alternatives independently. |
| MP.CHFINMA.1011 | CISA MS.EXO.3.1v1 (June 2023) + ASD ISM-0861 rev. 3 (September 2022; December 2026 edition) | Confirm exact recommendation scope, source lineage and alternatives independently. |

## Corroboration rules

The four CISA/CIS pairs (1004–1007) are not independently accepted merely because two organisations publish similar recommendations. General logging guidance and general SaaS sharing guidance support the security objective but do not independently establish the exact Microsoft setting or OneDrive ceiling. Do not substitute them for the required corroboration.

Useful supporting material (not new admitted sources):
- [ASD Assessment evidence guide for enterprise IT](https://www.cyber.gov.au/essentials/publication/assessment-evidence-guide-for-enterprise-it): central security-event collection, protection and retention. Supports audit objective but not a particular Purview flag.
- [UK NCSC Using SaaS securely](https://www.ncsc.gov.uk/collection/cloud/using-cloud-services-securely/using-saas-securely): sharing access should be managed according to sensitivity and trusted recipients. Supports scoped sharing review, not a universal OneDrive ceiling.

For each row, independent reviewer records source edition and clause, whether guidance derives from the other recommendation, scope and exceptions, predicate limitations, decision and date. If independence cannot be established, retain the evidence as a manual/hybrid review lead rather than a stable reference assertion.

## Runtime acceptance

44 IDs were discovered in the installed-pack run of 15 December (Maester 3.0.0); zero execution errors. The consent correction passed all three offline CI jobs at commit 9326bec ([run 5](https://github.com/ekston/maester-pack-ch-ikt/actions/runs/49792781166)). Targeted live retest remains outstanding.

Unexercised CH-IKT predicates: 1010 requires an approved inactivity threshold; 1017 requires applicable feature-update policies; 1023/1024 require applicable endpoint policies and devices; 1025/1026 require authorised SecurityCompliance access. Do not create or weaken tenant controls merely to force a verdict. Use synthetic fixtures or a suitable disposable environment, record applicability and retain skip semantics.

No raw tenant report, customer details or tenant identifiers are included.
