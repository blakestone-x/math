"""Run all finite checks and compare their output with the tracked files."""
from pathlib import Path
import subprocess
import sys

BASE = Path(__file__).resolve().parent
TOPICS = [
    "rotation-quotients",
    "ternary-rotations",
    "mixed-branches",
    "longer-paths",
    "radial-quantiles",
    "critical-pins",
    "rooted-path",
    "exceptional-pins",
    "rare-digits",
    "entropy-depth",
    "translation-packets",
    "one-sided-chain",
    "block-entropy",
    "profile-cover",
    "unequal-endpoints",
    "prescribed-root",
    "typical-pairs",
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
