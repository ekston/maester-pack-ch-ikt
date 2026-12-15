function Test-MtChiktIosAppDataEncryption {
    <#
    .SYNOPSIS
    Runs MT.1240 as partial technical evidence for PR.DS-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one assigned iOS policy configures an accepted app-data encryption mode.
    Does not prove effective encryption on all devices or protection while unlocked; accepted modes differ and require risk review.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1020',
        Title = 'iOS managed app data encryption is configured (PR.DS-1)',
        Product = 'intune',
        Feature = 'app-protection',
        Area = 'data-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Control = 'ch-ikt-2023:PR.DS-1',
        Service = 'Graph',
        License = 'INTUNE_A',
        Permission = ('Graph:Scope:DeviceManagementApps.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'MT.1240' -Reading 'At least one assigned iOS policy configures an accepted app-data encryption mode. Scope: Intune iOS app protection policies.'
}
