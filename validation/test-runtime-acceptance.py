"""Synthetic regression for the allowlisted Swiss runtime handoff summary.

No Maester installation, credentials, tenant access, or tenant data required.
"""
import copy
import json
import pathlib
import subprocess
import tempfile

SCRIPT = pathlib.Path(__file__).with_name("Invoke-SwissRuntimeAcceptance.ps1")
SPEC = [
    ("CHIKT", "ekston.ch-ikt-minimalstandard", "0.1.2-rc.6", 26),
    ("CHBUND", "ekston.ch-bund", "0.1.2-rc.4", 7),
    ("CHFINMA", "ekston.ch-finma", "0.2.2-rc.3", 11),
]
PRIVATE = "DO-NOT-EXPORT-SYNTHETIC-PRIVATE-VALUE"
meta = {"sourceCommit": "a" * 40, "maesterVersion": "3.0.0",
        "developmentTenantConfirmed": True, "packs": []}
lock = {"Packs": []}
report = {
    "CatalogVersion": "3.0.0", "SchemaVersion": "2.1",
    "EndOfJson": "EndOfJson", "Selection": {"BuiltIn": "None", "DryRun": False},
    "Tests": [], "Packs": [], "TenantId": PRIVATE, "TenantName": PRIVATE, "Account": PRIVATE,
}
for i, (code, pack_id, version, count) in enumerate(SPEC, 1):
    digest = "sha256:" + str(i) * 64
    meta["packs"].append(dict(code=code, id=pack_id, version=version,
                              digest=digest, nativeScanPassed=True))
    lock["Packs"].append(dict(Code=code, Id=pack_id, Version=version,
                              Digest=digest, Source=PRIVATE))
    report["Packs"].append(dict(Code=code, Id=pack_id, Version=version,
                                Status="Ready", Risk="Low", BuiltIn=False, Name=PRIVATE))
    report["Tests"].extend(dict(Id=f"MP.{code}.{n}", Result=("Skipped" if n == 1010 else "Passed"),
                                Title=PRIVATE, ResultDetail={"TestResult": PRIVATE})
                           for n in range(1001, 1001 + count))


def run_case(name, mutate=None, expected="met", check=None):
    inputs = copy.deepcopy((meta, lock, report))
    if mutate:
        mutate(*inputs)
    with tempfile.TemporaryDirectory() as folder:
        root = pathlib.Path(folder)
        for filename, value in zip(("local-run-metadata.json", "maester-packs.lock.json", "report.json"), inputs):
            (root / filename).write_text(json.dumps(value), encoding="utf-8")
        p = subprocess.run(
            ["pwsh", "-NoProfile", "-File", str(SCRIPT), "-SummariseOnly", "-RunDirectory", folder],
            capture_output=True, text=True, timeout=20)
        result = (root / "acceptance-summary.json").read_text(encoding="utf-8")
        summary = json.loads(result)
        assert summary["technicalRuntimeGate"] == expected, (name, summary)
        assert (p.returncode == 0) == (expected == "met"), (name, p.returncode, p.stderr)
        if check:
            assert summary["checks"][check] is False, (name, summary)
        assert PRIVATE not in result and PRIVATE not in p.stdout and PRIVATE not in p.stderr, name
        assert folder not in result, name
        print("PASS", name)


def duplicate(m, l, r):
    r["Tests"][-1] = copy.deepcopy(r["Tests"][0])


run_case("correct 44-row report")
run_case("duplicates and missing expected ID", duplicate, "not met", "ExactExpectedIds")
run_case("missing test", lambda m, l, r: r["Tests"].pop(), "not met", "ExactExpectedIds")
run_case("unexpected ID is not echoed", lambda m, l, r: r["Tests"][0].update(Id=PRIVATE),
         "not met", "ExactExpectedIds")
run_case("native error", lambda m, l, r: r["Tests"][0].update(Result="Error"),
         "not met", "NoErrorsOrNotRun")
run_case("NotRun", lambda m, l, r: r["Tests"][0].update(Result="NotRun"),
         "not met", "NoErrorsOrNotRun")
run_case("unknown result is not echoed", lambda m, l, r: r["Tests"][0].update(Result=PRIVATE),
         "not met", "NoUnknownVerdicts")
run_case("lock digest mismatch", lambda m, l, r: l["Packs"][0].update(Digest="sha256:" + "9" * 64),
         "not met", "PackIdentityVersionAndDigests")
run_case("wrong report pack version", lambda m, l, r: r["Packs"][0].update(Version="0.1.0"),
         "not met", "PackIdentityVersionAndDigests")
run_case("report pack not ready", lambda m, l, r: r["Packs"][0].update(Status="Blocked"),
         "not met", "PackIdentityVersionAndDigests")
run_case("missing native scan proof", lambda m, l, r: m["packs"][0].update(nativeScanPassed=False),
         "not met", "PackIdentityVersionAndDigests")
run_case("wrong engine version", lambda m, l, r: r.update(CatalogVersion="2.3.0"),
         "not met", "MaesterVersion")
run_case("dry run", lambda m, l, r: r["Selection"].update(DryRun=True),
         "not met", "RealPackOnlyRun")
run_case("operator confirmation absent", lambda m, l, r: m.update(developmentTenantConfirmed=False),
         "not met", "DevelopmentTenantConfirmedByOperator")
print("All synthetic acceptance-summary and privacy tests passed.")
