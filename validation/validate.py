"""Offline, reproducible structural checks. Does not execute PowerShell or assess legal sources."""
from pathlib import Path
import json, re, subprocess, sys, tempfile, shutil
from jsonschema import Draft202012Validator, FormatChecker
root=Path(__file__).resolve().parents[1]
def read(p):return json.loads(p.read_text())
ids=set()
for pack in sorted(root.glob('maester-pack-*')):
    m=read(pack/'maester-pack.json');g=read(pack/'maester-pack.guide.json')
    for d,s in [(m,'maester-pack-1.0.json'),(g,'maester-pack-guide-1.0.json')]:
        schema=read(root/'validation/schemas'/s); Draft202012Validator.check_schema(schema)
        Draft202012Validator(schema,format_checker=FormatChecker()).validate(d)
    assert not m['Uses']['TenantWrites'] and not m['Uses']['Network']
    for rel in m['Suites']+m['Helpers']+[m['Guide']]:assert (pack/rel).exists(),rel
    suite=read(pack/'tests/suite.json');assert suite['Id']==m['Code'];controls=set()
    for f in (pack/'tests/frameworks').glob('*.json'):
        framework=read(f);assert any(x['Key']==framework['Framework'] and x['Version']==framework['Version'] for x in suite['Frameworks'])
        controls|={framework['Framework']+':'+x['Id'] for x in framework['Requirements']}
    tests=list((pack/'tests').glob('Test.*.ps1'))
    for f in tests:
        body=f.read_text();i=f.stem.removeprefix('Test.');assert i.startswith('MP.'+m['Code']+'.') and i not in ids;ids.add(i)
        assert re.search(r"Id = '"+re.escape(i)+"'",body)
        match=re.search(r"Control = '([^']+)'",body)
        if (m['Code']=='CHIKT' and 'CHIKT-Indicator' in body) or (m['Code']=='CHFINMA' and 'CHFINMA-EvidenceLead' in body): assert match is None
        else: assert match and match[1] in controls
        assert '%TestResult%' in f.with_suffix('.md').read_text()
        assert not re.search(r'\b(?:Set|New|Remove|Update|Add)-Mg\w+|Invoke-MgGraphRequest\s+-Method\s+(?:POST|PATCH|DELETE|PUT)',body,re.I)
    if m['Code']=='CHFINMA':
        assert len(tests)==11 and len(controls)==6
        leads={f.stem.removeprefix('Test.') for f in tests if 'CHFINMA-EvidenceLead' in f.read_text()}
        assert leads=={f'MP.CHFINMA.{n}' for n in range(1004,1009)}
    if m['Code']=='CHIKT':
        assert len(tests)==26 and len(controls)==108
        assert {i for i in ids if i.startswith('MP.CHIKT.')}=={f'MP.CHIKT.{n}' for n in range(1001,1027)}
        print('PASS CHIKT: schema, 26 paired tests, indicator boundaries and 108 measure IDs; generator not rerun.')
        continue
    with tempfile.TemporaryDirectory() as tmp:
        copy=Path(tmp)/pack.name;shutil.copytree(pack,copy);subprocess.run([sys.executable,str(copy/'tools/generate.py')],check=True,capture_output=True)
        for f in copy.rglob('*'):
            if f.is_file():assert (pack/f.relative_to(copy)).read_bytes()==f.read_bytes(),f'Non-reproducible generated file: {f.relative_to(copy)}'
    print(f'PASS {m["Code"]}: manifest and guide schema constraint projections, {len(tests)} paired tests, framework references, deterministic generation.')
cat=read(root/'workbench/catalogue.json');cids=[x['id'] for x in cat['items']];assert len(cids)==len(set(cids))
for i in cat['items']:
    for t in i['tests']:
        if t.startswith(('MP.CHBUND.','MP.CHFINMA.')) or (t.startswith('MP.CHIKT.') and (root/'maester-pack-ch-ikt').exists()):assert t in ids,t
assert {t for i in cat['items'] for t in i['tests']}==ids==set(cat['testMetadata'])
assert len(cids)==65 and len(ids)==44
with tempfile.TemporaryDirectory() as tmp:
    p=Path(tmp)/'workbench';shutil.copytree(root/'workbench',p)
    for pack in root.glob('maester-pack-*'):shutil.copytree(pack,Path(tmp)/pack.name)
    subprocess.run([sys.executable,str(p/'build.py')],check=True,capture_output=True);assert (p/'index.html').read_bytes()==(root/'workbench/index.html').read_bytes()
print(f'PASS Workbench: {len(cids)} stable review IDs, linked local tests, deterministic HTML build.')
