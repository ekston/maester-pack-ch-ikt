function Test-MtChfinmaExternalForwarding {
    <#
    .SYNOPSIS
    Unadmitted evidence lead: Disable automatic forwarding at the remote-domain boundary.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 76; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1005',
        Title = 'Disable automatic forwarding at the remote-domain boundary (unadmitted evidence lead)',
        Product = 'exchange',
        Feature = 'mail-flow',
        Area = 'email-protection',
        ResourceType = 'Domain',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1114.003', 'T1048'),
        Service = 'ExchangeOnline',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-EvidenceLead'),
        Author = 'ekston',
        Permission = 'ExchangeOnline:Cmdlet:Get-RemoteDomain'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChfinmaRemoteDomainForwarding
}
