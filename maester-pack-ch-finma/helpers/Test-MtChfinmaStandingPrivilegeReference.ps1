function Test-MtChfinmaStandingPrivilegeReference {
    [CmdletBinding()]
    [OutputType([bool])]
    param([AllowEmptyCollection()][object[]]$EmergencyAccessAccounts=@())
    $globalAdminId='62e90394-69f5-4237-9190-012177145e10'
    $roles=@(Invoke-MtGraphRequest -RelativeUri 'roleManagement/directory/roleDefinitions' -ApiVersion beta -Filter 'isPrivileged eq true' -ErrorAction Stop)
    $instances=@(Invoke-MtGraphRequest -RelativeUri 'roleManagement/directory/roleAssignmentScheduleInstances' -QueryParameters @{expand='principal'} -ErrorAction Stop)
    if ($roles.Count -eq 0 -or $globalAdminId -notin $roles.id -or @($roles | Where-Object {-not $_.id}).Count -gt 0 -or @($roles.id | Sort-Object -Unique).Count -ne $roles.Count -or @($instances | Where-Object {-not $_.id -or -not $_.roleDefinitionId -or -not $_.principalId}).Count -gt 0 -or @($instances.id | Sort-Object -Unique).Count -ne $instances.Count) {
        Add-MtTestResultDetail -Result 'Privileged role and assignment inventory is missing or incomplete; review the population.' -Investigate
        return $null
    }
    $privileged=@($instances | Where-Object {$_.roleDefinitionId -in $roles.id})
    if ($privileged.Count -eq 0) {
        Add-MtTestResultDetail -Result 'No privileged assignment instances evaluated; manual inventory review required.' -Investigate
        return $null
    }
    # The upstream emergency-account helper is private to Maester 3.0.0.
    # Resolve declared users through the public read-only Graph command instead.
    # Groups never establish an individual permanent-Global-Administrator exception.
    $declaredUsers=@()
    $guidPattern='^[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$'
    foreach ($entry in $EmergencyAccessAccounts) {
        $type=if ($null -ne $entry.Type -and $entry.Type -ne '') {$entry.Type} else {'user'}
        if ($null -eq $entry -or $type -isnot [string] -or $type -notin @('user','group')) {
            Add-MtTestResultDetail -Result 'Declared emergency-account configuration is malformed; verify it manually.' -Investigate
            return $null
        }
        if ($type -eq 'group') {continue}
        $identifier=if ($entry.Id) {$entry.Id} else {$entry.UserPrincipalName}
        if ($identifier -isnot [string] -or $identifier.Length -gt 256) {
            Add-MtTestResultDetail -Result 'Declared emergency user identifier is missing or malformed; verify it manually.' -Investigate
            return $null
        }
        if ($identifier -match $guidPattern) {$property='id'}
        elseif ($identifier -match '^[^\s@]+@[^\s@]+\.[^\s@]+$') {$property='userPrincipalName'}
        else {
            Add-MtTestResultDetail -Result 'Declared emergency user identifier is malformed; verify it manually.' -Investigate
            return $null
        }
        $escaped=$identifier.Replace("'","''")
        try {
            $resolved=@(Invoke-MtGraphRequest -RelativeUri 'users' -Filter "$property eq '$escaped'" -Select @('id','userPrincipalName') -ErrorAction Stop)
        } catch {
            Add-MtTestResultDetail -Result 'Unable to resolve a declared emergency user through Graph; verify the account and read access manually.' -Investigate
            return $null
        }
        if ($resolved.Count -ne 1 -or $resolved[0].id -isnot [string] -or $resolved[0].id -notmatch $guidPattern -or $resolved[0].$property -ne $identifier) {
            Add-MtTestResultDetail -Result 'Declared emergency user could not be uniquely and exactly resolved; verify it manually.' -Investigate
            return $null
        }
        $declaredUsers += $resolved[0].id
    }
    $exceptions=0
    $review=0
    foreach ($a in $privileged) {
        $type=$a.principal.'@odata.type'
        if ($null -eq $a.principal -or $a.principal.id -ne $a.principalId -or $a.assignmentType -notin @('Assigned','Activated')) {$review++;continue}
        if ($type -in @('#microsoft.graph.user','#microsoft.graph.group')) {
            if ($a.assignmentType -eq 'Activated') {continue}
            $fields=if($a -is [System.Collections.IDictionary]){@($a.Keys)}else{@($a.PSObject.Properties.Name)}
            if ('endDateTime' -in $fields -and $type -eq '#microsoft.graph.user' -and $a.roleDefinitionId -eq $globalAdminId -and $a.assignmentType -eq 'Assigned' -and $null -eq $a.endDateTime -and $a.principalId -in $declaredUsers) {$exceptions++;continue}
        } elseif ($type -eq '#microsoft.graph.servicePrincipal' -and $a.assignmentType -eq 'Assigned' -and $null -ne $a.endDateTime) {
            # Accept only a parseable, dated assignment, not an empty or malformed field.
            $end=[datetimeoffset]::MinValue
            if ([datetimeoffset]::TryParse([string]$a.endDateTime,[ref]$end)) {continue}
        }
        $review++
    }
    if ($review -gt 0 -or $exceptions -gt 2) {
        Add-MtTestResultDetail -Result 'Standing, malformed or unrecognised privileged assignments, or more than two native-reference emergency candidates, require review. Retain approved emergency access and assess equivalent PAM.' -Investigate
        return $null
    }
    Add-MtTestResultDetail -Result "Reference privileged assignment configuration matched; $exceptions declared permanent Global Administrator emergency candidate(s). The native comparison accepts up to two; this is not a universal account-count recommendation. Mandatory manual review of emergency-account protection, monitoring, testing, group assignments and effective privilege remains required."
    return $true
}
