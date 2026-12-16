"""Build from explicitly versioned catalogue; never regenerate IDs by table order."""
import json, pathlib, re
p=pathlib.Path(__file__).resolve().parent
c=json.loads((p/'catalogue.json').read_text())
ids=[i['id'] for i in c['items']]
assert len(ids)==len(set(ids)), 'Duplicate review IDs'
assert all(re.fullmatch(r'[A-Z0-9.]+',i) for i in ids)
assert all(i['mode'] in ('Manual','Hybrid') and isinstance(i['tests'],list) for i in c['items'])
# Validate against the exact pack files, not a manually inferred number of observations.
inventory={}
for directory in p.parent.glob('maester-pack-*'):
    manifest=json.loads((directory/'maester-pack.json').read_text())
    code=manifest['Code']
    assert c['baseline']['packs'][code]==manifest['Version']
    for f in (directory/'tests').glob('Test.MP.*.ps1'):
        tid=f.stem.removeprefix('Test.')
        text=f.read_text()
        kind=('Unadmitted evidence lead' if 'CHFINMA-EvidenceLead' in text else
              'Indicator' if 'CHIKT-Indicator' in text else
              'Provisional reference ambition' if code=='CHFINMA' else
              'Partial technical evidence')
        inventory[tid]={'kind':kind,'version':manifest['Version']}
assert inventory==c['testMetadata'], 'Catalogue classification or version drift'
assert set(t for item in c['items'] for t in item['tests'])==set(inventory), 'Missing or stale linked IDs'
assert len(inventory)==44
(p/'index.html').write_text((p/'template.html').read_text().replace('__CATALOGUE__',json.dumps(c,ensure_ascii=False).replace('</','<\\/')))
print('Built',len(ids),'explicit review IDs, catalogue',c['version'])
