"""Run each diagnostic in a separate interpreter and compare recorded text."""
from pathlib import Path
from subprocess import run
import sys

ROOT = Path(__file__).resolve().parent
STEMS = [
    "horizontal_doubling",
    "triangle_inverse",
    "sparse_middle",
    "crt_pins",
    "regular_crt",
    "paired_crt",
    "perpendicular",
    "lattice_masks",
    "lattice_precision",
    "correlated"
]


def main():
    if not __debug__:
        raise RuntimeError("These diagnostics use assert. Enable Python assertions.")
    for stem in STEMS:
        name = f"check_{stem}.py"
        recorded = ROOT / (stem.replace("_", "-") + "-results.txt")
        out = run([sys.executable, "-E", "-B", name], cwd=ROOT, text=True,
                  stdout=-1, check=True).stdout
        if out != recorded.read_text(encoding="utf-8"):
            raise RuntimeError(f"Output mismatch in {name}\n{out}")
        print(f"Verified {name}", flush=True)
    print(f"Matched all {len(STEMS)} finite diagnostic outputs.")


if __name__ == "__main__":
    main()
