function Test-MtChiktFeatureUpdatesSupported {
    <#
    .SYNOPSIS
    Runs MT.1102 as indicator technical evidence for PR.IP-12 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass indicates that Windows devices under Intune feature update policies are kept on builds that still receive security updates.
    Indicator only, not counted as coverage: PR.IP-12 asks for a vulnerability handling procedure, which no tenant setting shows.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1017',
        Title = 'Windows feature update policies do not target end-of-support builds (PR.IP-12)',
        Product = 'intune',
        Feature = 'device-configuration',
        Area = 'devices',
        ResourceType = 'Policy',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = 'None',
        Service = 'Graph',
        License = 'INTUNE_A',
        Permission = ('Graph:Scope:DeviceManagementConfiguration.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Indicator'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'MT.1102' -Reading 'A pass indicates that Windows devices under Intune feature update policies are kept on builds that still receive security updates. Scope: Windows devices managed by Intune feature update policies.'
}
