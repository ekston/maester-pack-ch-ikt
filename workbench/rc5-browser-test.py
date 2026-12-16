"""Synthetic RC5 inventory and v0.3 migration; actual file URL, multiple engines.
No live tenant data. CI uses fictional IDs, outcomes and metadata.
"""
import json, os
from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
c=json.loads((p/'catalogue.json').read_text())
engine=os.environ.get('BROWSER_ENGINE','chromium')
with sync_playwright() as pw:
    browser=getattr(pw,engine).launch(**({'args':['--no-sandbox']} if engine=='chromium' else {}))
    page=browser.new_page(accept_downloads=True)
    errs=[]; requests=[]
    page.on('pageerror',lambda e:errs.append(str(e)))
    page.on('request',lambda r:requests.append(r.url))
    page.on('dialog',lambda d:d.accept())
    page.goto((p/'index.html').resolve().as_uri())
    def upload(id,obj):
        page.locator('#'+id).set_input_files({'name':'synthetic.json','mimeType':'application/json','buffer':json.dumps(obj).encode()})
    def save():
        with page.expect_download() as d:page.get_by_role('button',name='Export project',exact=True).click()
        return json.loads(Path(d.value.path()).read_text())
    rows=[]
    for tid,m in c['testMetadata'].items():
        code=tid.split('.')[1]
        tag={'Indicator':'CHIKT-Indicator','Unadmitted evidence lead':'CHFINMA-EvidenceLead','Provisional reference ambition':'CHFINMA-Advisory','Partial technical evidence':code+'-Partial'}[m['kind']]
        rows.append({'Id':tid,'Title':tid,'Result':'Investigate','Tag':[tag], 'Control':[],'ResultDetail':{'TestResult':'synthetic-sensitive-detail'}})
    packs=[{'Id':'synthetic.'+code,'Code':code,'Version':version,'Status':'Ready'} for code,version in c['baseline']['packs'].items()]
    report={'TenantId':'fictional-rc5','ExecutedAt':'2026-12-16T10:00:00Z','SchemaVersion':'2.1','CatalogVersion':'3.0.0','Tests':rows,'Packs':packs}
    # Exercise the visible label as a real user would; hidden input must not intercept neighbours.
    with page.expect_file_chooser() as chooser:
        page.locator('label.filebtn').filter(has_text='Import Maester JSON').click()
    chooser.value.set_files({'name':'synthetic.json','mimeType':'application/json','buffer':json.dumps(report).encode()})
    page.get_by_text('Imported 44 uniquely identifiable test rows.',exact=False).wait_for()
    assert page.locator('tbody tr').count()==65
    page.get_by_role('textbox',name='Search').fill('actual encryption')
    page.get_by_role('button',name='Review',exact=True).click()
    page.locator('[name=owner]').fill('Endpoint team')
    page.locator('[name=task]').select_option('Closed')
    page.get_by_role('button',name='Apply changes').click()
    state=save();assert len(state['runs'][0]['tests'])==44 and len(state['runs'][0]['packs'])==3
    assert 'synthetic-sensitive-detail' not in json.dumps(state)
    state['catalogueVersion']='0.3.0'
    state['records']['CHIKT.REV.07']['evidenceSignature']='old-v0.3-signature'
    for t in state['runs'][0]['tests']:t.pop('tags',None)
    page.get_by_role('button',name='New',exact=True).click()
    upload('projectFile',state);page.get_by_text('Project migrated from catalogue 0.3.0 to 0.4.0.',exact=False).wait_for()
    page.get_by_role('textbox',name='Search').fill('actual encryption')
    assert 'Technical evidence changed' in page.locator('tbody').inner_text()
    assert 'Closed' in page.locator('tbody').inner_text()
    assert save()['records']['CHIKT.REV.07']['owner']=='Endpoint team'
    page.get_by_role('button',name='Technical findings').click()
    page.get_by_role('textbox',name='Search').fill('Unadmitted evidence lead')
    assert page.locator('tbody tr').count()==4
    assert 'Current catalogue: Unadmitted evidence lead' in page.locator('tbody').inner_text()
    page.get_by_role('textbox',name='Search').fill('Indicator')
    assert page.locator('tbody tr').count()==6
    page.get_by_role('button',name='Run history').click()
    assert all(v in page.locator('#content').inner_text() for v in c['baseline']['packs'].values())
    assert not errs,errs
    assert not [x for x in requests if x.startswith(('http:','https:'))],requests
    browser.close()
print('PASS '+engine+': actual file URL, 44 rows, 65 prompts, 0.3 migration, closed action retained, classification search, pack provenance, no external HTTP or JS errors')
