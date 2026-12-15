function Test-MtChfinmaOneDriveSharing {
    <#
    .SYNOPSIS
    Advisory reference ambition: Restrict OneDrive sharing to existing guests or internal users.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 76, 78; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1007',
        Title = 'Restrict OneDrive sharing to existing guests or internal users (reference ambition)',
        Product = 'sharepoint',
        Feature = 'external-sharing',
        Area = 'external-access',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'High',
        ImplementationCost = 'Medium',
        Mitre = ('T1213.002', 'T1530'),
        Control = 'ch-finma-reference:OD-SHARING',
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        Permission = 'Graph:Scope:SharePointTenantSettings.Read.All'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChfinmaSharingCeiling -Workload OneDrive
}
