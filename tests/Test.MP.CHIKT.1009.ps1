function Test-MtChiktWeakAuthMethodsDisabled {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.2.3.5 as partial technical evidence for PR.AC-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the access-data part of PR.AC-1 for Microsoft Entra ID: SMS, voice call and email one-time passcode are disabled in the authentication methods policy.
    It does not show the procedure for granting and managing permissions that PR.AC-1 asks for.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1009',
        Title = 'Weak authentication methods are disabled (PR.AC-1)',
        Product = 'entra',
        Feature = 'authentication-methods',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1566.002', 'T1621', 'T1111'),
        Control = 'ch-ikt-2023:PR.AC-1',
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.2.3.5' -Reading 'A pass supports the access-data part of PR.AC-1 for Microsoft Entra ID: SMS, voice call and email one-time passcode are disabled in the authentication methods policy. Scope: Microsoft Entra ID authentication methods policy.'
}
