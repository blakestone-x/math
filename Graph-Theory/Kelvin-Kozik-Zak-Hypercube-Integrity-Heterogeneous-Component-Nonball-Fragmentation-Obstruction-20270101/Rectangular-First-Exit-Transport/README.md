# Separated product rectangles: first-exit transport and a Hamming fragmentation obstruction

For pairwise categorical Hamming-distance-at-least-two product rectangles of masses αᵢ under any finite product probability measure, we prove the exact inequality Σᵢ αᵢ(2−αᵢ) ≤ 1. More generally, any set containing all external Hamming boundaries has mass at least Σᵢ αᵢ(1−αᵢ). The proof constructs explicit first-exit transport with pointwise incoming density at most one.

Consequently, in a Hamming graph of arbitrary finite factor orders, one exact inscribed product rectangle per surviving component can cover at most 1/(2−a) of the entire graph, where a is the maximum surviving component mass. At least half of the surviving mass escapes such covers in asymptotically small-integrity fragmentation. The limiting packing bound is sharp by the classical parity construction, explicitly credited to the adjacent DNF literature.

**Scope:** No general integrity lower bound for unbounded alphabets, no approximate-core claim, no several-rectangle-per-component claim, and no novelty claim on the simple binary half-packing special case. This is a distinct structural companion to the nonball fragmentation result.

Files: `paper.tex`, `paper.pdf`, `README.md`, `VERIFICATION.md`, `checker.py`, and `checker-output.txt`.


## Lean 4.37.1 component verification

[Eight named declarations](Lean-Local-Capacity/README.md) verify the coordinate-conflict lemma and exact integer-scaled stick-breaking capacity. Two clean independent reruns matched all eight standard-axiom reports; the probability transport construction and graph theorem itself are not formalized.
