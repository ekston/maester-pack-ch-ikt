function Test-MtChiktPrivilegedPhishingResistantMfa {
    <#
    .SYNOPSIS
    Runs CISA.MS.AAD.3.6 as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports PR.AC-7 for the accounts with the highest risk in Microsoft Entra ID: Conditional Access requires a phishing-resistant authentication strength for highly privileged roles.
    It does not show that the organisation classified these roles as high risk, and it covers only directory roles in Entra ID.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1002',
        Title = 'Highly privileged roles must use phishing-resistant MFA (PR.AC-7)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'privileged-access',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1566.002'),
        Control = 'ch-ikt-2023:PR.AC-7',
        Service = 'Graph',
        License = 'AAD_PREMIUM',
        Permission = ('Graph:Scope:Policy.Read.All', 'Graph:Scope:RoleManagement.Read.Directory'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CISA.MS.AAD.3.6' -Reading 'A pass supports PR.AC-7 for the accounts with the highest risk in Microsoft Entra ID: Conditional Access requires a phishing-resistant authentication strength for highly privileged roles. Scope: Microsoft Entra ID highly privileged roles.'
}
