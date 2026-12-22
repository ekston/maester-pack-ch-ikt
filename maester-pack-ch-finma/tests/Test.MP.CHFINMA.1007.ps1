function Test-MtChfinmaOneDriveSharing {
    <#
    .SYNOPSIS
    Unadmitted evidence lead: Prefer internal-only OneDrive sharing (hybrid evidence).
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 76, 78; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1007',
        Title = 'Prefer internal-only OneDrive sharing (hybrid evidence) (unadmitted evidence lead)',
        Product = 'sharepoint',
        Feature = 'external-sharing',
        Area = 'external-access',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'High',
        ImplementationCost = 'Medium',
        Mitre = ('T1213.002', 'T1530'),
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-EvidenceLead'),
        Author = 'ekston',
        Permission = 'Graph:Scope:SharePointTenantSettings.Read.All'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChfinmaSharingCeiling -Workload OneDrive
}
