# FINMA 2018/3 — outsourcing review for M365

Selected evidence routes, no automated tests or compliance claims. [Circular 2018/3, consolidated version with amendments effective January 2021](https://www.finma.ch/en/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2018-03-01012021_de.pdf?sc_lang=en). Confirm the current applicable authoritative text and entity/function scope before use. Source references below are margin numbers, not community control IDs.

Start by determining whether the specific M365-supported function is a significant outsourced function under margins 2–7. Assess the service arrangement, not just the product or its licence; applicable entities differ from circular 2023/1. Check group treatment (22), individual conditions/exemptions (36) and special provisions (36.1–36.3). These obligations cannot be established by a configuration scanner.

| Margin | Review topic | M365 evidence to request |
|---|---|---|
| 14–15.1 | Outsourcing inventory | Function and data flows, Microsoft/MSP and relevant subcontractors, recipients, accountable unit; inventory update history |
| 16–17 | Due diligence and concentration | Risk analysis, service specification, supplier assessment, dependency and concentration map (identity, tenant, productivity, security, backup) |
| 18–18.1 | Provider change and orderly exit | Documented migration/exit scenarios, export paths, data fidelity and identity dependencies, rehearsal results; consider 36.1/36.2 |
| 19–21 | Responsibilities and control | Signed responsibilities, service levels, control ownership, monitoring, instruction rights; consider 36.3 |
| 23 | Accountability | Named accountable institution role, approvals and oversight |
| 24–25 | Security and emergency arrangements | Contractual security requirements, monitoring, continuity framework; tenant tests can supply partial technical observations only |
| 26–29 | Audit and supervision | Enforceable inspection/audit rights, audit scope and independent assurance, regulator information access and evidence of ability to exercise rights |
| 30–31 | Overseas outsourcing | Enforceable audit access across jurisdictions, Swiss access to information required for restructuring or resolution; no blanket Switzerland-only storage inference |
| 32–35 | Agreement and subcontractors | Executed agreement, change notifications, flow-down obligations, termination rights, internal approval |

## Architectural discussion: exit feasibility

Ask for an inventory of Exchange mail and calendars, SharePoint/OneDrive content and versions, permissions and labels, identities and applications, Teams and Power Platform dependencies, and required audit history. Establish what can be exported with its context and what needs reconstruction. Identify transition dependencies and recovery/exit time objectives. Test representative exports and restores in an isolated environment. These are recommended discussion points, not requirements for a particular tool or backup vendor. A Customer Lockbox flag, geographic tenant setting or successful backup job cannot establish contractual auditability, exit feasibility or service-provider compliance.
