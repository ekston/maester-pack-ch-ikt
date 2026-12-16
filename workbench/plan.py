"""Select only known runners and browsers, independent of untrusted event text."""
import json
import os

matrix = [dict(os='ubuntu-24.04', browser=b) for b in ('chromium','firefox','webkit')]
if os.environ.get('FULL') == 'true':
    matrix.extend([dict(os='windows-2025', browser=b) for b in ('chrome','msedge')])
    matrix.append(dict(os='macos-26-intel', browser='webkit'))
with open(os.environ['GITHUB_OUTPUT'], 'a', encoding='utf-8') as output:
    print('matrix=' + json.dumps({'include': matrix}), file=output)
