# Architectural assurance worksheet (manual / hybrid)

Not scored by Maester. Complete per tenant or relevant critical business function; assign an owner, record the approved policy and evidence references, scope, collection date, exceptions, and decision. Evidence states: supported, deviation requiring review, not applicable with justification, or not assessed. Do not attach customer data to a public issue.

## Logging and monitoring — 2023/1 margin 65

Reference ambition: collect security events and retain at least 12 months of retrievable history, with timely search for investigations. [CISA Security Suite 5.2v1](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/securitysuite.html#mssecuritysuite52v1) recommends at least three months searchable and twelve retrievable; [ASD ISM-1988](https://www.cyber.gov.au/ism/2026-12/guidelines-for-security-assurance) recommends twelve months searchable. Distinguish retrievable from searchable and the native product from the end-to-end service. This is a provisional reference ambition, not a FINMA period. Validate independence before release. Apply local data protection, minimisation and retention rules.

| Question | Evidence | Owner (suggested) |
|---|---|---|
| What sources support detection of risks to critical data and assets? | Asset inventory, threat scenarios, log source matrix and coverage gaps | Security architecture / SOC |
| Is unified audit ingestion on? | MP.CHFINMA.1004 | M365 platform |
| Are all required logs received? | End-to-end samples from Entra sign-ins, directory audit, Exchange, SharePoint, OneDrive and other relevant workloads; record timestamps and gaps | SOC |
| Can historical events be retrieved for the approved period? | Licence and retention policies per population/event type; SIEM/archive retention and a sample search/restore at the boundary | SOC / records management |
| Are log stores protected against unauthorised deletion? | Access assignments, segregation, retention and tamper-protection controls; controlled test | SOC |
| Does detection and response work? | Detection scenarios, alert routing and incident drill records | SOC |

## Critical data and DLP — 2023/1 margins 64, 75–78 (check applicability)

[CISA Security Suite 3.1–3.2](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/securitysuite.html) supports protecting defined sensitive data with DLP across relevant workloads. The [Western Australian Auditor General report](https://audit.wa.gov.au/reports-and-publications/reports/microsoft-365-security-controls-state-entities/) recommends similar measures but explicitly uses CIS/CISA/ASD in its audit criteria, so it is useful evidence of implementation gaps, not independent normative corroboration. No native DLP mandate is admitted in this increment. The following questions guide architecture discussion, not a verdict.

| Question | Evidence | Owner (suggested) |
|---|---|---|
| Which data is critical, confidential or subject to professional secrecy? | Approved classification, information inventory, data flows and owners | Data owners / risk |
| Which routes can disclose it? | Matrix for Exchange, SharePoint, OneDrive, Teams, endpoint, browser, mobile, external SaaS and relevant AI/agent workflows | Architecture |
| Which controls protect each route? | Native Purview and/or third-party control design, active modes, included/excluded populations, labels and classifiers | Security architecture |
| Do policy actions work as intended? | Approved synthetic test cases covering block, warn, override, permitted transfers and false positives | Data protection / test team |
| Are bypasses handled? | Exceptions, unmanaged clients, guest access, forwarding and alternate channels, monitoring and remediation | Risk / SOC |

## External collaboration — margins 64, 76–78

Reference: MP.CHFINMA.1005–1007. Review the tenant ceiling, but also the business and data scope. A sharing link is not evidence of a legitimate business need; conversely, an approved external collaboration design need not be prohibited.

| Question | Evidence | Owner (suggested) |
|---|---|---|
| Who may invite external identities and share sensitive information? | Guest provisioning workflow, role assignments, approved domains, access reviews and sponsor accountability | IAM / business |
| Are external collaborators confined to the intended resources? | Sample effective site, group and file permissions; Teams shared-channel and cross-tenant access review | M365 platform |
| Are legitimate exceptions governed? | Approved domain list, link exceptions, expiry, compensating controls and validation | Control owner |
| Are historic links and unowned external accounts addressed? | Inventory, access review evidence and revocation samples | M365 platform / IAM |

## Record the outcome

Copy this record for each question: `ID | applicable scope | source | approved policy | observed evidence link/date | exceptions and alternatives | review outcome | accountable owner | next review`. A pass against a native check is not a substitute for this record.

## Owner-reviewed hybrid evidence — RC4

| Review | Direct evidence to record, separately from Maester verdict |
|---|---|
| 1007 OneDrive | Internal-only inferred only when SharePoint ceiling is disabled; otherwise obtain the direct OneDrive Admin Center sharing slider or validated read-only property. Record value, scope, date, evidence reference, owner and governed SharePoint/Teams collaboration design. Inconclusive inference is not a detected deviation; for justified external-sharing exceptions record risk, compensating controls and review date. |
| 1010 Registration | Record actual registration-policy target, all grant combinations, user/application exclusions and additional scope conditions. Managed-device configuration is an automated reference; hybrid join alone does not establish compliance. Verify controlled strong authentication, identity proofing and scoped/time-limited TAP issuance, supervised first enrolment, new/replacement/guest devices, recovery and actual registration events. Record the alternative rationale and evidence, not just a named policy. |
| 1008 Consent | Functioning approval process, existing grants, roles, application-only access, restricted low-risk alternative and documented developer-owned-resource exception. |
| 1009 Device code | Document authorised usage, device and scope restrictions, operational exceptions and sign-in monitoring. |
| 1011 DKIM | Verify actual sending domains and gateways, public DNS selectors/keys, representative delivered signatures and DMARC alignment separately. |

In Workbench use the linked CHFINMA.EXT.02/03 and CHFINMA.REV.02 reviews. Record scope and evidence references before marking supported; record explicit rationale for an alternative. A manual decision never rewrites the technical result. Older or unknown pack versions do not establish the revised 1007/1010 predicates. All decisions remain advisory and subject to independent admission.
