function Test-MtChiktEndpointRealtimeMonitoring {
    <#
    .SYNOPSIS
    Runs MT.1153 as partial technical evidence for DE.CM-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    With native default EffectivePolicy and OnlyAssigned options, at least one evaluated policy enables real-time monitoring and none explicitly disables it.
    Native settings can change the predicate. Does not prove effective coverage, exclusions or sensor state. Native check skips without applicable devices or policies.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1023',
        Title = 'Defender Antivirus real-time monitoring policy is configured (DE.CM-4)',
        Product = 'defender',
        Feature = 'endpoint-antivirus',
        Area = 'devices',
        ResourceType = 'Policy',
        Severity = 'High',
        Control = 'ch-ikt-2023:DE.CM-4',
        Service = 'Graph',
        Permission = ('Graph:Scope:DeviceManagementConfiguration.Read.All', 'Graph:Scope:DeviceManagementManagedDevices.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'MT.1153' -Reading 'With native default EffectivePolicy and OnlyAssigned options, at least one evaluated policy enables real-time monitoring and none explicitly disables it. Scope: Intune-managed Defender Antivirus policies for MDE-managed Windows devices.'
}
