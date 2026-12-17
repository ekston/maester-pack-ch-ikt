"""Build reviewer briefs for agents from a frozen commit.

python3 validation/reviewer-pack/build_briefs.py [--zip OUTDIR] [SHA]

Writes light single-file briefs to validation/reviewer-pack/briefs/light/. With --zip, also
writes self-contained zip bundles (brief, frozen files, SHA-256 manifest) to OUTDIR; do not
commit those. Reads files from git at SHA (default: the review freeze below), so the
output does not depend on the working tree except for the committed scoped briefs.
"""
import argparse, hashlib, io, json, pathlib, re, subprocess, zipfile
REPO = pathlib.Path(__file__).resolve().parents[2]
_ap = argparse.ArgumentParser()
_ap.add_argument('sha', nargs='?', default='d18dee6c8eb823638defd2c6d034ad98d4950798')
_ap.add_argument('--zip', dest='zipdir')
ARGS = _ap.parse_args()
SHA = subprocess.check_output(['git', '-C', str(REPO), 'rev-parse', ARGS.sha], text=True).strip()
RAW = f'https://raw.githubusercontent.com/ekston/maester-pack-ch-ikt/{SHA}/'
BROWSE = f'https://github.com/ekston/maester-pack-ch-ikt/tree/{SHA}'
MAESTER_TESTS = 'https://github.com/maester365/maester/tree/3.0.0/tests'
BRIEFS = REPO / 'validation/reviewer-pack/briefs'

def show(path):  # file content at the frozen commit
    return subprocess.check_output(['git', '-C', str(REPO), 'show', f'{SHA}:{path}'])

def ls(prefix):
    out = subprocess.check_output(['git', '-C', str(REPO), 'ls-tree', '-r', '--name-only', SHA, '--', prefix], text=True)
    return [p for p in out.split('\n') if p]

# Maester 3.0.0 links already cited and verified in the repo
KNOWN = {m.group(1): m.group(0) for m in re.finditer(r'https://github.com/maester365/maester/blob/3\.0\.0/tests/[^\s)"\'>]*Test\.([A-Za-z0-9.]+?)\.ps1',
         subprocess.check_output(['git', '-C', str(REPO), 'grep', '-hoE', 'https://github.com/maester365/maester/blob/3\\.0\\.0/tests/[^ )"\'>]+', SHA], text=True))}
KNOWN['CIS.M365.3.1.1'] = 'https://github.com/maester365/maester/blob/3.0.0/tests/cis/Test.CIS.M365.3.1.1.ps1'

def builtin(check):
    return f'[{check}]({KNOWN[check]})' if check in KNOWN else f'`{check}` (find `Id = \'{check}\'` under [Maester 3.0.0 tests]({MAESTER_TESTS}))'

COMMON_DOCS = ['LICENSE', 'APPROACH.md', 'PUBLICATION.md', 'validation/independent-review.md', 'validation/review-reconciliation.md',
               'validation/runtime-acceptance-rc5-2026-12-16.md', 'validation/reviewer-pack/README.md', 'validation/reviewer-pack/checklist.csv']
BUNDLES = {
    'A-ch-ikt-sources': ['maester-pack-ch-ikt/', 'validation/cis-m365-v7-crosscheck-2026-12-17.md'],
    'B-ch-bund-sources': ['maester-pack-ch-bund/', 'validation/federal-source-verification-2026-12-16.md'],
    'C-ch-finma-sources': ['maester-pack-ch-finma/', 'validation/cis-m365-v7-crosscheck-2026-12-17.md',
                           'maester-pack-ch-ikt/tests/Test.MP.CHIKT.1016.ps1', 'maester-pack-ch-ikt/tests/Test.MP.CHIKT.1016.md'],
    'D-predicate-code': ['maester-pack-ch-ikt/', 'maester-pack-ch-bund/', 'maester-pack-ch-finma/', 'validation/offline-powershell.ps1',
                         'validation/native-pack-scan.ps1', '.github/workflows/offline-acceptance.yml', 'validation/cis-m365-v7-crosscheck-2026-12-17.md'],
}
ZIP_MATERIAL = f"""## Material

- This archive holds every file you need from the frozen commit `{SHA[:7]}`, at its repository path. `MANIFEST.txt` lists each file with its SHA-256. Pack code is identical to the RC5 freeze `e403c97`. The full tree is at [{SHA[:7]}]({BROWSE}) if you need anything else.
- Pinned engine: [Maester 3.0.0](https://github.com/maester365/maester/tree/3.0.0) is **not** included. Fetch the built-in checks you need from it (mostly under `tests/` and `powershell/public/`), and only from tag `3.0.0`.
- For each test ID, read in this order: help file `maester-pack-*/tests/Test.<ID>.md`, test `Test.<ID>.ps1`, any helper it calls in `maester-pack-*/helpers/`, the pack's `tools/catalogue.json` entry, then the built-in check in Maester 3.0.0.
- Background: `validation/reviewer-pack/README.md`, `validation/reviewer-pack/checklist.csv` (one row per ID with priority and focus), `validation/review-reconciliation.md`. `validation/review-register.json` predates RC5 and is not included.
"""

def zip_bundles():
    out = pathlib.Path(ARGS.zipdir); out.mkdir(parents=True, exist_ok=True)
    for name, extra in BUNDLES.items():
        brief = (BRIEFS / f'{name}.md').read_text(encoding='utf-8')
        brief = re.sub(r'## Material\n.*?(?=\n## Rules)', ZIP_MATERIAL, brief, flags=re.S)
        assert ZIP_MATERIAL in brief
        paths = []
        for p in COMMON_DOCS + extra:
            paths += ls(p) if p.endswith('/') else [p]
        paths = sorted(set(paths))
        assert not any(p.lower().endswith('.pdf') for p in paths)
        manifest = [f'Swiss Maester review bundle {name}', f'Commit {SHA}', f'Source https://github.com/ekston/maester-pack-ch-ikt/tree/{SHA}', '']
        z = out / f'{name}.zip'
        with zipfile.ZipFile(z, 'w', zipfile.ZIP_DEFLATED) as zf:
            zf.writestr('BRIEF.md', brief)
            for p in paths:
                data = show(p); zf.writestr(p, data)
                manifest.append(f'{hashlib.sha256(data).hexdigest()}  {p}')
            zf.writestr('MANIFEST.txt', '\n'.join(manifest) + '\n')
        print(z.name, len(paths), 'files', z.stat().st_size // 1024, 'KiB')

# ---------- light briefs ----------
LIGHT_HEAD = """# {title}

You are reviewing part of **Swiss Maester**, open-source test packs for the Microsoft 365 scanner [Maester](https://maester.dev) 3.0.0. A test reads a configuration setting and relates it to a Swiss source. A pass is technical evidence for one clause in one scope, never compliance.

**Your task:** {task}

**Rules.** Use only the links below and official sources. Do not guess: if a link does not open or a source does not say something, write "could not verify". No tenant data. Do not copy CIS benchmark text. You are an AI-assisted reviewer; your answer informs a human decision.

## Answer format

1. A CSV block with exactly these columns, one row per ID listed below:

```
ID,Decision,Source edition verified,Scope and population verified,Independence verified,Predicate verified,Source locator,Reason,Proposed change,Reviewer,Date
```

- Decision: `accept as scoped`, `revise`, `demote to indicator or manual`, or `withhold`.
- Verified columns: `yes`, `no` or `n.a.` (`no` if you could not check).
- Source locator: document, edition, clause or margin, page, URL.
- Reason: one or two sentences. Proposed change: exact new wording, or empty.
- Reviewer: your model name plus "AI-assisted". Date: today, ISO format.

2. Then up to ten bullet points: **Blockers** (must fix before a public preview), **Limitations** (acceptable if stated), **Could not verify**.

Keep it short. No introduction.

"""

def helpers_for(pack, tid):
    test = show(f'maester-pack-{pack}/tests/Test.{tid}.ps1').decode('utf-8', 'replace')
    hs = [pathlib.PurePosixPath(p).stem for p in ls(f'maester-pack-{pack}/helpers/')]
    return [h for h in hs if re.search(r'\b' + re.escape(h) + r'\b', test)]

def files_line(pack, tid):
    links = [f'[help]({RAW}maester-pack-{pack}/tests/Test.{tid}.md)', f'[test]({RAW}maester-pack-{pack}/tests/Test.{tid}.ps1)']
    links += [f'[{h}]({RAW}maester-pack-{pack}/helpers/{h}.ps1)' for h in helpers_for(pack, tid)]
    return ' · '.join(links)

def cat(pack):
    return json.loads(show(f'maester-pack-{pack}/tools/catalogue.json'))

meta = json.loads(show('workbench/catalogue.json'))['testMetadata']
import csv
checklist = {r[0]: r for r in csv.reader(io.StringIO(show('validation/reviewer-pack/checklist.csv').decode('utf-8-sig')))}

def row_head(tid, title):
    c = checklist[tid]
    return f"### {tid} — {title}\n\n- **Class:** {meta[tid]['kind']} · **Priority:** {c[8]} · **Focus:** {c[9]}\n"

def ikt_rows():
    out = []
    for t in cat('ch-ikt')['tests']:
        tid = f"MP.CHIKT.{t['n']}"
        out.append(row_head(tid, t['title']) +
            f"- **Claimed source:** ICT minimum standard 2023, measure {t['m']} ({t['clause']}), strength {t['s']}\n"
            f"- **Scope:** {t['scope']}\n- **A pass means:** {t['reading']}\n- **Not shown:** {t['notshown']}\n"
            f"- **Built-in check:** {', '.join(builtin(x) for x in t['checks'])}\n- **Files:** {files_line('ch-ikt', tid)}\n")
    return out

def bund_rows():
    c = cat('ch-bund'); out = []
    for t in c['tests']:
        tid = f"MP.CHBUND.{t['id']}"; s = c['sources'][t['source']]
        out.append(row_head(tid, t['title']) +
            f"- **Claimed source:** {t['source']} version {s['version']}, §{t['clause']}, page {t['page']} — [PDF]({s['url']})\n"
            f"- **Rule as read:** {t['rule']}\n- **Scope:** {t['scope']}\n- **Limits:** {t['limit']}\n"
            + (f"- **Built-in check:** {builtin(t['check'])}\n" if t.get('check') else '- **Built-in check:** none, local helper\n')
            + f"- **Files:** {files_line('ch-bund', tid)}\n")
    return out

def finma_rows():
    c = cat('ch-finma'); out = []
    for t in c['controls']:
        tid = f"MP.CHFINMA.{t['id']}"
        srcs = '\n'.join(f"  - {s['issuer']} {s['id']} — [link]({s['url']}): {s['support']}" for s in t['sources'])
        out.append(row_head(tid, t['title']) +
            f"- **FINMA 2023/1 margins:** {', '.join(map(str, t['margins']))} · **Admission:** {t['admission']}\n"
            f"- **Cited recommendations:**\n{srcs}\n- **Scope:** {t['scope']}\n- **Limits:** {t['limitation']}\n"
            f"- **Built-in check:** {builtin(t['check'])}\n- **Files:** {files_line('ch-finma', tid)}\n")
    return out

FINMA_PDF = 'https://www.finma.ch/~/media/finma/dokumente/dokumentencenter/myfinma/rundschreiben/finma-rs-2023-01-20221207.pdf?sc_lang=en'
LIGHT = {
 'A-ch-ikt-sources-light': ('Review brief A (light) — CH-IKT sources, 26 tests',
   'For each CH-IKT test below, check that the measure ID and clause of the [ICT minimum standard 2023](https://www.bacs.admin.ch/en/ict-minimum-standard) fit what the test checks, and that "partial" or "indicator" is the right strength. Indicators must not count towards coverage. Open the help file for each test before deciding.',
   ikt_rows),
 'B-ch-bund-sources-light': ('Review brief B (light) — CH-BUND federal sources, 7 tests',
   'For each CH-BUND test below, open the German source PDF at the given page and check that the clause exists, that it says what the "Rule as read" says, and that the test does not claim a wider population than the source defines (federal employees, guests, privileged accounts under AR015). For MP.CHBUND.1005, decide whether the source covers Microsoft Authenticator OTP, third-party software OATH, or both.',
   bund_rows),
 'C-ch-finma-sources-light': ('Review brief C (light) — CH-FINMA sources, 11 tests',
   f'For each CH-FINMA test below, check (1) that the cited margins of [FINMA Circular 2023/1]({FINMA_PDF}) make the topic relevant, (2) that each cited recommendation exists in the stated edition and supports the same setting at the same strictness. A test may be a "provisional reference ambition" only with two such recommendations; otherwise it stays an "unadmitted evidence lead". For 1004–1007 the CIS benchmark is licensed: use the [author cross-check]({RAW}validation/cis-m365-v7-crosscheck-2026-12-17.md) and mark CIS columns `no` unless you can verify.',
   finma_rows),
}
CODE_TASK = ('Read the test and helper code for each ID below and answer: (1) Can it report **Passed** when the data is missing, empty, `null`, malformed, duplicated or only partly returned? (2) Does it change anything in the tenant (any `Set-`, `New-`, `Remove-`, `Update-` cmdlet or Graph POST/PATCH/PUT/DELETE)? (3) Does the test declare the permissions its code uses? '
             '{extra}Leave the source columns `n.a.`; `Predicate verified` is the key column.')
CODE_EXTRA = {
 'ch-ikt': 'For tests that wrap Conditional Access or PIM built-in checks, the helper [Get-MtChiktReferenceScopeReview]({raw}maester-pack-ch-ikt/helpers/Get-MtChiktReferenceScopeReview.ps1) must turn a pass into Investigate when exclusions could undermine it: check that it does. ',
 'ch-bund': 'MP.CHBUND.1005 reads a Microsoft Graph **beta** property; a missing value must not pass. ',
 'ch-finma': 'For tests that wrap Conditional Access or PIM built-in checks, the helper [Get-MtChfinmaReferenceScopeReview]({raw}maester-pack-ch-finma/helpers/Get-MtChfinmaReferenceScopeReview.ps1) must turn a pass into Investigate when exclusions could undermine it: check that it does. ',
}

def light():
    out = REPO / 'validation/reviewer-pack/briefs/light'; out.mkdir(parents=True, exist_ok=True)
    for name, (title, task, rows) in LIGHT.items():
        r = rows(); text = LIGHT_HEAD.format(title=title, task=task) + '## Tests\n\n' + '\n'.join(r)
        (out / f'{name}.md').write_text(text, encoding='utf-8'); print(name, len(r), 'rows', len(text.split()), 'words')
    for pack, rows, label in [('ch-ikt', ikt_rows, 'D1'), ('ch-bund', bund_rows, 'D2'), ('ch-finma', finma_rows, 'D3')]:
        r = rows(); name = f'{label}-{pack}-code-light'
        text = LIGHT_HEAD.format(title=f'Review brief {label} (light) — {pack.upper()} predicate code, {len(r)} tests',
                                 task=CODE_TASK.format(extra=CODE_EXTRA[pack].format(raw=RAW))) + '## Tests\n\n' + '\n'.join(r)
        (out / f'{name}.md').write_text(text, encoding='utf-8'); print(name, len(r), 'rows', len(text.split()), 'words')

light()
if ARGS.zipdir:
    zip_bundles()
