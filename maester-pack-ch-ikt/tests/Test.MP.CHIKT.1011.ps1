function Test-MtChiktSharedMailboxSignInBlocked {
    <#
    .SYNOPSIS
    Runs CIS.M365.1.2.2 as partial technical evidence for PR.AC-6 of the Swiss ICT minimum standard 2023.

    .DESCRIPTION
    A pass supports PR.AC-6 for Exchange Online: the accounts behind shared mailboxes cannot sign in, so they cannot become identities shared by several people.
    It does not show that every other identity belongs to one authenticated individual or process.

    .LINK
    https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf
    #>
    [MaesterTest(
        Id = 'MP.CHIKT.1011',
        Title = 'Sign-in to shared mailboxes is blocked (PR.AC-6)',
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
        Tag = ('CHIKT', 'CHIKT-Partial'),
        Author = 'ekston'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    Invoke-MtChiktBuiltInCheck -Id 'CIS.M365.1.2.2' -Reading 'A pass supports PR.AC-6 for Exchange Online: the accounts behind shared mailboxes cannot sign in, so they cannot become identities shared by several people. Scope: Exchange Online shared mailboxes and their Entra ID accounts.'
}
