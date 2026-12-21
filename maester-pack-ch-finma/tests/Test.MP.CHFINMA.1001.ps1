function Test-MtChfinmaPrivilegedMfa {
    <#
    .SYNOPSIS
    Advisory reference ambition: Require phishing-resistant MFA for highly privileged roles.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 78, 80; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1001',
        Title = 'Require phishing-resistant MFA for highly privileged roles (reference ambition)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'privileged-access',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1566.002'),
        Control = 'ch-finma-reference:PRIV-MFA',
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        License = 'AAD_PREMIUM',
        Permission = ('Graph:Scope:Policy.Read.All', 'Graph:Scope:RoleManagement.Read.Directory')
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChfinmaReferenceCheck -Id 'CISA.MS.AAD.3.6'
}
