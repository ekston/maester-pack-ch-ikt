function Test-MtChiktUserConsentRestricted {
    <#
    .SYNOPSIS
    Reads the default-user consent policy as an indicator associated with DE.CM-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    The explicit default-user permission-grant policy collection is empty or contains only the documented owned-resource DeveloperConsent policy.
    This does not inspect existing grants, other role assignments or effective exceptions. Prevention is not continuous monitoring; indicator only, with no Control mapping or measure coverage.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1016',
        Title = 'Default-user app consent restriction (indicator)',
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

    Test-MtChiktConsentRestriction
}
