## 0.1.2-rc.6 (2026-12-21) — unpublished review candidate

- Consolidated RC5 reviewer corrections; installed runtime acceptance pending for the new digest.
- Guard app filters, alternate grants, permanent privileged assignments, inventory gaps and conflicting MAM policies; align help and permission metadata.

## 0.1.2-rc.5 (2026-12-16)

- Guard shared mailbox identity inventory completeness (1011).
- Narrow targeted MAM observations (1018–1021), requiring explicit consistent assignment signals and explicit settings, including the Android encryption waiver.
- Isolate collaboration Safe Attachments from Safe Documents (1022).
- Retain all IDs and existing declared permissions. All offline jobs passed at e403c97; installed runtime acceptance pending.

## 0.1.2-rc.1 (2026-12-15)

- Add 1018–1026 (seven partial evidence checks and two indicators), preserve earlier IDs.
- Reclassify 1016 as indicator: prevention does not establish detection.
- Pin Maester 3.0.0 and declare app policy read scope and optional SecurityCompliance.
- Runtime validation and independent review pending.

# Changelog

## Unreleased

- Wording: 9 of 108 measures have a partial test and none a direct one (README, manifest, guide, coverage). The pack is described as a mapping aid.
- README: how to read the report (no score, no additive counting, duplicates with the default suite) and a maintenance statement.

## 0.1.0 (2026-12-15)

- First release: 17 tests, 9 of 108 measures with a partial test (none direct), all wrapping Maester built-in checks.
- Framework file `ch-ikt-2023` with the 108 measure IDs of the IKT-Minimalstandard 2023, no measure text.
- Setting `Chikt.InactiveDays`, no default.
- Merged from the ChatGPT scaffold (15 Dec 2026): `Permission` on tests where the built-in check's calls are known; Exchange cmdlet permissions documented from Microsoft Learn; category evidence routes in `docs/evidence-routes.md`, replacing the "two thirds organisational" estimate with a category count (41 of 108).
- Guide file, report menu and banner for the pack page. First run against a development tenant on Maester 3.0.0: all 17 tests reached a verdict or a documented skip; `RoleAssignmentSchedule.Read.Directory` dropped from `Uses.GraphScopes` as the default scopes sufficed.
