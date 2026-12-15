from pathlib import Path
import json, re
root=Path(__file__).resolve().parents[1]
def put(p,s):
 p=root/p;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(s.rstrip()+'\n',encoding='utf-8')
def js(p,d):put(p,json.dumps(d,indent=2,ensure_ascii=False))
base='https://www.bk.admin.ch/dam/de/sd-web/'
sources={'AR009':{'version':'1.1','effective':'2026-03-01','url':base+'rPZgMlJ8QDdE/ar009-microsoft365-1-1.pdf'},'AR009-A1':{'version':'2025-05-07','url':base+'EAY6h53l1OGJ/ar009-microsoft365-beilage1.pdf'},'E031':{'version':'2.2','effective':'2025-06-16','url':base+'Sy45muQYu4qE/E031%20Einsatzrichtlinie%20Microsoft%20365%20DE%20V.2.2.pdf'},'AR015':{'version':'1.0','effective':'2025-04-01','url':base+'Y4DBMIu1-CGY/ar015-architekturvorgaben.pdf'}}
# Catalogue intentionally represents the initial mapped subset, not the whole directive.
rows=[dict(id='1001',slug='CustomerLockbox',source='AR009',clause='2.11.1',page=11,title='Customer Lockbox is enabled',strength='Partial',scope='M365 organisation configuration exposed through Exchange Online',rule='Federal office automation providers must use a defined approval process for Microsoft access to the M365 tenant (Customer Lockbox).',passmsg='Customer Lockbox is enabled in the organisation configuration.',limit='Does not establish that approvals are appropriately authorised, that all applicable requests are logged, or that quarterly reporting occurs. Microsoft access outside Lockbox scope is not assessed.',remedy='Review the Customer Lockbox configuration under Microsoft 365 admin centre > Settings > Org settings > Security & privacy. Agree the approval workflow and eligible service scope before changing settings.',service='ExchangeOnline',product='microsoft-365',feature='organization-settings',area='access-control',license='LOCKBOX_ENTERPRISE',permission='ExchangeOnline:Cmdlet:Get-OrganizationConfig',check='CIS.M365.1.3.6'),dict(id='1002',slug='GuestDirectoryRestriction',source='AR009-A1',clause='1.5.1.3.e',page=18,title='Default guest directory access is restricted to own objects',strength='Partial',scope='Entra ID default guest role; type-1/type-4 B2B collaboration',rule='For the specified B2B collaboration scenario, guest access is limited to the guest’s own properties.',passmsg='The default guest role is Restricted Guest User.',limit='Does not inspect guest-specific directory role assignments, application permissions, resource sharing, or whether an external tenant is type 4. A different default requires review of the actual in-scope guests.',remedy='In Entra admin centre > External Identities > External collaboration settings, review the most restrictive guest access option. Validate workload and collaboration impacts; review explicit role assignments separately.',service='Graph',product='entra',feature='external-identities',area='access-control',permission='Graph:Scope:Policy.Read.All',endpoint='/v1.0/policies/authorizationPolicy',field='guestUserRoleId',expected='2af84b1e-32c8-42b7-82bc-daa82404023b',api='https://learn.microsoft.com/en-us/graph/api/authorizationpolicy-get?view=graph-rest-1.0')]
for i,method,label in [(1003,'sms','SMS'),(1004,'voice','Voice call'),(1005,'softwareOath','Software OATH')]:
 rows.append(dict(id=str(i),slug={'sms':'Sms','voice':'Voice','softwareOath':'SoftwareOath'}[method]+'Disabled',source='AR009-A1',clause='1.4.3.3',page=11,title=f'{label} is disabled in the tenant authentication methods policy',strength='Partial',scope='Tenant authentication methods policy; federal employee population is a subset',rule=f'The federal employee authentication methods table disallows {label} for the defined employee M365 context; privileged and emergency access are governed by AR015.',passmsg=f'{label} is disabled in the tenant authentication methods policy.',limit='Does not establish actual authentication events, legacy or federated authentication, or policy applicability to individual employees. If enabled, it may be limited to out-of-scope identities: investigate rather than fail the federal clause.',remedy=f'Review Entra admin centre > Authentication methods > Policies > {label}. Identify affected users and approved alternatives, then pilot changes. Do not lock out emergency or other authorised identities.',service='Graph',product='entra',feature='authentication-methods',area='authentication',permission='Graph:Scope:Policy.Read.All',endpoint=f'/v1.0/policies/authenticationMethodsPolicy/authenticationMethodConfigurations/{method}',field='state',expected='disabled',api=f'https://learn.microsoft.com/en-us/graph/api/{method.lower()}authenticationmethodconfiguration-get?view=graph-rest-1.0'))
js('tools/catalogue.json',{'scope':'Initial subset only; no full-document denominator.','sources':sources,'tests':rows})
for r in rows:
 tid='MP.CHBUND.'+r['id']; fk='ch-bund-'+r['source'].lower(); ref=sources[r['source']]['url']; attrs=[f"Id = '{tid}'",f"Title = '{r['title']}'",f"Product = '{r['product']}'",f"Feature = '{r['feature']}'",f"Area = '{r['area']}'","ResourceType = 'Tenant'","Severity = 'Medium'","UserImpact = 'Medium'","ImplementationCost = 'Medium'",f"Control = '{fk}:{r['clause']}'",f"Service = '{r['service']}'",f"Permission = ('{r['permission']}')", "Tag = ('CHBUND', 'CHBUND-Partial')", "Author = 'ekston'"]
 if r.get('license'):attrs.append(f"License = '{r['license']}'")
 if 'check' in r:
  body=f"Invoke-MtChbundBuiltIn -Id '{r['check']}'"
 else:
  body=f"Test-MtChbundGraphValue -Uri '{r['endpoint']}' -Property '{r['field']}' -Expected '{r['expected']}'"
 attrs_text=',\n        '.join(attrs)
 put(f'tests/Test.{tid}.ps1',f'''function Test-MtChbund{r['slug']} {{
    <#
    .SYNOPSIS
    {r['title']}; partial evidence for {r['source']} {r['clause']}.
    .LINK
    {ref}
    #>
    [MaesterTest(
        {attrs_text}
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param()
    {body}
}}''')
 impl=f"Reuses [{r['check']}](https://maester.dev/docs/tests/{r['check']})." if 'check' in r else f"Reads `{r['field']}` from [`GET {r['endpoint']}`]({r['api']}); expected `{r['expected']}`."
 fail='A failed built-in check indicates the Lockbox setting was not confirmed enabled; inspect the underlying result and licence. It is not a finding on the whole clause.' if 'check' in r else 'An unexpected known value is reported as Investigate: population-specific evidence and exceptions must be reviewed. Missing values are skipped; unexpected retrieval errors remain errors.'
 put(f'tests/Test.{tid}.md',f'''**Source:** [{r['source']} {sources[r['source']]['version']}, § {r['clause']}, p. {r['page']}]({ref}). Requirement paraphrased in English; authoritative text is German.

{r['rule']}

**Evidence strength:** {r['strength'].lower()}. **Scope:** {r['scope']}.

{impl}

**What a pass supports:** {r['passmsg']}

**Limitations:** {r['limit']}

**Non-pass:** {fail}

#### Remediation action

{r['remedy']}

#### Related links

- [Official source]({ref})

<!--- Results --->
%TestResult%''')
for source in ('AR009','AR009-A1'):
 key='ch-bund-'+source.lower(); clauses=sorted({r['clause'] for r in rows if r['source']==source})
 js('tests/frameworks/'+key+'.json',{'Framework':key,'Name':source+' (Swiss federal M365, selected clauses)','Version':sources[source]['version'],'Url':sources[source]['url'],'Note':'Initial selected clauses only. This is not a complete enumeration or a compliance score.','Requirements':[{'Id':c,'Section':'Architecture','Category':source} for c in clauses]})
js('tests/suite.json',{'Id':'CHBUND','Name':'Swiss federal M365 directives, selected technical evidence','Upstream':{'Name':'AR009 and annex 1','Url':sources['AR009']['url']},'Frameworks':[{'Key':'ch-bund-'+s.lower(),'Version':sources[s]['version']} for s in ['AR009','AR009-A1']]})
js('maester-pack.json',{'$schema':'https://maester.dev/schemas/maester-pack-1.0.json','Id':'ekston.ch-bund','Guid':'2534adf0-4184-4fa7-a361-0b5cc722312a','Name':'Swiss federal M365 directives, selected technical evidence','Description':'Unreleased initial selected AR009 checks. Community project, not endorsed by the Confederation; no compliance or maturity verdict.','Version':'0.1.1-rc.1','Publisher':'ekston','License':'MIT','RequiresMaester':'=3.0.0','Code':'CHBUND','Suites':['tests'],'Helpers':['helpers'],'Guide':'maester-pack.guide.json','Uses':{'Services':['Graph','ExchangeOnline'],'GraphScopes':['Policy.Read.All'],'TenantWrites':[],'Network':[],'Modules':[]}})
js('maester-pack.guide.json',{'$schema':'https://maester.dev/schemas/maester-pack-guide-1.0.json','Summary':'Unreleased selected evidence for AR009 and Annex 1; not a Swiss compliance assessment.','Prerequisites':[{'Text':'Maester 3.0.0 is the release-candidate target; use a development tenant first.','Command':'Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser'},{'Text':'Exchange Online module for Lockbox.','Command':'Install-Module ExchangeOnlineManagement -Scope CurrentUser'}],'Connect':{'Steps':[{'Text':'Connect to the same tenant for both services; review consent.','Command':'Connect-Maester -Service Graph, ExchangeOnline'}]},'Run':{'Commands':[{'Text':'Initial pack only','Command':'Invoke-Maester -Pack CHBUND -SkipBuiltIn'}],'Notes':['Install the local directory first with Install-MtPack ./maester-pack-ch-bund. Review permissions and code.','No tenant run or Maester installation validation has been completed.']}})
put('docs/coverage.md','# Initial evidence crosswalk\n\nFive tests map to three selected source clauses; none establishes the entire clause. This is not a document coverage metric.\n\n| ID | Source | Clause | Page | Evidence | Scope |\n|---|---|---|---|---|---|\n'+'\n'.join(f"| MP.CHBUND.{r['id']} | {r['source']} | {r['clause']} | {r['page']} | {r['strength']} | {r['scope']} |" for r in rows))
