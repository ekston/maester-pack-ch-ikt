function Test-MtChfinmaLegacyAuthentication {
    <#
    .SYNOPSIS
    Advisory reference ambition: Block legacy authentication that cannot enforce MFA.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1002',
        Title = 'Block legacy authentication that cannot enforce MFA (reference ambition)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1110', 'T1078.004'),
        Control = 'ch-finma-reference:LEGACY-AUTH',
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        License = 'AAD_PREMIUM',
        Permission = 'Graph:Scope:Policy.Read.All'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChfinmaReferenceCheck -Id 'CISA.MS.AAD.1.1'
}
