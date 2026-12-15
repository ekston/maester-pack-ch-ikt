function Test-MtChiktLegacyAuthBlocked {
    <#
    .SYNOPSIS
    Runs CISA.MS.AAD.1.1 as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports PR.AC-7 in that sign-ins cannot fall back to legacy protocols that skip multi-factor authentication: a Conditional Access policy blocks legacy authentication.
    It does not show the risk assessment behind the authentication requirements.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1003',
        Title = 'Legacy authentication is blocked (PR.AC-7)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1110', 'T1078.004'),
        Control = 'ch-ikt-2023:PR.AC-7',
        Service = 'Graph',
        License = 'AAD_PREMIUM',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CISA.MS.AAD.1.1' -Reading 'A pass supports PR.AC-7 in that sign-ins cannot fall back to legacy protocols that skip multi-factor authentication: a Conditional Access policy blocks legacy authentication. Scope: Microsoft Entra ID accounts, sign-in to cloud apps.'
}
