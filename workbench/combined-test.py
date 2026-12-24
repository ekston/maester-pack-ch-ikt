"""Synthetic combined report: 44 stable test IDs; not a real tenant validation."""
import json, os
from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH','/usr/bin/chromium'),args=['--no-sandbox']); page=b.new_page(accept_downloads=True); errs=[]; req=[]
    page.on('pageerror',lambda e:errs.append(str(e)));page.on('request',lambda r:req.append(r.url));page.set_content((p/'index.html').read_text())
    ids=[f'MP.{code}.{i}' for code,n in [('CHIKT',26),('CHBUND',7),('CHFINMA',11)] for i in range(1001,1001+n)]
    rows=[{'Id':i,'Title':i,'Result':'Skipped' if i=='MP.CHIKT.1010' else 'Passed'} for i in ids]
    report={'TenantId':'fictional-combined-test','ExecutedAt':'2026-12-15T13:00:00Z','CatalogVersion':'3.0.0','SchemaVersion':'2.1','Tests':rows,'Packs':[{'Id':'ekston.ch-ikt-minimalstandard','Code':'CHIKT','Version':'0.1.2-rc.6','Status':'Ready'},{'Id':'ekston.ch-bund','Code':'CHBUND','Version':'0.1.2-rc.4','Status':'Ready'},{'Id':'ekston.ch-finma','Code':'CHFINMA','Version':'0.2.2-rc.5','Status':'Ready'}]}
    page.locator('#reportFile').set_input_files({'name':'synthetic.json','mimeType':'application/json','buffer':json.dumps(report).encode()});page.get_by_text('Imported 44 uniquely identifiable test rows.',exact=False).wait_for()
    assert page.locator('#profiles input:checked').count()==3;assert page.locator('tbody tr').count()==65
    page.get_by_role('textbox',name='Search').fill('actual encryption');page.get_by_role('button',name='Review',exact=True).click();page.locator('[name=owner]').fill('Endpoint security');page.get_by_role('button',name='Apply changes').click()
    with page.expect_download() as d:page.get_by_role('button',name='Export project',exact=True).click()
    state=json.loads(Path(d.value.path()).read_text());assert len(state['runs'][0]['tests'])==44;assert state['records']['CHIKT.REV.07']['owner']=='Endpoint security';assert state['catalogueVersion']=='0.4.3';assert len(state['runs'][0]['packs'])==3
    assert not errs,errs;assert not req,req;b.close()
print('PASS synthetic 44-row combined import, all three profiles auto-selected, 65 prompts, CH-IKT decision saved, no network/JS errors.')
