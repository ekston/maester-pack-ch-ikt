function Test-MtChiktTeamsDlpPresence {
    <#
    .SYNOPSIS
    Runs CIS.M365.3.2.2 as indicator technical evidence for PR.DS-5 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    At least one enabled non-Copilot policy includes Teams, specifies All accounts without Teams location exceptions and is not administrative-unit scoped.
    Does not prove restrictive rule actions or enforcement. Indicator only. Scoped policies or other controls may be appropriate.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1026',
        Title = 'Enabled Teams DLP policy covers all accounts in policy metadata (PR.DS-5)',
        Product = 'purview',
        Feature = 'data-loss-prevention',
        Area = 'data-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Service = 'SecurityCompliance',
        License = 'COMMUNICATIONS_DLP',
        Permission = ('SecurityCompliance:Cmdlet:Get-DlpCompliancePolicy'),
        Tag = ('CHIKT', 'CHIKT-Indicator'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.3.2.2' -Reading 'At least one enabled non-Copilot policy includes Teams, specifies All accounts without Teams location exceptions and is not administrative-unit scoped. Scope: Microsoft Purview DLP policy metadata for Teams.'
}
