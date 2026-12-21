function Test-MtChiktMailMalwareScanned {
    <#
    .SYNOPSIS
    Reads Exchange malware-policy metadata as an unmapped indicator associated with DE.CM-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    The returned malware-policy inventory includes an enabled default policy, and every policy identified as enabled by the Maester inventory helper has attachment file filtering enabled and the AdminOnlyAccessPolicy quarantine tag.
    This is configuration metadata only, not proof that malware is detected, every recipient is covered, or messages are actually quarantined. The Maester helper infers enabled state from policy and rule metadata. No Control mapping or measure coverage.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1014',
        Title = 'Exchange malware-policy attachment filter and quarantine configuration (indicator) (DE.CM-4)',
        Product = 'exchange',
        Feature = 'anti-malware',
        Area = 'email-protection',
        ResourceType = 'Policy',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Low',
        Mitre = ('T1566.001', 'T1204.002'),
        Service = 'ExchangeOnline',
        Permission = ('ExchangeOnline:Cmdlet:Get-MalwareFilterPolicy', 'ExchangeOnline:Cmdlet:Get-MalwareFilterRule', 'ExchangeOnline:Cmdlet:Get-EOPProtectionPolicyRule'),
        Tag = ('CHIKT', 'CHIKT-Indicator'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChiktMalwarePolicyMetadata
}
