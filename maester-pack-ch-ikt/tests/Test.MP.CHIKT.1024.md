DE.CM-4 of the Swiss ICT minimum standard 2023 reads: "Ensure that malware can be detected."

This test runs the built-in check [MT.1152](https://maester.dev/docs/tests/MT.1152) and reports its verdict under DE.CM-4. Link strength: **partial**. Scope: Intune-managed Defender Antivirus policies for MDE-managed Windows devices.

**What a pass supports.** With native default EffectivePolicy and OnlyAssigned options, at least one evaluated policy enables script scanning and none explicitly disables it.

**What it does not show.** Native settings can change the predicate. Does not prove effective coverage, exclusions or detection outcomes. Native check skips without applicable devices or policies.

**What a fail means.** The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.

#### Remediation action

Review [MT.1152](https://maester.dev/docs/tests/MT.1152) and the organisation's policy before changing settings.

#### Related links

- [ICT minimum standard 2023 (English PDF, BACS)](https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.

<!--- Results --->
%TestResult%
