"""Rebuild this directory in an empty temporary module path and audit the public results."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import re
import shutil
import subprocess


ROOT = Path(__file__).resolve().parent
LEAN = shutil.which("lean")
if not LEAN:
    raise SystemExit("Lean 4.24.0 is required on PATH.")
version = subprocess.check_output([LEAN, "--version"], text=True, cwd=ROOT).strip()
print(version, flush=True)
if "version 4.24.0," not in version:
    raise SystemExit("Install the toolchain specified by lean-toolchain.")
sources = {p.stem: p.read_text(encoding="utf-8") for p in ROOT.glob("*.lean")}
imports = {mod: set(re.findall(r"^import (\w+)$", src, flags=re.M)) - {"Std"}
           for mod, src in sources.items()}
for mod, src in sources.items():
    if re.search(r"\b(sorry|admit|native_decide|axiom|unsafe)\b", src):
        raise SystemExit(f"Unexpected proof shortcut or declaration in {mod}")
expected = re.findall(r"^#print axioms ([\w.]+)", sources["Check"], flags=re.M)
allowed = {"propext", "Classical.choice", "Quot.sound"}

with TemporaryDirectory(prefix="cyclic-proof-") as tmp:
    env = dict(os.environ, LEAN_PATH=tmp)
    def compile_one(mod):
        result = subprocess.run(
            [LEAN, "-DwarningAsError=true", "-o", f"{tmp}/{mod}.olean", f"{mod}.lean"],
            text=True, cwd=ROOT, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        )
        if result.returncode:
            raise SystemExit(result.stdout or f"Lean failed in {mod}")
        return mod, result.stdout

    built = set()
    log = {}
    with ThreadPoolExecutor(max_workers=4) as pool:
        while len(built) < len(sources):
            ready = sorted(m for m in sources if m not in built and imports[m] <= built)
            if not ready:
                raise SystemExit("Missing or circular module dependency")
            for mod, output in pool.map(compile_one, ready):
                log[mod] = output
                print(f"OK  {mod}.lean", flush=True)
                built.add(mod)
    audit = log["Check"]
    print(audit, end="")
    for name in expected:
        match = re.search("'" + re.escape(name) +
                          r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])", audit)
        if not match:
            raise SystemExit(f"Missing axiom audit for {name}")
        axioms = {x.strip() for x in (match.group(1) or "").split(",") if x.strip()}
        if not axioms <= allowed:
            raise SystemExit(f"Unexpected assumptions for {name} {axioms - allowed}")
    print(f"Clean build of {len(built)} modules. Audited {len(expected)} declarations.")

