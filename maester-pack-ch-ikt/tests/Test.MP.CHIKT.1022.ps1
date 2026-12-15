function Test-MtChiktCollaborationMalwareDetection {
    <#
    .SYNOPSIS
    Runs CIS.M365.2.1.5 as partial technical evidence for DE.CM-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    The single returned ATP policy matches collaboration Safe Attachments and two additional Safe Documents settings.
    Failure may be due only to Safe Documents. Inspect individual fields. Does not prove actual scanning, coverage or detection effectiveness.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1022',
        Title = 'Safe Attachments and Safe Documents configuration matches reference (DE.CM-4)',
        Product = 'defender',
        Feature = 'safe-attachments',
        Area = 'email-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Control = 'ch-ikt-2023:DE.CM-4',
        Service = ('ExchangeOnline', 'Graph'),
        License = 'ATP_ENTERPRISE',
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.2.1.5' -Reading 'The single returned ATP policy matches collaboration Safe Attachments and two additional Safe Documents settings. Scope: Microsoft 365 ATP policy for SharePoint, OneDrive and Teams.'
}
