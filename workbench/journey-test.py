"""Synthetic 0.8 journey, split inspector, explicit evidence acknowledgement and draft guard."""
import csv, json, os
from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
engine=os.environ.get('BROWSER_ENGINE','chromium')
with sync_playwright() as pw:
    b=getattr(pw,engine).launch(**({'args':['--no-sandbox']} if engine=='chromium' else {}))
    page=b.new_page(accept_downloads=True,viewport={'width':1440,'height':900})
    errors=[]; requests=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.on('request',lambda r:requests.append(r.url))
    page.goto((p/'index.html').resolve().as_uri())
    assert page.title()=='Second Reading — Security assessment review'
    assert page.get_by_role('heading', name='Second Reading', exact=True).is_visible()
    assert page.get_by_text('Independent companion for Maester',exact=True).is_visible()
    assert page.locator('#overview').is_visible()
    assert page.get_by_role('button',name='Overview',exact=True).get_attribute('aria-current')=='page'
    assert page.get_by_role('complementary',name='Assessment references').is_visible()
    page.get_by_role('button',name='Help & references').click()
    assert page.get_by_text('How to use this assessment',exact=True).is_visible()
    assert page.get_by_text('Acknowledgement is not approval',exact=False).is_visible()
    page.get_by_role('button',name='Overview',exact=True).click()
    def upload(report):
        page.locator('#reportFile').set_input_files({'name':'fictional.json','mimeType':'application/json','buffer':json.dumps(report).encode()})
        page.get_by_text('Imported 2 uniquely identifiable',exact=False).wait_for()
    def backup():
        with page.expect_download() as d: page.get_by_role('button',name='Export project',exact=True).click()
        return json.loads(Path(d.value.path()).read_text())
    report={'TenantId':'fictional-journey','TenantName':'Fictional journey tenant','ExecutedAt':'2026-12-23T09:00:00Z','CatalogVersion':'3.0.0','SchemaVersion':'2.1','Packs':[{'Id':'ekston.ch-finma','Code':'CHFINMA','Version':'0.2.2-rc.5','Status':'Ready'}],'Tests':[{'Id':'MP.CHFINMA.1007','Title':'OneDrive internal-only reference','Result':'Investigate','Tag':['CHFINMA-EvidenceLead']},{'Id':'MP.CHFINMA.1004','Title':'Unified audit ingestion','Result':'Passed','Tag':['CHFINMA-EvidenceLead']}]}
    upload(report)
    page.get_by_role('button',name='Overview',exact=True).click()
    assert page.locator('#overviewQueue').is_visible()
    stats=page.locator('#stats').inner_text()
    assert 'Unassessed prompts' in stats and '0\nRecorded review actions open' in stats
    nav=page.get_by_role('button',name='Evidence & decisions',exact=True)
    nav.click()
    # The active tab must remain readable and visibly selected while hovered.
    def colors(locator):
        return locator.evaluate("el=>({fg:getComputedStyle(el).color,bg:getComputedStyle(el).backgroundColor,shadow:getComputedStyle(el).boxShadow})")
    def luminance(rgb):
        import re
        channels=[int(x)/255 for x in re.findall(r'\d+',rgb)[:3]]
        assert len(channels)==3,rgb
        linear=[x/12.92 if x<=0.04045 else ((x+0.055)/1.055)**2.4 for x in channels]
        return sum(x*y for x,y in zip(linear,(0.2126,0.7152,0.0722)))
    def contrast(fg,bg):
        low,high=sorted([luminance(fg),luminance(bg)])
        return (high+0.05)/(low+0.05)
    page.mouse.move(0,0)
    before=colors(nav)
    nav.hover()
    active=colors(nav)
    assert active==before and active['shadow']!='none',active
    assert contrast(active['fg'],active['bg'])>=4.5,active
    # Review one item, scroll to its fields, then open a different item from the same list.
    # A fresh review must start with its title/source and observations, not the previous form position.
    search=page.get_by_role('textbox',name='Search')
    search.fill('CHFINMA.LOG.0')
    page.locator('[data-item-id="CHFINMA.LOG.02"]').click()
    assert page.locator('#editor').evaluate("el=>{el.scrollTop=el.scrollHeight;return el.scrollTop}")>0
    page.locator('[data-item-id="CHFINMA.LOG.04"]').click()
    assert page.locator('#editContext').get_by_text('CHFINMA.LOG.04',exact=False).is_visible()
    assert page.locator('#editor').evaluate('el=>el.scrollTop')==0
    assert page.locator('#editTitle').evaluate('el=>el===document.activeElement')
    page.get_by_role('button',name='Close',exact=True).click()
    search.fill('Are external collaborators confined')
    page.get_by_role('button',name='Review',exact=True).click()
    assert page.locator('#editor').is_visible()
    assert page.locator('#content').is_visible()
    assert page.locator('#editor').bounding_box()['x']>page.locator('#content').bounding_box()['x']
    # Three evidence lanes have separate readable labels and visually distinct rules,
    # but the imported verdict and human/action labels remain independent of the palette.
    layers=page.locator('#editLayers > div')
    assert layers.count()==3
    assert len(set(layers.evaluate_all("els=>els.map(el=>getComputedStyle(el).borderTopColor)")))==3
    for label in layers.locator('.quiet').all():
        visual=label.evaluate("el=>({fg:getComputedStyle(el).color,bg:getComputedStyle(el.parentElement).backgroundColor})")
        assert contrast(visual['fg'],visual['bg'])>=4.5,visual

    def assert_review_action_fits(table):
        button=page.locator(table).get_by_role('button',name='Review',exact=True).first
        assert button.is_visible()
        assert button.evaluate('''el => {
            const r = document.createRange(); r.selectNodeContents(el);
            const rects = Array.from(r.getClientRects()).filter(x => x.width && x.height);
            return rects.length === 1 && rects[0].width <= el.clientWidth && el.scrollWidth <= el.clientWidth + 1;
        }'''), 'Review label wrapped or overflowed'
    def assert_selected_row_inset(table):
        row=page.locator(table+' tbody tr.selected-row')
        assert row.count()==1 and row.is_visible()
        geometry=row.evaluate('''el=>{
            const first=el.querySelector('td:first-child'), bounds=el.getBoundingClientRect();
            const texts=[...first.querySelectorAll('strong, .quiet')].flatMap(n=>{
                const r=document.createRange(); r.selectNodeContents(n);
                return Array.from(r.getClientRects()).filter(x=>x.width && x.height).map(x=>x.left-bounds.left);
            });
            return {rowShadow:getComputedStyle(el).boxShadow,cellShadow:getComputedStyle(first).boxShadow,
                    inset:Math.min(...texts),textCount:texts.length};
        }''')
        assert 'inset' in geometry['rowShadow'] and '3px' in geometry['rowShadow'],geometry
        assert geometry['cellShadow']=='none' and geometry['textCount']>=3 and geometry['inset']>=8,geometry
    assert_review_action_fits('.review-table')
    assert_selected_row_inset('.review-table')
    page.set_viewport_size({'width':1100,'height':900})
    assert_review_action_fits('.review-table')
    assert_selected_row_inset('.review-table')
    # The imported verdict word remains whole at a narrow split-inspector width.
    observation=page.locator('#editContext .obs-row .tag').filter(has_text='Investigate').first
    assert observation.is_visible()
    assert observation.evaluate('''el=>{
        const styles=getComputedStyle(el), range=document.createRange();
        range.selectNodeContents(el);
        const rects=[...range.getClientRects()].filter(r=>r.width&&r.height);
        return styles.whiteSpace==='nowrap'&&styles.flexShrink==='0'&&rects.length===1&&el.scrollWidth<=el.clientWidth+1;
    }'''), 'Linked verdict label wrapped or overflowed'
    page.set_viewport_size({'width':1440,'height':900})
    assert page.locator('[name=task]').input_value()==''
    assert 'direct OneDrive slider' in page.locator('#editContext').inner_text()
    assert 'Investigate' in page.locator('#editContext').inner_text()
    page.locator('[name=owner]').fill('Fictional platform owner')
    page.once('dialog',lambda dialog:dialog.dismiss())
    page.get_by_role('button',name='Project & runs').click()
    assert page.locator('#editor').is_visible() and page.locator('[name=owner]').input_value()=='Fictional platform owner'
    # Unapplied draft cannot be exported as if it had been saved.
    page.get_by_role('button',name='Export project').click()
    assert 'Apply or cancel' in page.locator('#notice').inner_text()
    page.locator('[name=scope]').fill('Personal workspaces')
    page.locator('[name=evidence]').fill('Fictional direct OneDrive slider internal-only and approved site policy')
    page.locator('[name=outcome]').select_option('Supported within scope')
    page.locator('[name=task]').select_option('Closed')
    assert not page.locator('#ackEvidence').is_checked()
    page.locator('#ackEvidence').check()
    page.get_by_role('button',name='Apply changes').click()
    before=backup();rid='CHFINMA.EXT.02'
    assert before['records'][rid]['outcome']=='Supported within scope'
    assert next(t for t in before['runs'][0]['tests'] if t['id']=='MP.CHFINMA.1007')['result']=='Investigate'
    assert before['records'][rid]['acknowledgedRun']==before['runs'][0]['at']
    upload({**report,'ExecutedAt':'2026-12-23T10:00:00Z','Tests':[{**report['Tests'][0],'Result':'Passed'},report['Tests'][1]]})
    assert 'Technical evidence changed' in page.locator('tbody').inner_text()
    assert 'Closed' in page.locator('tbody').inner_text()
    page.get_by_role('button',name='Overview',exact=True).click()
    changes=page.locator('#runChanges').inner_text()
    assert all(v in changes for v in ('MP.CHFINMA.1007','Investigate','Passed','09:00 UTC','10:00 UTC')),changes
    nav.click()
    page.get_by_role('button',name='Review',exact=True).click()
    banner=page.locator('.change-banner').inner_text()
    assert all(v in banner for v in ('Investigate','Passed','09:00 UTC','10:00 UTC','not approval')),banner
    assert page.locator('#editLayers').get_by_text('Supported within scope',exact=True).is_visible()
    assert page.locator('#editLayers').get_by_text('Closed',exact=True).is_visible()
    page.locator('[name=owner]').fill('Updated fictional owner')
    page.get_by_role('button',name='Apply changes').click()
    after=backup()
    assert 'Technical evidence changed' in page.locator('tbody').inner_text()
    assert after['records'][rid]['acknowledgedRun']==before['records'][rid]['acknowledgedRun']
    assert after['records'][rid]['evidenceSignature']==before['records'][rid]['evidenceSignature']
    page.get_by_role('button',name='Review',exact=True).click()
    page.set_viewport_size({'width':680,'height':900})
    assert page.locator('#editor').is_visible() and not page.locator('#content').is_visible()
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
    page.locator('#ackEvidence').check()
    page.get_by_role('button',name='Apply changes').click()
    assert 'Technical evidence changed' not in page.locator('tbody').inner_text()
    final=backup();assert final['records'][rid]['acknowledgedRun']==final['runs'][-1]['at']
    assert final['records'][rid]['outcome']=='Supported within scope' and final['records'][rid]['task']=='Closed'
    assert len(final['runs'])==2 and final['version']==1 and final['catalogueVersion']=='0.4.3'
    page.get_by_role('button',name='Technical findings').click()
    page.get_by_role('textbox',name='Search').fill('MP.CHFINMA.1007')
    page.get_by_role('button',name='Review',exact=True).click()
    assert not page.locator('#content').is_visible()
    # A technical finding uses the same split grid; verify the marker at wide
    # and near-sheet widths, then return to the narrow linked-review journey.
    for width in (1440, 1024):
        page.set_viewport_size({'width':width,'height':900})
        assert_selected_row_inset('.technical-table')
    page.set_viewport_size({'width':680,'height':900})
    assert 'Related review items' in page.locator('#editContext').inner_text()
    page.locator('#editContext').get_by_role('button',name='Are external collaborators confined to the intended resources?').click()
    assert page.locator('#editor').is_visible() and page.locator('#editTitle').inner_text()=='Are external collaborators confined to the intended resources?'
    page.get_by_role('button',name='Back to previous review').click()
    assert page.locator('#editor').is_visible() and 'OneDrive' in page.locator('#editTitle').inner_text()
    page.locator('#editContext').get_by_role('button',name='Are external collaborators confined to the intended resources?').click()
    # Three profiles in scope, with a separate list-only multi-filter.
    page.get_by_role('button',name='Close',exact=True).click()
    page.locator('#assessmentSettings summary').click()
    page.locator('#profiles').get_by_role('checkbox',name='CH-IKT',exact=True).check()
    page.locator('#profiles').get_by_role('checkbox',name='CH-BUND',exact=True).check()
    page.get_by_role('textbox',name='Search').fill('')
    # Use the first cell text: ID and profile are on their own line.
    def profile_rows():
        return {line.rsplit(' · ',1)[1] for cell in page.locator('.review-table tbody td:first-child').all_inner_texts() for line in cell.splitlines() if line.rsplit(' · ',1)[-1] in ('CH-IKT','CH-BUND','CH-FINMA','Custom')}
    assert profile_rows()=={'CH-IKT','CH-BUND','CH-FINMA'}
    filt=page.locator('#profileFilter')
    filt.locator('summary').click()
    filt.get_by_role('checkbox',name='CH-FINMA',exact=True).uncheck()
    assert profile_rows()=={'CH-IKT','CH-BUND'}
    assert filt.locator('summary').inner_text()=='CH-IKT, CH-BUND'
    assert page.locator('#profiles').get_by_role('checkbox',name='CH-FINMA',exact=True).is_checked()
    with page.expect_download() as d: page.get_by_role('button',name='Export CSV',exact=True).click()
    with Path(d.value.path()).open(newline='',encoding='utf-8-sig') as fp:
        rows=list(csv.DictReader(fp))
    assert {r['Profile / framework'] for r in rows}=={'CH-IKT','CH-BUND'}
    page.get_by_role('button',name='Technical findings').click()
    page.get_by_role('button',name='Evidence & decisions',exact=True).click()
    assert profile_rows()=={'CH-IKT','CH-BUND'}
    filt=page.locator('#profileFilter')
    filt.locator('summary').click()
    filt.get_by_role('checkbox',name='CH-IKT',exact=True).uncheck()
    filt.get_by_role('checkbox',name='CH-BUND',exact=True).uncheck()
    assert filt.locator('summary').inner_text()=='No profiles selected'
    assert page.get_by_text('No matching review items.',exact=False).is_visible()
    filt.get_by_role('checkbox',name='Select all profiles').check()
    assert profile_rows()=={'CH-IKT','CH-BUND','CH-FINMA'}
    assert filt.locator('summary').inner_text()=='All profiles'
    # Floating dropdown leaves the filter row in place; Escape closes and restores focus.
    status=page.locator('#statusFilter')
    status.locator('summary').click()
    assert filt.get_attribute('open') is None
    def filter_to_results():
        return page.evaluate("document.querySelector('.results').getBoundingClientRect().top - document.querySelector('.filters').getBoundingClientRect().bottom")
    before_gap=filter_to_results()
    assert status.locator('fieldset').evaluate("el=>getComputedStyle(el).position==='absolute'")
    status.get_by_role('checkbox',name='Select all evidence states').uncheck()
    assert page.get_by_text('No matching review items.',exact=False).is_visible()
    assert status.get_attribute('open') is not None
    status.get_by_role('checkbox',name='Unassessed',exact=True).check()
    status.get_by_role('checkbox',name='Supported within scope',exact=True).check()
    assert status.locator('summary').inner_text()=='2 evidence states selected'
    assert abs(filter_to_results()-before_gap)<1
    assert status.get_attribute('open') is not None
    assert page.locator('.review-table tbody tr').filter(has_text='Supported within scope').count()==1
    assert page.locator('.review-table tbody tr').filter(has_text='Unassessed').count()>1
    page.keyboard.press('Escape')
    assert status.get_attribute('open') is None
    assert status.locator('summary').evaluate('el=>document.activeElement===el')
    follow=page.locator('#followFilter')
    follow.locator('summary').click()
    follow.get_by_role('checkbox',name='Select all follow-ups').uncheck()
    follow.get_by_role('checkbox',name='Closed',exact=True).check()
    assert page.locator('.review-table tbody tr').count()==1
    follow.get_by_role('checkbox',name='Recorded actions open',exact=True).check()
    assert page.locator('.review-table tbody tr').count()==1
    assert follow.locator('summary').inner_text()=='2 follow-ups selected'
    with page.expect_download() as d: page.get_by_role('button',name='Export CSV',exact=True).click()
    with Path(d.value.path()).open(newline='',encoding='utf-8-sig') as fp:
        rows=list(csv.DictReader(fp))
    assert len(rows)==1 and rows[0]['ID']==rid
    assert follow.get_attribute('open') is None
    page.get_by_role('button',name='Technical findings').click()
    page.get_by_role('button',name='Evidence & decisions',exact=True).click()
    assert page.locator('.review-table tbody tr').count()==1
    assert page.locator('#statusFilter summary').inner_text()=='2 evidence states selected'
    assert page.locator('#followFilter summary').inner_text()=='2 follow-ups selected'
    # Reset both and verify the menu at a small viewport remains inside the page.
    page.set_viewport_size({'width':680,'height':900})
    for selector,noun in [('#statusFilter','evidence states'),('#followFilter','follow-ups')]:
        menu=page.locator(selector)
        menu.locator('summary').click()
        menu.get_by_role('checkbox',name='Select all '+noun).check()
        bounds=menu.locator('fieldset').bounding_box()
        assert bounds['x']>=0 and bounds['x']+bounds['width']<=680
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
        page.keyboard.press('Escape')
    assert profile_rows()=={'CH-IKT','CH-BUND','CH-FINMA'}
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
    assert not errors,errors
    assert not [url for url in requests if url.startswith(('http:','https:'))],requests
    b.close()
print('PASS '+engine+': overview/guidance, queue, responsive split and sheet inspector, draft discard/export guard, explicit acknowledgement, related review link, immutable imported observations, multi-filter selections / CSV / scope isolation / dropdown dismissal and geometry, non-wrapping Review action and linked verdict / inspector reset / active-nav hover / selected-row marker inset')
