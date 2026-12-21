function Test-MtChiktFineGrainedAdminRoles {
    <#
    .SYNOPSIS
    Runs CISA.MS.AAD.7.2 as indicator technical evidence for PR.AC-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass indicates that the native ratio of evaluated Global Administrator user principals to other highly privileged role user principals is no more than one, with at least one Global Administrator user observed.
    Indicator only, not counted as coverage. The CISA check passes when Global Administrators are no more numerous than holders of other highly privileged roles; that ratio is CISA's, and the Swiss standard sets none. It does not show separation of functions. The role helper expands returned members of assigned groups; this is not an effective privilege or identity coverage assessment.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1006',
        Title = 'Privileged users hold finer-grained roles instead of Global Administrator (PR.AC-4)',
        Product = 'entra',
        Feature = 'roles',
        Area = 'privileged-access',
        ResourceType = 'User',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = ('T1098.003', 'T1136.003', 'T1651'),
        Service = 'Graph',
        Permission = ('Graph:Scope:RoleManagement.Read.Directory', 'Graph:Scope:Directory.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Indicator'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CISA.MS.AAD.7.2' -Reading 'A pass indicates that the native ratio of evaluated Global Administrator user principals to other highly privileged role user principals is no more than one, with at least one Global Administrator user observed. Scope: Microsoft Entra ID directory roles.'
}
