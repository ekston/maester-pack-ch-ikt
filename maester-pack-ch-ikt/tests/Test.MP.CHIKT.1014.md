DE.CM-4 of the Swiss ICT minimum standard 2023 reads: "Ensure that malware can be detected."

Reads the pinned Maester Get-MtExoThreatPolicyMalware inventory. CISA.MS.EXO.10.1 and .10.2 are comparison checks only: they evaluate EnableFileFilter and QuarantineTag, not observed detection. Link strength: **indicator**. Scope: Exchange Online mail flow.

**What a pass supports.** The returned malware-policy inventory includes an enabled default policy, and every policy identified as enabled by the Maester inventory helper has attachment file filtering enabled and the AdminOnlyAccessPolicy quarantine tag.

**What it does not show.** This is configuration metadata only, not proof that malware is detected, every recipient is covered, or messages are actually quarantined. The Maester helper infers enabled state from policy and rule metadata. No Control mapping or measure coverage.

**Non-pass.** Investigate means the returned enabled policy metadata does not match the reference predicate. Missing default or malformed inventory is an error, never a pass. No regulatory non-conformity is inferred.

#### Remediation action

Review mail protection policies, recipient scope, external gateways and actual malware detection evidence with the messaging owner.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
