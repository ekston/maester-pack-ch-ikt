function Test-MtChiktBitLockerConfigured {
    <#
    .SYNOPSIS
    Runs MT.1123 as partial technical evidence for PR.DS-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the confidentiality part of PR.DS-1 for Windows devices managed by Intune: a policy configures BitLocker full disk encryption.
    A policy is not the outcome: it does not show that each device is encrypted. It covers neither integrity nor availability of stored data, nor servers or cloud storage.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1013',
        Title = 'BitLocker full disk encryption is configured in Intune (PR.DS-1)',
        Product = 'intune',
        Feature = 'endpoint-security',
        Area = 'devices',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = 'T1005',
        Control = 'ch-ikt-2023:PR.DS-1',
        Service = 'Graph',
        License = 'INTUNE_A',
        Permission = ('Graph:Scope:DeviceManagementConfiguration.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'MT.1123' -Reading 'A pass supports the confidentiality part of PR.DS-1 for Windows devices managed by Intune: a policy configures BitLocker full disk encryption. Scope: Windows devices managed by Intune.'
}
