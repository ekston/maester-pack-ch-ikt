function Test-MtChiktIosAppDataEncryption {
    <#
    .SYNOPSIS
    Collects guarded local configuration evidence for PR.DS-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one returned targeted iOS app protection policy has consistent inclusion-assignment signals without exclusions and an explicit accepted app-data encryption mode.
    Does not establish effective device encryption, app or population coverage, or protection while unlocked. Accepted modes differ; legacy default policies are not inspected. Every other returned assigned or ambiguous policy must be resolved before a pass; the test does not simulate effective assignments.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1020',
        Title = 'Matching targeted iOS app encryption policy exists (PR.DS-1)',
        Product = 'intune',
        Feature = 'app-protection',
        Area = 'data-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Control = 'ch-ikt-2023:PR.DS-1',
        Service = 'Graph',
        License = 'INTUNE_A',
        Permission = ('Graph:Scope:DeviceManagementApps.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChiktTargetedMamPolicy -Platform iOS -Setting Encryption
}
