function Test-MtChiktRiskBasedPolicies {
    <#
    .SYNOPSIS
    Runs CIS.M365.5.2.2.6, CIS.M365.5.2.2.7 as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the risk-based part of PR.AC-7 for Microsoft Entra ID: Conditional Access acts on user risk and sign-in risk from Identity Protection.
    It does not show that the risk levels chosen match the organisation's own risk assessment. Needs Entra ID P2; skipped without it.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1004',
        Title = 'Sign-in risk and user risk policies are enabled (PR.AC-7)',
        Product = 'entra',
        Feature = 'conditional-access',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Mitre = 'T1078.004',
        Control = 'ch-ikt-2023:PR.AC-7',
        Service = 'Graph',
        License = 'AAD_PREMIUM_P2',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.5.2.2.6', 'CIS.M365.5.2.2.7' -Reading 'A pass supports the risk-based part of PR.AC-7 for Microsoft Entra ID: Conditional Access acts on user risk and sign-in risk from Identity Protection. Scope: Microsoft Entra ID accounts with Identity Protection.'
}
