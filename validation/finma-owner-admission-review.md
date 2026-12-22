# CH-FINMA owner admission review

Started 22 December 2026. Scope: the eleven technical checks in CH-FINMA 0.2.2-rc.3 at reviewed source commit `7c7202e63f5fae29bbd04db1f399802dfdafa39a` (Maester 3.0.0). This ledger records informed owner decisions, not independent external sign-off, regulatory compliance determinations, or confirmation that outstanding technical gates passed. Keep the release-candidate pack folders unchanged until the review batch is complete; any changes to them require fresh digest-based validation.

Admission evaluates regulatory relevance, exact recommendation scope, recommendation-level lineage, technical predicate, proportionality and alternative controls. An owner approval of a scoped reference ambition does not itself promote the existing provisional classification in the shipped catalogue.

| ID | Owner decision | Date | Remaining gate |
|---|---|---|---|
| MP.CHFINMA.1001 | Approve scoped reference ambition; partial evidence | 2026-12-22 | Independent source/admission verification; resolve native authentication-strength display-name issue and positive-path validation |
| MP.CHFINMA.1002–1011 | Not yet decided | | Review individually |

## MP.CHFINMA.1001 — phishing-resistant MFA for highly privileged roles

- **Regulatory relevance:** FINMA Circular 2023/1 margins 64, 78 and 80; margin 20 exempts category 4 and 5 banks/securities firms from 78 and 80 (not 64). This is a derived risk-reduction recommendation, not an explicit FINMA prescription for MFA or Conditional Access.
- **Recommendation alignment:** [Pinned CISA MS.AAD.3.6v1](https://github.com/cisagov/ScubaGear/blob/6e5a1a421b36c5a1fb3fd983b8c4bcd5b7a6c61d/PowerShell/ScubaGear/baselines/aad.md) (June 2023) addresses its defined highly privileged Entra roles. [ASD ISM-1872 rev. 2 / ISM-1682 rev. 4](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access) (September 2026 revisions, December 2026 edition) broadly address phishing-resistant MFA for human users; the privileged-human subset is consistent with both.
- **Lineage evidence:** ASD [June 2022 ISM](https://www.cyber.gov.au/sites/default/files/2023-03/Information%20Security%20Manual%20%28June%202022%29.pdf), control 1682 rev. 0 (September 2021), addresses verifier impersonation resistance; [March 2023 system hardening](https://www.cyber.gov.au/sites/default/files/2023-03/15.%20ISM%20-%20Guidelines%20for%20System%20Hardening%20%28March%202023%29.pdf), control 1682 rev. 1 (March 2023), expressly recommends phishing-resistant MFA before the cited CISA revision. This is substantive evidence of earlier ASD lineage, not definitive proof of distinct development or absence of common influence. ASD's broader population does not endorse CISA's exact role list or a particular Microsoft configuration.
- **Evidence:** guarded native CISA.MS.AAD.3.6 result; scope ambiguity, exclusions or alternative grants trigger Investigate. Does not establish complete privileged identity coverage, effective enforcement, authentication events, workload identities or critical data protection outside scope. Equivalent controls and emergency access arrangements require manual assessment. Remaining native display-name difference and actual positive-path verification are technical gates.
- **Owner decision (22 December 2026):** Approve as scoped, with partial evidence and stated alternatives, limitations and remaining technical validation. Preserve provisional catalogue status until the release admission gates are resolved; no independent external sign-off claimed.
