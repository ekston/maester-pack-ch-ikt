function Test-MtChiktAuditLogEnabled {
    <#
    .SYNOPSIS
    Runs CIS.M365.3.1.1, CISA.MS.EXO.13.1 as partial technical evidence for PR.PT-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the producing-logs part of PR.PT-1 for Microsoft 365: the unified audit log records activity and mailbox auditing is enabled.
    It does not show the log requirements PR.PT-1 asks the organisation to define, nor that anyone checks the logs. Relies on the pinned Maester Exchange Online cmdlet resolution; ambiguous Exchange/Security & Compliance connections require review.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1012',
        Title = 'Unified audit logging and mailbox auditing are on (PR.PT-1)',
        Product = 'purview',
        Feature = 'audit',
        Area = 'logging-and-detection',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Low',
        Mitre = ('T1685.002', 'T1070.008', 'T1098.002', 'T1564.008', 'T1586.002'),
        Control = 'ch-ikt-2023:PR.PT-1',
        Service = 'ExchangeOnline',
        Permission = ('ExchangeOnline:Cmdlet:Get-AdminAuditLogConfig', 'ExchangeOnline:Cmdlet:Get-OrganizationConfig'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.3.1.1', 'CISA.MS.EXO.13.1' -Reading 'A pass supports the producing-logs part of PR.PT-1 for Microsoft 365: the unified audit log records activity and mailbox auditing is enabled. Scope: Microsoft 365 unified audit log and Exchange Online mailboxes.'
}
