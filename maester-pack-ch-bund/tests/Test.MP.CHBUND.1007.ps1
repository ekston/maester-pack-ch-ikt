function Test-MtChbundB2BDirectConnectOutbound {
    <#
    .SYNOPSIS
    B2B Direct Connect outbound is blocked by default and for every configured partner; partial evidence for AR009-A1 1.5.
    .LINK
    https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHBUND.1007',
        Title = 'B2B Direct Connect outbound is blocked by default and for every configured partner',
        Product = 'entra',
        Feature = 'external-identities',
        Area = 'external-access',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Control = 'ch-bund-ar009-a1:1.5',
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHBUND', 'CHBUND-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    Test-MtChbundDirectConnectBlock -Direction 'Outbound'
}
