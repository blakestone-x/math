"""Reproduce the finite checks in the pinned-distance proof guide."""

from difflib import unified_diff
from pathlib import Path
from subprocess import PIPE, run
import sys


BASE = Path(__file__).resolve().parent
TOPICS = ("hypersurface-chords", "rational-actions",
          "shared-lifts", "one-sided-dynamics", "order-entropy", "power-density",
          "quantitative-pins", "quantitative-graphs", "lift-surfaces", "shared-orders",
          "one-coefficient", "projective-lengths", "fractional-fields", "rotation-scales",
          "twisted-angles", "operator-families", "low-prime-tests",
          "thin-steps", "middle-avoidance", "thin-grids", "radial-lists", "adaptive-digits", "digit-characters",
          "dyadic-sampler", "sampling-walk", "dilate-height", "rotation-spaces", "consecutive-heights",
          "sparse-tangents", "branching-shifts",
          "private-rows", "incident-directions", "coordinate-seeds", "ratio-samples",
          "tangent-rank", "modal-orders", "unit-sieve", "chord-quotients",
          "popular-powers", "step-intervals", "fraction-triples",
          "similar-squares", "scale-curves", "chord-lists", "angle-denominators",
          "block-matching", "local-scales", "scale-agreement", "local-heights",
          "length-fields", "angle-cells", "complex-circles", "sampled-rotations",
          "short-frames", "expanding-triangles", "random-pins", "effective-rank", "recursive-rank", "gaussian-localization",
          "cluster-rank", "affine-translates", "quadratic-rotations", "rotated-squares", "gaussian-steps",
          "real-shifts", "parabola", "translated-squares", "allocations", "boxes", "hinges", "profiles", "arcs", "unit-angles", "seed-pins", "pin-rank", "sampled-axes", "chord-triangles", "cross-grids",
          "owned-grids", "common-shifts", "effective-lines", "field-cosets",
          "step-heights", "shift-heights",
          "shift-incidences", "row-denominators", "cycles", "kernel-rectangles",
          "long-ears", "ear-lower", "light-rotations")


def main():
    for topic in TOPICS:
        script = "check_" + topic.replace("-", "_") + ".py"
        recorded = BASE / (topic + "-results.txt")
        # The profiles and cycles diagnostics import local geometry helpers.
        result = run([sys.executable, "-B", script], cwd=BASE, check=True,
                     stdout=PIPE, text=True, encoding="utf-8")
        expected = recorded.read_text(encoding="utf-8")
        if result.stdout != expected:
            raise SystemExit("".join(unified_diff(
                expected.splitlines(True), result.stdout.splitlines(True),
                fromfile=recorded.name, tofile=script)))
        print("PASS", script, flush=True)
    print("All finite checks reproduced. Proofs require separate review.")


if __name__ == "__main__":
    main()
