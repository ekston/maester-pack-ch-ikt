"""Management summary: aggregate semantics, privacy, print geometry, no mutation."""
import json, os, re
from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
engine=os.environ.get('BROWSER_ENGINE','chromium')
with sync_playwright() as pw:
    browser=getattr(pw,engine).launch(**({'args':['--no-sandbox']} if engine=='chromium' else {}))
    page=browser.new_page(accept_downloads=True,viewport={'width':1440,'height':900})
    errors=[];requests=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:requests.append(r.url))
    page.goto((p/'index.html').resolve().as_uri())
    nav=page.get_by_role('button', name='Management summary', exact=True)
    nav.click()
    assert 'Not available' in page.locator('#summaryObserved').inner_text()
    assert 'No review prompts in scope' in page.locator('#summaryJudged').inner_text()
    assert 'Two imported runs are needed' in page.locator('#summaryChanges').inner_text()
    assert not page.locator('#currentAssessment').is_visible()
    page.get_by_role('button',name='Overview',exact=True).click()
    def upload(report, expected_runs):
        page.locator('#reportFile').set_input_files({'name':'synthetic.json','mimeType':'application/json','buffer':json.dumps(report).encode()})
        page.wait_for_function('(count)=>document.querySelector("#projectMeta").textContent.includes(count+" run(s)")',arg=expected_runs)
        page.get_by_text('Imported 4 uniquely identifiable',exact=False).wait_for()
    def export():
        with page.expect_download() as d:page.get_by_role('button',name='Export project',exact=True).click()
        return json.loads(Path(d.value.path()).read_text())
    def test(id,result,reason=''):
        return {'Id':id,'Title':'PRIVATE TEST TITLE','Result':result,'Severity':'High','ReasonCode':reason}
    base={'TenantId':'PRIVATE-TENANT-ID','TenantName':'PRIVATE DISPLAY NAME','CatalogVersion':'3.0.0','SchemaVersion':'2.1','Packs':[{'Code':'CHFINMA','Version':'0.2.2-rc.4','Id':'ekston.ch-finma','Status':'Ready'}]}
    upload({**base,'ExecutedAt':'2026-12-22T09:00:00Z','Tests':[test('MP.CHFINMA.1004','Passed'),test('MP.CHFINMA.1007','Failed'),test('MP.CHFINMA.1005','Investigate'),test('MP.CHFINMA.1006','Passed')]},1)
    upload({**base,'Packs':[{**base['Packs'][0],'Version':'0.2.2-rc.5'}],'ExecutedAt':'2026-12-23T09:00:00Z','Tests':[test('MP.CHFINMA.1004','Investigate'),test('MP.CHFINMA.1007','Skipped'),test('MP.CHFINMA.1005','Investigate','new'),test('MP.CHFINMA.1008','Passed'),test('MP.CHFINMA.1009','Failed'),test('MP.CHFINMA.1009','Failed'),test('','Error')]},2)
    backup=export()
    backup['records']['CHFINMA.EXT.02']={'outcome':'Evidence requested','task':'Open','owner':'PRIVATE OWNER','next':'PRIVATE ACTION','due':'2000-01-01','updatedAt':'2026-12-22T09:00:00Z','evidenceSignature':'old'}
    backup['records']['CHFINMA.LOG.04']={'outcome':'Supported within scope','task':'Closed','owner':'PRIVATE OWNER','updatedAt':'2026-12-22T09:00:00Z'}
    backup['testRecords']['MP.CHFINMA.1006']={'task':'Waiting','owner':'PRIVATE OWNER','due':'2000-01-01'}
    backup['custom']=[{'id':'CUSTOM.abc','title':'PRIVATE CUSTOM TITLE'}]
    backup['records']['CUSTOM.abc']={'outcome':'Evidence requested','task':'Open','owner':'PRIVATE OWNER'}
    # Both project states are fictional; deliberately confirm replacement.
    page.once('dialog',lambda dialog:dialog.accept())
    page.locator('#projectFile').set_input_files({'name':'synthetic-backup.json','mimeType':'application/json','buffer':json.dumps(backup).encode()})
    page.get_by_text('Project restored.',exact=True).wait_for()
    saved=export()
    nav.click()
    def pairs(sel):
        return {r.locator('span').first.inner_text().strip():int(r.locator('b').inner_text()) for r in page.locator(sel+' .summary-count').all()}
    def rows(sel):
        return {r.locator('td').first.inner_text():tuple(int(x) for x in r.locator('td').all_inner_texts()[1:]) for r in page.locator(sel+' tbody tr').all()}
    assert pairs('#summaryObserved')=={'Passed':1,'Failed':0,'Investigate':2,'Skipped':1,'NotRun':0,'Error':0}
    assert '3 ambiguous or missing-ID rows excluded' in page.locator('#summaryObserved').inner_text()
    judged=pairs('#summaryJudged')
    assert judged['Evidence requested']==2 and judged['Supported within scope']==1 and judged['Unassessed']==26,judged
    workload=rows('#summaryFollow')
    assert workload['Open actions recorded']==(2,1) and workload['Overdue action dates']==(1,1) and workload['Technical evidence changed']==(1,0) and workload['Evidence not acknowledged']==(1,0) and workload['Closed actions']==(1,0),workload
    assert pairs('#summaryChanges')=={'Verdict changed':2,'Metadata only':1,'New IDs':1,'Missing IDs':1,'Ambiguous changed IDs':0}
    assert 'indicative only' in page.locator('#summaryChanges').inner_text()
    report=page.locator('#managementReport')
    assert 'Custom review item' in report.inner_text()
    for token in ['PRIVATE TEST TITLE','PRIVATE OWNER','PRIVATE ACTION','PRIVATE-TENANT-ID','PRIVATE DISPLAY NAME','PRIVATE CUSTOM TITLE']:
        assert token.lower() not in report.inner_text().lower(),token
    assert 'No compliance' in report.inner_text()
    # Screen capture fits the standard desktop; no horizontal overflow on mobile.
    bounds=report.bounding_box()
    assert bounds['y']+bounds['height']<=900,bounds
    page.set_viewport_size({'width':680,'height':900})
    assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    page.set_viewport_size({'width':1440,'height':900})
    page.locator('#managementIdentity').check()
    assert 'PRIVATE DISPLAY NAME' in report.inner_text()
    page.locator('#managementIdentity').uncheck()
    assert 'PRIVATE DISPLAY NAME' not in report.inner_text()
    page.emulate_media(media='print')
    assert report.is_visible() and not page.locator('.masthead').is_visible() and not page.locator('.management-toolbar').is_visible() and not page.locator('.navigation').is_visible()
    if engine=='chromium':
        pdf=page.pdf(print_background=True,prefer_css_page_size=True)
        assert len(re.findall(rb'/Type\s*/Page\b',pdf))==1,'Summary should print on a single A4 landscape page'
    page.emulate_media(media='screen')
    page.get_by_role('button',name='Evidence & decisions',exact=True).click()
    assert export()==saved,'Management view must not change the assessment'
    # List-only search/filter has no influence on the summary.
    page.get_by_role('textbox',name='Search').fill('unsatisfiable search query')
    nav.click()
    assert pairs('#summaryJudged')==judged and pairs('#summaryObserved')['Investigate']==2
    assert not page.locator('#managementIdentity').is_checked()
    assert not errors,errors
    assert not [x for x in requests if x.startswith(('http:','https:'))],requests
    browser.close()
print('PASS '+engine+': management counts, scope/privacy, independent changes, nonmutation, print and responsive geometry')
