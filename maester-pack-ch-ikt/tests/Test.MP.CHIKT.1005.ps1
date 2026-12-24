function Test-MtChiktNoStandingPrivilegedRoles {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.3.1 as partial technical evidence for PR.AC-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the least-privilege part of PR.AC-4 for the evaluated Microsoft Entra directory role inventory: users and groups activate roles through PIM, while service principals may hold time-limited assignments. Permanent emergency access assignments accepted by the native check require manual review in this pack.
    It does not show separation of functions, that permission levels were defined, or anything about application or Azure resource roles. Needs Entra ID P2 or ID Governance; skipped without it. Keep approved emergency access; Investigate is not a reason to remove it.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1005',
        Title = 'Privileged directory roles are activated when needed, not assigned permanently (PR.AC-4)',
        Product = 'entra',
        Feature = 'privileged-identity-management',
        Area = 'privileged-access',
        ResourceType = 'DirectoryRole',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1098.003'),
        Control = 'ch-ikt-2023:PR.AC-4',
        Service = 'Graph',
        License = ('AAD_PREMIUM_P2', 'Entra_Identity_Governance'),
        Permission = ('Graph:Scope:RoleManagement.Read.Directory', 'Graph:Scope:Directory.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.3.1' -Reading 'A pass supports the least-privilege part of PR.AC-4 for the evaluated Microsoft Entra directory role inventory: users and groups activate roles through PIM, while service principals may hold time-limited assignments. Permanent emergency access assignments accepted by the native check require manual review in this pack. Scope: Microsoft Entra ID privileged directory roles.'
}
