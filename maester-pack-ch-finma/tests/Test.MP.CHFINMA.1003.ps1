function Test-MtChfinmaStandingPrivilege {
    <#
    .SYNOPSIS
    Advisory reference ambition: Prefer just-in-time privileged directory access over standing assignments.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 64, 78, 80; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1003',
        Title = 'Prefer just-in-time privileged directory access over standing assignments (reference ambition)',
        Product = 'entra',
        Feature = 'privileged-identity-management',
        Area = 'privileged-access',
        ResourceType = 'DirectoryRole',
        Severity = 'High',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = ('T1078.004', 'T1098.003'),
        Control = 'ch-finma-reference:JIT-PRIV',
        Service = 'Graph',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-Partial'),
        Author = 'ekston',
        License = ('AAD_PREMIUM_P2', 'Entra_Identity_Governance'),
        Permission = ('Graph:Scope:RoleManagement.Read.Directory', 'Graph:Scope:Directory.Read.All')
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [MaesterParameter(Setting = 'EmergencyAccessAccounts')]
        [object[]] $EmergencyAccessAccounts = @()
    )

    Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts $EmergencyAccessAccounts
}
