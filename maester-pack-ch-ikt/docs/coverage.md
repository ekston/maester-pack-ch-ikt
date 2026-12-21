# Coverage

Generated from `tools/catalogue.json`. Do not edit by hand.

9 of 108 measures have at least one partial test: PR.AC-1, PR.AC-3, PR.AC-4, PR.AC-6, PR.AC-7, PR.DS-1, PR.DS-5, PR.PT-1, DE.CM-4. No test is a direct link. Indicator tests carry no `Control` and are not counted.

Several tests on one measure are not additive. They usually evidence the same clause from different angles; the measure's other clauses stay untested.

**A measure with a test is not a measure that is covered.** Each test evidences one clause within one scope. Measures without a test are not assessed by this pack.

| Measure | Test | Checks | Strength | Scope |
| --- | --- | --- | --- | --- |
| PR.AC-1 | MP.CHIKT.1010 No enabled account has gone longer without sign-in than the organisation allows | DISA.V-270204 | partial | Microsoft Entra ID user accounts, members and guests |
| PR.AC-3 | MP.CHIKT.1007 Conditional Access requires a managed device for access | CIS.M365.5.2.2.9 | partial | Microsoft Entra ID accounts, sign-in to cloud apps from outside the network |
| PR.AC-3 | MP.CHIKT.1008 The device code sign-in flow is blocked | CIS.M365.5.2.2.12 | partial | Microsoft Entra ID accounts, sign-in to cloud apps |
| PR.AC-4 | MP.CHIKT.1005 Privileged directory roles are activated when needed, not assigned permanently | CIS.M365.5.3.1 | partial | Microsoft Entra ID privileged directory roles |
| PR.AC-4 | MP.CHIKT.1006 Privileged users hold finer-grained roles instead of Global Administrator | CISA.MS.AAD.7.2 | indicator | Microsoft Entra ID directory roles |
| PR.AC-6 | MP.CHIKT.1011 Sign-in blocked for all returned shared mailbox accounts | CIS.M365.1.2.2 (comparison only; guarded local read) | partial | Exchange Online shared mailboxes and their Entra ID accounts |
| PR.AC-7 | MP.CHIKT.1001 Conditional Access requires MFA for all users | CIS.M365.5.2.2.2 | partial | Microsoft Entra ID accounts, sign-in to cloud apps |
| PR.AC-7 | MP.CHIKT.1002 Highly privileged roles must use phishing-resistant MFA | CISA.MS.AAD.3.6 | partial | Microsoft Entra ID highly privileged roles |
| PR.AC-7 | MP.CHIKT.1003 Legacy authentication is blocked | CISA.MS.AAD.1.1 | partial | Microsoft Entra ID accounts, sign-in to cloud apps |
| PR.AC-7 | MP.CHIKT.1004 Sign-in risk and user risk policies are enabled | CIS.M365.5.2.2.6, CIS.M365.5.2.2.7 | partial | Microsoft Entra ID accounts with Identity Protection |
| PR.AC-7 | MP.CHIKT.1009 SMS and voice call disabled in migrated authentication methods policy | CIS.M365.5.2.3.5 (comparison only; guarded local read) | partial | Microsoft Entra ID authentication methods policy |
| PR.DS-1 | MP.CHIKT.1013 BitLocker full disk encryption is configured in Intune | MT.1123 | partial | Windows devices managed by Intune |
| PR.DS-1 | MP.CHIKT.1020 Matching targeted iOS app encryption policy exists | MT.1240 (comparison only; guarded local read) | partial | Intune iOS app protection policies |
| PR.DS-1 | MP.CHIKT.1021 Matching targeted Android app encryption policy exists | MT.1246 (comparison only; guarded local read) | partial | Intune Android app protection policies |
| PR.DS-5 | MP.CHIKT.1018 Matching targeted iOS app data transfer policy exists | MT.1239 (comparison only; guarded local read) | partial | Intune iOS app protection policies |
| PR.DS-5 | MP.CHIKT.1019 Matching targeted Android app data transfer policy exists | MT.1245 (comparison only; guarded local read) | partial | Intune Android app protection policies |
| PR.DS-5 | MP.CHIKT.1025 Enabled non-Copilot Purview DLP policy exists | CIS.M365.3.2.1 | indicator | Microsoft Purview DLP policy metadata |
| PR.DS-5 | MP.CHIKT.1026 Enabled Teams DLP policy covers all accounts in policy metadata | CIS.M365.3.2.2 | indicator | Microsoft Purview DLP policy metadata for Teams |
| PR.IP-12 | MP.CHIKT.1017 Windows feature update policies do not target end-of-support builds | MT.1102 | indicator | Windows devices managed by Intune feature update policies |
| PR.PT-1 | MP.CHIKT.1012 Unified audit logging and mailbox auditing are on | CIS.M365.3.1.1, CISA.MS.EXO.13.1 | partial | Microsoft 365 unified audit log and Exchange Online mailboxes |
| DE.CM-4 | MP.CHIKT.1014 Exchange malware-policy attachment filter and quarantine configuration (indicator) | CISA.MS.EXO.10.1, CISA.MS.EXO.10.2 (comparison only; guarded local read) | indicator | Exchange Online mail flow |
| DE.CM-4 | MP.CHIKT.1015 The highest-priority Safe Attachments policy is enabled | CIS.M365.2.1.4 | partial | Exchange Online mail with Defender for Office 365 |
| DE.CM-4 | MP.CHIKT.1022 Collaboration Safe Attachments tenant setting is enabled | CIS.M365.2.1.5 (comparison only; guarded local read) | partial | Microsoft 365 ATP policy for SharePoint, OneDrive and Teams |
| DE.CM-4 | MP.CHIKT.1023 Defender Antivirus real-time monitoring policy is configured | MT.1153 | partial | Intune-managed Defender Antivirus policies for MDE-managed Windows devices |
| DE.CM-4 | MP.CHIKT.1024 Defender Antivirus script scanning policy is configured | MT.1152 | partial | Intune-managed Defender Antivirus policies for MDE-managed Windows devices |
| DE.CM-7 | MP.CHIKT.1016 Default-user app consent restriction (indicator) | CIS.M365.5.1.5.1 (comparison only; guarded Graph read) | indicator | Microsoft Entra ID applications |
