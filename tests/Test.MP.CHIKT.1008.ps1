function Test-MtChiktDeviceCodeFlowBlocked {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.2.2.12 as partial technical evidence for PR.AC-3 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports PR.AC-3 in that a remote party cannot get a user's session through the device code flow: Conditional Access blocks it.
    It does not show the procedures PR.AC-3 asks for.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1008',
        Title = 'The device code sign-in flow is blocked (PR.AC-3)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1528', 'T1566'),
        Control = 'ch-ikt-2023:PR.AC-3',
        Service = 'Graph',
        License = 'AAD_PREMIUM',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.2.2.12' -Reading 'A pass supports PR.AC-3 in that a remote party cannot get a user''s session through the device code flow: Conditional Access blocks it. Scope: Microsoft Entra ID accounts, sign-in to cloud apps.'
}
