"""Compare CH-IKT generated content with its committed outputs using pinned upstream sources."""
from pathlib import Path
import shutil, subprocess, sys, tempfile, difflib
root = Path(__file__).resolve().parents[1]
upstream = Path(sys.argv[1]).resolve()
expected = "c176c6631ed37fcd3bfbc8ae2182d45a05888a3c"
actual = subprocess.check_output(["git","-C",str(upstream),"rev-parse","HEAD"], text=True).strip()
if actual != expected:
    raise SystemExit(f"Expected Maester {expected}, got {actual}")
pack = root / "maester-pack-ch-ikt"
with tempfile.TemporaryDirectory() as tmp:
    target = Path(tmp) / "ch-ikt"
    shutil.copytree(pack,target)
    subprocess.run([sys.executable,"-I",str(target/"tools/gen.py"),str(target/"tools/catalogue.json"),str(upstream/"tests"),str(target)],check=True)
    paths = [Path("maester-pack.json"),Path("docs/coverage.md"),*sorted(f.relative_to(target) for f in (target/"tests").glob("Test.*"))]
    mismatch = []
    for rel in paths:
        old, new = (pack/rel).read_text(), (target/rel).read_text()
        if old != new:
            mismatch.append(str(rel))
            print("".join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile=str(rel),tofile=str(rel)+" (generated)")))
    if mismatch:
        raise SystemExit("Generation differences: " + ", ".join(mismatch))
    print(f"PASS: {len(paths)} generated CH-IKT files match pinned upstream.")
