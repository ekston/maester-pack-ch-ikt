function Test-MtChfinmaRestrictUserConsent {
    <#
    .SYNOPSIS
    Unadmitted evidence lead: Require authorised approval for ordinary user consent to third-party applications.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1008',
        Title = 'Require authorised approval for ordinary user consent to third-party applications (unadmitted evidence lead)',
        Product = 'entra',
        Feature = 'app-consent',
        Area = 'applications',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1528', 'T1566.002'),
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-EvidenceLead'),
        Author = 'ekston',
        Permission = 'Graph:Scope:Policy.Read.All'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChfinmaConsentRestriction
}
