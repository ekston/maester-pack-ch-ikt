# Evidence routes and research backlog

Not an exhaustive requirements inventory. Review official document version, actor, normative keyword, scope and exceptions before adding a test. AR009 §1.1.3 takes precedence over AR015 where they conflict for the office automation tenant. Keep AR009 Annex 1's prescribed authentication architecture distinct from generic security recommendations.

| Source / area | Evidence beyond current tests | Next implementation step |
|---|---|---|
| AR009 §2.11.2–3 | Lockbox request log, quarterly reports, approval records | Define manual evidence checklist; consider audit-event extraction |
| AR009 §2.10 | Classification decisions, labels, publication and effective policies, permitted processing | Inventory labels and policy assignments; never infer absence of prohibited content |
| AR009 §2.9 | Monitoring, recurring audits, annual compliance reports | Collect configuration/log exports and process evidence |
| AR009 Annex 1 §1.4.3 | Employee group membership, sign-in methods, CBA, exceptions | Add explicit population inputs and test effective policy; no global mandatory CBA rule |
| AR009 Annex 1 §1.5.1 | Guest MFA, lifecycle, external tenant categorisation, resource access | Verify CA coverage and review effective permissions; anonymous Teams meeting access is explicitly permitted |
| AR009 Annex 2 | Power Platform environments, connector rules and approved exceptions | Obtain current official original, review API and permissions before mapping |
| E031 v2.2 Annex A | Permitted data use by device category and classification | Build matrix, cross-check with current federal data handling guidance; validate labels, device/session policies and human process separately |
| AR015 v1.0 §3.4.1 | On-premises authoritative lifecycle and 60-minute disablement propagation | Require source identity lifecycle timestamps; no claim from tenant snapshot alone |
| AR015 privileged access | Tenant-type specific rules, emergency accounts, role assignments and authentication | Extract exact subclauses, then compare to PIM and CA tests |

Future checks need a clause-level source reference and scope before any implementation. Do not map a generic CIS recommendation merely because it is security-related.
