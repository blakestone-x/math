"""Run all finite checks and compare their output with the tracked files."""
from pathlib import Path
import subprocess
import sys

BASE = Path(__file__).resolve().parent
TOPICS = [
    "requested-lifts",
    "slower-revelation",
    "cube-root",
    "mask-lifts",
    "spread-sieve",
    "long-lifts",
    "thin-masks",
    "mixed-poles",
    "thin-squares",
    "all-powers",
    "cell-scores",
    "sparse-powers",
    "three-labels",
    "prime-square",
    "fibers",
    "scores",
    "drift",
    "unequal-widths",
    "intermediate",
    "free-points",
    "unbalanced-axes",
    "moving-axes",
    "adaptive-axes",
    "split-selectors",
    "widths",
    "deep-widths",
    "axis-switches",
    "paths",
    "rare",
    "endpoint-weights",
    "global-mask",
    "balanced",
    "marginals",
    "selector",
    "restart",
    "rich-motions",
    "leading-digits",
    "norm-digit",
    "overlap",
    "concentration",
    "local-predictors"
]


def main():
    for topic in TOPICS:
        script = "check_" + topic.replace("-", "_") + ".py"
        expected = (BASE / (topic + "-results.txt")).read_text(encoding="utf-8")
        out = subprocess.run([sys.executable, "-I", script], cwd=BASE, check=True,
                             stdout=subprocess.PIPE, text=True, encoding="utf-8")
        if out.stdout != expected:
            raise SystemExit("Output mismatch for " + script + "\n" + out.stdout)
        print("PASS", script, flush=True)
    print("All finite checks reproduced. Proofs require separate review.")


if __name__ == "__main__":
    main()
