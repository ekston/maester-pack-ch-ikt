# Reference profile coverage

6 provisional reference objectives and 5 unadmitted evidence leads; no claim of circular coverage.

| Test | Ambition | Related margin nos. | Corroboration | Underlying test | Evidence |
|---|---|---|---|---|---|
| MP.CHFINMA.1001 | Require phishing-resistant MFA for highly privileged roles | 64, 78, 80 | CISA MS.AAD.3.6v1 (June 2023) + ASD ISM-1872 rev. 2 and ISM-1682 rev. 4 (September 2026) | CISA.MS.AAD.3.6 | Partial |
| MP.CHFINMA.1002 | Block legacy authentication that cannot enforce MFA | 64 | CISA MS.AAD.1.1v1 (June 2023) + ASD ISM-1919 rev. 1 (September 2026) | CISA.MS.AAD.1.1 | Partial |
| MP.CHFINMA.1003 | Prefer just-in-time privileged directory access over standing assignments | 64, 78, 80 | CISA MS.AAD.7.4v1 (June 2023) + ASD ISM-1649 rev. 1 (June 2025) | CIS.M365.5.3.1 | Partial |
| MP.CHFINMA.1004 | Enable Microsoft 365 unified audit ingestion | 65 | CISA MS.SECURITYSUITE.5.1v1 (March 2026) + CIS M365 Foundations v7.0.0 §3.1.1 | CIS.M365.3.1.1 | Unadmitted evidence lead |
| MP.CHFINMA.1005 | Disable automatic forwarding at the remote-domain boundary | 64, 76 | CISA MS.EXO.1.1v2 (March 2025) + CIS M365 Foundations v7.0.0 §6.2.1 | CISA.MS.EXO.1.1 (comparison; local read or inference) | Unadmitted evidence lead |
| MP.CHFINMA.1006 | Disable anonymous SharePoint sharing at tenant level | 64, 76, 78 | CISA MS.SHAREPOINT.1.1v1 (June 2023) + CIS M365 Foundations v7.0.0 §7.2.3 | CIS.M365.7.2.3 (comparison; local read or inference) | Unadmitted evidence lead |
| MP.CHFINMA.1007 | Infer OneDrive sharing upper bound from SharePoint | 64, 76, 78 | CISA MS.SHAREPOINT.1.2v1 (June 2023) + CIS M365 Foundations v7.0.0 §7.2.4 (L2) | CISA.MS.SHAREPOINT.1.2 (comparison; local read or inference) | Unadmitted evidence lead |
| MP.CHFINMA.1008 | Require authorised approval for ordinary user consent to third-party applications | 64 | CISA MS.AAD.5.2v1, restrictive option + ASD ISM-2137 rev. 0 (September 2026) | CIS.M365.5.1.5.1 (comparison; local read or inference) | Unadmitted evidence lead |
| MP.CHFINMA.1009 | Block device-code authentication by default | 64 | CISA MS.AAD.3.9v1 (February 2025) + ASD ISM-2140 rev. 0 (September 2026) | CIS.M365.5.2.2.12 | Partial |
| MP.CHFINMA.1010 | Require managed devices when registering security information | 64 | CISA MS.AAD.3.8v1 (June 2023) + ASD ISM-1920 rev. 1 (September 2026) | CIS.M365.5.2.2.10 | Partial |
| MP.CHFINMA.1011 | Configure DKIM signing for applicable Exchange sending domains | 64 | CISA MS.EXO.3.1v1 (June 2023) + ASD ISM-0861 rev. 3 (September 2022; December 2026 edition) | CIS.M365.2.1.9 (comparison; local read or inference) | Partial |
