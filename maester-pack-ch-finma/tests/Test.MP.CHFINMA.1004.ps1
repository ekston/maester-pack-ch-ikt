function Test-MtChfinmaUnifiedAudit {
    <#
    .SYNOPSIS
    Unadmitted evidence lead: Enable Microsoft 365 unified audit ingestion.
    .DESCRIPTION
    Informed by FINMA 2023/1 margin nos. 65; not a regulatory prescription.
    .LINK
    https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en
    #>
    [MaesterTest(
        Id = 'MP.CHFINMA.1004',
        Title = 'Enable Microsoft 365 unified audit ingestion (unadmitted evidence lead)',
        Product = 'purview',
        Feature = 'audit',
        Area = 'logging-and-detection',
        ResourceType = 'Tenant',
        Severity = 'High',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = 'T1685.002',
        Service = 'ExchangeOnline',
        Tag = ('CHFINMA', 'CHFINMA-Advisory', 'CHFINMA-EvidenceLead'),
        Author = 'ekston',
        Permission = 'ExchangeOnline:Cmdlet:Get-AdminAuditLogConfig'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChfinmaReferenceCheck -Id 'CIS.M365.3.1.1' -EvidenceLead
}
