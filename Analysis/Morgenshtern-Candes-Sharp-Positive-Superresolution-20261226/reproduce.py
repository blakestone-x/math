"""Rebuild the six dated research trees and compare the recorded outputs."""
import argparse
import difflib
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
DR = ROOT / "Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226"
LEVY = ROOT / "Probability/Symmetric-Levy-Flight-Extrema-and-Stable-Bridge-Decomposition-20261226"
HEAT = ROOT / "Analysis/Renyi-Heat-Concavity-and-Fourier-Variance-20261226"
MODULI = ROOT / "Analysis/Aleksandrov-Peller-Sharp-Operator-Moduli-20261227"
LIOUVILLE = ROOT / "Probability/Berestycki-Almost-Sure-Liouville-Weyl-Law-20261227"
TREES = (HERE, DR, LEVY, HEAT, MODULI, LIOUVILLE)
POSITIVITY = HERE / "Convex/Odell/Complex/Positive"
TENSOR = POSITIVITY / "Daugavet/Powers"


def paths(name):
    for tree in TREES:
        if not tree.is_dir():
            raise SystemExit(f"Missing research tree {tree}")
        yield from sorted(tree.rglob(name))


def command(cwd, *args):
    run = subprocess.run(args, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if run.returncode:
        sys.stderr.buffer.write(run.stdout[-6000:])
        raise SystemExit(f"Command failed in {cwd} with status {run.returncode} {args}")
    return run.stdout


def identical(path, expected, actual):
    if expected != actual:
        delta = difflib.unified_diff(expected.decode().splitlines(True),
                                     actual.decode().splitlines(True),
                                     fromfile="recorded", tofile="reproduced")
        sys.stderr.writelines(list(delta)[:60])
        raise SystemExit(f"Mismatch for {path}")
    print("match", path.relative_to(ROOT), flush=True)


def manuscripts():
    sources = list(paths("paper.tex"))
    if len(sources) != 54 or {s.with_suffix(".pdf") for s in sources} != set(paths("paper.pdf")):
        raise SystemExit("Expected 54 source and PDF pairs")
    for tex in sources:
        base = tex.parent
        with tempfile.TemporaryDirectory() as out:
            command(base, "latexmk", "-pdf", "-halt-on-error", "-interaction=nonstopmode",
                    "-outdir=" + out, "paper.tex")
            pdf = tex.with_suffix(".pdf")
            # A changed PDF timestamp or embedded document ID is immaterial.
            identical(pdf, command(base, "pdftotext", "-layout", pdf, "-"),
                      command(base, "pdftotext", "-layout", Path(out) / pdf.name, "-"))


def formal(mathlib):
    receipts = list(paths("receipt.txt"))
    if len(receipts) != 27 or len(list(paths("*.lean"))) != 60:
        raise SystemExit("Expected 27 receipts and 60 Lean sources")
    audit = 0
    for receipt in receipts:
        base = receipt.parent
        args = ["replay.sh"] if (base / "replay.sh").exists() else ["check.sh", mathlib]
        actual = command(base, "bash", *args)
        identical(receipt, receipt.read_bytes(), actual)
        audit += actual.count(b"depends on axioms") + actual.count(b"does not depend on any axioms")
    if audit != 347:
        raise SystemExit(f"Unexpected axiom report count {audit}")
    print("Lean axiom reports", audit, flush=True)


def computations():
    def run(path, transcript="checks.txt"):
        out = command(path.parent, sys.executable, "-B", path.name)
        if transcript:
            record = path.parent / transcript
            identical(record, record.read_bytes(), out)
        else:
            print("exit 0", path.relative_to(ROOT), flush=True)

    for file in paths("verify.py"):
        run(file, None if file == HERE / "Algorithms/verify.py" else "checks.txt")
    run(MODULI / "Quantum/Variance/reviews/va-cyclic-check.py", None)
    run(HERE / "Prediction/recurrence.py")
    run(HERE / "Selection/check.py", None)
    run(HERE / "SeveralDimensions/check.py")
    run(HERE / "SeveralDimensions/Prediction/flat.py", "flat.txt")
    run(POSITIVITY.parent / "Cycles/cycles-polygons-check.py", "cycles-polygons-check.txt")
    run(POSITIVITY.parent / "Polydisks/Balls/Compression/cm-independent-complex.py",
        "complex-checks.txt")
    run(TENSOR.parent / "rs-dp-verify.py")
    run(TENSOR / "rs-assoc-check.py", "assoc-checks.txt")
    run(TENSOR / "reviews/verify-assoc.py", None)
    run(TENSOR / "Domination/Constants/check-odometer.py", "odometer-checks.txt")
    run(LEVY / "gap-check.py", "gap-check.txt")
    for folder in ["Constant", "Control"]:
        print(command(DR / folder, "bash", "verify.sh").decode().strip(), flush=True)
    for name, record in [("check-transit", "transit-checks"),
                         ("check-certificate-independent", "certificate-independent"),
                         ("check-stable", "stable-checks"), ("spectral-check", "spectral-check"),
                         ("check-periodic", "periodic-checks"), ("log-check", "log-check"),
                         ("check-fluctuations", "fluctuation-checks"), ("window_check", "window_check")]:
        run(DR / (name + ".py"), record + ".txt")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--mathlib", type=Path, help="built mathlib4 clone for Lean replay")
    parser.add_argument("--only", choices=("papers", "checks", "lean"))
    opts = parser.parse_args()
    if opts.only in (None, "lean") and not opts.mathlib:
        parser.error("supply --mathlib or select --only papers or --only checks")
    if opts.only in (None, "papers"):
        manuscripts()
    if opts.only in (None, "checks"):
        computations()
    if opts.only in (None, "lean"):
        formal(opts.mathlib.resolve(strict=True))
    print("Selected replays passed.")
