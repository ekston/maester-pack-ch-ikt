function Test-MtChiktAndroidAppDataBoundary {
    <#
    .SYNOPSIS
    Collects guarded local configuration evidence for PR.DS-5 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one returned targeted Android app protection policy has consistent inclusion-assignment signals without exclusions, restricts outbound transfer and clipboard sharing, and blocks Save As and app backup.
    Does not establish effective assignments, app coverage, exceptions, conflicts, allowed transfer routes or protection of all users. Legacy default policies are outside this observation. Every other returned assigned or ambiguous policy must be resolved before a pass; the test does not simulate effective assignments.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1019',
        Title = 'Matching targeted Android app data transfer policy exists (PR.DS-5)',
        Product = 'intune',
        Feature = 'app-protection',
        Area = 'data-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Control = 'ch-ikt-2023:PR.DS-5',
        Service = 'Graph',
        License = 'INTUNE_A',
        Permission = ('Graph:Scope:DeviceManagementApps.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChiktTargetedMamPolicy -Platform Android -Setting Transfer
}
