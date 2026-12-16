"""Compatibility regressions using exact relevant fields projected from upstream parity fixtures.
No live tenant data; not the full upstream files. See fixtures/README.md.
"""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json,os
p=Path(__file__).parent
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH') or None);page=b.new_page(accept_downloads=True);errors=[];requests=[]
 page.on('pageerror',lambda e:errors.append(str(e)));page.on('request',lambda r:requests.append(r.url));page.on('dialog',lambda d:d.accept());page.set_content((p/'index.html').read_text())
 def upload(id,obj):
  page.locator('#'+id).set_input_files({'name':'test.json','mimeType':'application/json','buffer':json.dumps(obj).encode()});page.wait_for_timeout(120)
 def save():
  with page.expect_download() as d:page.get_by_role('button',name='Download project',exact=True).click()
  return json.loads(Path(d.value.path()).read_text())
 for n,count in [('2x',12),('3x',13)]:
  page.get_by_role('button',name='New',exact=True).click();report=json.loads((p/f'fixtures/projected-result-{n}.json').read_text());upload('reportFile',report);assert '3 ambiguous rows' in page.locator('#notice').inner_text();state=save();run=state['runs'][0];assert len(run['tests'])==count-3 and len(run['ambiguous'])==3;assert not any(t['id']=='CT.0001' for t in run['tests']);assert [t['result'] for t in run['ambiguous']]==['Passed','Failed','Passed'];page.get_by_role('button',name='Technical findings').click();page.get_by_text('3 ambiguous rows — no stable tracking ID',exact=True).click();assert 'Second custom check sharing an ID' in page.locator('#content').inner_text();page.get_by_role('button',name='New',exact=True).click();upload('projectFile',state);assert len(save()['runs'][0]['ambiguous'])==3
 # Workbench demo plus an explicit decision, then a newer changed report.
 page.get_by_role('button',name='Try demo',exact=True).click();page.get_by_role('button',name='Evidence & decisions').click();page.get_by_role('textbox',name='Search').fill('historical events');page.get_by_role('button',name='Edit review',exact=True).click();page.click('#actionTab');page.locator('[name=owner]').fill('Security team');page.locator('[name=task]').select_option('Closed');page.locator('[name=reviewDate]').fill('2020-01-01');page.get_by_role('button',name='Apply to project').click();assert 'Review due' in page.locator('#content').inner_text();base=save();assert base['records']['CHFINMA.LOG.04']['evidenceSignature'];report={'TenantId':base['tenantId'],'TenantName':base['tenantName'],'ExecutedAt':'2026-12-16T10:00:00Z','SchemaVersion':'2.1','CatalogVersion':'3.0.0','Packs':[{'Id':'ekston.ch-finma','Code':'CHFINMA','Version':'0.2.0','Status':'Ready'}],'Tests':[{'Id':'MP.CHFINMA.1004','Title':'Unified audit ingestion','Result':'Investigate'}]};upload('reportFile',report);page.get_by_role('button',name='Evidence & decisions').click();page.get_by_role('textbox',name='Search').fill('historical events');assert 'Technical evidence changed' in page.locator('#content').inner_text();assert 'Closed' in page.locator('#content').inner_text();assert 'Security team' in page.locator('#content').inner_text();state=save();assert state['records']['CHFINMA.LOG.04']['task']=='Closed';assert state['runs'][-1]['packs'][0]['version']=='0.2.0';upload('reportFile',report);assert 'already imported' in page.locator('#notice').inner_text();page.get_by_role('button',name='Edit review',exact=True).click();page.locator('[name=acknowledge]').check();page.get_by_role('button',name='Apply to project').click();assert 'Technical evidence changed' not in page.locator('#content').inner_text();assert 'Review due' in page.locator('#content').inner_text()
 # Older project version migration preserves existing manual decisions but flags no acknowledgement.
 base['catalogueVersion']='0.1.0';base['records']['CHFINMA.LOG.04'].pop('evidenceSignature');base['records']['CHFINMA.LOG.04'].pop('acknowledgedRun');page.get_by_role('button',name='New',exact=True).click();upload('projectFile',base);page.get_by_role('button',name='Evidence & decisions').click();page.get_by_role('textbox',name='Search').fill('historical events');assert 'Evidence not acknowledged' in page.locator('#content').inner_text();assert save()['catalogueVersion']==json.loads((p/'catalogue.json').read_text())['version']
 assert not errors,errors;assert not requests,requests
 print('PASS: upstream parity fixture projections (2.x/3.x), duplicate and missing IDs quarantined, round-trip, closed action drift, review date, pack provenance, duplicate import, explicit acknowledgement, v0.1 catalogue migration; no network requests or browser JS errors.')
 b.close()
