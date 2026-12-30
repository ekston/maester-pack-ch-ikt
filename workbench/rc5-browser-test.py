"""Synthetic RC5 inventory and v0.3 migration; actual file URL, multiple engines.
No live tenant data. CI uses fictional IDs, outcomes and metadata.
"""
import csv, json, os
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
    # References are visible, source-linked, and sit to the right on wide screens.
    page.set_viewport_size({'width':1280,'height':900})
    sidebar=page.get_by_role('complementary',name='Assessment references')
    assert sidebar.is_visible() and sidebar.get_by_role('link').count()==6
    assert sidebar.bounding_box()['x']>page.locator('.intro').bounding_box()['x']
    page.set_viewport_size({'width':680,'height':900})
    assert sidebar.bounding_box()['y']>=page.locator('.intro').bounding_box()['y']+page.locator('.intro').bounding_box()['height']
    page.set_viewport_size({'width':1280,'height':900})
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
    packs=[{'Id':{'CHFINMA':'ekston.ch-finma','CHIKT':'ekston.ch-ikt-minimalstandard','CHBUND':'ekston.ch-bund'}[code],'Code':code,'Version':version,'Status':'Ready'} for code,version in c['candidatePacks'].items()]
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
    upload('projectFile',state);page.get_by_text('Project migrated from catalogue 0.3.0 to 0.4.5.',exact=False).wait_for()
    page.get_by_role('textbox',name='Search').fill('actual encryption')
    assert 'Technical evidence changed' in page.locator('tbody').inner_text()
    assert 'Closed' in page.locator('tbody').inner_text()
    assert save()['records']['CHIKT.REV.07']['owner']=='Endpoint team'
    page.get_by_role('button',name='Technical findings').click()
    page.get_by_role('textbox',name='Search').fill('Unadmitted evidence lead')
    assert page.locator('tbody tr').count()==5
    assert 'Current catalogue: Unadmitted evidence lead' in page.locator('tbody').inner_text()
    page.get_by_role('textbox',name='Search').fill('Indicator')
    assert page.locator('tbody tr').count()==6
    page.get_by_role('button',name='Project & runs').click()
    assert all(v in page.locator('#content').inner_text() for v in c['candidatePacks'].values())
    # Migrate the prior catalogue with old passes for both revised predicates.
    prior=save()
    prior['catalogueVersion']='0.4.1'
    for t in prior['runs'][0]['tests']:
        if t['id'] in ('MP.CHFINMA.1007','MP.CHFINMA.1010'):t['result']='Passed'
    for pack in prior['runs'][0]['packs']:
        if pack['code']=='CHFINMA':pack['version']='0.2.2-rc.3'
    for old_version in ('0.4.0','0.4.1','0.4.2','0.4.3','0.4.4'):
        prior['catalogueVersion']=old_version
        page.get_by_role('button',name='New',exact=True).click()
        upload('projectFile',prior)
        page.get_by_text(f'Project migrated from catalogue {old_version} to 0.4.5.',exact=False).wait_for()
        assert save()['records']['CHIKT.REV.07']['owner']=='Endpoint team'
    page.get_by_role('button',name='Evidence & decisions').click()
    page.get_by_role('textbox',name='Search').fill('Are external collaborators confined')
    assert 'MP.CHFINMA.1007' in page.locator('tbody').inner_text()
    assert 'not evidence of the revised predicate' in page.locator('tbody').inner_text()
    page.get_by_role('button',name='Review',exact=True).click()
    assert 'direct OneDrive slider' in page.locator('#editContext').inner_text()
    page.get_by_role('button',name='Close',exact=True).click()
    page.get_by_role('textbox',name='Search').fill('Review legacy, device-code')
    assert 'not evidence of the revised predicate' in page.locator('tbody').inner_text()
    # A later run without FINMA must retain the warning for last-observed old passes,
    # including CSV export; never use the most recent run's pack metadata for these rows.
    upload('reportFile',{**report,'ExecutedAt':'2026-12-16T10:05:00Z','Tests':[rows[0]],'Packs':[]})
    page.get_by_text('Imported 1 uniquely identifiable test rows.',exact=False).wait_for()
    page.get_by_role('button',name='Technical findings').click()
    for tid in ('MP.CHFINMA.1007','MP.CHFINMA.1010'):
        page.get_by_role('textbox',name='Search').fill(tid)
        body=page.locator('tbody').inner_text()
        assert 'Not observed (last: Passed)' in body and 'not evidence of the revised predicate' in body,body
        with page.expect_download() as d:page.get_by_role('button',name='Export CSV',exact=True).click()
        assert 'not evidence of the revised predicate' in Path(d.value.path()).read_text()
    page.get_by_role('button',name='Evidence & decisions').click()
    # Missing pack provenance is also inconclusive.
    upload('reportFile',{**report,'ExecutedAt':'2026-12-16T10:15:00Z','Packs':[]})
    page.get_by_text('Imported 44 uniquely identifiable test rows.',exact=False).wait_for()
    page.get_by_role('textbox',name='Search').fill('Review legacy, device-code')
    assert 'not evidence of the revised predicate' in page.locator('tbody').inner_text()
    # Correct release string alone is insufficient: require exact ID, code and Ready status.
    for i,overrides in enumerate(({'Status':'Blocked'},{'Id':'foreign.ch-finma'},{'Code':'chfinma'})):
        altered=[{**x,**(overrides if x['Code']=='CHFINMA' else {})} for x in packs]
        upload('reportFile',{**report,'ExecutedAt':f'2026-12-16T10:{20+i}:00Z','Packs':altered})
        page.get_by_text('Imported 44 uniquely identifiable test rows.',exact=False).wait_for()
        page.get_by_role('textbox',name='Search').fill('Review legacy, device-code')
        assert 'not evidence of the revised predicate' in page.locator('tbody').inner_text()
    # rc.6 differs from rc.7 only for predicate 1003; preserve its other observations.
    rc6=[{**p,**({'Version':'0.2.2-rc.6'} if p['Code']=='CHFINMA' else {})} for p in packs]
    upload('reportFile',{**report,'ExecutedAt':'2026-12-16T10:25:00Z','Packs':rc6})
    page.wait_for_function("latest()?.at === '2026-12-16T10:25:00.000Z'")
    page.get_by_role('button',name='Technical findings').click()
    for tid in ('MP.CHFINMA.1001','MP.CHFINMA.1003','MP.CHFINMA.1004'):
        page.get_by_role('textbox',name='Search').fill(tid)
        body=page.locator('tbody').inner_text()
        assert ('not evidence of the revised predicate' in body)==(tid=='MP.CHFINMA.1003'),body
    page.get_by_role('button',name='Evidence & decisions').click()
    # Import the current version with both Investigate.
    revised={**report,'ExecutedAt':'2026-12-16T10:30:00Z','Packs':packs}
    upload('reportFile',revised)
    page.get_by_text('Imported 44 uniquely identifiable test rows.',exact=False).wait_for()
    page.get_by_role('textbox',name='Search').fill('Are external collaborators confined')
    assert 'not evidence of the revised predicate' not in page.locator('tbody').inner_text()
    page.get_by_role('button',name='Review',exact=True).click()
    page.locator('[name=outcome]').select_option('Supported within scope')
    page.get_by_role('button',name='Apply changes').click()
    assert page.locator('#editor').is_visible(), 'Manual support needs scope and evidence'
    page.locator('[name=scope]').fill('Fictional tenant personal workspaces')
    page.locator('[name=evidence]').fill('Synthetic direct OneDrive slider: internal-only, collected 2026-12-22')
    page.get_by_role('button',name='Apply changes').click()
    page.get_by_role('textbox',name='Search').fill('Review legacy, device-code')
    page.get_by_role('button',name='Review',exact=True).click()
    assert 'Temporary Access Pass' in page.locator('#editContext').inner_text()
    page.locator('[name=outcome]').select_option('Alternative accepted')
    page.get_by_role('button',name='Apply changes').click()
    assert page.locator('#editor').is_visible(), 'Alternative requires rationale'
    page.locator('[name=scope]').fill('Fictional supervised onboarding')
    page.locator('[name=evidence]').fill('Synthetic issuance, identity and recovery evidence')
    page.locator('[name=decision]').fill('Documented controlled strong-authentication alternative')
    page.get_by_role('button',name='Apply changes').click()
    hybrid=save()
    assert hybrid['records']['CHFINMA.EXT.02']['outcome']=='Supported within scope'
    assert hybrid['records']['CHFINMA.REV.02']['outcome']=='Alternative accepted'
    for tid in ('MP.CHFINMA.1007','MP.CHFINMA.1010'):
        assert next(t for t in hybrid['runs'][-1]['tests'] if t['id']==tid)['result']=='Investigate'
        assert next(t for t in hybrid['runs'][0]['tests'] if t['id']==tid)['result']=='Passed'
    page.get_by_role('button',name='New',exact=True).click()
    upload('projectFile',hybrid)
    page.get_by_text('Project restored.',exact=False).wait_for()
    assert save()['records']['CHFINMA.REV.02']['decision']=='Documented controlled strong-authentication alternative'
    # Focus on non-pass verdicts, including a previously passed test now missing.
    page.get_by_role('button',name='New',exact=True).click()
    statuses=['Passed','Failed','Investigate','Skipped','NotRun','Error','Passed']
    testrows=[{'Id':f'MP.CHIKT.{1001+i}','Title':f'Filter fixture {i}','Result':status} for i,status in enumerate(statuses)]
    first={'TenantId':'fictional-filter','ExecutedAt':'2026-12-16T11:00:00Z','Tests':testrows}
    upload('reportFile',first)
    page.get_by_text('Imported 7 uniquely identifiable test rows.',exact=False).wait_for()
    upload('reportFile',{**first,'ExecutedAt':'2026-12-16T12:00:00Z','Tests':testrows[:-1]})
    page.get_by_text('Imported 6 uniquely identifiable test rows.',exact=False).wait_for()
    page.get_by_role('button',name='Technical findings').click()
    verdict=page.locator('#resultFilter')
    verdict.locator('summary').click()
    verdict.get_by_role('button',name='Everything except passed').click()
    assert verdict.get_attribute('open') is not None
    assert page.locator('tbody tr').count()==6
    assert page.locator('tbody tr').filter(has_text='Not observed (last: Passed)').count()==1
    assert page.locator('tbody tr').filter(has=page.get_by_text('Passed',exact=True)).count()==0
    with page.expect_download() as d:
        page.get_by_role('button',name='Export CSV').click()
    exported=list(csv.reader(Path(d.value.path()).read_text().splitlines()))
    assert len(exported)==7 and {r[0] for r in exported[1:]}=={r['Id'] for r in testrows[1:]}
    page.get_by_role('textbox',name='Search').fill('Filter fixture 2')
    assert page.locator('tbody tr').count()==1
    page.get_by_role('textbox',name='Search').fill('')
    verdict.locator('summary').click()
    verdict.get_by_role('checkbox',name='Select all verdicts').check()
    verdict.get_by_role('checkbox',name='Select all verdicts').uncheck()
    assert page.locator('tbody tr').count()==0
    verdict.get_by_role('checkbox',name='Passed',exact=True).check()
    assert page.locator('tbody tr').count()==1
    verdict.get_by_role('checkbox',name='Failed',exact=True).check()
    verdict.get_by_role('checkbox',name='Investigate',exact=True).check()
    assert page.locator('tbody tr').count()==3
    assert verdict.locator('summary').inner_text()=='3 verdicts selected'
    assert page.locator('tbody tr').filter(has_text='Not observed').count()==0
    page.keyboard.press('Escape')
    assert verdict.get_attribute('open') is None
    verdict.locator('summary').click()
    verdict.get_by_role('checkbox',name='Select all verdicts').check()
    assert page.locator('tbody tr').count()==7
    follow=page.locator('#followFilter')
    follow.locator('summary').click()
    assert verdict.get_attribute('open') is None
    follow.get_by_role('checkbox',name='Select all follow-ups').uncheck()
    follow.get_by_role('checkbox',name='No follow-up recorded',exact=True).check()
    assert page.locator('tbody tr').count()==7
    follow.get_by_role('checkbox',name='No follow-up recorded',exact=True).uncheck()
    assert page.locator('tbody tr').count()==0
    follow.get_by_role('checkbox',name='Select all follow-ups').check()
    assert page.locator('tbody tr').count()==7
    assert not errs,errs
    assert not [x for x in requests if x.startswith(('http:','https:'))],requests
    browser.close()
print('PASS '+engine+': actual file URL, 44 rows, 65 prompts, 0.3 migration, closed action retained, classification search, pack provenance, non-pass filter and CSV, no external HTTP or JS errors')
