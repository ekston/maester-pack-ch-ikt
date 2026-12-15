function Test-MtChiktAllUsersMfa {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.2.2.2 as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the multi-factor part of PR.AC-7 for sign-ins to cloud apps through Microsoft Entra ID: an enabled Conditional Access policy requires MFA for all users.
    It does not show that the strength of authentication was set against a risk assessment, which is what PR.AC-7 asks for, nor anything outside Entra ID.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1001',
        Title = 'Conditional Access requires MFA for all users (PR.AC-7)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1110'),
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

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.2.2.2' -Reading 'A pass supports the multi-factor part of PR.AC-7 for sign-ins to cloud apps through Microsoft Entra ID: an enabled Conditional Access policy requires MFA for all users. Scope: Microsoft Entra ID accounts, sign-in to cloud apps.'
}
