function Test-MtChiktAndroidAppDataEncryption {
    <#
    .SYNOPSIS
    Runs MT.1246 as partial technical evidence for PR.DS-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one assigned Android policy requires app-data encryption without waiving it when the device reports encryption.
    Does not prove encryption on all devices or effective app coverage; device encryption or other architecture may be an accepted alternative.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1021',
        Title = 'Android managed app data encryption is configured (PR.DS-1)',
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

    Invoke-MtChiktBuiltInCheck -Id 'MT.1246' -Reading 'At least one assigned Android policy requires app-data encryption without waiving it when the device reports encryption. Scope: Intune Android app protection policies.'
}
