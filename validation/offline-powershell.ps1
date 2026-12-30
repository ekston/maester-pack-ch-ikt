# Run with pwsh -NoProfile -File ./validation/offline-powershell.ps1.
# No tenant connection. Mocks exercise wrapper return/flag behaviour, not Maester engine semantics.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$files = @(Get-ChildItem $root/maester-pack-*/tests/*.ps1, $root/maester-pack-*/helpers/*.ps1 -File)
foreach ($file in $files) {
    $tokens = $null; $errors = $null
    $null = [System.Management.Automation.Language.Parser]::ParseFile($file.FullName,[ref]$tokens,[ref]$errors)
    if ($errors.Count) { throw "PowerShell syntax error in $($file.Name): $errors" }
}
# Load only helper functions; no module is needed for mocks.
. "$root/maester-pack-ch-ikt/helpers/Get-MtChiktReferenceScopeReview.ps1"
. "$root/maester-pack-ch-finma/helpers/Get-MtChfinmaReferenceScopeReview.ps1"
. "$root/maester-pack-ch-bund/helpers/Invoke-MtChbundBuiltIn.ps1"
. "$root/maester-pack-ch-bund/helpers/Test-MtChbundGraphValue.ps1"
. "$root/maester-pack-ch-bund/helpers/Test-MtChbundDirectConnectBlock.ps1"
. "$root/maester-pack-ch-finma/helpers/Invoke-MtChfinmaReferenceCheck.ps1"
. "$root/maester-pack-ch-finma/helpers/Get-MtChfinmaRegistrationGrantReview.ps1"
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaRemoteDomainForwarding.ps1"
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaSharingCeiling.ps1"
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaConsentRestriction.ps1"
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaDkimConfiguration.ps1"
function Invoke-MtTest { [CmdletBinding()]param([string]$Id); $script:rows }
function Add-MtTestResultDetail { [CmdletBinding()]param([string]$Result,[switch]$Investigate,[string]$SkippedBecause,[string]$SkippedCustomReason); $script:detail = @{Result=$Result;Investigate=[bool]$Investigate;SkippedBecause=$SkippedBecause;Reason=$SkippedCustomReason} }
function Invoke-MgGraphRequest { [CmdletBinding()]param([string]$Method,[string]$Uri,[string]$OutputType); if ($Method -ne 'GET') {throw 'Unexpected method'}; if ($script:graphError) {throw 'Synthetic permission denied'}; $script:graph }
function Get-RemoteDomain { [CmdletBinding()]param(); if ($script:domainError) {throw 'Synthetic permission denied'}; $script:domains }
function Assert-Equal($actual,$expected,$label) { if ($null -eq $expected) {if ($null -ne $actual) {throw "$label expected null"}} elseif ($actual -ne $expected) {throw "$label expected $expected, got $actual"} }
function Assert-Throws([scriptblock]$action,[string]$label) { $caught=$false;try { $null=& $action } catch { $caught=$true }; if(-not $caught){throw "$label expected error"} }
foreach ($status in @('Passed','Failed','Investigate','Skipped','NotRun')) {
    $script:rows = @([pscustomobject]@{Id='FAKE';Result=$status;ReasonDetail='synthetic';ResultDetail=@{TestResult='synthetic detail'}})
    $script:detail=$null;$x=Invoke-MtChbundBuiltIn -Id 'FAKE';$expect=if($status -eq 'Passed'){$true}elseif($status -eq 'Failed'){$false}else{$null};Assert-Equal $x $expect "BUND $status";Assert-Equal $script:detail.Investigate ($status -eq 'Investigate') "BUND flag $status"
    $script:detail=$null;$x=Invoke-MtChfinmaReferenceCheck -Id 'FAKE';$expect=if($status -eq 'Passed'){$true}else{$null};Assert-Equal $x $expect "FINMA $status";Assert-Equal $script:detail.Investigate ($status -in @('Failed','Investigate')) "FINMA flag $status"
    if ($status -in @('Skipped','NotRun')) {Assert-Equal $script:detail.SkippedBecause 'Custom' "skip $status"}
}
foreach ($case in @('Error','Unknown')) {$script:rows=@([pscustomobject]@{Id='FAKE';Result=$case});Assert-Throws {Invoke-MtChfinmaReferenceCheck -Id FAKE} "FINMA $case";Assert-Throws {Invoke-MtChbundBuiltIn -Id FAKE} "BUND $case"}
$script:rows=@([pscustomobject]@{Id='WRONG';Result='Passed'});Assert-Throws {Invoke-MtChfinmaReferenceCheck -Id FAKE} 'Mismatched FINMA result';Assert-Throws {Invoke-MtChbundBuiltIn -Id FAKE} 'Mismatched BUND result'
$script:rows=@();Assert-Throws {Invoke-MtChfinmaReferenceCheck -Id FAKE} 'Missing native result';Assert-Throws {Invoke-MtChbundBuiltIn -Id FAKE} 'Missing native result BUND'
$script:rows=@([pscustomobject]@{Result='Passed'},[pscustomobject]@{Result='Passed'});Assert-Throws {Invoke-MtChfinmaReferenceCheck -Id FAKE} 'Duplicate native results'
$script:graphError=$false
foreach ($case in @(@{state='disabled'},@{state='enabled'},@{},@{state=$null},@{state='unknownFutureValue'})) {
    $script:graph=$case;$script:detail=$null;$x=Test-MtChbundGraphValue -Uri '/synthetic' -Property state -Expected disabled
    if ($case.state -eq 'disabled') {Assert-Equal $x $true 'Disabled'} else {Assert-Equal $x $null 'Non-match or missing'}
    if ($case.state -in @('enabled','unknownFutureValue')) {Assert-Equal $script:detail.Investigate $true 'Graph investigation'}
    if (-not $case.state) {Assert-Equal $script:detail.SkippedBecause 'Custom' 'Graph skip'}
}
$script:graphError=$true;Assert-Throws {Test-MtChbundGraphValue -Uri '/synthetic' -Property state -Expected disabled} 'Graph error'
$script:domainError=$false;$script:domains=@([pscustomobject]@{DomainName='*';AutoForwardEnabled=$false});Assert-Equal (Test-MtChfinmaRemoteDomainForwarding) $true 'Default off'
$script:domains=@([pscustomobject]@{DomainName='*';AutoForwardEnabled=$true});Assert-Equal (Test-MtChfinmaRemoteDomainForwarding) $null 'Default on';Assert-Equal $script:detail.Investigate $true 'Forwarding flag'
$script:domains=@([pscustomobject]@{DomainName='*';AutoForwardEnabled=$false},[pscustomobject]@{DomainName='example.invalid';AutoForwardEnabled=$true});Assert-Equal (Test-MtChfinmaRemoteDomainForwarding) $null 'Specific domain on'
$script:domains=@();Assert-Throws {Test-MtChfinmaRemoteDomainForwarding} 'Empty remote domain response'
$script:domains=@([pscustomobject]@{DomainName='example.invalid';AutoForwardEnabled=$false});Assert-Throws {Test-MtChfinmaRemoteDomainForwarding} 'Default domain missing'
$script:domains=@([pscustomobject]@{DomainName='*';AutoForwardEnabled='False'});Assert-Throws {Test-MtChfinmaRemoteDomainForwarding} 'Invalid Boolean'
$script:domainError=$true;Assert-Throws {Test-MtChfinmaRemoteDomainForwarding} 'Exchange access error'
$script:graphError=$false
foreach ($value in @('disabled','existingExternalUserSharingOnly','externalUserSharingOnly','externalUserAndGuestSharing')) {
    $script:graph=@{sharingCapability=$value}
    foreach ($workload in @('SharePoint','OneDrive')) {
        $script:detail=$null
        $x=Test-MtChfinmaSharingCeiling -Workload $workload
        $pass=if($workload -eq 'SharePoint'){$value -ne 'externalUserAndGuestSharing'}else{$value -eq 'disabled'}
        $expect=if($pass){$true}else{$null}
        Assert-Equal $x $expect "$workload $value"
        Assert-Equal $script:detail.Investigate (-not $pass) "$workload flag $value"
        if ($workload -eq 'OneDrive') {
            if ($pass -and $script:detail.Result -notmatch 'Inferred evidence; the separate OneDrive setting was not read') { throw 'OneDrive pass must state evidence provenance' }
            if (-not $pass -and $script:detail.Result -notmatch 'unresolved evidence, not a detected OneDrive deviation') { throw 'OneDrive inconclusive must not assert a deviation' }
        }
    }
}
foreach ($case in @(@{},@{sharingCapability=$null},@{sharingCapability='unknownFutureValue'},@{sharingCapability=1})) {
    $script:graph=$case
    foreach ($workload in @('SharePoint','OneDrive')) {
        $script:detail=$null
        Assert-Equal (Test-MtChfinmaSharingCeiling -Workload $workload) $null 'Missing/unknown sharing ceiling'
        Assert-Equal $script:detail.SkippedBecause 'Custom' 'Sharing skip'
    }
}
$script:graphError=$true
Assert-Throws {Test-MtChfinmaSharingCeiling -Workload SharePoint} 'Sharing Graph access error'
Assert-Throws {Test-MtChfinmaSharingCeiling -Workload OneDrive} 'OneDrive Graph access error'
# Mock Direct Connect API separately, including inherited partner policy, explicit override and pagination.
function Invoke-MgGraphRequest { [CmdletBinding()]param([string]$Method,[string]$Uri,[string]$OutputType); if($Method -ne 'GET'){throw 'Unexpected method'}; if(-not $script:responses.ContainsKey($Uri)){throw 'Unexpected URI'}; $script:responses[$Uri] }
$blocked = @{usersAndGroups=@{accessType='blocked';targets=@(@{target='AllUsers';targetType='user'})};applications=@{accessType='blocked';targets=@(@{target='AllApplications';targetType='application'})}}
$allowed = @{usersAndGroups=@{accessType='allowed';targets=@(@{target='AllUsers';targetType='user'})};applications=@{accessType='allowed';targets=@(@{target='AllApplications';targetType='application'})}}
$defaultUri='/v1.0/policies/crossTenantAccessPolicy/default';$partnersUri='/v1.0/policies/crossTenantAccessPolicy/partners';$nextUri='https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/partners?$skiptoken=next'
$script:responses=@{};$script:responses[$defaultUri]=@{b2bDirectConnectInbound=$blocked;b2bDirectConnectOutbound=$blocked};$script:responses[$partnersUri]=@{value=@()}
foreach($direction in @('Inbound','Outbound')){
    Assert-Equal (Test-MtChbundDirectConnectBlock -Direction $direction) $true 'Default block; no partners'
    $script:responses[$partnersUri]=@{value=@(@{tenantId='synthetic-1';b2bDirectConnectInbound=$null;b2bDirectConnectOutbound=$null});'@odata.nextLink'=$nextUri}
    $script:responses[$nextUri]=@{value=@(@{tenantId='synthetic-2';b2bDirectConnectInbound=$blocked;b2bDirectConnectOutbound=$blocked})}
    Assert-Equal (Test-MtChbundDirectConnectBlock -Direction $direction) $true 'Inherited and explicit block across pages'
    $script:responses[$nextUri].value[0]['b2bDirectConnect'+$direction]=$allowed
    Assert-Equal (Test-MtChbundDirectConnectBlock -Direction $direction) $null 'Partner override on second page';Assert-Equal $script:detail.Investigate $true 'Partner override flag'
    $script:responses[$nextUri]=@{value=@(@{tenantId='synthetic-1';b2bDirectConnectInbound=$blocked;b2bDirectConnectOutbound=$blocked})}
    Assert-Throws {Test-MtChbundDirectConnectBlock -Direction $direction} 'Duplicate partner'
    $script:responses[$partnersUri]=@{value=@();'@odata.nextLink'='https://example.invalid/v1.0/policies/crossTenantAccessPolicy/partners'}
    Assert-Throws {Test-MtChbundDirectConnectBlock -Direction $direction} 'Unexpected pagination host'
    $script:responses[$partnersUri]=@{}
    Assert-Throws {Test-MtChbundDirectConnectBlock -Direction $direction} 'Incomplete collection'
    $script:responses[$partnersUri]=@{value=@()}
    $script:responses[$defaultUri]['b2bDirectConnect'+$direction]=$allowed
    Assert-Equal (Test-MtChbundDirectConnectBlock -Direction $direction) $null 'Default allowed'
    $script:responses[$defaultUri]['b2bDirectConnect'+$direction]=$blocked
}
# Guarded consent and DKIM configuration cases; no tenant calls.
. "$root/maester-pack-ch-ikt/helpers/Test-MtChiktConsentRestriction.ps1"
# Independent pack installation requires local copies. Keep their evidence predicate identical.
$iktConsent = (Get-Content "$root/maester-pack-ch-ikt/helpers/Test-MtChiktConsentRestriction.ps1" -Raw).Replace('Test-MtChiktConsentRestriction','Test-MtChfinmaConsentRestriction')
$finmaConsent = Get-Content "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaConsentRestriction.ps1" -Raw
Assert-Equal $iktConsent $finmaConsent 'Consent implementation parity'
$consentUri='/v1.0/policies/authorizationPolicy'
$script:responses[$consentUri]=@{defaultUserRolePermissions=@{permissionGrantPoliciesAssigned=@()}}
Assert-Equal (Test-MtChfinmaConsentRestriction) $true 'Consent empty explicit collection'
$script:responses[$consentUri].defaultUserRolePermissions.permissionGrantPoliciesAssigned=@('ManagePermissionGrantsForOwnedResource.DeveloperConsent')
Assert-Equal (Test-MtChfinmaConsentRestriction) $true 'Owned resource only'
foreach($entry in @('ManagePermissionGrantsForSelf.microsoft-user-default-low','ManagePermissionGrantsForSelf.custom','unknown.policy')){
    $script:responses[$consentUri].defaultUserRolePermissions.permissionGrantPoliciesAssigned=@($entry)
    Assert-Equal (Test-MtChfinmaConsentRestriction) $null 'Consent review';Assert-Equal $script:detail.Investigate $true 'Consent flag'
}
$script:responses[$consentUri]=@{defaultUserRolePermissions=@{}}
Assert-Throws {Test-MtChfinmaConsentRestriction} 'Consent missing'
$script:responses[$consentUri]=@{defaultUserRolePermissions=@{permissionGrantPoliciesAssigned=$null}}
Assert-Throws {Test-MtChfinmaConsentRestriction} 'Consent null'
function Get-AcceptedDomain { [CmdletBinding()]param([string]$ResultSize); if($script:dkimError){throw 'Inventory denied'}; if($ResultSize -ne 'Unlimited'){throw 'Unexpected limit'}; $script:accepted }
function Get-DkimSigningConfig { [CmdletBinding()]param(); $script:dkim }
$script:dkimError=$false
$script:accepted=@([pscustomobject]@{DomainName='example.invalid';InitialDomain=$false;IsCoExistenceDomain=$false;SendingFromDomainDisabled=$false})
$script:dkim=@([pscustomobject]@{Domain='example.invalid';Enabled=$true;Status='Valid'})
Assert-Equal (Test-MtChfinmaDkimConfiguration) $true 'DKIM enabled valid'
$script:dkim[0].Enabled=$false;Assert-Equal (Test-MtChfinmaDkimConfiguration) $null 'DKIM disabled';Assert-Equal $script:detail.Investigate $true 'DKIM flag'
$script:dkim=@();Assert-Equal (Test-MtChfinmaDkimConfiguration) $null 'DKIM missing'
$script:accepted[0].SendingFromDomainDisabled=$true;Assert-Equal (Test-MtChfinmaDkimConfiguration) $null 'DKIM no applicable domains';Assert-Equal $script:detail.SkippedBecause 'Custom' 'DKIM skip'
$script:accepted=@();Assert-Throws {Test-MtChfinmaDkimConfiguration} 'Empty domain inventory'
$script:dkimError=$true;Assert-Throws {Test-MtChfinmaDkimConfiguration} 'Inventory error'
# CH-IKT aggregation rejects missing, duplicate, mismatched and unknown native results.
. "$root/maester-pack-ch-ikt/helpers/Invoke-MtChiktBuiltInCheck.ps1"
function Get-MtSafeMarkdown { param([string]$Text); $Text }
function Invoke-MtTest { [CmdletBinding()]param([string]$Id,[hashtable]$Parameter); $script:chiktRows[$Id] }
$script:chiktRows=@{}
function New-SyntheticChiktRow {param([string]$Id,[string]$Result); [pscustomobject]@{Id=$Id;Result=$Result;ReasonDetail='synthetic';ResultDetail=@{TestResult='synthetic'}}}
foreach($status in @('Passed','Failed','Investigate','Skipped','NotRun')){
    $script:chiktRows['FAKE'] = @(New-SyntheticChiktRow -Id FAKE -Result $status)
    $expected=if($status -eq 'Passed'){$true}elseif($status -eq 'Failed'){$false}else{$null}
    Assert-Equal (Invoke-MtChiktBuiltInCheck -Id FAKE -Reading 'Synthetic evidence') $expected "CHIKT $status"
}
foreach($status in @('Error','Unknown')){
    $script:chiktRows['FAKE']=@(New-SyntheticChiktRow -Id FAKE -Result $status)
    Assert-Throws {Invoke-MtChiktBuiltInCheck -Id FAKE -Reading 'Synthetic evidence'} "CHIKT $status"
}
$script:chiktRows['FAKE']=@()
Assert-Throws {Invoke-MtChiktBuiltInCheck -Id FAKE -Reading 'Synthetic evidence'} 'CHIKT missing'
$script:chiktRows['FAKE']=@(New-SyntheticChiktRow -Id FAKE -Result Passed;New-SyntheticChiktRow -Id FAKE -Result Passed)
Assert-Throws {Invoke-MtChiktBuiltInCheck -Id FAKE -Reading 'Synthetic evidence'} 'CHIKT duplicate'
$script:chiktRows['FAKE']=@(New-SyntheticChiktRow -Id OTHER -Result Passed)
Assert-Throws {Invoke-MtChiktBuiltInCheck -Id FAKE -Reading 'Synthetic evidence'} 'CHIKT mismatched'
$script:chiktRows['FAKE']=@(New-SyntheticChiktRow -Id FAKE -Result Failed)
$script:chiktRows['OTHER']=@(New-SyntheticChiktRow -Id OTHER -Result Error)
Assert-Throws {Invoke-MtChiktBuiltInCheck -Id FAKE,OTHER -Reading 'Synthetic evidence'} 'CHIKT collection error must not be hidden by a failure'
# Source-review corrections: migration and malware-policy metadata
. "$root/maester-pack-ch-ikt/helpers/Test-MtChiktMigratedSmsVoicePolicy.ps1"
. "$root/maester-pack-ch-ikt/helpers/Test-MtChiktMalwarePolicyMetadata.ps1"
$authUri='/v1.0/policies/authenticationMethodsPolicy'
$smsUri="$authUri/authenticationMethodConfigurations/sms"
$voiceUri="$authUri/authenticationMethodConfigurations/voice"
$script:responses[$authUri]=@{policyMigrationState='migrationComplete'}
$script:responses[$smsUri]=@{id='Sms';state='disabled'}
$script:responses[$voiceUri]=@{id='Voice';state='disabled'}
Assert-Equal (Test-MtChiktMigratedSmsVoicePolicy) $true 'Both methods disabled; migrated'
$script:responses[$authUri].policyMigrationState='migrationInProgress'
Assert-Equal (Test-MtChiktMigratedSmsVoicePolicy) $null 'Legacy migration incomplete'
Assert-Equal $script:detail.Investigate $true 'Migration review flag'
$script:responses[$authUri].policyMigrationState='migrationComplete'
$script:responses[$smsUri].state='enabled'
Assert-Equal (Test-MtChiktMigratedSmsVoicePolicy) $null 'SMS enabled'
$script:responses[$smsUri].state='disabled'
$script:responses[$voiceUri]=@{}
Assert-Throws {Test-MtChiktMigratedSmsVoicePolicy} 'Missing voice data'
$script:responses[$authUri]=@{}
Assert-Throws {Test-MtChiktMigratedSmsVoicePolicy} 'Missing migration state'
function Get-MtExoThreatPolicyMalware { [CmdletBinding()]param(); if($script:malwareError){throw 'Inventory denied'}; $script:malwarePolicies }
$script:malwareError=$false
$script:malwarePolicies=@([pscustomobject]@{IsEnabled=$true;IsDefault=$true;EnableFileFilter=$true;QuarantineTag='AdminOnlyAccessPolicy'})
Assert-Equal (Test-MtChiktMalwarePolicyMetadata) $true 'Default malware metadata matched'
$script:malwarePolicies[0].EnableFileFilter=$false
Assert-Equal (Test-MtChiktMalwarePolicyMetadata) $null 'File filter not enabled'
Assert-Equal $script:detail.Investigate $true 'Filter review flag'
$script:malwarePolicies[0].EnableFileFilter=$true
$script:malwarePolicies[0].QuarantineTag='DifferentPolicy'
Assert-Equal (Test-MtChiktMalwarePolicyMetadata) $null 'Other quarantine tag'
$script:malwarePolicies[0].IsDefault=$false
Assert-Throws {Test-MtChiktMalwarePolicyMetadata} 'Default missing'
$script:malwarePolicies=@()
Assert-Throws {Test-MtChiktMalwarePolicyMetadata} 'Empty inventory'
$script:malwareError=$true
Assert-Throws {Test-MtChiktMalwarePolicyMetadata} 'Inventory access denied'
# Federal authentication migration and separate Authenticator OTP
. "$root/maester-pack-ch-bund/helpers/Test-MtChbundMigratedMethod.ps1"
$authUri='/v1.0/policies/authenticationMethodsPolicy'
$otpUri='/beta/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/microsoftAuthenticator'
foreach($method in @('sms','voice','softwareOath')){
    $methodUri="$authUri/authenticationMethodConfigurations/$method"
    $script:responses[$authUri]=@{policyMigrationState='migrationComplete'}
    $script:responses[$methodUri]=@{id=$method;state='disabled'}
    $script:responses[$otpUri]=@{id='MicrosoftAuthenticator';isSoftwareOathEnabled=$false}
    Assert-Equal (Test-MtChbundMigratedMethod -Method $method) $true "Migrated $method disabled"
    $script:responses[$authUri].policyMigrationState='migrationInProgress'
    Assert-Equal (Test-MtChbundMigratedMethod -Method $method) $null "Unmigrated $method"
    $script:responses[$authUri].policyMigrationState='migrationComplete'
    $script:responses[$methodUri].state='enabled'
    Assert-Equal (Test-MtChbundMigratedMethod -Method $method) $null "Enabled $method"
    $script:responses[$methodUri].state='disabled'
    if($method -eq 'softwareOath'){
        $script:responses[$otpUri].isSoftwareOathEnabled=$true
        Assert-Equal (Test-MtChbundMigratedMethod -Method $method) $null 'Authenticator OTP remains enabled'
        $script:responses[$otpUri]=@{id='MicrosoftAuthenticator'}
        Assert-Equal (Test-MtChbundMigratedMethod -Method $method) $null 'Missing beta property requires review'
    }
    $script:responses[$methodUri]=@{}
    Assert-Throws {Test-MtChbundMigratedMethod -Method $method} "Missing $method"
}
# Conservative shared guards; native pass alone is insufficient.
$iktGuard=(Get-Content "$root/maester-pack-ch-ikt/helpers/Get-MtChiktReferenceScopeReview.ps1" -Raw).Replace('Get-MtChiktReferenceScopeReview','Get-MtChfinmaReferenceScopeReview')
Assert-Equal $iktGuard (Get-Content "$root/maester-pack-ch-finma/helpers/Get-MtChfinmaReferenceScopeReview.ps1" -Raw) 'Shared scope guard parity'
function Get-MtConditionalAccessPolicy { [CmdletBinding()]param(); $script:caPolicies }
function Invoke-MtGraphRequest { [CmdletBinding()]param([string]$RelativeUri,[string]$ApiVersion,[string]$Filter,[hashtable]$QueryParameters); if($RelativeUri -like '*roleDefinitions'){$script:privRoles}elseif($RelativeUri -like '*roleAssignmentScheduleInstances'){$script:privInstances}else{throw 'Unexpected endpoint'} }
$script:caPolicies=@([pscustomobject]@{id='synthetic';state='enabled';conditions=@{users=@{includeUsers=@('All');excludeUsers=@();excludeGroups=@();excludeRoles=@()};applications=@{includeApplications=@('All');excludeApplications=@()};clientAppTypes=@('other','exchangeActiveSync')};grantControls=@{builtInControls=@('block')}})
Assert-Equal (Get-MtChiktReferenceScopeReview -Id CISA.MS.AAD.1.1) '' 'Legacy policy clean scope'
$script:caPolicies[0].conditions.users.excludeGroups=@('synthetic')
if(-not (Get-MtChiktReferenceScopeReview -Id CISA.MS.AAD.1.1)){throw 'Expected exclusion review'}
$script:caPolicies[0].conditions.users.excludeGroups=@()
$script:caPolicies[0].conditions.locations=@{includeLocations=@('synthetic')}
if(-not (Get-MtChiktReferenceScopeReview -Id CISA.MS.AAD.1.1)){throw 'Expected location review'}
$script:caPolicies=@()
if(-not (Get-MtChiktReferenceScopeReview -Id CISA.MS.AAD.1.1)){throw 'Expected empty CA review'}
$script:privRoles=@([pscustomobject]@{id='role'})
$script:privInstances=@()
if(-not (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.3.1)){throw 'Expected empty PIM review'}
$script:privInstances=@([pscustomobject]@{roleDefinitionId='role';principalId='principal';assignmentType='Activated'})
Assert-Equal (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.3.1) '' 'Nonempty privileged inventory with activated assignment'
$script:privInstances[0].assignmentType='Assigned'
if(-not (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.3.1)){throw 'Permanent emergency assignment must be reviewed'}
$script:privInstances[0].assignmentType='Activated'
$script:chiktRows['CISA.MS.AAD.1.1']=@(New-SyntheticChiktRow -Id CISA.MS.AAD.1.1 -Result Passed)
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id CISA.MS.AAD.1.1 -Reading 'Synthetic') $null 'Native pass plus empty CA is investigate'
Assert-Equal $script:detail.Investigate $true 'Guard investigation flag'
$script:chiktRows['CISA.MS.AAD.1.1']=@(New-SyntheticChiktRow -Id CISA.MS.AAD.1.1 -Result Failed)
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id CISA.MS.AAD.1.1 -Reading 'Synthetic') $null 'Scoped native failure is review'
# Register-security-information uses the native Graph URN, not a display name.
$script:caPolicies=@([pscustomobject]@{id='reg';state='enabled';conditions=@{users=@{includeUsers=@('All');excludeUsers=@();excludeGroups=@();excludeRoles=@()};applications=@{includeUserActions=@('urn:user:registersecurityinfo');excludeApplications=@()}};grantControls=@{builtInControls=@('compliantDevice')}})
Assert-Equal (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.2.2.10) '' 'Registration URN recognized'
$script:caPolicies[0].conditions.users.excludeUsers=@('synthetic')
if(-not (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.2.2.10)){throw 'Expected registration scope review'}
# FINMA trusted registration is a hybrid ambition; test the wrapper, not just its scope guard.
function New-RegistrationPolicy {
    [pscustomobject]@{
        id='registration'; displayName='Untrusted label'; state='enabled'
        conditions=@{users=@{includeUsers=@('All');excludeUsers=@();excludeGroups=@();excludeRoles=@()};applications=@{includeUserActions=@('urn:user:registersecurityinfo');excludeApplications=@()};clientAppTypes=@('all')}
        grantControls=@{operator='OR';builtInControls=@('compliantDevice');termsOfUse=@();customAuthenticationFactors=@();authenticationStrength=$null}
    }
}
$regId='CIS.M365.5.2.2.10'
$script:chiktRows[$regId]=@(New-SyntheticChiktRow -Id $regId -Result Passed)
$script:caPolicies=@(New-RegistrationPolicy)
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $true 'Compliant-device OR sole grant'
if ($script:detail.Result -notmatch 'hybrid join alone does not demonstrate compliance') { throw 'Registration pass omitted caveat' }
$script:caPolicies[0].grantControls.builtInControls=@('compliantDevice','domainJoinedDevice')
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $true 'Compliant or hybrid-joined'
# Documented Graph beta metadata is not an alternate grant. Exercise dictionary and JSON-object forms.
$script:caPolicies=@(New-RegistrationPolicy)
$script:caPolicies[0].grantControls['authenticationStrength@odata.context']='https://graph.microsoft.com/beta/$metadata#synthetic'
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $true 'Graph-shaped compliant-device policy'
$script:caPolicies=@(($script:caPolicies[0] | ConvertTo-Json -Depth 20 | ConvertFrom-Json))
$script:caPolicies[0].grantControls.builtInControls=@('compliantDevice','domainJoinedDevice')
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $true 'Graph-shaped compliant-or-hybrid policy'
$script:caPolicies[0].grantControls.authenticationStrength=@{id='synthetic'}
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $null 'Annotation must not mask a populated strength'
foreach ($case in @('termsOfUse','customAuthenticationFactors','authenticationStrength','futureGrant','extraBuiltIn','duplicate','malformed','missing','narrowed','exclude','appFilter','wrongAction','reportOnly','strongerAnd','strongAuthOnly','unknownCondition','unknownUserScope','unknownAppScope','unknownPolicy','unknownAnnotation','clientAppTypesNull','servicePrincipalRisk','wrongUser')) {
    $script:caPolicies=@(New-RegistrationPolicy)
    $policy=$script:caPolicies[0]
    switch ($case) {
        'termsOfUse' {$policy.grantControls.termsOfUse=@('synthetic')}
        'customAuthenticationFactors' {$policy.grantControls.customAuthenticationFactors=@('synthetic')}
        'authenticationStrength' {$policy.grantControls.authenticationStrength=@{id='synthetic'}}
        'futureGrant' {$policy.grantControls.futureGrant=@('synthetic')}
        'extraBuiltIn' {$policy.grantControls.builtInControls=@('compliantDevice','mfa')}
        'duplicate' {$policy.grantControls.builtInControls=@('compliantDevice','compliantDevice')}
        'malformed' {$policy.grantControls.builtInControls='compliantDevice'}
        'missing' {$policy.grantControls=$null}
        'narrowed' {$policy.conditions.locations=@{includeLocations=@('synthetic')}}
        'exclude' {$policy.conditions.users.excludeUsers=@('synthetic')}
        'appFilter' {$policy.conditions.applications.applicationFilter=@{mode='exclude';rule='synthetic'}}
        'wrongAction' {$policy.conditions.applications.includeUserActions=@('synthetic');$policy.displayName='Register security information'}
        'reportOnly' {$policy.state='enabledForReportingButNotEnforced'}
        'strongerAnd' {$policy.grantControls.operator='AND';$policy.grantControls.builtInControls=@('compliantDevice','mfa')}
        'strongAuthOnly' {$policy.grantControls.builtInControls=@();$policy.grantControls.authenticationStrength=@{id='synthetic'}}
        'unknownCondition' {$policy.conditions.futureCondition=@{scope='synthetic'}}
        'unknownUserScope' {$policy.conditions.users.excludeFuturePrincipals=@('synthetic')}
        'unknownAppScope' {$policy.conditions.applications.futureFilter=@{mode='exclude'}}
        'unknownPolicy' {$policy | Add-Member -NotePropertyName futurePolicyScope -NotePropertyValue @{scope='synthetic'}}
        'unknownAnnotation' {$policy.grantControls['futureGrant@odata.context']='synthetic'}
        'clientAppTypesNull' {$policy.conditions.clientAppTypes=$null}
        'servicePrincipalRisk' {$policy.conditions.servicePrincipalRiskLevels=@('high')}
        'wrongUser' {$policy.conditions.users.includeUsers=@('synthetic')}
    }
    Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $null "Registration $case must not pass"
    Assert-Equal $script:detail.Investigate $true "Registration $case review flag"
}
$script:caPolicies=@((New-RegistrationPolicy),(New-RegistrationPolicy))
$script:caPolicies[1].id='registration2'
$script:caPolicies[1].grantControls.builtInControls=@('mfa')
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $null 'Additional registration policy requires combined-design review'
if ($script:detail.Result -notmatch 'additional policies may strengthen protection') { throw 'Multiple registration policies misreported' }
$script:caPolicies[1].state='disabled'
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $true 'Disabled additional registration policy does not block comparison'
$script:caPolicies=@()
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $null 'Missing registration inventory'
$script:chiktRows[$regId]=@(New-SyntheticChiktRow -Id $regId -Result Failed)
Assert-Equal (Invoke-MtChfinmaReferenceCheck -Id $regId) $null 'Native non-match may be an alternative'
if ($script:detail.Result -notmatch 'separate hybrid evidence') { throw 'Registration non-match omitted hybrid review' }
$script:caPolicies=@([pscustomobject]@{id='mfa';state='enabled';conditions=@{users=@{includeUsers=@('All')};applications=@{includeApplications=@('All')}};grantControls=@{authenticationStrength=@{id='custom';displayName='Multifactor authentication'}}})
if(-not (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.2.2.2)){throw 'Custom strength name must not establish built-in ID'}
$script:caPolicies[0].grantControls.authenticationStrength.id='00000000-0000-0000-0000-000000000002'
Assert-Equal (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.2.2.2) '' 'Known built-in MFA strength'
$script:caPolicies[0].conditions.applications.applicationFilter=@{mode='exclude';rule='synthetic'}
if(-not (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.2.2.2)){throw 'Excluded app filter must require review'}
$script:caPolicies[0].conditions.applications.Remove('applicationFilter')
$script:caPolicies[0].grantControls.authenticationStrength.id='00000000-0000-0000-0000-000000000004'
$script:caPolicies[0].grantControls.operator='OR'
foreach($field in @('termsOfUse','customAuthenticationFactors','builtInControls')){
    $script:caPolicies[0].grantControls[$field]=@('synthetic')
    if(-not (Get-MtChiktReferenceScopeReview -Id CISA.MS.AAD.3.6)){throw "Alternative grant $field must require review"}
    $script:caPolicies[0].grantControls.Remove($field)
}
Assert-Equal (Get-MtChiktReferenceScopeReview -Id CISA.MS.AAD.3.6) '' 'Strength alone'
$script:caPolicies[0].grantControls.authenticationStrength.id='00000000-0000-0000-0000-000000000002'
$script:caPolicies += [pscustomobject]@{id='session';state='enabled';conditions=@{users=@{includeUsers=@('All')}};grantControls=$null}
Assert-Equal (Get-MtChiktReferenceScopeReview -Id CIS.M365.5.2.2.2) '' 'Unrelated session-only policy'
Write-Host "PASS: $($files.Count) PowerShell files parsed and offline helper mock cases passed. Engine and live tenant validation still required."
# Second-tranche predicate corrections: synthetic data only.
. "$root/maester-pack-ch-ikt/helpers/Test-MtChiktSharedMailboxAccounts.ps1"
. "$root/maester-pack-ch-ikt/helpers/Test-MtChiktTargetedMamPolicy.ps1"
. "$root/maester-pack-ch-ikt/helpers/Test-MtChiktCollaborationAttachments.ps1"
function Get-MtExo { [CmdletBinding()]param([string]$Request); if($Request -eq 'EXOSharedMailbox'){$script:mailboxes}elseif($Request -eq 'AtpPolicyForO365'){$script:atp}else{throw 'Unexpected EXO request'} }
function Invoke-MtGraphRequest { [CmdletBinding()]param([string]$RelativeUri,[string[]]$UniqueId,[string[]]$Select); if($RelativeUri -ne 'users'){throw 'Unexpected endpoint'}; $script:mailboxUsers }
$id1='00000000-0000-0000-0000-000000000001'
$id2='00000000-0000-0000-0000-000000000002'
$script:mailboxes=@(@{ExternalDirectoryObjectId=$id1},@{ExternalDirectoryObjectId=$id2})
$script:mailboxUsers=@(@{id=$id1;accountEnabled=$false},@{id=$id2;accountEnabled=$false})
Assert-Equal (Test-MtChiktSharedMailboxAccounts) $true 'Complete disabled shared mailbox accounts'
$script:mailboxUsers[1].accountEnabled=$true
Assert-Equal (Test-MtChiktSharedMailboxAccounts) $false 'Enabled shared mailbox account'
$script:mailboxUsers[1].accountEnabled=$null
Assert-Throws {Test-MtChiktSharedMailboxAccounts} 'Missing account state'
$script:mailboxUsers=@(@{id=$id1;accountEnabled=$false})
Assert-Throws {Test-MtChiktSharedMailboxAccounts} 'Incomplete directory response'
$script:mailboxUsers=@(@{id=$id1;accountEnabled=$false},@{id=$id1;accountEnabled=$false})
Assert-Throws {Test-MtChiktSharedMailboxAccounts} 'Duplicate directory response'
$script:mailboxes=@()
Assert-Equal (Test-MtChiktSharedMailboxAccounts) $null 'No shared mailboxes'
Assert-Equal $script:detail.SkippedBecause 'Custom' 'Empty mailbox skip'
$script:atp=@(@{EnableATPForSPOTeamsODB=$true;EnableSafeDocs=$false;AllowSafeDocsOpen=$true})
Assert-Equal (Test-MtChiktCollaborationAttachments) $true 'Safe Attachments independent of Safe Docs'
$script:atp[0].EnableATPForSPOTeamsODB=$false
Assert-Equal (Test-MtChiktCollaborationAttachments) $false 'Safe Attachments off'
$script:atp=@(@{EnableSafeDocs=$true})
Assert-Throws {Test-MtChiktCollaborationAttachments} 'Missing ATP setting'
$script:atp=@()
Assert-Throws {Test-MtChiktCollaborationAttachments} 'Missing ATP policy'
$script:responses=@{}
foreach($platform in @('iOS','Android')){
    $endpoint=if($platform -eq 'iOS'){'/beta/deviceAppManagement/iosManagedAppProtections'}else{'/beta/deviceAppManagement/androidManagedAppProtections'}
    $uri=$endpoint+'?$expand=assignments'
    $policy=@{id='synthetic';isAssigned=$true;assignments=@(@{target=@{'@odata.type'='#microsoft.graph.groupAssignmentTarget';groupId=$id1}});allowedOutboundDataTransferDestinations='managedApps';allowedOutboundClipboardSharingLevel='managedApps';saveAsBlocked=$true;dataBackupBlocked=$true;appDataEncryptionType='whenDeviceLocked';encryptAppData=$true;disableAppEncryptionIfDeviceEncryptionIsEnabled=$false}
    $script:responses[$uri]=@{value=@($policy)}
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $true "Matching $platform transfer"
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Encryption) $true "Matching $platform encryption"
    $policy.assignments+=@{target=@{'@odata.type'='#microsoft.graph.exclusionGroupAssignmentTarget';groupId=$id2}}
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $null 'Included plus excluded target'
    $policy.assignments=@($policy.assignments[0])
    $other=$policy.Clone();$other.id='other';$other.saveAsBlocked=$false
    $script:responses[$uri]=@{value=@($policy,$other)}
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $null 'Conflicting second assigned policy'
    $script:responses[$uri]=@{value=@($policy)}
    $policy.isAssigned=$false
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $null 'Contradictory assignment'
    $policy.isAssigned=$true
    $policy.assignments=@(@{target=@{'@odata.type'='#microsoft.graph.exclusionGroupAssignmentTarget';groupId=$id1}})
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $null 'Exclusion-only target'
    $policy.assignments=@(@{target=@{'@odata.type'='#microsoft.graph.groupAssignmentTarget';groupId=$id1}})
    $policy.saveAsBlocked=$null
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $null 'Missing transfer setting'
    if($platform -eq 'Android'){
        $policy.Remove('disableAppEncryptionIfDeviceEncryptionIsEnabled')
        Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Encryption) $null 'Missing waiver cannot pass'
        $policy.disableAppEncryptionIfDeviceEncryptionIsEnabled=$true
        Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Encryption) $null 'Explicit waiver cannot pass'
    }
    $script:responses[$uri]=@{value=@();'@odata.nextLink'='https://example.invalid'+$endpoint}
    Assert-Throws {Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer} 'Untrusted pagination URL'
    $script:responses[$uri]=@{value=@()}
    Assert-Equal (Test-MtChiktTargetedMamPolicy -Platform $platform -Setting Transfer) $null 'Empty MAM inventory is investigate'
}
Write-Host 'PASS: second-tranche CH-IKT predicate mocks'

# Review D regressions for native positive-evidence guards.
function Get-MtRoleMember { [CmdletBinding()]param([string]$RoleId); $script:gaMembers }
$script:gaMembers=@()
$script:chiktRows['CISA.MS.AAD.7.2']=@(New-SyntheticChiktRow -Id CISA.MS.AAD.7.2 -Result Passed)
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id CISA.MS.AAD.7.2 -Reading 'Synthetic') $null 'Zero observed GA users cannot pass'
$script:gaMembers=@(@{id=$id1;'@odata.type'='#microsoft.graph.user'})
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id CISA.MS.AAD.7.2 -Reading 'Synthetic') $true 'Nonempty GA user evidence'
function Invoke-MtGraphRequest { [CmdletBinding()]param([string]$RelativeUri,[string]$Filter,[string[]]$Select); if($RelativeUri -ne 'users'){throw 'Unexpected endpoint'}; $script:enabledUsers }
$script:enabledUsers=@()
$script:chiktRows['DISA.V-270204']=@(New-SyntheticChiktRow -Id DISA.V-270204 -Result Passed)
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id DISA.V-270204 -Reading 'Synthetic') $null 'Empty enabled user inventory'
$script:enabledUsers=@(@{id=$id1;accountEnabled=$true})
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id DISA.V-270204 -Reading 'Synthetic') $null 'Missing inactivity timestamps'
$script:enabledUsers[0].createdDateTime='2026-12-20T00:00:00Z'
Assert-Equal (Invoke-MtChiktBuiltInCheck -Id DISA.V-270204 -Reading 'Synthetic') $true 'Complete enabled user evidence'
Write-Host 'PASS: Review D positive-evidence guard regressions'

# 30 Dec owner-review revision: exercise helpers with fictional positive and negative paths.
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaPrivilegedMfaReference.ps1"
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaStandingPrivilegeReference.ps1"
. "$root/maester-pack-ch-finma/helpers/Test-MtChfinmaUnifiedAuditReference.ps1"
function Get-MtConditionalAccessPolicy {[CmdletBinding()]param();$script:caPolicies}
function New-MfaReferencePolicy {
    @{id='fictional';state='enabled';conditions=@{users=@{includeRoles=@('62e90394-69f5-4237-9190-012177145e10','fe930be7-5e62-47db-91af-98c3a49a38b1','29232cdf-9323-42fd-ade2-1d097af3e4de','f28a1f50-f6e7-4571-818b-6a12f2af6b6c','9b895d92-2cd3-44c7-9d02-a6ac2d5ea5c3','e8611ab8-c189-46e8-94e1-60213ab1f814','158c047a-c907-4556-b7ef-446551a6b5f7','8ac3fc64-6eca-42ea-9e69-59f4c7b60eb2');excludeUsers=@()};applications=@{includeApplications=@('All')};clientAppTypes=@('all')};grantControls=@{operator='OR';authenticationStrength=@{id='00000000-0000-0000-0000-000000000004';displayName='Phishing resistant MFA'};builtInControls=@()}}
}
$script:caPolicies=@(New-MfaReferencePolicy)
Assert-Equal (Test-MtChfinmaPrivilegedMfaReference) $true 'Stable ID despite display name'
$script:caPolicies[0].grantControls.authenticationStrength.Remove('displayName')
Assert-Equal (Test-MtChfinmaPrivilegedMfaReference) $true 'Stable ID without display name'
foreach($case in @('roleMissing','roleSubstring','excluded','narrow','bypass','unknown','unknownUser','unknownApp','wrongStrength','reportOnly','unknownOperator','clientMissing','wrongApps')) {
    $script:caPolicies=@(New-MfaReferencePolicy);$p=$script:caPolicies[0]
    switch($case){
        roleMissing {$p.conditions.users.includeRoles=$p.conditions.users.includeRoles[0..6]}
        roleSubstring {$p.conditions.users.includeRoles[0]='x'+$p.conditions.users.includeRoles[0]}
        excluded {$p.conditions.users.excludeUsers=@('fictional')}
        narrow {$p.conditions.locations=@{includeLocations=@('fake')}}
        bypass {$p.grantControls.builtInControls=@('mfa')}
        unknown {$p.grantControls.futureGrant='fictional'}
        unknownUser {$p.conditions.users.futureScope=@('fictional')}
        unknownApp {$p.conditions.applications.futureScope=@('fictional')}
        wrongStrength {$p.grantControls.authenticationStrength.id='fictional'}
        reportOnly {$p.state='enabledForReportingButNotEnforced'}
        unknownOperator {$p.grantControls.operator='unknown'}
        clientMissing {$p.conditions.Remove('clientAppTypes')}
        wrongApps {$p.conditions.applications.includeApplications=@('fictional')}
    }
    Assert-Equal (Test-MtChfinmaPrivilegedMfaReference) $null "MFA $case"
    Assert-Equal $script:detail.Investigate $true "MFA $case review"
}
function Invoke-MtGraphRequest {
    [CmdletBinding()]param([string]$RelativeUri,[string]$ApiVersion,[string]$Filter,[hashtable]$QueryParameters,[string[]]$Select)
    switch ($RelativeUri) {
        'roleManagement/directory/roleDefinitions' {$script:privRoles}
        'roleManagement/directory/roleAssignmentScheduleInstances' {$script:privInstances}
        'users' {
            if ($script:userLookupError) {throw 'Synthetic access error'}
            if ($Filter -notin @("id eq '$userId'","userPrincipalName eq 'emergency@example.invalid'","userPrincipalName eq 'o''neil@example.invalid'")) {throw 'Unexpected user query'}
            $script:resolvedUsers
        }
        default {throw 'Unexpected Graph route'}
    }
}
$ga='62e90394-69f5-4237-9190-012177145e10'
$userId='11111111-1111-4111-8111-111111111111'
$script:privRoles=@(@{id=$ga});$script:resolvedUsers=@();$script:userLookupError=$false
$script:privInstances=@(@{id='a';roleDefinitionId=$ga;principalId=$userId;principal=@{id=$userId;'@odata.type'='#microsoft.graph.user'};assignmentType='Activated';endDateTime='2027-01-01T00:00:00Z'})
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference) $true 'Activated assignment'
$script:privInstances[0].assignmentType='Assigned';$script:privInstances[0].endDateTime=$null
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference) $null 'Undeclared permanent assignment'
$script:resolvedUsers=@(@{id=$userId;userPrincipalName='emergency@example.invalid'})
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId})) $true 'Declared GUID emergency user'
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{UserPrincipalName='emergency@example.invalid'})) $true 'Declared UPN emergency user'
if($script:detail.Result -notmatch 'Mandatory manual review'){throw 'Emergency assurance caveat missing'}
$script:resolvedUsers[0].userPrincipalName="o'neil@example.invalid"
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{UserPrincipalName="o'neil@example.invalid"})) $true 'Escaped exact UPN'
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId;Type='group'})) $null 'Group never establishes user exception'
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id='not-a-guid'})) $null 'Malformed identifier'
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId;Type='unknown'})) $null 'Unknown type'
$script:resolvedUsers=@(@{id='22222222-2222-4222-8222-222222222222';userPrincipalName='emergency@example.invalid'})
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId})) $null 'Wrong resolved id'
$script:resolvedUsers=@();Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId})) $null 'Missing resolved user'
$script:resolvedUsers=@(@{id=$userId},@{id=$userId});Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId})) $null 'Ambiguous resolution'
$script:userLookupError=$true;Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId})) $null 'Lookup error requires review'
$script:userLookupError=$false;$script:resolvedUsers=@(@{id=$userId})
$script:privInstances[0].Remove('endDateTime')
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts @(@{Id=$userId})) $null 'Missing end date field cannot pass'
$script:privInstances=@()
Assert-Equal (Test-MtChfinmaStandingPrivilegeReference) $null 'Missing assignments'
function Get-ConnectionInformation {[CmdletBinding()]param();$script:connections}
function Get-Command {[CmdletBinding()]param([string]$Name);$script:auditCommand}
function Get-AdminAuditLogConfig {[CmdletBinding()]param();$script:auditResponse}
$script:connections=@(@{State='Connected';IsEopSession=$false;ModuleName='tmpEXO_fictional'})
$script:auditCommand=@{ModuleName='tmpEXO_fictional';CommandType='Function'}
$script:auditResponse=@(@{UnifiedAuditLogIngestionEnabled=$true})
Assert-Equal (Test-MtChfinmaUnifiedAuditReference) $true 'EXO-specific positive'
$script:auditResponse=@(@{UnifiedAuditLogIngestionEnabled=$false})
Assert-Equal (Test-MtChfinmaUnifiedAuditReference) $null 'EXO negative'
foreach($v in @('True',1,$null)){$script:auditResponse=@(@{UnifiedAuditLogIngestionEnabled=$v});Assert-Equal (Test-MtChfinmaUnifiedAuditReference) $null 'Malformed Boolean'}
$script:auditResponse=@(@{UnifiedAuditLogIngestionEnabled=$true},@{UnifiedAuditLogIngestionEnabled=$false})
Assert-Equal (Test-MtChfinmaUnifiedAuditReference) $null 'Contradictory EXO evidence'
$script:auditResponse=@(@{UnifiedAuditLogIngestionEnabled=$true});$script:auditCommand.ModuleName='tmpIPPS_fictional'
Assert-Equal (Test-MtChfinmaUnifiedAuditReference) $null 'IPPS shadowed command'
$script:connections=@()
Assert-Equal (Test-MtChfinmaUnifiedAuditReference) $null 'No connected EXO session'
Write-Host 'PASS: 30 Dec revised CHFINMA reference predicates (synthetic only)'
