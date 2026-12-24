function Test-MtChiktCollaborationMalwareDetection {
    <#
    .SYNOPSIS
    Collects guarded local configuration evidence for DE.CM-4 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    Exactly one returned Microsoft 365 ATP policy explicitly enables Safe Attachments for SharePoint, OneDrive and Teams.
    Does not test Safe Documents, actual scanning, item-level coverage, licence eligibility for every user or malware detection effectiveness.

    .LINK
    https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1022',
        Title = 'Collaboration Safe Attachments tenant setting is enabled (DE.CM-4)',
        Product = 'defender',
        Feature = 'safe-attachments',
        Area = 'email-protection',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        Control = 'ch-ikt-2023:DE.CM-4',
        Service = 'ExchangeOnline',
        License = 'ATP_ENTERPRISE',
        Permission = ('ExchangeOnline:Cmdlet:Get-AtpPolicyForO365'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChiktCollaborationAttachments
}
