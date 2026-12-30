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
    $declared=@(Get-MtEmergencyAccessAccount -Account $EmergencyAccessAccounts -ErrorAction Stop)
    if (@($declared | Where-Object {-not $_.ObjectId -or $_.Type -notin @('user','group')}).Count -gt 0) {
        Add-MtTestResultDetail -Result 'Declared emergency-account inventory is incomplete.' -Investigate
        return $null
    }
    $declaredUsers=@($declared | Where-Object {$_.Type -eq 'user'} | ForEach-Object {$_.ObjectId})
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
