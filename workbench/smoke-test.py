from playwright.sync_api import sync_playwright
from pathlib import Path
import json,os

p=Path(__file__).parent
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']);page=b.new_page(accept_downloads=True);errors=[];page.on('pageerror',lambda e: errors.append(str(e)));page.on('dialog',lambda d:d.accept());page.set_content((p/"index.html").read_text());page.get_by_role('button',name='Try demo',exact=True).click();assert 'Fictional demo' in page.locator('#projectTitle').inner_text();page.get_by_role('button',name='Evidence & decisions').click();assert page.locator('.entry').count()==33
 page.get_by_role('textbox',name='Search').fill('historical events');page.get_by_role('button',name='Edit review',exact=True).click();page.click('#actionTab');page.locator('[name=owner]').fill('Security team');page.locator('[name=next]').fill('Validate retention');page.get_by_role('button',name='Apply to project').click();assert 'Security team' in page.locator('#content').inner_text();
 report={'TenantId':'demo-only-not-a-real-tenant','TenantName':'Fictional demo tenant','ExecutedAt':'2026-12-16T10:00:00Z','CatalogVersion':'3.0.0','SchemaVersion':'2.1','Tests':[{'Id':'MP.CHFINMA.1004','Title':'Unified audit ingestion','Result':'Failed','Severity':'High'}]}
 def upload(id,obj):page.locator('#'+id).set_input_files({'name':'report.json','mimeType':'application/json','buffer':json.dumps(obj).encode()});page.wait_for_timeout(150)
 upload('reportFile',report);page.get_by_role('button',name='Evidence & decisions').click();page.get_by_role('textbox',name='Search').fill('historical events');assert 'Failed' in page.locator('#content').inner_text();assert 'Security team' in page.locator('#content').inner_text();
 page.get_by_role('button',name='Technical findings').click();assert 'Not observed' in page.locator('#content').inner_text();
 upload('reportFile',{**report,'TenantId':'other-tenant'});assert 'Different tenant' in page.locator('#notice').inner_text();
 with page.expect_download() as d:page.get_by_role('button',name='Download project',exact=True).click()
 saved=json.loads(Path(d.value.path()).read_text());assert saved['records']['CHFINMA.LOG.04']['owner']=='Security team';assert len(saved['runs'])==3
 page.get_by_role('button',name='New',exact=True).click();upload('projectFile',saved);assert 'Fictional demo' in page.locator('#projectTitle').inner_text();page.get_by_role('button',name='Evidence & decisions').click();assert 'Security team' in page.locator('#content').inner_text();
 with page.expect_download() as d:page.get_by_role('button',name='Export CSV').click()
 assert 'Security team' in Path(d.value.path()).read_text();page.get_by_role('button',name='Run history').click();assert page.locator('tbody tr').count()>=2
 assert not errors,errors
 print('PASS: demo, edit, rerun, retained notes, missing rows, tenant separation, project export and restore, CSV, history; no browser JS errors.')
 b.close()
