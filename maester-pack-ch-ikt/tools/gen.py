"""Generate the CHIKT pack's tests, manifest and coverage docs from catalogue.json.
Usage: python3 -I gen.py <catalogue.json> <maester tests dir> <pack dir>"""
import json, os, re, sys, uuid

cat_path, mt_dir, pack = sys.argv[1:4]
cat = json.load(open(cat_path, encoding='utf-8'))
KEY = 'ch-ikt-2023'
PDF_EN = 'https://www.bacs.admin.ch/dam/en/sd-web/dJRSfIeFXoTP/ikt-minimalstandard-2023-en.pdf'
REPO = 'https://github.com/ekston/maester-pack-ch-ikt'

# index built-in test attributes
attrs = {}
for d, _, fs in os.walk(mt_dir):
    for f in fs:
        if not f.endswith('.ps1'):
            continue
        t = open(os.path.join(d, f), encoding='utf-8-sig', errors='ignore').read()
        for m in re.finditer(r"\[MaesterTest\((.*?)\)\]", t, re.S):
            b = m.group(1)
            def g(k):
                r = re.search(r"\b" + k + r"\s*=\s*(\([^)]*\)|'[^']*')", b)
                return r.group(1) if r else None
            i = (g('Id') or '').strip("'")
            attrs[i] = {k: g(k) for k in ('Product', 'Feature', 'Area', 'ResourceType', 'Severity', 'UserImpact',
                                          'ImplementationCost', 'Mitre', 'Service', 'License')}

def merge(vals):
    """Combine attribute literals of several checks into one PowerShell literal."""
    items = []
    for v in vals:
        if not v:
            continue
        for x in re.findall(r"'([^']*)'", v):
            if x not in items:
                items.append(x)
    if not items:
        return None
    return "'%s'" % items[0] if len(items) == 1 else '(' + ', '.join("'%s'" % x for x in items) + ')'

def ps(s):
    return s.replace("'", "''")

tdir = os.path.join(pack, 'tests')
os.makedirs(tdir, exist_ok=True)
rows = []
local_reviews = json.loads("{\"guarded-auth-methods\":{\"body\":\"Test-MtChiktMigratedSmsVoicePolicy\",\"sourceNote\":\"Reads the Graph authentication methods policy migration state and SMS/voice method configurations. CIS.M365.5.2.3.5 is a comparison only; it does not test email OTP or migration state.\",\"nonpass\":\"Investigate means the migration state or one method does not match the reference predicate. Missing or malformed data is an error. Review the actual applicable authentication paths; not a finding against the entire measure.\",\"remedy\":\"Review the modern and legacy authentication policy migration, affected populations, recovery, and alternative controls before changing settings.\"},\"guarded-malware-metadata\":{\"body\":\"Test-MtChiktMalwarePolicyMetadata\",\"sourceNote\":\"Reads the pinned Maester Get-MtExoThreatPolicyMalware inventory. CISA.MS.EXO.10.1 and .10.2 are comparison checks only: they evaluate EnableFileFilter and QuarantineTag, not observed detection.\",\"nonpass\":\"Investigate means the returned enabled policy metadata does not match the reference predicate. Missing default or malformed inventory is an error, never a pass. No regulatory non-conformity is inferred.\",\"remedy\":\"Review mail protection policies, recipient scope, external gateways and actual malware detection evidence with the messaging owner.\"}}")
local_reviews.update(json.loads("{\"guarded-shared-mailbox\":{\"body\":\"Test-MtChiktSharedMailboxAccounts\",\"sourceNote\":\"Reads the pinned Maester shared mailbox inventory and checks corresponding Graph user IDs and accountEnabled values. CIS.M365.1.2.2 is a comparison only.\",\"nonpass\":\"A fail means an explicitly enabled account was found in the complete matched inventory. No shared mailboxes is skipped; unresolved or malformed data is an error.\",\"remedy\":\"Review shared mailbox identities, permitted delegation and unresolved directory accounts.\"},\"guarded-mam-ios-transfer\":{\"body\":\"Test-MtChiktTargetedMamPolicy -Platform iOS -Setting Transfer\",\"sourceNote\":\"Reads targeted iOS policies via Graph beta with explicit assignment and setting checks. MT.1239 is a comparison only.\",\"nonpass\":\"Investigate means no sufficiently evidenced matching policy was found. Missing or contradictory assignment signals cannot establish a pass. Collection failures are errors.\",\"remedy\":\"Review app and population assignments, allowed data destinations and alternative controls.\"},\"guarded-mam-android-transfer\":{\"body\":\"Test-MtChiktTargetedMamPolicy -Platform Android -Setting Transfer\",\"sourceNote\":\"Reads targeted Android policies via Graph beta with explicit assignment and setting checks. MT.1245 is a comparison only.\",\"nonpass\":\"Investigate means no sufficiently evidenced matching policy was found. Missing or contradictory assignment signals cannot establish a pass. Collection failures are errors.\",\"remedy\":\"Review app and population assignments, allowed data destinations and alternative controls.\"},\"guarded-mam-ios-encryption\":{\"body\":\"Test-MtChiktTargetedMamPolicy -Platform iOS -Setting Encryption\",\"sourceNote\":\"Reads targeted iOS policies via Graph beta with explicit assignment and encryption-mode checks. MT.1240 is a comparison only.\",\"nonpass\":\"Investigate means no sufficiently evidenced matching policy was found. Missing or contradictory assignment signals cannot establish a pass. Collection failures are errors.\",\"remedy\":\"Review effective app and device encryption, population scope and the risk basis for the mode.\"},\"guarded-mam-android-encryption\":{\"body\":\"Test-MtChiktTargetedMamPolicy -Platform Android -Setting Encryption\",\"sourceNote\":\"Reads targeted Android policies via Graph beta with explicit assignment, encryption and waiver checks. MT.1246 is a comparison only.\",\"nonpass\":\"Investigate means no sufficiently evidenced matching policy was found. A missing encryption waiver or contradictory assignment signals cannot establish a pass. Collection failures are errors.\",\"remedy\":\"Review effective encryption and the approved treatment of managed and unmanaged devices.\"},\"guarded-collaboration-attachments\":{\"body\":\"Test-MtChiktCollaborationAttachments\",\"sourceNote\":\"Reads the pinned Maester ATP policy inventory and evaluates only EnableATPForSPOTeamsODB. CIS.M365.2.1.5 is a comparison only because it also evaluates Safe Documents.\",\"nonpass\":\"A fail means the observed collaboration setting is explicitly false. Missing, malformed or non-singleton policy data is an error; unavailable licence or service can be skipped by Maester.\",\"remedy\":\"Review collaboration Safe Attachments, service prerequisites, licence coverage and actual malware detection evidence.\"}}"))
for t in cat['tests']:
    tid = 'MP.CHIKT.%d' % t['n']
    first = attrs[t['checks'][0]]
    a = {k: first[k] for k in ('Product', 'Feature', 'Area', 'ResourceType', 'Severity', 'UserImpact', 'ImplementationCost')}
    a['Mitre'] = merge(attrs[c]['Mitre'] for c in t['checks'])
    a['Service'] = (chr(39) + t['serviceOverride'] + chr(39)) if t.get('serviceOverride') else merge(attrs[c]['Service'] for c in t['checks'])
    a['License'] = merge(attrs[c]['License'] for c in t['checks'])
    lines = ["        Id = '%s'" % tid, "        Title = '%s (%s)'" % (ps(t['title']), t['m'])]
    if t.get("implementation") == "guarded-app-consent":
        lines[1] = "        Title = '%s'" % ps(t["title"])
    for k in ('Product', 'Feature', 'Area', 'ResourceType', 'Severity', 'UserImpact', 'ImplementationCost', 'Mitre'):
        if t['n'] >= 1018 and k in ('UserImpact', 'ImplementationCost', 'Mitre'):
            continue
        if a[k]:
            lines.append('        %s = %s' % (k, a[k]))
    if t['s'] != 'indicator':
        lines.append("        Control = '%s:%s'" % (KEY, t['m']))
    for k in ('Service', 'License'):
        if a[k]:
            lines.append('        %s = %s' % (k, a[k]))
    if t.get('perm'):
        lines.append('        Permission = (%s)' % ', '.join("'%s'" % x for x in t['perm']))
    tags = ['CHIKT', 'CHIKT-' + t['s'].capitalize()]
    lines.append('        Tag = (%s)' % ', '.join("'%s'" % x for x in tags))
    if 'DISA' in t['checks'][0]:
        lines.append("        Lifecycle = 'Preview'")
    lines.append("        Author = 'ekston'")
    checks = ', '.join("'%s'" % c for c in t['checks'])
    reading = ps(t['reading'] + ' Scope: ' + t['scope'] + '.')
    st = t.get('setting')
    if st:
        param = ("    param(\n        # %s\n        [MaesterParameter(Setting = '%s')]\n        [ValidateRange(%d, %d)]\n"
                 "        [int] $%s\n    )\n\n    if (-not $PSBoundParameters.ContainsKey('%s')) {\n"
                 "        Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason '%s is not set. Declare the number of days without an interactive sign-in after which your organisation disables an account, from %d to %d, in the GlobalSettings of maester-config.json: `\"GlobalSettings\": { \"%s\": <days> }`. The ICT minimum standard sets no period, so the pack has no default.'\n"
                 "        return $null\n    }\n\n") % ('Days without an interactive sign-in after which the organisation disables an account.',
                 st['name'], st['min'], st['max'], st['param'], st['param'], st['name'], st['min'], st['max'], st['name'])
        call = "    Invoke-MtChiktBuiltInCheck -Id %s -Parameter @{ %s = $%s } -Reading '%s'\n" % (checks, st['checkParam'], st['param'], reading)
    else:
        param = '    param()\n\n'
        call = "    Invoke-MtChiktBuiltInCheck -Id %s -Reading '%s'\n" % (checks, reading)
    if t.get("implementation") == "guarded-app-consent":
        call = "    Test-MtChiktConsentRestriction\n"
    if t.get('implementation') in local_reviews:
        call = '    ' + local_reviews[t['implementation']]['body'] + '\n'
    fn = 'Test-MtChikt' + t['fn']
    source = 'https://www.ncsc.admin.ch/dam/ncsc/en/dokumente/infos-unternehmen/IKT-Minimalstandards/IKT-Minimalstandard-2023-EN.pdf.download.pdf/IKT-Minimalstandard-2023-EN.pdf' if t['n'] >= 1018 else PDF_EN
    ps1 = ("function %s {\n    <#\n    .SYNOPSIS\n    Runs %s as %s technical evidence for %s of the Swiss ICT minimum standard 2023.\n\n"
           "    .DESCRIPTION\n    %s\n    %s\n\n    .LINK\n    %s\n    #>\n    [MaesterTest(\n%s\n    )]\n"
           "    [CmdletBinding()]\n    [OutputType([bool])]\n%s%s}\n") % (
        fn, ', '.join(t['checks']), t['s'], t['m'], t['reading'], t['notshown'], source, ',\n'.join(lines), param, call)
    if t.get("implementation") == "guarded-app-consent":
        ps1 = ps1.replace("Runs CIS.M365.5.1.5.1 as indicator technical evidence for DE.CM-7 of the Swiss ICT minimum standard 2023.", "Reads the default-user consent policy as an indicator associated with DE.CM-7 of the Swiss ICT minimum standard 2023.")
    if t.get('implementation') == 'guarded-auth-methods':
        ps1 = ps1.replace("Runs CIS.M365.5.2.3.5 as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.", "Reads authentication policy migration and SMS/voice method state as partial technical evidence for PR.AC-7 of the Swiss ICT minimum standard 2023.")
    if t.get('implementation') == 'guarded-malware-metadata':
        ps1 = ps1.replace("Runs CISA.MS.EXO.10.1, CISA.MS.EXO.10.2 as indicator technical evidence for DE.CM-4 of the Swiss ICT minimum standard 2023.", "Reads Exchange malware-policy metadata as an unmapped indicator associated with DE.CM-4 of the Swiss ICT minimum standard 2023.")
    if t.get('implementation') in ["guarded-shared-mailbox","guarded-mam-ios-transfer","guarded-mam-android-transfer","guarded-mam-ios-encryption","guarded-mam-android-encryption","guarded-collaboration-attachments"]:
        ps1 = re.sub(r'Runs [^\n]+ as [^\n]+ technical evidence for ', 'Collects guarded local configuration evidence for ', ps1, count=1)
    open(os.path.join(tdir, 'Test.%s.ps1' % tid), 'w', encoding='utf-8').write(ps1)
    links = ', '.join('[%s](https://maester.dev/docs/tests/%s)' % (c, c) for c in t['checks'])
    md = ("%s of the Swiss ICT minimum standard 2023 reads: \"%s\"\n\n"
          "This test runs the built-in %s %s and reports the verdict under %s. Link strength: **%s**. Scope: %s.\n\n"
          "**What a pass supports.** %s\n\n**What it does not show.** %s\n\n"
          "**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.\n\n"
          "#### Remediation action\n\nFollow the remediation of %s.\n\n#### Related links\n\n"
          "- [ICT minimum standard 2023 (English PDF, BACS)](%s). Measure text quoted under CC BY 4.0; published by FONES/BWL, now maintained by BACS.\n\n"
          "<!--- Results --->\n%%TestResult%%\n") % (
        t['m'], cat['measures'][t['m']], 'check' if len(t['checks']) == 1 else 'checks', links, t['m'], t['s'], t['scope'],
        t['reading'], t['notshown'], links, PDF_EN)
    if t['n'] in (1001,1002,1003,1004,1005,1007,1008):
        md = md.replace('**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.', '**Non-pass.** A native failure or a matched predicate with unresolved scope is reported as Investigate, not a finding against the Swiss measure. A skipped underlying check provides no verdict; execution or retrieval errors remain errors.')
        md = md.replace('and reports the verdict under', 'and evaluates the reference predicate under')
    if t['n'] in (1006,1010):
        md = md.replace('**What a fail means.** At least one built-in check failed. Read its own result under **What Maester found**.', '**Non-pass.** A native failure is Failed for the technical predicate only. A native pass with unresolved inventory is Investigate. Skipped means no verdict; retrieval errors remain errors.')
    if t['n'] == 1016:
        md = md.replace('#### Related links', '#### Related links\n\n- [Microsoft Learn: authorisation and permission grant policies](https://learn.microsoft.com/en-us/microsoft-365/admin/misc/user-consent). The documented owned-resource-only example is a sufficient condition; other policy IDs are not automatically accepted.')
    if t['n'] >= 1018:
        md = md.replace('and reports the verdict', 'and reports its verdict').replace('At least one built-in check failed. Read its own result under **What Maester found**.', 'The native reference predicate was not met. This is not a finding against the whole Swiss measure. Review applicability, actual configuration and alternative controls with the owner.').replace('Follow the remediation of %s.' % links, "Review %s and the organisation's policy before changing settings." % links).replace(PDF_EN, source)
    if t.get("implementation") == "guarded-app-consent":
        md = re.sub(r"This test runs the built-in check[^\n]+", "This indicator reads the explicit default-user permission-grant policy collection through Microsoft Graph. The native [CIS.M365.5.1.5.1](https://maester.dev/docs/tests/CIS.M365.5.1.5.1) is a comparison only; its predicate excludes two named policies but does not establish the absence of other self-consent policies. Link strength: **indicator**. Scope: Microsoft Entra ID applications.", md)
        md = md.replace("At least one built-in check failed. Read its own result under **What Maester found**.", "Investigate means the collection contains another policy requiring review; it is not proof of unrestricted self-consent. Incomplete or malformed collection data and retrieval failures are errors, not passes.").replace("**What a fail means.**", "**Non-pass.**").replace("Follow the remediation of %s." % links, "Review the actual permission-grant policy definitions, default-user consent setting, existing grants and approved alternatives. Do not change settings merely to obtain a pass.")
    if t.get('implementation') in local_reviews:
        review = local_reviews[t['implementation']]
        md = re.sub(r"This test runs the built-in check[^\n]+", review['sourceNote'] + ' Link strength: **%s**. Scope: %s.' % (t['s'], t['scope']), md)
        md = re.sub(r"\*\*What a fail means\.\*\*[^\n]+", '**Non-pass.** ' + review['nonpass'], md)
        md = re.sub(r"(?:Follow the remediation of |Review \[)[^\n]+", review['remedy'], md)
    open(os.path.join(tdir, 'Test.%s.md' % tid), 'w', encoding='utf-8').write(md)
    rows.append((t['m'], tid, t['title'], t['s'], t['scope'], ', '.join(t['checks']) + (' (comparison only; guarded local read)' if t.get('implementation') in local_reviews else ' (comparison only; guarded Graph read)' if t.get('implementation') else '')))

# coverage doc
fw = json.load(open(os.path.join(tdir, 'frameworks', KEY + '.json'), encoding='utf-8'))
order = [r['Id'] for r in fw['Requirements']]
rows.sort(key=lambda r: (order.index(r[0]), r[1]))
covered = sorted({r[0] for r in rows if r[3] != 'indicator'}, key=order.index)
direct = [r for r in rows if r[3] == 'direct']
os.makedirs(os.path.join(pack, 'docs'), exist_ok=True)
cov = ['# Coverage', '', 'Generated from `tools/catalogue.json`. Do not edit by hand.', '',
       '%d of 108 measures have at least one partial test: %s. %s Indicator tests carry no `Control` and are not counted.' % (len(covered), ', '.join(covered), 'No test is a direct link.' if not direct else '%d tests are direct links.' % len(direct)), '',
       'Several tests on one measure are not additive. They usually evidence the same clause from different angles; the measure\'s other clauses stay untested.', '',
       '**A measure with a test is not a measure that is covered.** Each test evidences one clause within one scope. Measures without a test are not assessed by this pack.', '',
       '| Measure | Test | Checks | Strength | Scope |', '| --- | --- | --- | --- | --- |']
cov += ['| %s | %s %s | %s | %s | %s |' % (m, i, ti, ch, s, sc) for m, i, ti, s, sc, ch in rows]
open(os.path.join(pack, 'docs', 'coverage.md'), 'w', encoding='utf-8').write('\n'.join(cov) + '\n')

# manifest (keep an existing Guid)
mpath = os.path.join(pack, 'maester-pack.json')
guid = json.load(open(mpath))['Guid'] if os.path.exists(mpath) else str(uuid.uuid4())
services = sorted({x for t in cat['tests'] for c in t['checks'] for x in re.findall(r"'([^']*)'", attrs[c]['Service'] or '')})
manifest = {
    "$schema": "https://maester.dev/schemas/maester-pack-1.0.json",
    "Id": "ekston.ch-ikt-minimalstandard",
    "Guid": guid,
    "Name": "Swiss ICT minimum standard 2023, technical evidence",
    "Description": "Mapping aid from Maester checks to the Swiss IKT-Minimalstandard 2023: %d of 108 measures have a partial test, none a direct one, all on the Microsoft 365 side. A result is technical evidence for the clause its test names; it never says that an organisation meets the standard, and it gives no maturity score. Not made, reviewed or endorsed by BACS or BWL." % len(covered),
    "Version": "0.1.2-rc.6",
    "Publisher": "ekston",
    "License": "MIT",
    "Homepage": REPO,
    "Support": REPO + "/issues",
    "Guide": "maester-pack.guide.json",
    "Banner": "assets/banner.png",
    "RequiresMaester": "=3.0.0",
    "Code": "CHIKT",
    "Suites": ["tests"],
    "Helpers": ["helpers"],
    "Settings": {
        "Chikt.InactiveDays": {"Type": "int", "Description": "Days without an interactive sign-in after which the organisation disables an account (PR.AC-1), from 1 to 365. MP.CHIKT.1010 is skipped when it gets no value."}
    },
    "Uses": {
        "Services": services,
        "GraphScopes": ["AuditLog.Read.All", "DeviceManagementApps.Read.All", "DeviceManagementConfiguration.Read.All", "DeviceManagementManagedDevices.Read.All", "Directory.Read.All", "Policy.Read.All", "RoleManagement.Read.Directory"],
        "TenantWrites": [], "Network": [], "Modules": []
    },
    "Report": {"Navigation": [
        {"Title": "Overview", "View": "pack"},
        {"Section": "Results", "Items": [
            {"Title": "All results", "Id": "results", "View": "tests"},
            {"Title": "Failed", "Id": "failed", "View": "tests", "Result": "Failed"},
            {"Title": "Skipped", "Id": "skipped", "View": "tests", "Result": "Skipped"}]},
        {"Section": "Set up", "Items": [
            {"Title": "Get started", "Id": "start", "View": "guide", "Page": "start"},
            {"Title": "Connect", "Id": "connect", "View": "guide", "Page": "connect"},
            {"Title": "Run", "Id": "run", "View": "guide", "Page": "run"}]},
        {"Title": "About this pack", "Id": "about", "View": "about"}]}
}
with open(mpath, 'w', encoding='utf-8') as out:
    json.dump(manifest, out, indent=2)
    out.write('\n')
print(len(rows), 'tests;', len(covered), 'measures covered;', services)
