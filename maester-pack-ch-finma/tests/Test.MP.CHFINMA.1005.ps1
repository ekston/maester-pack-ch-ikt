function Test-MtChfinmaExternalForwarding {
    <#
    .SYNOPSIS
    Advisory reference ambition: Disable automatic forwarding at the remote-domain boundary.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 76; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1005',
        Title = 'Disable automatic forwarding at the remote-domain boundary (reference ambition)',
        Product = 'exchange',
        Feature = 'mail-flow',
        Area = 'email-protection',
        ResourceType = 'Domain',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1114.003', 'T1048'),
        Control = 'ch-finma-reference:MAIL-FORWARD',
        Service = 'ExchangeOnline',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        Permission = 'ExchangeOnline:Cmdlet:Get-RemoteDomain'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChfinmaRemoteDomainForwarding
}
