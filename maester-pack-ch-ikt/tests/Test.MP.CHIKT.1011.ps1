function Test-MtChiktSharedMailboxSignInBlocked {
    <#
    .SYNOPSIS
    Collects guarded local configuration evidence for PR.AC-6 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    Every enumerated Exchange Online shared mailbox resolves to exactly one Entra user with accountEnabled explicitly false.
    Does not establish that other identities are individually assigned, or that delegated access and existing sessions are appropriate.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1011',
        Title = 'Sign-in blocked for all returned shared mailbox accounts (PR.AC-6)',
        Product = 'microsoft-365',
        Feature = 'teams-and-groups',
        Area = 'access-control',
        ResourceType = 'Mailbox',
        Severity = 'Medium',
        UserImpact = 'Low',
        ImplementationCost = 'Low',
        Mitre = 'T1078.004',
        Control = 'ch-ikt-2023:PR.AC-6',
        Service = ('ExchangeOnline', 'Graph'),
        Permission = ('ExchangeOnline:Cmdlet:Get-EXOMailbox', 'Graph:Scope:Directory.Read.All'),
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Test-MtChiktSharedMailboxAccounts
}
