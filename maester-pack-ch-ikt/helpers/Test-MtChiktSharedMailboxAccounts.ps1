function Test-MtChiktSharedMailboxAccounts {
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    $mailboxes = @(Get-MtExo -Request EXOSharedMailbox -ErrorAction Stop)
    if ($mailboxes.Count -eq 0) {
        Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason 'No shared mailboxes returned by Exchange Online.'
        return $null
    }
    $expected = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($mailbox in $mailboxes) {
        $id = [Guid]::Empty
        if (-not [Guid]::TryParse([string]$mailbox.ExternalDirectoryObjectId,[ref]$id) -or $id -eq [Guid]::Empty -or -not $expected.Add($id.ToString())) {
            throw 'Shared mailbox inventory contains missing, invalid or duplicate directory IDs.'
        }
    }
    $users = @(Invoke-MtGraphRequest -RelativeUri 'users' -UniqueId @($expected) -Select id,accountEnabled -ErrorAction Stop)
    $seen = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $enabled = 0
    foreach ($user in $users) {
        $id = [Guid]::Empty
        if (-not [Guid]::TryParse([string]$user.id,[ref]$id) -or -not $expected.Contains($id.ToString()) -or -not $seen.Add($id.ToString()) -or $user.accountEnabled -isnot [bool]) {
            throw 'Shared mailbox account inventory contains an unexpected ID, duplicate or missing Boolean accountEnabled.'
        }
        if ($user.accountEnabled) { $enabled++ }
    }
    if ($seen.Count -ne $expected.Count) { throw 'Not all shared mailbox directory accounts were resolved.' }
    Add-MtTestResultDetail -Result "Resolved $($seen.Count) of $($expected.Count) enumerated shared mailbox accounts; $enabled have accountEnabled true. Configuration evidence only, not a verdict on the Swiss measure."
    return ($enabled -eq 0)
}
