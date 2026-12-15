function Test-MtChiktUserConsentRestricted {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.1.5.1 as partial technical evidence for DE.CM-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the unauthorised-software part of DE.CM-7 for Microsoft Entra ID: users cannot grant third-party apps access to company data on their own.
    This prevents rather than detects. It does not show the continuous monitoring that DE.CM-7 asks for.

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
        Control = 'ch-ikt-2023:DE.CM-7',
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.1.5.1' -Reading 'A pass supports the unauthorised-software part of DE.CM-7 for Microsoft Entra ID: users cannot grant third-party apps access to company data on their own. Scope: Microsoft Entra ID applications.'
}
