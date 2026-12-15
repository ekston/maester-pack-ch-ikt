---
title: "Assessing Microsoft 365 against Swiss ICT requirements"
draft: true
---

A Microsoft 365 tenant can have a respectable Secure Score and still leave an uncomfortable question unanswered: which of the requirements that apply to my organisation does that score tell me anything about?

For a Swiss organisation, the answer depends on what it does and how it uses Microsoft 365. The ICT minimum standard is one useful reference. Banks have supervisory requirements to consider. Federal administration has something rather more specific: its own architecture and usage directives for Microsoft 365. They don't all ask the same questions, and they weren't written to be fed into a PowerShell script.

## Start with the requirement

There is no shortage of Microsoft 365 security checks. [Maester](https://maester.dev/) brings together several established sets of tests and makes it possible to add others. I'd rather reuse those checks than write yet another function to establish whether an administrator has MFA enabled. The interesting work is establishing what a result tells us about a particular Swiss requirement.

The [Swiss ICT minimum standard](https://www.bacs.admin.ch/en/ict-minimum-standard) is a good example. It asks organisations to manage security risks in a structured way, from identifying assets to recovering from incidents. A tenant configuration is only one part of the evidence needed. The [CH-IKT Maester pack](https://github.com/ekston/maester-pack-ch-ikt) maps existing technical checks to selected measures. Its initial release maps tests to nine of the standard's 108 measures, but that doesn't mean nine measures are fulfilled. It means there is evidence for parts of those measures, within a particular scope.

## The Confederation as a reference

I find the federal directives particularly interesting because they deal with the platform itself. [AR009](https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf) sets out the M365 architecture for the federal office automation service. [E031](https://www.bk.admin.ch/dam/de/sd-web/Sy45muQYu4qE/E031%20Einsatzrichtlinie%20Microsoft%20365%20DE%20V.2.2.pdf) addresses its use, and [AR015](https://www.bk.admin.ch/dam/de/sd-web/Y4DBMIu1-CGY/ar015-architekturvorgaben.pdf) deals with the wider Microsoft cloud ecosystem. The scope matters: these directives aren't automatically binding on every company with a Swiss address.

Take guest directory access. The [target architecture in AR009's first annex](https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf) limits a guest's access to their own properties for a defined collaboration scenario. The corresponding [CIS check](https://maester.dev/docs/tests/CIS.M365.5.1.6.2/) has historically accepted the less restrictive default guest role as well. A generic pass may therefore tell us less than we need to know. Reading the actual default guest role is useful, but even that won't tell us what permissions have been granted to a particular guest elsewhere.

Customer Lockbox is another example. AR009 requires a defined approval process for Microsoft's access to the M365 tenant. Maester can [check whether Customer Lockbox is enabled](https://maester.dev/docs/tests/CIS.M365.1.3.6/). Whether the right people approve requests, whether the relevant access is logged, and whether the reports reach the right people are different questions. I'd want to see those records as well.

## What should a test result mean?

I want each pack to tell the reader where the requirement comes from, what the test reads, what a pass or non-pass means, and where the remaining evidence comes from. If a check reads the default policy for a tenant, that's what it should say. If it cannot establish the policy's effective scope or a missing licence prevents the check from running, that needs to be visible in the report.

There is a practical reason for keeping those distinctions. Imagine a tenant that passes every available test but has no workable recovery plan. A green report shouldn't make anyone feel comfortable about that. Conversely, an unavailable check doesn't prove a control is absent. An auditor will need to understand both the result and how it was obtained.

## When a regulation doesn't specify a setting

The federal directives give us some fairly concrete things to test. FINMA's [Circular 2023/1](https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en) takes a different approach. It expects institutions in scope to manage cyber risks, protect critical data, and apply appropriate safeguards. It refers to international standards and practices. It also makes provision for proportionality, including exemptions for certain smaller institutions. It doesn't tell us which Conditional Access policy to deploy.

This is where I'd set a hurdle for our recommendations. If I suggest a particular security setting in response to a broadly worded requirement, I want at least two independently developed, recognised sources to support the actual recommendation. They must agree on more than the general objective. Three documents repeating the same advice aren't three independent sources. A product's documentation can tell us how to configure the setting, but that doesn't make the setting a regulatory requirement.

Take phishing-resistant MFA for highly privileged roles. Both the [CISA Entra baseline](https://github.com/cisagov/ScubaGear/blob/main/PowerShell/ScubaGear/baselines/aad.md) and the [Australian Information Security Manual](https://www.cyber.gov.au/ism/2026-12/guidelines-for-system-access) support phishing-resistant authentication. That gives us a reasonable ambition for an M365 environment. It doesn't follow that FINMA requires the precise CISA policy. The institution still needs to decide which identities and resources to protect, how it handles emergency access, and whether another implementation achieves the same outcome.

The hurdle matters just as much when the evidence is weak. Regular access reviews, for instance, don't automatically mean reviews every 90 days. I'd leave that interval to the organisation unless there is a source that actually specifies it, or the organisation has adopted it as policy.

## Where a setting stops being useful

Audit logging illustrates the distinction rather well. The [CISA security suite baseline](https://cisagov.github.io/ScubaGear/PowerShell/ScubaGear/baselines/securitysuite.html) and the [CIS Microsoft 365 benchmark](https://www.cisecurity.org/benchmark/microsoft_365) both support enabling unified auditing. That is something I can check. How long I can retrieve the logs, whether the SOC receives the events, and whether someone acts on them are separate matters. The Australian ISM and CISA both support keeping a year's history available, although their expectations about searchability differ. An institution might achieve that through its SIEM rather than buying a different M365 licence.

The same problem becomes even more apparent with outsourcing. [FINMA Circular 2018/3](https://www.finma.ch/en/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2018-03-01012021_de.pdf?sc_lang=en) deals with matters such as oversight, audit rights, and the ability to move an outsourced function. No tenant configuration test will establish that a contract gives the institution the rights it needs. I would want to see the contract and a practical exit exercise. That is not a shortcoming of Maester; it is a limit of what this kind of evidence can tell us.

## A family of packs

The existing CH-IKT pack is the starting point. The next candidate is a separate pack for the federal M365 directives. For the ICT minimum standard and the federal directives, I want evidence of conformity with the stated requirements, within the scope of each check. For financial services and other broadly worded regulatory sources, the goal is more architectural: identify blind spots and provide a well-supported hardening ambition. The FINMA prototype is being developed along those lines, and its results are not a compliance verdict. Keeping them separate allows an organisation to decide which sources actually apply, and prevents an architectural preference of the Confederation from being presented as a requirement for a private bank.

I expect many useful controls to be reused across these packs. Some will need specific tests because the Swiss source asks for something different. Others should never become a PowerShell test in the first place. The documentation needs to explain those cases too, and point to the evidence that would be needed for an assessment.

## Getting started

The [CH-IKT repository](https://github.com/ekston/maester-pack-ch-ikt) contains the current test mappings, instructions, and limitations. Start with its coverage document before running the tests. The [BACS ICT minimum standard](https://www.bacs.admin.ch/en/ict-minimum-standard) and its assessment material provide the broader context for the results.

The federal and financial-sector packs are development prototypes, not released tools. Their first checks and mappings need to be independently reviewed and validated in a development tenant before I recommend using them in an assessment. Feedback on the interpretation of the requirements and on missing evidence is as useful as feedback on the PowerShell.

### What happens after the run?

A configuration report is a snapshot. If a check raises a question about our backup design or the treatment of a guest account, the answer may take weeks and involve people who have never opened Maester. Running the same report again should not mean starting that discussion from scratch.

The companion Workbench is intended to keep the two sides together. It imports the Maester JSON results and adds space for evidence references, applicable scope, owners, architectural decisions, and follow-up. A subsequent import updates the observed test results without erasing those decisions. The prototype runs locally in a browser, with a portable project file rather than a central service. It is still a prototype, and the source reports and approved evidence remain the records of authority.

<!-- Editorial note, not for publication: the v0.8 consolidation uses one repository with independent pack subfolders and shared Workbench. Update all links after the migration PR is merged and versioned. -->
