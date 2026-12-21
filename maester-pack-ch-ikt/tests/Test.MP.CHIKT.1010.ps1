function Test-MtChiktInactiveAccountsDisabled {
    <#
    .SYNOPSIS
    Runs DISA.V-270204 as partial technical evidence for PR.AC-1 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports the lifecycle part of PR.AC-1 for Microsoft Entra ID user accounts: no enabled account has gone longer than the organisation's own period without an interactive sign-in.
    It does not show that the procedure exists, only that its outcome holds today. The standard sets no period; the test is skipped until Chikt.InactiveDays is set. A native pass with an empty or incomplete enabled-user inventory becomes Investigate.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1010',
        Title = 'No enabled account has gone longer without sign-in than the organisation allows (PR.AC-1)',
        Product = 'entra',
        Feature = 'identity-governance',
        Area = 'identity-lifecycle',
        ResourceType = 'User',
        Severity = 'Medium',
        UserImpact = 'Low',
        ImplementationCost = 'Medium',
        Mitre = 'T1078.004',
        Control = 'ch-ikt-2023:PR.AC-1',
        Service = 'Graph',
        License = 'AAD_PREMIUM',
        Permission = ('Graph:Scope:AuditLog.Read.All', 'Graph:Scope:Directory.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Lifecycle = 'Preview',
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Days without an interactive sign-in after which the organisation disables an account.
        [MaesterParameter(Setting = 'Chikt.InactiveDays')]
        [ValidateRange(1, 365)]
        [int] $InactiveDays
    )

    if (-not $PSBoundParameters.ContainsKey('InactiveDays')) {
        Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason 'Chikt.InactiveDays is not set. Declare the number of days without an interactive sign-in after which your organisation disables an account, from 1 to 365, in the GlobalSettings of maester-config.json: `"GlobalSettings": { "Chikt.InactiveDays": <days> }`. The ICT minimum standard sets no period, so the pack has no default.'
        return $null
    }

    Invoke-MtChiktBuiltInCheck -Id 'DISA.V-270204' -Parameter @{ MaximumInactiveDays = $InactiveDays } -Reading 'A pass supports the lifecycle part of PR.AC-1 for Microsoft Entra ID user accounts: no enabled account has gone longer than the organisation''s own period without an interactive sign-in. Scope: Microsoft Entra ID user accounts, members and guests.'
}
