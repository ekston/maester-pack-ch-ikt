# Upstream fixture projections

The regression fixtures retain the input fields relevant to the importer from the upstream Maester project’s public parity test fixtures, accessed 2026-12-15. They are intentionally small projections, not copies of full results, and not evidence from a real tenant. Fields not used by the importer were omitted. The 3.x allowlisted fixture describes expected parity behaviour, not an independently generated 3.0 report.

| Fixture | Source | Git blob |
|---|---|---|
| projected-result-2x.json | https://github.com/maester365/maester/blob/main/powershell/tests/fixtures/parity/result-2x.json | 9a2d7a6735b3d14bebb28ac919c18ca9df869b02 |
| projected-result-3x.json | https://github.com/maester365/maester/blob/main/powershell/tests/fixtures/parity/result-3x-allowlisted.json | d2d6d44d8d2777924a9305446084d31e525b20e1 |

The two fixtures demonstrate duplicate `CT.0001` IDs with conflicting verdicts and one missing ID. The Workbench deliberately avoids associating those rows with tracked decisions. Test titles and verdicts are from Maester's upstream fixture; Maester source is licensed under the project's upstream licence. See https://github.com/maester365/maester for licence and notices. Additional application tests construct synthetic reports to exercise report history and project migration.
