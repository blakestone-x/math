"""Reproduce the five exact certificates and optional numerical diagnostics."""
import argparse
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
CERTIFICATES = (
    ("verify_gates.py", "gates.txt"),
    ("verify_mirror.py", "mirror.txt"),
    ("chord_check.py", "chord.txt"),
    ("thermal_check.py", "thermal.txt"),
    ("verify_seven.py", "seven.txt"),
)


def run(script, *args, log=None):
    cmd = [sys.executable, "-B", str(ROOT / script), *args]
    if log is None:
        subprocess.run(cmd, check=True)
        return
    output = subprocess.run(cmd, check=True, stdout=subprocess.PIPE, text=True).stdout
    expected = (ROOT / log).read_text(encoding="utf-8")
    if output != expected:
        raise RuntimeError(f"{script} succeeded, but its output differs from {log}. "
                           "Run the checker directly to review the difference.")
    print(f"{script} matched {log}. {output.splitlines()[-1]}", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--recheck", action="store_true",
                        help="repeat the seven-halves proof using reciprocal odds")
    parser.add_argument("--stress", action="store_true",
                        help="sample local price inequalities with NumPy")
    parser.add_argument("--finite", action="store_true",
                        help="solve finite-scale probe balances with mpmath (Python 3.10+)")
    options = parser.parse_args()
    for script, log in CERTIFICATES:
        run(script, log=log)
    if options.recheck:
        run("recheck.py", log="recheck.txt")
    if options.stress:
        run("stress.py")
    if options.finite:
        run("finite.py")
        run("finite.py", "--inside")


if __name__ == "__main__":
    main()
