function Test-MtChiktAndroidAppDataEncryption {
    <#
    .SYNOPSIS
    Collects guarded local configuration evidence for PR.DS-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one returned targeted Android app protection policy has consistent inclusion-assignment signals without exclusions, explicitly requires app data encryption and explicitly does not waive it when device encryption is enabled.
    Does not establish effective encryption or app and population coverage. Device encryption may be an accepted alternative; legacy default policies are not inspected. Every other returned assigned or ambiguous policy must be resolved before a pass; the test does not simulate effective assignments.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1021',
        Title = 'Matching targeted Android app encryption policy exists (PR.DS-1)',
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

    Test-MtChiktTargetedMamPolicy -Platform Android -Setting Encryption
}
