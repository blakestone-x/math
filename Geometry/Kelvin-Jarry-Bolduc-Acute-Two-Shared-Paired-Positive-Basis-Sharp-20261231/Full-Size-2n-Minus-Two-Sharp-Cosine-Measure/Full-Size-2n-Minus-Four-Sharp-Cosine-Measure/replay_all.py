"""Verify source hashes and run all five fail-closed certificate programs."""
from hashlib import sha256
from pathlib import Path
from subprocess import run
import os
import sys

ROOT = Path(__file__).resolve().parent
SHA = {
    "verify-compact-A.py": "e2dca4d4e8b7383f16b183b22bdf529b85371a34f4dc72c33ad62b30eb1f583a",
    "verify-M-band.py": "a5203bfbbc71187b37d844917dc356166e55e46b6a7f981be1aada4df4de3b8b",
    "verify-unique-cutter.py": "8c10f00da1fac61093084445324e0ec8dbf0d8544b0153344204702fb4850ac4",
    "verify-masks.py": "cff6b2d79cb5634e5957da5acda1ea8ea2ef213505e2ae05456a53e3d5262528",
    "verify-mask6.py": "3da02b2ccdc17d505d795b5d47c0955a7f7b2a05f4c1af94a2aab04170243b4e",
}
for name, expected in SHA.items():
    actual = sha256((ROOT / name).read_bytes()).hexdigest()
    if actual != expected:
        raise RuntimeError(f"hash mismatch: {name}: {actual}")
print("All five verifier hashes match.", flush=True)
if sys.argv[1:] == ["--hashes-only"]:
    sys.exit(0)
if sys.argv[1:]:
    raise SystemExit("Usage: python replay_all.py [--hashes-only]")
env = {**os.environ, "OPENBLAS_NUM_THREADS": "1"}
for name, args in [
    ("verify-compact-A.py", []),
    ("verify-M-band.py", []),
    ("verify-unique-cutter.py", []),
    ("verify-masks.py", [str(i) for i in range(27) if i != 6]),
    ("verify-mask6.py", ["6"]),
]:
    run([sys.executable, "-u", str(ROOT / name), *args], cwd=ROOT, env=env, check=True)
print("All five certificate programs returned success.", flush=True)
