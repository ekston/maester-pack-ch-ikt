function Test-MtChiktSafeAttachmentsEnabled {
    <#
    .SYNOPSIS
    Runs CIS.M365.2.1.4 as partial technical evidence for DE.CM-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports configuration evidence for DE.CM-4 in Exchange Online: the policy selected by the native check has Safe Attachments enabled, action Block and the expected quarantine policy.
    Does not establish actual detonation, recipient coverage, policy precedence across the population, or malware detection outcomes. Needs Defender for Office 365 Plan 1 or higher; skipped without it.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1015',
        Title = 'The highest-priority Safe Attachments policy is enabled (DE.CM-4)',
        Product = 'defender',
        Feature = 'safe-attachments',
        Area = 'email-protection',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Low',
        Mitre = ('T1566.001', 'T1204.002'),
        Control = 'ch-ikt-2023:DE.CM-4',
        Service = ('ExchangeOnline', 'Graph'),
        License = 'ATP_ENTERPRISE',
        Permission = ('ExchangeOnline:Cmdlet:Get-SafeAttachmentPolicy', 'ExchangeOnline:Cmdlet:Get-SafeAttachmentRule', 'ExchangeOnline:Cmdlet:Get-ATPProtectionPolicyRule', 'ExchangeOnline:Cmdlet:Get-ATPBuiltInProtectionRule'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.2.1.4' -Reading 'A pass supports configuration evidence for DE.CM-4 in Exchange Online: the policy selected by the native check has Safe Attachments enabled, action Block and the expected quarantine policy. Scope: Exchange Online mail with Defender for Office 365.'
}
