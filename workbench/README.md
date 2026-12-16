# Swiss Maester Assurance Workbench · Preview 07.1

Download index.html and open it locally. Use **Try demo** for a fictional assessment, or import a single-tenant Maester JSON report and select the relevant review profiles. The Workbench runs in browser memory. Download the project before closing it. Keep reports, projects, and exports out of this public repository.

In the demo, open **Evidence to revisit**, assign an owner, and apply. The evidence warning remains until a reviewer explicitly acknowledges the observations. Review queues overlap. Technical results and review decisions are separate. A profile does not establish legal applicability or compliance.

This preview uses its own catalogue label, 0.2.0-preview07.1, so the Workbench on the publication branch rejects its projects instead of migrating them as one of its numbered catalogues.

## Automated checks

Changes to workbench files or the workflow trigger Linux Chromium, Firefox, and WebKit. Preview and RC branches named workbench/preview-* and workbench/rc-* also test stable Chrome and Edge on Windows Server 2025 and WebKit on macOS 26 (Intel). Tags beginning workbench-v and pushes with [workbench-full] in the head commit message select the full matrix. Manual dispatch is available after the workflow reaches the default branch.

Each job loads the local HTML checker at three widths and runs a two-run project export, CSV comparison and fresh-context reload. The Linux Chromium job also exercises tenant isolation, project migration, duplicate report handling and spreadsheet formula escaping. Tests use fictional records and projected public fixtures. Failed browser checks retain a screenshot for seven days when available. No tenant connection or repository secrets are needed.

To rebuild, run these commands from the repository root.

```sh
python3 workbench/build.py
python3 workbench/build-check.py
node workbench/test.cjs
python3 -m pip install playwright==1.62.0
python3 -m playwright install chromium firefox webkit
python3 workbench/roundtrip.py chromium
```

Other browser arguments are firefox, webkit, chrome, and msedge. The latter two require the installed stable browser. Browser-Check.html is a separate standalone diagnostic with fictional downloads.

## Manual release checks

Run Browser-Check.html in desktop Safari, stock Firefox and managed Windows 11 Edge. Record browser and OS versions, automatic results and both file verifications. Repeat the demo exercise in index.html, download and reopen the project, and compare edited fields with the CSV. Record any local HTML, download or file-picker restrictions. Use fictional data only. Playwright WebKit does not establish Safari compatibility and hosted Windows does not reproduce enterprise policy.
