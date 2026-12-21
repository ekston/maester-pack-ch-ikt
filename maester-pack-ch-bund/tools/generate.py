from pathlib import Path
import json, re
root=Path(__file__).resolve().parents[1]
def put(p,s):
 p=root/p;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(s.rstrip()+'\n',encoding='utf-8')
def js(p,d):put(p,json.dumps(d,indent=2,ensure_ascii=False))
catalogue=json.loads((root/'tools/catalogue.json').read_text(encoding='utf-8'))
sources=catalogue['sources']
rows=catalogue['tests']
for r in rows:
 tid='MP.CHBUND.'+r['id']; fk='ch-bund-'+r['source'].lower(); ref=sources[r['source']]['url']; attrs=[f"Id = '{tid}'",f"Title = '{r['title']}'",f"Product = '{r['product']}'",f"Feature = '{r['feature']}'",f"Area = '{r['area']}'","ResourceType = 'Tenant'","Severity = 'Medium'","UserImpact = 'Medium'","ImplementationCost = 'Medium'",f"Control = '{fk}:{r['clause']}'",f"Service = '{r['service']}'",f"Permission = ('{r['permission']}')", "Tag = ('CHBUND', 'CHBUND-Partial')", "Author = 'ekston'"]
 if r.get('license'):attrs.append(f"License = '{r['license']}'")
 if 'direction' in r:
  body=f"Test-MtChbundDirectConnectBlock -Direction '{r['direction']}'"
 elif 'method' in r:
  body=f"Test-MtChbundMigratedMethod -Method '{r['method']}'"
 elif 'check' in r:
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
 impl='' if 'direction' in r else f"Reuses [{r['check']}](https://maester.dev/docs/tests/{r['check']})." if 'check' in r else f"Reads `{r['field']}` from [`GET {r['endpoint']}`]({r['api']}); expected `{r['expected']}`."
 if 'direction' in r:
  impl=f"Reads [Graph cross-tenant default and paginated partner policies]({r['api']}) and resolves null partner settings against the default."
 if 'method' in r:
  impl="Reads the migration state and the selected Graph v1.0 method configuration."
  if r['id']=='1005': impl+=" Also requires the [Microsoft Authenticator OTP switch](https://learn.microsoft.com/en-us/graph/api/resources/microsoftauthenticatorauthenticationmethodconfiguration?view=graph-rest-beta) through Graph beta to be explicitly false. Beta property absence is unresolved evidence, not a pass; beta is subject to change."
 fail='A failed built-in check indicates the Lockbox setting was not confirmed enabled; inspect the underlying result. Missing licence or unavailable service may result in Skipped (no verdict). It is not a finding on the whole clause.' if 'check' in r else 'An unexpected known value is reported as Investigate: population-specific evidence and exceptions must be reviewed. Missing values are skipped; unexpected retrieval errors remain errors.'
 if 'direction' in r:fail='An unexpected or narrower configuration is Investigate; malformed or incomplete responses and retrieval errors remain errors. No entire-clause failure inferred.'
 if 'method' in r:
  fail="An incomplete migration or enabled method is Investigate. Missing required modern method data or retrieval errors remain errors. This does not establish non-conformity of the federal employee population."
  if r['id']=='1005': fail+=" Unresolved Authenticator OTP state is also Investigate."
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
js('maester-pack.json',{'$schema':'https://maester.dev/schemas/maester-pack-1.0.json','Id':'ekston.ch-bund','Guid':'2534adf0-4184-4fa7-a361-0b5cc722312a','Name':'Swiss federal M365 directives, selected technical evidence','Description':'Selected AR009 checks, including B2B Direct Connect. Community project, not endorsed by the Confederation; no compliance or maturity verdict.','Version':'0.1.2-rc.4','Publisher':'ekston','License':'MIT','Homepage':'https://github.com/ekston/maester-pack-ch-ikt','Support':'https://github.com/ekston/maester-pack-ch-ikt/issues','RequiresMaester':'=3.0.0','Code':'CHBUND','Suites':['tests'],'Helpers':['helpers'],'Guide':'maester-pack.guide.json','Uses':{'Services':['Graph','ExchangeOnline'],'GraphScopes':['Policy.Read.All'],'TenantWrites':[],'Network':[],'Modules':[]}})
js('maester-pack.guide.json',{'$schema':'https://maester.dev/schemas/maester-pack-guide-1.0.json','Summary':'Selected evidence for AR009 and Annex 1; not a Swiss compliance assessment.','Prerequisites':[{'Text':'Maester 3.0.0 is the release-candidate target; use a development tenant first.','Command':'Install-Module Maester -RequiredVersion 3.0.0 -Scope CurrentUser'},{'Text':'Exchange Online module for Lockbox.','Command':'Install-Module ExchangeOnlineManagement -Scope CurrentUser'}],'Connect':{'Steps':[{'Text':'Connect to the same tenant for both services; review consent.','Command':'Connect-Maester -Service Graph, ExchangeOnline'}]},'Run':{'Commands':[{'Text':'Initial pack only','Command':'Invoke-Maester -Pack CHBUND -SkipBuiltIn'}],'Notes':['Install the local directory first with Install-MtPack ./maester-pack-ch-bund. Review permissions and code.','Seven tests were live validated before RC3; authentication migration and OTP corrections require targeted validation.']}})
put('docs/coverage.md','# Selected evidence crosswalk\n\nSeven tests map to four selected source clauses; none establishes the entire clause. This is not a document coverage metric.\n\n| ID | Source | Clause | Page | Evidence | Scope |\n|---|---|---|---|---|---|\n'+'\n'.join(f"| MP.CHBUND.{r['id']} | {r['source']} | {r['clause']} | {r['page']} | {r['strength']} | {r['scope']} |" for r in rows))
