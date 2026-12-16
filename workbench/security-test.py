"""Browser regression for untrusted input, tenant isolation, timestamp normalisation and CSV export."""
from pathlib import Path
import json,os,csv,io
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']);page=b.new_page(accept_downloads=True);errors=[];requests=[];page.on('pageerror',lambda e:errors.append(str(e)));page.on('request',lambda r:requests.append(r.url));page.on('dialog',lambda d:d.accept());page.set_content((p/'index.html').read_text())
 def upload(id,obj):
  page.locator('#'+id).set_input_files({'name':'input.json','mimeType':'application/json','buffer':json.dumps(obj).encode()});page.wait_for_timeout(130)
 def save():
  with page.expect_download() as d:page.get_by_role('button',name='Export project',exact=True).click()
  return json.loads(Path(d.value.path()).read_text())
 bad='<img src="https://example.invalid/leak" onerror="window.pwned=1"><script>window.pwned=1</script>'
 report={'TenantId':'tenant-a','TenantName':bad,'ExecutedAt':'2026-12-01T10:00:00Z','Tests':[{'Id':'MP.CHFINMA.1001','Title':bad,'Result':'Passed','Control':'test-framework:1'},{'Id':'CT.9999','Title':'=HYPERLINK("https://example.invalid","x")','Result':'Failed'}], 'Account':'secret.account@example.invalid','ResultDetail':{'raw':'sensitive-marker'}}
 upload('reportFile',report);page.get_by_role('button',name='Technical findings').click();assert bad in page.locator('tbody').inner_text();assert page.evaluate('window.pwned') is None
 state=save();assert state['runs'][0]['tests'][0]['control']==['test-framework:1'];assert 'secret.account@example.invalid' not in json.dumps(state);assert 'sensitive-marker' not in json.dumps(state)
 with page.expect_download() as d:page.get_by_role('button',name='Export CSV').click()
 rows=list(csv.reader(io.StringIO(Path(d.value.path()).read_text())));assert any(r[1].startswith("'=HYPERLINK") for r in rows[1:]),rows
 upload('reportFile',{**report,'TenantContext':{'TenantId':'tenant-b'}});assert 'Conflicting tenant' in page.locator('#notice').inner_text();assert len(save()['runs'])==1
 upload('reportFile',{**report,'Selection':{'DryRun':True}});assert 'Dry run' in page.locator('#notice').inner_text()
 upload('reportFile',{**report,'ExecutedAt':'2026-12-01T11:00:00+01:00'});assert 'already imported' in page.locator('#notice').inner_text()
 state['runs'].append({**state['runs'][0],'at':'2026-12-01T11:00:00+01:00'});upload('projectFile',state);assert 'Invalid run history' in page.locator('#notice').inner_text();assert len(save()['runs'])==1
 upload('reportFile',{**report,'ExecutedAt':'2026-12-01T12:00:00'});assert 'UTC offset' in page.locator('#notice').inner_text();assert len(save()['runs'])==1
 drift=page.evaluate('''()=>{const rep={TenantId:'t-fix',ExecutedAt:'2026-12-01T10:00:00Z',SchemaVersion:2.1,CatalogVersion:3,CurrentVersion:'2.4.0',TenantName:7,Tests:[{Id:'MP.CHIKT.1013',Title:42,Name:'Named',Result:'Passed'}]};
  const keep=project;project=fresh();importReport(rep);const run=JSON.stringify(latest()),item=activeItems().find(i=>i.tests.includes('MP.CHIKT.1013'))||CATALOGUE.items.find(i=>i.tests.includes('MP.CHIKT.1013'));
  project.records[item.id]={updatedAt:'x',evidenceSignature:evidenceSignature(item,'review')};
  project=validateProject(JSON.parse(JSON.stringify(project)));const out={schema:latest().schema,version:latest().version,title:latest().tests[0].title,same:JSON.stringify(latest())===run,reasons:followReasons(item)};
  let again;try{importReport(rep);again=project.runs.length}catch(e){again=e.message}out.again=again;project=keep;return out}''')
 assert drift=={'schema':'2.x','version':'2.4.0','title':'Named','same':True,'reasons':[],'again':1},drift
 assert not errors,errors;assert not requests,requests
 print('PASS: hostile imported titles rendered as text, formula export neutralised, unused raw data discarded, conflicting tenant/dry-run rejected, equivalent timestamp detected, offset-less timestamp rejected, stored run stable across reload, zero network requests.')
 b.close()
