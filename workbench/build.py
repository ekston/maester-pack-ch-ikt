"""Build from explicitly versioned catalogue; never regenerate IDs by table order."""
import json, pathlib, re
p=pathlib.Path(__file__).resolve().parent
c=json.loads((p/'catalogue.json').read_text())
ids=[i['id'] for i in c['items']]
assert len(ids)==len(set(ids)), 'Duplicate review IDs'
assert all(re.fullmatch(r'[A-Z0-9.]+',i) for i in ids)
assert all(i['mode'] in ('Manual','Hybrid') and isinstance(i['tests'],list) for i in c['items'])
(p/'index.html').write_text((p/'template.html').read_text().replace('__CATALOGUE__',json.dumps(c,ensure_ascii=False).replace('</','<\\/')))
print('Built',len(ids),'explicit review IDs, catalogue',c['version'])
