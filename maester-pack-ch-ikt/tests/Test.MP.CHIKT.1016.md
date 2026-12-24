DE.CM-7 of the Swiss ICT minimum standard 2023 reads: "Monitor your system continuously to ensure that activities or access by unauthorised persons, devices and software are detected."

This indicator reads the explicit default-user permission-grant policy collection through Microsoft Graph. The native [CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1) is a comparison only; its predicate excludes two named policies but does not establish the absence of other self-consent policies. Link strength: **indicator**. Scope: Microsoft Entra ID applications.

**What a pass supports.** The explicit default-user permission-grant policy collection is empty or contains only the documented owned-resource DeveloperConsent policy.

**What it does not show.** This does not inspect existing grants, other role assignments or effective exceptions. Prevention is not continuous monitoring; indicator only, with no Control mapping or measure coverage.

**Non-pass.** Investigate means the collection contains another policy requiring review; it is not proof of unrestricted self-consent. Incomplete or malformed collection data and retrieval failures are errors, not passes.

#### Remediation action

Review the actual permission-grant policy definitions, default-user consent setting, existing grants and approved alternatives. Do not change settings merely to obtain a pass.

#### Related links

- [Microsoft Learn: authorisation and permission grant policies](https://learn.microsoft.com/en-us/microsoft-365/admin/misc/user-consent). The documented owned-resource-only example is a sufficient condition; other policy IDs are not automatically accepted.

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
