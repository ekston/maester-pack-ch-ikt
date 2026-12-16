"""Run with Playwright and Chromium installed."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import os,json
root=Path(__file__).resolve().parent
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM_PATH') or None)
    page=b.new_page(viewport={'width':1440,'height':900})
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.goto((root/'index.html').as_uri())
    page.click('#demo')
    def button(name):
        page.get_by_role('button',name=name,exact=True).click()
    def queue(name):
        page.locator('.workline').filter(has=page.get_by_text(name,exact=True)).click()
    def shot(name):
        page.screenshot(path=str(root/(name+'.png')),full_page=True)
    shot('overview')
    queue('Evidence to revisit')
    assert page.locator('.entry').count()==1
    button('Edit review')
    page.click('#actionTab');page.fill('[name=owner]','Review team')
    button('Apply to project')
    assert page.locator('.entry').count()==1
    button('Edit review')
    page.check('[name=acknowledge]')
    button('Apply to project')
    assert page.locator('.entry').count()==0
    button('Overview')
    queue('Changed verdicts')
    assert page.locator('.entry').count()==2
    shot('changes')
    page.locator('.jump').first.click()
    button('← Back to queue')
    assert page.locator('.entry').count()==2
    with page.expect_download() as download:
        button('Download project')
    data=json.loads(Path(download.value.path()).read_text())
    assert data['records']['CHFINMA.LOG.04']['owner']=='Review team'
    page.on('dialog',lambda d:d.accept())
    page.set_input_files('#projectFile',str(download.value.path()))
    page.get_by_text('Project restored.',exact=True).wait_for()
    for width in [1440,1024,390]:
        page.set_viewport_size({'width':width,'height':850})
        button('Overview')
        shot('overview-'+str(width))
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        queue('Changed verdicts')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    b.close()
