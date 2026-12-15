function Test-MtChfinmaDkimSigning {
    <#
    .SYNOPSIS
    Advisory reference ambition: Configure DKIM signing for applicable Exchange sending domains.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1011',
        Title = 'Configure DKIM signing for applicable Exchange sending domains (reference ambition)',
        Product = 'defender',
        Feature = 'email-authentication',
        Area = 'email-protection',
        ResourceType = 'Domain',
        Severity = 'Medium',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = ('T1566', 'T1684.002'),
        Control = 'ch-finma-reference:MAIL-DKIM',
        Service = 'ExchangeOnline',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        Permission = ('ExchangeOnline:Cmdlet:Get-AcceptedDomain', 'ExchangeOnline:Cmdlet:Get-DkimSigningConfig')
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChfinmaDkimConfiguration
}
