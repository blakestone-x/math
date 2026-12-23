#!/usr/bin/env python3
"""Reproduce the complete one-one residual actual theorem from an ordinary math checkout."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

project = Path(__file__).resolve().parent
repo = project.parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--prepare-only", action="store_true",
                    help="Verify and copy exact sources only; does not prove anything")
args = parser.parse_args()
manifest = json.loads((project / "sources.json").read_text())
rows = manifest["modules"]
assert len(rows) == 139
build = project / ".lean-build"
build.mkdir(exist_ok=True)
seen = set()
module_pattern = re.compile(r"^Riis[A-Za-z0-9_]+$")
for row in rows:
    module = row["module"]
    if not module_pattern.fullmatch(module) or module in seen:
        raise SystemExit(f"Invalid or duplicate module {module}")
    source = (repo / row["path"]).resolve()
    if not source.is_relative_to(repo) or source.name != module + ".lean":
        raise SystemExit(f"Unsafe source path {source}")
    data = source.read_bytes()
    if hashlib.sha256(data).hexdigest() != row["sha256"]:
        raise SystemExit(f"Source SHA256 mismatch: {row['path']}")
    for line in data.decode().splitlines():
        if line.startswith("import "):
            for dep in line.split()[1:]:
                if dep.startswith("Riis") and dep not in seen:
                    raise SystemExit(f"Missing or non-topological import {dep} in {module}")
    (build / source.name).write_bytes(data)
    print(f"LOCKED {module}: {row['path']}", flush=True)
    seen.add(module)
if rows[-1]["module"] != manifest["target"]:
    raise SystemExit("Incorrect final target")
if args.prepare_only:
    print("All 139 exact source files and dependency ordering checked. No Lean compilation performed.")
    raise SystemExit(0)

# Force a clean source-module build; no earlier research .olean is reused.
for compiled in build.glob("*.olean"):
    compiled.unlink()
for compiled in build.glob("*.ilean"):
    compiled.unlink()
version = subprocess.check_output(["lean", "--version"], cwd=project, text=True)
if "version 4.19.0" not in version or "6caaee842e94" not in version:
    raise SystemExit(f"Incorrect Lean toolchain: {version}")
print(version.strip(), flush=True)
# Lake outputs relative paths; normalize them before compiling in the separate source directory.
lake_path = subprocess.check_output(["lake", "env", "printenv", "LEAN_PATH"], cwd=project, text=True).strip()
parts = [str((project / p).resolve()) for p in lake_path.split(os.pathsep) if p]
env = dict(os.environ)
env["LEAN_PATH"] = os.pathsep.join([str(build)] + parts)
for row in rows:
    m = row["module"]
    print(f"COMPILE {m}", flush=True)
    proc = subprocess.run(["lean", "-s", "131072", "-o", m + ".olean", m + ".lean"],
                          cwd=build, env=env, text=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT)
    print(proc.stdout, end="", flush=True)
    if proc.returncode:
        raise SystemExit(f"Lean failed: {m} ({proc.returncode})")
    if "sorryAx" in proc.stdout or "declaration uses 'sorry'" in proc.stdout:
        raise SystemExit(f"Unverified declaration in {m}")
# Independently print the actual final proposition, check its standard axiom report.
audit = build / "AuditActualFinal.lean"
audit.write_text("import RiisOneOneResidualFullActualFormal\n#check RiisOneOneResidualFullActual.no_bad_one_one\n#print axioms RiisOneOneResidualFullActual.no_bad_one_one\n#check RiisOneOneResidualFullActual.full_ordered_residual_pair\n#print axioms RiisOneOneResidualFullActual.full_ordered_residual_pair\n")
result = subprocess.check_output(["lean", str(audit.name)], cwd=build, env=env, text=True)
print(result, flush=True)
if len(re.findall(r"depends on axioms:\s*\[propext,\s*Classical.choice,\s*Quot.sound\]", result)) != 2:
    raise SystemExit("Final axiom report did not exactly match the expected standard axioms")
print("PASS: kernel-compiled actual RiisOneOneResidualFullActual.no_bad_one_one from 139 locked source modules.")
