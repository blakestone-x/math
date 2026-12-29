"""Run local evidence checks. Optional argument points to the reviewed upstream file."""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
SCRIPTS = (
    "ordinal/check.py", "ordinal/check_bisection.py", "ordinal/check_repair.py", "ordinal/check_rate.py",
    "conformal/check.py", "conformal/check_extrema.py", "shift/check_shift.py",
    "graph-heat/check.py", "lattice/check.py", "lattice/grid_cliques.py"
)


def replay():
    if len(sys.argv) > 2:
        raise SystemExit("Usage: python3 replay.py [path/to/pinned/ocp.py]")
    for script in SCRIPTS:
        print("\n"+script, flush=True)
        path = ROOT / script
        cmd = [sys.executable, "-B", path.name]
        if script == "ordinal/check_bisection.py" and len(sys.argv)==2:
            cmd.append(str(Path(sys.argv[1]).resolve()))
        subprocess.run(cmd, cwd=path.parent, check=True)
    print("\nordinal/certificate.cpp", flush=True)
    subprocess.run(["c++", "-std=c++20", "-pedantic-errors", "-Wall", "-Wextra",
                    "-fsyntax-only", "certificate.cpp"],cwd=ROOT/"ordinal",check=True)
    print("PASS: ten Python checks and the C++20 certificate")


if __name__ == "__main__":
    replay()
