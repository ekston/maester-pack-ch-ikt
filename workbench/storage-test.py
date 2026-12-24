"""Synthetic browser-local autosave tests. HTTP loopback serves only the static test file."""
import json, os, threading
from pathlib import Path
from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler
from functools import partial
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
server=ThreadingHTTPServer(('127.0.0.1',0),partial(SimpleHTTPRequestHandler,directory=str(p)))
threading.Thread(target=server.serve_forever,daemon=True).start()
url=f'http://127.0.0.1:{server.server_port}/index.html'
engine=os.environ.get('BROWSER_ENGINE','chromium')
try:
    with sync_playwright() as pw:
        b=getattr(pw,engine).launch(**({'args':['--no-sandbox']} if engine=='chromium' else {}))
        ctx=b.new_context(accept_downloads=True)
        page=ctx.new_page(); errs=[]; requests=[]
        page.on('pageerror',lambda e:errs.append(str(e)))
        page.on('request',lambda r:requests.append(r.url))
        page.on('dialog',lambda d:d.accept())
        page.goto(url)
        assert not page.locator('#resume').is_visible() and not page.locator('#forget').is_visible()
        def upload(page,id,obj):
            page.locator('#'+id).set_input_files({'name':'fixture.json','mimeType':'application/json','buffer':json.dumps(obj).encode()})
        def report(at='2026-12-16T10:00:00Z',result='Passed'):
            return {'TenantId':'fictional-autosave','TenantName':'Fictional assessment','ExecutedAt':at,'CatalogVersion':'3.0.0','SchemaVersion':'2.1','Tests':[{'Id':'MP.CHIKT.1013','Title':'Encryption','Result':result,'ResultDetail':{'TestResult':'discard-this-detail'}}]}
        upload(page,'reportFile',report());page.get_by_text('Imported 1 uniquely identifiable',exact=False).wait_for()
        assert page.evaluate("localStorage.getItem('swiss-maester.assurance-project.v1')") is None
        page.locator('#assessmentSettings summary').click();page.locator('#remember').check();page.get_by_text('Saved on this browser',exact=False).wait_for()
        assert page.locator('#forget').is_visible() and not page.locator('#resume').is_visible()
        def edit(page,owner):
            page.get_by_role('button',name='Evidence & decisions',exact=True).click()
            page.get_by_role('textbox',name='Search').fill('actual encryption')
            page.get_by_role('button',name='Review',exact=True).click()
            page.locator('[name=owner]').fill(owner)
            page.locator('#ackEvidence').check()
            page.get_by_role('button',name='Apply changes').click()
        edit(page,'Endpoint team');page.reload();page.get_by_text('Local assessment restored.',exact=True).wait_for()
        page.get_by_role('button',name='Evidence & decisions',exact=True).click();page.get_by_role('textbox',name='Search').fill('actual encryption');assert 'Endpoint team' in page.locator('tbody').inner_text()
        upload(page,'reportFile',report('2026-12-16T11:00:00Z','Investigate'));page.get_by_text('Imported 1 uniquely identifiable',exact=False).wait_for()
        assert 'Technical evidence changed' in page.locator('tbody').inner_text()
        with page.expect_download() as d:page.get_by_role('button',name='Export project').click()
        backup=json.loads(Path(d.value.path()).read_text());assert len(backup['runs'])==2 and backup['records']['CHIKT.REV.07']['owner']=='Endpoint team'
        assert 'discard-this-detail' not in json.dumps(backup)
        page.get_by_role('button',name='Demo',exact=True).click()
        assert 'Fictional demo' in page.locator('#projectTitle').inner_text()
        if page.locator('#assessmentSettings').get_attribute('open') is None:page.locator('#assessmentSettings summary').click()
        page.get_by_role('button',name='Resume saved assessment').click()
        assert 'Fictional assessment' in page.locator('#projectTitle').inner_text()
        # A second tab updates the copy: stale tab must not clobber the newer record.
        other=ctx.new_page();other.on('dialog',lambda d:d.accept());other.goto(url)
        edit(other,'Newer tab')
        page.get_by_text('Another tab changed the saved copy',exact=False).wait_for()
        edit(page,'Stale tab')
        saved=page.evaluate("JSON.parse(localStorage.getItem('swiss-maester.assurance-project.v1')).project")
        assert saved['records']['CHIKT.REV.07']['owner']=='Newer tab'
        page.reload();page.get_by_text('Local assessment restored.',exact=True).wait_for()
        page.get_by_role('button',name='Evidence & decisions',exact=True).click();page.get_by_role('textbox',name='Search').fill('actual encryption');assert 'Newer tab' in page.locator('tbody').inner_text()
        other.close()
        # A quota error never produces a saved indication.
        page.evaluate("() => { Storage.prototype.setItem=function(){throw new DOMException('Full','QuotaExceededError')}; }")
        edit(page,'Unsaved quota');page.get_by_text('Could not save locally',exact=False).wait_for()
        with page.expect_download() as d:page.get_by_role('button',name='Export project').click()
        assert json.loads(Path(d.value.path()).read_text())['records']['CHIKT.REV.07']['owner']=='Unsaved quota'
        page.reload();page.get_by_text('Local assessment restored.',exact=True).wait_for()
        page.locator('#assessmentSettings summary').click();page.get_by_role('button',name='Forget saved copy').click()
        assert page.evaluate("localStorage.getItem('swiss-maester.assurance-project.v1')") is None
        assert 'Fictional assessment' in page.locator('#projectTitle').inner_text()
        assert not errs,errs
        assert not [r for r in requests if not r.startswith(url.rsplit('/',1)[0]+'/') and not r.startswith('blob:')],requests
        b.close()
    print('PASS '+engine+': opt-in autosave, reload, repeat import, export, temporary demo, stale tab guard, quota failure, local deletion')
finally:
    server.shutdown();server.server_close()
