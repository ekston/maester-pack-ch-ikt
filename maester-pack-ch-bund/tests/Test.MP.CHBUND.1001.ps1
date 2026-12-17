function Test-MtChbundCustomerLockbox {
    <#
    .SYNOPSIS
    Customer Lockbox is enabled; partial evidence for AR009 2.11.1.
    .LINK
    https://www.bk.admin.ch/dam/de/sd-web/rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHBUND.1001',
        Title = 'Customer Lockbox is enabled',
        Product = 'microsoft-365',
        Feature = 'organization-settings',
        Area = 'access-control',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Control = 'ch-bund-ar009:2.11.1',
        Service = 'ExchangeOnline',
        Permission = ('ExchangeOnline:Cmdlet:Get-OrganizationConfig'),
        Tag = ('CHBUND', 'CHBUND-Partial'),
        Author = 'ekston',
        License = 'LOCKBOX_ENTERPRISE'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    Invoke-MtChbundBuiltIn -Id 'CIS.M365.1.3.6'
}
