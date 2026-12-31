# Swiss Maester

> **Community feedback:** Swiss Maester is maintainer-verified against its documented scope, with limitations stated explicitly. Independent user findings and source challenges are welcomed through [GitHub issues](https://github.com/ekston/maester-pack-ch-ikt/issues/new/choose); see the [assurance process](ASSURANCE.md). Community uptake is not a prerequisite for publication. Do not attach real tenant reports.

**Selected Microsoft 365 configuration evidence for Swiss organisations.**

Swiss Maester extends [Maester](https://maester.dev/) with independently maintained Swiss evidence packs. [Second Reading](workbench/README.md) is the optional local companion for the parts of an assessment that require human judgement.

| Project | Role |
| --- | --- |
| Maester | Upstream technical testing engine and reporting. |
| Swiss Maester | Selected Swiss benchmark packs and their documented evidence scope. |
| Second Reading | Review imported evidence, record local judgement and track follow-up. |

It helps you answer three questions:

- What does Microsoft 365 currently do, within the scope that can be observed?
- Which Swiss guidance or voluntary hardening recommendation is relevant to that observation?
- What still needs evidence, architectural judgement, an exception, or action?

The project is independent of the Swiss authorities and FINMA. Neither a test result nor an assessment is a compliance certificate, a maturity assessment, or an endorsement of a particular configuration.

> **Public preview RC2.** Use [`swiss-maester-v0.9.0-rc.2`](https://github.com/ekston/maester-pack-ch-ikt/releases/tag/swiss-maester-v0.9.0-rc.2) with Maester 3.0.0. CHIKT 0.1.2-rc.6 (26 IDs), CHBUND 0.1.2-rc.4 (7), CHFINMA 0.2.2-rc.7 (11), and Second Reading 0.8-preview.7 (catalogue 0.4.5). The [scoped runtime and local acceptance](validation/candidate-2026-12-30.md) matched all 44 expected IDs and pack digests without Error or NotRun. It establishes technical execution, not compliance or full predicate coverage. Six CHFINMA ambitions remain provisional; five remain unadmitted evidence leads. Normal-trust remote installation, stable release and [Maester Packs index](https://packs.maester.cloud/) listing are still to be verified. See [release preparation](RELEASE-PREPARATION-1.0.md) and [assurance](ASSURANCE.md).

## Choose the relevant pack

| Pack | Who should consider it? | What it provides |
| --- | --- | --- |
| [CH-IKT](maester-pack-ch-ikt/) | Organisations using the Swiss ICT Minimum Standard 2023 | Selected partial M365 configuration evidence against individual measures. Indicators are not coverage. It complements, rather than replaces, the BACS assessment. |
| [CH-BUND](maester-pack-ch-bund/) | Organisations assessing the federal M365 architecture directive AR009, where applicable | Selected configuration evidence. Outside its defined federal scope, treat it as a voluntary reference, not a legal obligation. |
| [CH-FINMA](maester-pack-ch-finma/) | Financial-sector architects considering FINMA Circular 2023/1 and proportional hardening | Scoped architectural reference ambitions and evidence leads. The circular does not prescribe the Microsoft settings tested here. Confirm entity applicability and alternatives. |

The packs can be used separately or together. They can share underlying Maester observations and are not additive measures of coverage. Use your organisation's own applicability analysis, approved policies and evidence requirements.

## Why relatively few FINMA and DLP checks?

FINMA's risk and resilience expectations require evidence of effective controls, not a universal set of Microsoft configuration values. An organisation may achieve the objective through different technical or organisational controls. This project identifies selected scoped observations and reference hardening ambitions, rather than expanding the FINMA label to every sound enterprise setting. Use the wider native Maester suite for general hardening.

DLP is not an on/off setting that establishes adequate protection. [FINMA Guidance 03/2024, section 2.3](https://www.finma.ch/en/news/2024/06/20240607-mm-am-cyberrisiken/) highlights gaps when DLP protects customer or payment-card identifiers but overlooks other critical data. A policy's existence cannot establish relevant data classification, channels, matching, enforcement, exceptions, coverage and operational effectiveness. An organisation might use Purview, non-Microsoft controls or both. The two CHIKT DLP tests (1025/1026) are indicators only; use the [CHFINMA manual assessment](maester-pack-ch-finma/docs/manual-assessment.md) and Second Reading to review critical-data inventory, disclosure paths, alternative controls and actual evidence. The absence of a native Purview policy alone is not a FINMA failure.

The [release preparation](RELEASE-PREPARATION-1.0.md#finma-policy-challenge-scope-and-disposition) records the challenge's limitations and future evidence leads. No universal new configuration mandate was established; this is not proof of complete coverage.

## Quick start

### 1. Download and prepare

Download the **complete source archive** of the reviewed version from the [release page](https://github.com/ekston/maester-pack-ch-ikt/releases), not individual test files. Extract it to a private working location. Use the explicit RC2 release tag linked above; do not install from a moving branch for a repeatable assessment.

You need:

- PowerShell 7 and Maester **3.0.0** for this preview.
- The Exchange Online Management module if you run the Exchange-dependent checks.
- Authorised access to a suitable tenant, approved read permissions and any applicable service licences. Start with a development tenant. Review the specific pack manifests, the Maester approval prompt and the Microsoft consent prompt. Do not grant new scopes or change tenant settings just to obtain a pass.

Open PowerShell 7, change into the extracted repository root, and install Maester if it is not already present:

```powershell
Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser
Install-Module ExchangeOnlineManagement -Scope CurrentUser
Import-Module Maester -RequiredVersion 3.0.0
```

### 2. Install the packs you need, then run Maester

The following example installs all three packs into the current project, in a private local copy of the source. Omit any pack that is not relevant and remove its code from the Invoke-Maester command.

```powershell
Install-MtPack ./maester-pack-ch-ikt -Scope Project
Install-MtPack ./maester-pack-ch-bund -Scope Project
Install-MtPack ./maester-pack-ch-finma -Scope Project
Connect-Maester -Service Graph,ExchangeOnline
Invoke-Maester -Pack CHIKT,CHBUND,CHFINMA -SkipBuiltIn -OutputFolder ./test-results
```

Confirm that Graph and Exchange connections target the same authorised tenant. A standard Maester connection can request more read scopes than the selected packs use; inspect and approve only authorised access. See the individual packs for precise scopes and prerequisites. For example, CH-IKT 1010 needs your approved inactivity threshold, and the optional DLP checks may require separately authorised Security & Compliance access. Some checks can legitimately skip. CH-FINMA does not require a SharePoint/PnP connection.

The Swiss pack tests are designed for read-only collection. The native Maester suite can be included by omitting `-SkipBuiltIn`; overlapping observations will appear more than once.

### 3. Read the report

Open the Maester HTML report for detailed technical findings and remediation guidance. The result file needed for follow-up in the companion is the **Maester results JSON** generated in your output folder (often named `TestResults-…json`). It is not the HTML report, an affected-objects export, or the maintainer's acceptance summary.

| Machine verdict | What it means |
| --- | --- |
| Passed | The evaluated predicate matched; it does not establish effective control or compliance. |
| Failed | The specific technical predicate did not match. Assess the scope and context before changing anything. |
| Investigate | Review is needed: the evidence may be incomplete, a reference setting may not match, or alternatives/exceptions may apply. |
| Skipped / NotRun / Error | There is no usable result for the specific check. Resolve permissions, applicability or collection issues as appropriate, without assuming failure or success. |

Assessment status and evidence strength are different:

- **Partial technical evidence** supports part of a named requirement, not the whole measure.
- **Indicator** is a useful signal, without a framework coverage claim.
- **Provisional reference ambition** is a proposed hardening setting, not a regulatory requirement or independent admission.
- **Unadmitted evidence lead** is information worth reviewing; it is not part of the admitted reference framework.

Do not calculate a compliance percentage from these verdicts, or infer that an absent result is a failure.

## Optional: review evidence with Second Reading

Maester can be used by itself. Second Reading is useful if the next step is to review applicability, locate supporting evidence, document alternative controls, agree actions and return after the next run.

1. Open `workbench/index.html` from the downloaded archive on an approved device, or use a verified identical standalone release asset if provided. No server or sign-in is required. Try the fictional **Demo** first if you want to explore.
2. Start your own assessment. Import the Maester results JSON **locally** and confirm the review profiles. The first report suggests profiles from recognised test IDs; this is a convenience, not an applicability decision. Selecting a profile does not decide whether the standard applies legally.
3. Go to **Evidence & decisions**, or use the prioritised queue on **Overview**. Start with evidence gaps and changed observations, not attempts to turn everything green.
4. For a review item, check the original source, the linked observations and their limitations. Record applicable scope, local policy, evidence references/dates, alternative rationale, owner, due date, next action, outcome and follow-up status. A local decision never changes the imported Maester result. Select **Acknowledge the current linked technical snapshot** deliberately after reviewing it; unrelated edits retain the previous acknowledgement and any evidence-change warning.
5. Use **Management summary** for a compact snapshot of observations, judgements, follow-up and changes since the previous run. It is independent of list filters and hides the tenant display name by default. Print/save PDF locally or capture the report surface after reviewing it for sensitive information; it is not a compliance score.
6. Export a project JSON backup. If permitted, enable local browser persistence. To reassess later, reopen or import your project, then import the next report from the **same tenant**. Compare results on **Run history** and revisit changed evidence. Closed actions are not automatically reopened or closed by a test.

**Privacy and evidence handling:** the companion processes files locally, with no automatic upload or network requests. It retains a sanitised but potentially sensitive working record in memory or opt-in browser storage; browser storage is not encrypted by the app. Protect project files, reports and notes. Keep original reports and actual supporting evidence in your approved evidence store and record references, not attachments or secrets. The portable project JSON restores working state; CSV is a reporting export, not a restore format. Single editor, one tenant per project: no collaboration, authentication, formal approvals or audit-grade immutable history.

### An example

You want OneDrive to be internal-only while supporting governed external collaboration in SharePoint and Teams. A tenant-level SharePoint ceiling permitting guests does not establish OneDrive's actual setting. The FINMA OneDrive evidence lead may report **Investigate**.

Rather than weakening the collaboration architecture to obtain a pass, inspect the direct OneDrive setting, record the approved policy and evidence reference, and assess guest controls and exceptions. You can record **Supported within scope** for the human review where justified while the imported technical result stays **Investigate**. Neither decision proves FINMA compliance.

## Sources, versions and contribution

- [Individual pack documentation](#choose-the-relevant-pack) describes source edition, clause, scope, permissions, and limitations.
- [Assessment methodology](APPROACH.md) explains the distinction between evidence against an explicit source and reference hardening recommendations.
- [Release status and limitations](PUBLICATION.md) records the tested versions, source admission gates and remaining validation.
- [Second Reading documentation](workbench/README.md) covers data format, local persistence, use and troubleshooting.
- [Issues](https://github.com/ekston/maester-pack-ch-ikt/issues) are welcome, especially findings about ambiguous predicates, source alignment, installation and legitimate alternatives. Use synthetic or carefully redacted reproductions, never raw tenant reports.

The original code is MIT-licensed. Source publications retain their respective terms.

For maintainers: [handover](HANDOVER.md), [release runbook](RUNBOOK.md), [validation](validation/README.md), and the [prior README at the validated documentation checkpoint](https://github.com/ekston/maester-pack-ch-ikt/blob/69b2b42346e5a5cf90249fee0a6b5faddddd0e7b/README.md) preserve technical and release history. The application identity is agreed for the preview. RC2 preview has been published; normal-trust remote installation verification, the maintainer's stable release decision, and index acceptance remain open. Independent community feedback is welcome; it is not a prerequisite or an endorsement.
