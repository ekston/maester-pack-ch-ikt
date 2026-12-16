function Test-MtChiktWeakAuthMethodsDisabled {
    <#
    .SYNOPSIS
    Reads authentication policy migration and SMS/voice method state as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    The tenant authentication methods policy reports migrationComplete, and its SMS and voice call configurations explicitly report disabled.
    Does not inspect email OTP, other authentication methods, actual sign-ins, external identity providers, or whether the institution's chosen authentication strength is proportionate to risk.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1009',
        Title = 'SMS and voice call disabled in migrated authentication methods policy (PR.AC-7)',
        Product = 'entra',
        Feature = 'authentication-methods',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1566.002', 'T1621', 'T1111'),
        Control = 'ch-ikt-2023:PR.AC-7',
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChiktMigratedSmsVoicePolicy
}
