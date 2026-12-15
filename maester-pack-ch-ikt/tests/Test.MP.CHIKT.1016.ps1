function Test-MtChiktUserConsentRestricted {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.1.5.1 as indicator technical evidence for DE.CM-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass indicates that ordinary user consent to third-party apps is restricted in Microsoft Entra ID.
    Prevention is not continuous monitoring: this does not demonstrate detection of unauthorised activity or access. Indicator only; no Control mapping or measure coverage.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1016',
        Title = 'Users cannot consent to apps accessing company data (DE.CM-7)',
        Product = 'entra',
        Feature = 'app-consent',
        Area = 'applications',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Low',
        Mitre = ('T1528', 'T1566.002'),
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Indicator'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.1.5.1' -Reading 'A pass indicates that ordinary user consent to third-party apps is restricted in Microsoft Entra ID. Scope: Microsoft Entra ID applications.'
}
