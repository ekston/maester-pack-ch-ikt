function Test-MtChbundGuestDirectoryRestriction {
    <#
    .SYNOPSIS
    Default guest directory access is restricted to own objects; partial evidence for AR009-A1 1.5.1.3.e.
    .LINK
    https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHBUND.1002',
        Title = 'Default guest directory access is restricted to own objects',
        Product = 'entra',
        Feature = 'external-identities',
        Area = 'access-control',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Control = 'ch-bund-ar009-a1:1.5.1.3.e',
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHBUND', 'CHBUND-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    Test-MtChbundGraphValue -Uri '/v1.0/policies/authorizationPolicy' -Property 'guestUserRoleId' -Expected '2af84b1e-32c8-42b7-82bc-daa82404023b'
}
