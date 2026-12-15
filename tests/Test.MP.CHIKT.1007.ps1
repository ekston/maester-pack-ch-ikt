function Test-MtChiktManagedDeviceRequired {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.2.2.9 as partial technical evidence for PR.AC-3 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports PR.AC-3 for access to cloud apps: Conditional Access requires a compliant or Entra hybrid joined device, which limits remote access to managed devices.
    It does not show the procedures PR.AC-3 asks for, and it does not cover VPN, remote desktop or on-premises remote access.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1007',
        Title = 'Conditional Access requires a managed device for access (PR.AC-3)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'access-control',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'High',
        ImplementationCost = 'High',
        Mitre = 'T1078.004',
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

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.2.2.9' -Reading 'A pass supports PR.AC-3 for access to cloud apps: Conditional Access requires a compliant or Entra hybrid joined device, which limits remote access to managed devices. Scope: Microsoft Entra ID accounts, sign-in to cloud apps from outside the network.'
}
