"""Generate test/help pairs and reference-only framework from the reviewed catalogue."""
import json
from pathlib import Path
p=Path(__file__).resolve().parents[1]
c=json.loads((p/'tools/catalogue.json').read_text())
rows=c['controls']; ids=set(); req=[]; coverage=[]
for r in rows:
    assert r['id'] not in ids; ids.add(r['id'])
    assert len({s['issuer'] for s in r['sources']})>=2 and all(s['support'] and s['id'] and s['url'] for s in r['sources'])
    assert r['origin']=='derived-reference-ambition' and r['admission'] in ('provisional','unadmitted-evidence-lead') and r['alternative'] and r['limitation'] and r['margins']
    lead = r['admission']=='unadmitted-evidence-lead'
    id='MP.CHFINMA.'+r['id']; k=r['key']; title=r['title']; margins=', '.join(map(str,r['margins']))
    def q(s): return "'"+s.replace("'","''")+"'"
    def vals(a): return '('+', '.join(map(q,a))+')' if len(a)>1 else q(a[0])
    metadata={'Id':q(id),'Title':q(title+' (reference ambition)'),'Product':q(r['product']),'Feature':q(r['feature']),'Area':q(r['area']),'ResourceType':q(r['resource']),'Severity':q(r['severity']),'UserImpact':q(r['impact']),'ImplementationCost':q('Medium'),'Mitre':vals(r['mitre']),'Control':q('ch-finma-reference:'+k),'Service':q(r['service']),'Tag':vals(['CHFINMA','CHFINMA-Advisory','CHFINMA-Partial']),'Author':q('ekston')}
    if lead:
        metadata['Title']=q(title+' (unadmitted evidence lead)')
        del metadata['Control']
        metadata['Tag']=vals(['CHFINMA','CHFINMA-Advisory','CHFINMA-EvidenceLead'])
    if r['license']: metadata['License']=vals(r['license'])
    if r['permission']: metadata['Permission']=vals(r['permission'])
    body={'guarded-remote-domain':'Test-MtChfinmaRemoteDomainForwarding','graph-sharing-ceiling':'Test-MtChfinmaSharingCeiling -Workload SharePoint','graph-onedrive-bound':'Test-MtChfinmaSharingCeiling -Workload OneDrive','guarded-app-consent':'Test-MtChfinmaConsentRestriction','guarded-dkim-config':'Test-MtChfinmaDkimConfiguration','privileged-mfa-id':'Test-MtChfinmaPrivilegedMfaReference','standing-privilege':'Test-MtChfinmaStandingPrivilegeReference -EmergencyAccessAccounts $EmergencyAccessAccounts','guarded-exo-audit':'Test-MtChfinmaUnifiedAuditReference'}.get(r.get('implementation'),f'Invoke-MtChfinmaReferenceCheck -Id {q(r["check"])}')
    if lead and not r.get('implementation'): body += ' -EvidenceLead'
    ps=f"function Test-MtChfinma{r['fn']} {{\n    <#\n    .SYNOPSIS\n    Advisory reference ambition: {title}.\n    .DESCRIPTION\n    Informed by FINMA 2023/1 margin nos. {margins}; not a regulatory prescription.\n    .LINK\n    {c['regulatory_source']['url']}\n    #>\n    [MaesterTest(\n"+',\n'.join(f'        {a} = {b}' for a,b in metadata.items())+f"\n    )]\n    [CmdletBinding()]\n    [OutputType([bool])]\n    param()\n\n    {body}\n}}\n"
    if r.get('implementation')=='standing-privilege':
        ps=ps.replace('    param()', "    param(\n        [MaesterParameter(Setting = 'EmergencyAccessAccounts')]\n        [object[]] $EmergencyAccessAccounts = @()\n    )")
    if lead: ps=ps.replace('Advisory reference ambition:', 'Unadmitted evidence lead:')
    (p/f'tests/Test.{id}.ps1').write_text(ps)
    implementation_note={'guarded-remote-domain':'Local guarded read; native check is a comparison reference only.','graph-sharing-ceiling':'Direct Graph read; [API documentation](https://learn.microsoft.com/en-us/graph/api/sharepointsettings-get?view=graph-rest-1.0). Native check is a comparison reference only.','graph-onedrive-bound':'Inferred upper-bound evidence; [documented service constraint](https://learn.microsoft.com/en-us/sharepoint/turn-external-sharing-on-or-off). Native check is a comparison reference only.','guarded-app-consent':'Local guarded Graph read; [API documentation](https://learn.microsoft.com/en-us/graph/api/authorizationpolicy-get?view=graph-rest-1.0). Native check is a comparison reference only.','guarded-dkim-config':'Local Exchange configuration read; no DNS lookup. Native check is a comparison reference only.','privileged-mfa-id':'Direct CA predicate by stable strength ID and exact role inclusion; native display-name check is a separate comparator.','standing-privilege':'Local guarded privilege inventory and Maester-declared emergency access; native check is a comparison reference only.','guarded-exo-audit':'Guarded authoritative Exchange Online read; native check is a comparison reference only.'}.get(r.get('implementation'),'Reuses the native Maester check.')
    refs='\n'.join(f"- [{s['issuer']} {s['id']}]({s['url']}): {s['support']}" for s in r['sources'])
    md=f"# {title}\n\n**Advisory reference ambition; partial technical evidence.** Not a FINMA requirement or approved institutional policy.\n\n**Regulatory relevance:** [FINMA Circular 2023/1]({c['regulatory_source']['url']}), margin nos. {margins}. {r['applicability']}\n\n**Rationale:** {r['rationale']}\n\n## Sources under review\n\n{refs}\n\n{r['independence']}\n\n**Scope:** {r['scope']}\n\n**Limitations:** {r['limitation']}\n\n**Interpretation:** Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity. Skipped = no verdict. Retrieval or execution errors are not configuration evidence.\n\n#### Remediation action\n\nReview the finding with the control owner before any change. {r['action']} {r['alternative']}\n\n#### Related links\n\n- {implementation_note} [Maester comparison check {r['check']}](https://maester.dev/docs/tests/{r['check']}/)\n\n<!--- Results --->\n%TestResult%\n"
    if lead:
        md=md.replace('**Advisory reference ambition; partial technical evidence.**', '**Unadmitted evidence lead; no reference-profile coverage. Source independence and exact recommendation alignment are unresolved.**').replace('## Sources under review','## Candidate sources (corroboration not established)').replace('Passed = reference predicate matched. Investigate = deviation or unresolved evidence; not a FINMA non-conformity.', 'Passed = technical predicate matched only; this lead is not an admitted ambition. Investigate = review the observation or unresolved evidence, not a reference-profile deviation or FINMA non-conformity.')
    (p/f'tests/Test.{id}.md').write_text(md)
    if not lead: req.append({'Id':k,'Section':'Reference ambition','Category':r['category']})
    sources = ' + '.join(s['issuer']+' '+s['id'] for s in r['sources'])
    coverage.append(f"| {id} | {title} | {margins} | {sources} | {r['check']}{' (comparison; local read or inference)' if r.get('implementation') else ''} | {'Unadmitted evidence lead' if lead else 'Partial'} |")
framework={'Framework':'ch-finma-reference','Name':'Community CH-FINMA reference hardening profile (not the FINMA circular)','Version':c['version'],'Url':c['regulatory_source']['url'],'Note':'IDs are community reference objectives, not regulatory clauses. No FINMA coverage or compliance percentage.','Requirements':req}
(p/'tests/frameworks/ch-finma-reference.json').write_text(json.dumps(framework,indent=2)+'\n')
(p/'docs/coverage.md').write_text(f'# Reference profile coverage\n\n{len(req)} provisional reference objectives and {len(rows)-len(req)} unadmitted evidence leads; no claim of circular coverage.\n\n| Test | Ambition | Related margin nos. | Corroboration | Underlying test | Evidence |\n|---|---|---|---|---|---|\n'+'\n'.join(coverage)+'\n')
(p/'docs/admission-decisions.md').write_text('# Withheld candidates\n\nNo automated reference assertion admitted at the proposed specificity.\n\n'+'\n'.join(f"- **{x['proposal']}**: {x['reason']}" for x in c['held'])+'\n')
print(f'Generated {len(rows)} test/help pairs; admission structure checks passed.')
