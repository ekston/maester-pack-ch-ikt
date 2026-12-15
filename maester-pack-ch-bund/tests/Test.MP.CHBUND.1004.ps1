function Test-MtChbundVoiceDisabled {
    <#
    .SYNOPSIS
    Voice call is disabled in the tenant authentication methods policy; partial evidence for AR009-A1 1.4.3.3.
    .LINK
    https://www.bk.admin.ch/dam/de/sd-web/EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHBUND.1004',
        Title = 'Voice call is disabled in the tenant authentication methods policy',
        Product = 'entra',
        Feature = 'authentication-methods',
        Area = 'authentication',
        ResourceType = 'Tenant',
        Severity = 'Medium',
        UserImpact = 'Medium',
        ImplementationCost = 'Medium',
        Control = 'ch-bund-ar009-a1:1.4.3.3',
        Service = 'Graph',
        Permission = ('Graph:Scope:Policy.Read.All'),
        Tag = ('CHBUND', 'CHBUND-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    Test-MtChbundGraphValue -Uri '/v1.0/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/voice' -Property 'state' -Expected 'disabled'
}
