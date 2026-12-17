"""Generate the reviewer checklist from the pack catalogues and test files at this commit.

Run from the repository root: python3 validation/reviewer-pack/build.py
Deterministic; no network or git access. Review columns are left empty.
"""
import csv, json, pathlib, re

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = pathlib.Path(__file__).resolve().parent / 'checklist.csv'
REGISTER_COMMIT = '321e3ee'  # commit of validation/review-register.json

# Tests and helpers whose files changed between the register commit and pack freeze e403c97
# (git diff --name-only 321e3ee e403c97 -- 'maester-pack-*'). Recorded here so the build needs no git.
CHANGED_TESTS = {'MP.CHBUND.1003', 'MP.CHBUND.1004', 'MP.CHBUND.1005', 'MP.CHFINMA.1004', 'MP.CHFINMA.1005',
                 'MP.CHFINMA.1006', 'MP.CHFINMA.1007', 'MP.CHIKT.1009', 'MP.CHIKT.1011', 'MP.CHIKT.1014',
                 'MP.CHIKT.1018', 'MP.CHIKT.1019', 'MP.CHIKT.1020', 'MP.CHIKT.1021', 'MP.CHIKT.1022'}
# Built-in checks routed through the CA/PIM scope guard added after the register
# (Invoke-MtChiktBuiltInCheck / Get-MtChfinmaReferenceScopeReview).
SCOPE_GUARDED = {'CIS.M365.5.2.2.2', 'CISA.MS.AAD.3.6', 'CISA.MS.AAD.1.1', 'CIS.M365.5.2.2.6', 'CIS.M365.5.2.2.7',
                 'CIS.M365.5.2.2.9', 'CIS.M365.5.2.2.12', 'CIS.M365.5.2.2.10', 'CIS.M365.5.3.1'}

HEADERS = ['ID', 'Pack version', 'Classification', 'Title', 'Source and clause', 'Built-in checks', 'Help file',
           f'Changed since register {REGISTER_COMMIT}', 'Priority', 'Review focus',
           'Decision (accept as scoped / revise / demote to indicator or manual / withhold)',
           'Source edition verified (yes/no/n.a.)', 'Scope and population verified (yes/no/n.a.)',
           'Independence verified (yes/no/n.a.)', 'Predicate verified (yes/no/n.a.)',
           'Source locator', 'Reason', 'Proposed change', 'Reviewer', 'Date']


def load(path):
    return json.loads((ROOT / path).read_text(encoding='utf-8'))


meta = load('workbench/catalogue.json')['testMetadata']
rows = []

ikt = load('maester-pack-ch-ikt/tools/catalogue.json')
for t in ikt['tests']:
    tid = f"MP.CHIKT.{t['n']}"
    rows.append(dict(id=tid, pack='ch-ikt', title=t['title'], checks=t['checks'],
                     source=f"IKT-Minimalstandard 2023 {t['m']} ({t['clause']})"))

bund = load('maester-pack-ch-bund/tools/catalogue.json')
for t in bund['tests']:
    s = bund['sources'][t['source']]
    rows.append(dict(id=f"MP.CHBUND.{t['id']}", pack='ch-bund', title=t['title'], checks=[],
                     source=f"{t['source']} {s['version']} §{t['clause']}, p. {t['page']}"))

finma = load('maester-pack-ch-finma/tools/catalogue.json')
for t in finma['controls']:
    refs = '; '.join(f"{x['issuer']} {x['id']}" for x in t['sources'])
    rows.append(dict(id=f"MP.CHFINMA.{t['id']}", pack='ch-finma', title=t['title'], checks=[t['check']],
                     source=f"FINMA-RS 2023/1 margins {', '.join(map(str, t['margins']))}; {refs}"))


def focus(r, kind, guarded):
    n = int(r['id'].rsplit('.', 1)[1])
    if r['pack'] == 'ch-bund':
        if 1003 <= n <= 1005:
            return 1, 'Software OATH / Authenticator OTP condition; migration guard; defined employee and guest populations'
        return 2, 'AR009 locator and defined population; no wider Swiss obligation'
    if r['pack'] == 'ch-finma':
        if kind == 'Unadmitted evidence lead':
            return 1, 'Official licensed CIS v7.0.0 clause and source lineage; withhold stable admission without them'
        if n == 1008:
            return 2, 'Recommendation lineage and edition; identical consent semantics with MP.CHIKT.1016'
        return (1 if guarded else 2), ('Recommendation lineage and edition, separate from binding sources'
                                       + ('; CA/PIM scope guard, exclusions and empty results' if guarded else ''))
    if r['id'] in CHANGED_TESTS:
        return 1, 'Sufficiency of the guarded local read; missing, unknown, empty and malformed responses'
    if kind == 'Indicator':
        extra = '; identical consent semantics with MP.CHFINMA.1008' if n == 1016 else ''
        return 2, 'Confirm indicator status and exclusion from the 108-measure count' + extra
    if guarded:
        return 1, 'CA/PIM scope guard: candidates, exclusions incl. emergency access, empty PIM results'
    return 2, 'Measure mapping and scope of the native predicate'


out = []
for r in sorted(rows, key=lambda r: r['id']):
    m = meta[r['id']]
    if m['kind'] == 'Indicator':
        r['source'] += ' — indicator, no Control mapping'
    guarded = bool(SCOPE_GUARDED & set(r['checks']))
    pri, why = focus(r, m['kind'], guarded)
    help_file = f"maester-pack-{r['pack']}/tests/Test.{r['id']}.md"
    assert (ROOT / help_file).is_file(), help_file
    changed = ('test and help' if r['id'] in CHANGED_TESTS else '') + ('; ' if r['id'] in CHANGED_TESTS and guarded else '') + ('scope guard' if guarded else '')
    out.append([r['id'], m['version'], m['kind'], r['title'], r['source'], ', '.join(r['checks']), help_file,
                changed or 'no', pri, why] + [''] * (len(HEADERS) - 10))

assert len(out) == 44 and len({x[0] for x in out}) == 44
with OUT.open('w', encoding='utf-8-sig', newline='') as f:
    w = csv.writer(f, lineterminator='\r\n')
    w.writerow(HEADERS)
    w.writerows(out)
print(f"Wrote {len(out)} rows, {sum(1 for x in out if x[8] == 1)} priority 1, to {OUT.relative_to(ROOT)}")
