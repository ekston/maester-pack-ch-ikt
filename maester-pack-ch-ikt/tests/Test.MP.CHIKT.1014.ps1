function Test-MtChiktMailMalwareScanned {
    <#
    .SYNOPSIS
    Runs CISA.MS.EXO.10.1, CISA.MS.EXO.10.2 as partial technical evidence for DE.CM-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports DE.CM-4 for Exchange Online mail: messages are scanned for malware and those that contain it are quarantined or dropped.
    It covers mail only, not endpoints, file storage or other channels.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1014',
        Title = 'Mail is scanned for malware and malware is quarantined (DE.CM-4)',
        Product = 'exchange',
        Feature = 'anti-malware',
        Area = 'email-protection',
        ResourceType = 'Policy',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Low',
        Mitre = ('T1566.001', 'T1204.002'),
        Control = 'ch-ikt-2023:DE.CM-4',
        Service = ('ExchangeOnline', 'Graph'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CISA.MS.EXO.10.1', 'CISA.MS.EXO.10.2' -Reading 'A pass supports DE.CM-4 for Exchange Online mail: messages are scanned for malware and those that contain it are quarantined or dropped. Scope: Exchange Online mail flow.'
}
