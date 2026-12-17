function Test-MtChfinmaSharePointSharing {
    <#
    .SYNOPSIS
    Unadmitted evidence lead: Disable anonymous SharePoint sharing at tenant level.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 76, 78; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1006',
        Title = 'Disable anonymous SharePoint sharing at tenant level (unadmitted evidence lead)',
        Product = 'sharepoint',
        Feature = 'external-sharing',
        Area = 'external-access',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'Medium',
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

    Test-MtChfinmaSharingCeiling -Workload SharePoint
}
