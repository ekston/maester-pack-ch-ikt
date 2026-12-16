"""Isolated file-based test. Requires Playwright and the selected local browser."""
import argparse,csv,json
from pathlib import Path
from tempfile import TemporaryDirectory
from playwright.sync_api import sync_playwright

root=Path(__file__).resolve().parent
cli=argparse.ArgumentParser()
cli.add_argument('browser',choices=['chrome','msedge','chromium','firefox','webkit'])
args=cli.parse_args()
with TemporaryDirectory() as temp,sync_playwright() as pw:
    browser=pw.chromium.launch(channel=args.browser) if args.browser in ('chrome','msedge') else getattr(pw,args.browser).launch()
    errors=[]
    def open_page():
        page=browser.new_page(accept_downloads=True,viewport={'width':1440,'height':900})
        monitor(page)
        page.goto((root/'index.html').as_uri())
        return page
    def save(page,selector,filename):
        with page.expect_download() as handle:
            selector.click()
        out=Path(temp)/filename
        handle.value.save_as(out)
        return out
    page=browser.new_page()
    def monitor(p):
        p.on('pageerror', lambda e: errors.append(str(e)))
        p.on('request', lambda req: errors.append('Unexpected network request') if req.url.startswith(('http:', 'https:')) else None)
    monitor(page)
    try:
        for width in (1440,1024,390):
            page.set_viewport_size(dict(width=width,height=900))
            page.goto((root/'Browser-Check.html').as_uri()+'?width='+str(width))
            page.get_by_text('Automatic checks passed',exact=True).wait_for(timeout=20000)
            assert page.get_by_text('30 checks passed at ',exact=False).is_visible()
            print('PASS browser check',args.browser,browser.version,width)
        page.close()
        page=open_page()
        for field in ('reportFile','projectFile'):
            label=page.locator('label.filebtn').filter(has=page.locator('#'+field))
            with page.expect_file_chooser(timeout=10000) as opened:
                label.click()
            chooser=opened.value
            assert chooser.element.get_attribute('id')==field
            chooser.set_files([])
        page.click('#demo')
        page.locator('.workline').filter(has=page.get_by_text('Evidence to revisit',exact=True)).click()
        page.get_by_role('button',name='Edit review',exact=True).click()
        values={'scope':'Zürich, Genève','decision':'Review "A"\nSecond line — evidence','owner':'Quality, Operations','next':'Follow up'}
        for key,value in values.items():
            if key=='owner':page.click('#actionTab')
            page.fill(f'[name={key}]',value)
        page.click('#editForm button[type=submit]')
        page.get_by_role('button',name='Clear filters',exact=True).click()
        project=save(page,page.locator('#save'),'check.json')
        sheet=save(page,page.get_by_role('button',name='Export CSV',exact=True),'check.csv')
        data=json.loads(project.read_text(encoding='utf8'))
        assert len(data['runs'])==2
        with sheet.open(encoding='utf-8-sig',newline='') as f:rows=list(csv.DictReader(f))
        assert len(rows)==33
        row=next(r for r in rows if r['ID']=='CHFINMA.LOG.04')
        for key,label in [('scope','Scope'),('decision','Decision / exception'),('owner','Owner'),('next','Next action')]:
            saved=data['records']['CHFINMA.LOG.04'][key]
            assert row[label]==saved and saved.replace('\r\n','\n')==values[key],key
        page.close()
        page=open_page()
        with page.expect_file_chooser(timeout=10000) as opened:
            page.locator('label.filebtn').filter(has_text='Open project').click()
        opened.value.set_files(str(project))
        page.get_by_text('Project restored.',exact=True).wait_for()
        page.locator('.workline').filter(has=page.get_by_text('Evidence to revisit',exact=True)).click()
        assert page.locator('.entry').count()==1
        page.get_by_role('button',name='Edit review',exact=True).click()
        assert page.locator('[name=acknowledge]').is_visible()
        for key,value in values.items():
            if key=='owner':page.click('#actionTab')
            assert page.input_value(f'[name={key}]').replace('\r\n','\n')==value
        assert not errors,errors
        print('PASS',args.browser,browser.version,'two runs, 33 CSV records, four edited fields, pending acknowledgement')
    except Exception:
        if not page.is_closed():
            page.screenshot(path=str(root/'failure.png'),timeout=5000)
        raise
    finally:
        browser.close()
