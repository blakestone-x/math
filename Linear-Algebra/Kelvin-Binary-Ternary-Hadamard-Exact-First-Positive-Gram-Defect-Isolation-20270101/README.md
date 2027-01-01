# Exact first positive Gram defect for binary and ternary Hadamard matrices

For square sign matrices at every order divisible by four (n≥4), the first possible nonzero sum of squared unordered row-pair inner products is at least 4(n−1); equality holds precisely after changing a single entry of a Hadamard matrix. For square cube-root matrices at every order divisible by three (n≥3), the corresponding threshold is 3(n−1), with the same exact equality classification relative to a level-three Butson Hadamard matrix.

The proof combines phase-product partitions, a localized Gram intertwining estimate, and codimension-one completion. For binary matrices this gives the exact second-largest odd 2×2 rectangle count at every existing Hadamard order; the largest count was previously known. The proof does not assert Hadamard existence, a second determinant maximum, or an arbitrary-root threshold.

Two independent internal mathematical reviews passed. Exact integer diagnostic programs and outputs corroborate the proof but are not machine formalization. Prior completion and maximal rectangle/minor-count results are credited in the paper; no absolute priority or external acceptance claim.


[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)

Run `node even-check.js` and `node ternary-check.js` to reproduce the exact diagnostics; recorded outputs are supplied beside both checkers.
