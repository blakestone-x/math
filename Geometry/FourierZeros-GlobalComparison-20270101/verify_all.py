"""Run all interval verifiers, from the dodecagon contact to the global cover."""
from pathlib import Path
import subprocess
import sys

if not __debug__:
    raise SystemExit("Use Python with assertions enabled.")

here = Path(__file__).resolve().parent
checks = [
    ("FourierZeros-Dodecagon-LocalStability-20270101", "check.py"),
    ("FourierZeros-RotationalSymmetry-20270101", "symmetric.py"),
    ("FourierZeros-FiveVanishingMoments-20270101", "gap.py"),
    ("FourierZeros-GlobalLocalization-20270101", "audit.py"),
    ("FourierZeros-SixthMoment-20270101", "run.py"),
    (here.name, "constants.py"),
    (here.name, "replay.py"),
]

def run():
    for folder, program in checks:
        directory = here.parent / folder
        print(f"Checking {folder}/{program}", flush=True)
        result = subprocess.run(
            [sys.executable, "-E", "-B", "-s", program],
            cwd=directory, stdout=subprocess.PIPE, check=True,
        )
        lines = result.stdout.rstrip().splitlines()
        if not lines or lines[-1].strip() != b"PASS":
            raise SystemExit(f"No PASS from {program}")
        if directory == here:
            name = {"constants.py": "bounds-log.txt", "replay.py": "replay-log.txt"}[program]
            if lines != (here / name).read_bytes().rstrip().splitlines():
                raise SystemExit(f"{program} passed, but its log differs from {name}.")
        print(f"  {program} passed", flush=True)
    print("PASS")

if __name__ == "__main__":
    run()
