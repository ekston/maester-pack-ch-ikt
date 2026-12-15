function Test-MtChfinmaBlockDeviceCode {
    <#
    .SYNOPSIS
    Advisory reference ambition: Block device-code authentication by default.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1009',
        Title = 'Block device-code authentication by default (reference ambition)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1528'),
        Control = 'ch-finma-reference:DEVICE-CODE',
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        License = 'AAD_PREMIUM',
        Permission = 'Graph:Scope:Policy.Read.All'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChfinmaReferenceCheck -Id 'CIS.M365.5.2.2.12'
}
