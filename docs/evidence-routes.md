# Evidence routes by category

Where the evidence for each category of the IKT-Minimalstandard 2023 has to come from, before any tenant setting is considered. Category-level classification, adapted from a crosswalk drafted with ChatGPT on 15 Dec 2026; not checked measure by measure.

By this classification, 12 categories holding 41 of the 108 measures are organisational (route O): no tenant setting is evidence for them. The other 67 sit in mixed or OT categories, where a tenant setting can evidence at most one technical clause.

**Evidence-route legend**

| Code | Primary evidence | What a tenant setting can do |
| --- | --- | --- |
| O | Organisational / process | At most an indicator; policies, role ownership, exercises, reports and records are decisive. |
| T | Technical | Can provide partial or direct evidence within a declared technical scope. |
| OT | Operational technology / physical | Microsoft 365 is normally out of scope; obtain network, device, plant or physical-security evidence. |
| M | Mixed | A setting may demonstrate one technical condition, while process/OT evidence remains required. |

## Categories of the 2023 baseline

The 2023 baseline is technology-neutral. It uses five functions and 108 measures; the categories below are the correct first reader-facing level before expanding to the individual measure rows.

| Function | Category (measure count) | What the baseline asks for | Primary route | Bounded Microsoft 365 evidence, where relevant |
| --- | --- | --- | --- | --- |
| Identify | Asset Management (6) | Current inventory of assets, software, data flows, external systems, criticality and roles. | M | Entra/Intune device inventories are indicators only; they cannot demonstrate a complete enterprise or OT inventory. |
| Identify | Business Environment (5) | Critical role, services, dependencies and resilience needs. | O | None. |
| Identify | Governance (4) | Security policy, legal/regulatory obligations, roles and risk management. | O | None. |
| Identify | Risk Assessment (6) | Vulnerability/threat/risk assessment and risk communication. | M | Secure Score or Defender findings may feed an assessment; they do not constitute the assessment. |
| Identify | Risk Management Strategy (3) | Defined risk tolerance, priorities and resourcing. | O | None. |
| Identify | Supply Chain Risk Management (5) | Supplier risk, contractual obligations, monitoring and tested response/recovery arrangements. | O | Supplier assurance, audit reports and exercises; no tenant setting proves this. |
| Protect | Access Control (7) | Entitlements, physical access, remote access, least privilege, network integrity, identity verification and risk-proportionate authentication. | M | Conditional Access, MFA, privileged-role assignments and PIM can evidence defined cloud clauses; physical/network/remote-process scope remains outside. |
| Protect | Awareness & Training (5) | Training and role awareness for staff, privileged users, leadership, suppliers and physical-security staff. | O | Campaign configuration is not proof of participation or competency. |
| Protect | Data Security (8) | Protection of stored/transmitted data, disposal, capacity, DLP, integrity and separated development/test environments. | M | Encryption, compliance and Purview configuration can evidence narrow technical clauses; classifications, procedures and non-M365 data remain outside. |
| Protect | Information Protection Processes & Procedures (12) | Baselines, lifecycle, change, backups, policy, physical environment and vulnerability processes. | M | Configuration exists evidence only; plans, approvals, review cadence and recovery testing need separate records. |
| Protect | Maintenance (2) | Recorded, timely and authorised maintenance, including remote maintenance. | M | Activity/audit records can contribute, but authorisation and execution process must be evidenced elsewhere. |
| Protect | Protective Technology (5) | Audit/logging rules, removable-media protection, minimum functionality, protected networks/control networks and resilience mechanisms. | M / OT | Unified audit log or Intune controls can show limited cloud/device configuration; logging governance, OT networks and resilience architecture require other evidence. |
| Detect | Anomalies & Events (5) | Normal behaviour, analysis, aggregation, impact and alert thresholds. | M | Defender/SIEM configuration can show sensors/rules, not the approved baselines or operational analysis. |
| Detect | Continuous Monitoring (8) | Network, physical asset, user, malware, supplier, unauthorised-device/software and vulnerability monitoring. | M / OT | Defender, Intune and Entra supply a bounded tenant view; OT, facilities, supplier activity and full enterprise coverage remain outside. |
| Detect | Detection Processes (5) | Roles, requirements, testing, communications and continuous improvement for detection. | O | Alerting configuration is not evidence of tested detection processes or reporting. |
| Respond | Response Planning (1) | Executable incident-response plan. | O | None. |
| Respond | Communications (5) | Known roles, reporting criteria, information sharing, stakeholder coordination and public relations. | O | None. Reports and notification records are required evidence. |
| Respond | Analysis (5) | Investigation, forensics, classification, information flows and incident severity. | M | Security telemetry can support investigation, not prove analytical process quality. |
| Respond | Mitigation (3) | Containment, remediation and vulnerability mitigation. | M | Remediation configuration/tickets may contribute; decision-making and effectiveness need records. |
| Respond | Improvements (2) | Lessons learned and response-plan improvements. | O | None. |
| Recover | Recovery Planning (1) | Executable recovery plan. | O | Backup settings alone are insufficient. |
| Recover | Improvements (2) | Lessons learned and recovery-plan improvements. | O | None. |
| Recover | Communications (3) | Recovery communications, reputation management and stakeholder updates. | O | None. |

### Reader guardrail: reports are not “settings”

Measures in **DE.DP**, **RS.CO**, **RS.RP**, **RS.IM**, **RC.RP**, **RC.IM** and **RC.CO** require organisational evidence: approved procedures, designated owners, exercise records, incident/recovery reports, communications records and improvement actions. A Maester report may show the state of a technical control; it does not demonstrate that those reporting and handling duties were performed.
