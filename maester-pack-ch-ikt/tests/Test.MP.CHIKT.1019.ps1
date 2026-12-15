function Test-MtChiktAndroidAppDataBoundary {
    <#
    .SYNOPSIS
    Runs MT.1245 as partial technical evidence for PR.DS-5 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one assigned Android policy restricts outbound transfer and clipboard sharing, blocks Save As and app backup.
    Does not establish all users, apps, exclusions, assignments or effective protection. Validate approved transfers and alternative controls.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1019',
        Title = 'Android managed app data transfer is restricted (PR.DS-5)',
        Product = 'intune',
        Feature = 'app-protection',
        Area = 'data-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Control = 'ch-ikt-2023:PR.DS-5',
        Service = 'Graph',
        License = 'INTUNE_A',
        Permission = ('Graph:Scope:DeviceManagementApps.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'MT.1245' -Reading 'At least one assigned Android policy restricts outbound transfer and clipboard sharing, blocks Save As and app backup. Scope: Intune Android app protection policies.'
}
