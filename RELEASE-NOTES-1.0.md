# Swiss Maester 1.0 — draft release notes

**Proposed wording only. Do not publish as written until the final gates in [release preparation](RELEASE-PREPARATION-1.0.md) are met and the maintainer approves the release.** Final source commit, tag, manifest versions, digests, CI and remote-installation results are deliberately not asserted yet.

Swiss Maester brings selected Swiss Microsoft 365 configuration evidence into Maester 3.0.0. It helps users examine technical observations against Swiss ICT guidance, the scope of federal M365 architecture directives, and reference hardening ambitions informed by FINMA Circular 2023/1. Second Reading, the optional companion for Swiss Maester, supports the human evaluation and follow-up that no tenant scanner can replace.

| Pack | Scope carried forward from RC2 |
| --- | --- |
| CHIKT | 26 IDs; partial evidence for nine of 108 measures, no direct coverage; six indicators. |
| CHBUND | Seven IDs; partial evidence for four AR009/Annex 1 clauses in the federal scope. |
| CHFINMA | Eleven IDs; six provisional reference ambitions, five unadmitted evidence leads (1004–1008). |
| Second Reading | Local import, separate technical verdict and human judgement, changed-evidence review and portable assessment backups; 65 review prompts in RC2 catalogue 0.4.5. |

The RC2 development-tenant acceptance matched all 44 expected IDs and digests without Error or NotRun; local companion import/export/reopen was confirmed. These are historical, scoped checks; final 1.0 verification results must be recorded separately. 44 test IDs are not 44 distinct technical controls. Real-world coverage of all predicate branches and independent community corroboration remain incomplete.

The project deliberately does not prescribe a universal DLP switch, native audit-retention duration or hosting geography. Assess the organisation's critical data, exposure paths, alternatives, scope and operational evidence. Use Maester's wider suite alongside the Swiss packs for general tenant hardening.

Independent community project, not made, endorsed or certified by FINMA, Swiss authorities or Maester. A test pass is a scoped observation, not a compliance verdict, score or proof of effectiveness. Review the [assurance policy](ASSURANCE.md) and pack limitations. Report findings through [GitHub issues](https://github.com/ekston/maester-pack-ch-ikt/issues/new/choose) with versions, exact IDs and synthetic or sanitised evidence. Never attach real reports, assessment backups or confidential tenant information.

**Before publication, replace:** final tag and commit; versions and digests; exact CI/scan/runtime/companion records; archive and asset links/checksum; remote installation verification status; index listing status (separate and per pack); any known limitations or changed scope. Do not claim pending gates as passed.
