"""Same-run OneDrive corroboration: real browser, synthetic inputs only."""
import json, os
from pathlib import Path
from playwright.sync_api import sync_playwright
p=Path(__file__).parent
cat=json.loads((p/'catalogue.json').read_text())
with sync_playwright() as pw:
    engine=os.environ.get('BROWSER_ENGINE','chromium')
    b=getattr(pw,engine).launch(**({'args':['--no-sandbox']} if engine=='chromium' else {}))
    page=b.new_page(accept_downloads=True)
    page.on('dialog',lambda d:d.accept())
    errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
    page.goto((p/'index.html').resolve().as_uri())
    pack={'Id':'ekston.ch-finma','Code':'CHFINMA','Version':cat['candidatePacks']['CHFINMA'],'Status':'Ready'}
    swiss={'Id':'MP.CHFINMA.1007','Title':'Fictional inferred OneDrive','Result':'Investigate','Tag':['CHFINMA-EvidenceLead']}
    native={'Id':'CIS.M365.7.2.4','Title':'Fictional native direct setting','Result':'Passed'}
    def upload(rows,minute,version='3.0.0'):
        report={'TenantId':'fictional-community-evidence','ExecutedAt':f'2026-12-30T10:{minute:02d}:00Z','CatalogVersion':version,'SchemaVersion':'2.1','Packs':[pack],'Tests':rows}
        page.locator('#reportFile').set_input_files({'name':'synthetic.json','mimeType':'application/json','buffer':json.dumps(report).encode()})
        page.wait_for_function('(at) => latest()?.at === at', arg=f'2026-12-30T10:{minute:02d}:00.000Z')
        page.get_by_text('Latest snapshot updated.',exact=False).wait_for()
    def content():
        page.get_by_role('textbox',name='Search').fill('Are external collaborators confined')
        page.get_by_role('button',name='Review',exact=True).click()
        t=page.locator('#editContext').inner_text()
        page.get_by_role('button',name='Close',exact=True).click()
        return t
    upload([swiss,native],0)
    assert 'Optional corroboration: same-run native CIS.M365.7.2.4 Passed' in content()
    with page.expect_download() as d:page.get_by_role('button',name='Export project',exact=True).click()
    exported=json.loads(Path(d.value.path()).read_text())
    assert next(t for t in exported['runs'][-1]['tests'] if t['id']==swiss['Id'])['result']=='Investigate'
    upload([swiss,{**native,'Result':'Failed'}],1)
    assert 'confirm the direct OneDrive setting manually' in content()
    upload([swiss,native,native],2)
    assert 'Native OneDrive evidence is ambiguous' in content()
    upload([swiss,native],3,'unknown')
    assert 'Optional corroboration: same-run native' not in content()
    upload([swiss],4)
    assert 'Optional corroboration: same-run native' not in content()
    assert not errors,errors
    b.close()
print('PASS: same-latest-run optional native evidence and unchanged Swiss verdict.')
