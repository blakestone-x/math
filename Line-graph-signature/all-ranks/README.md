# Big Math Research | 2026-12-12 | Checkpoint 01

**12 December 2026 · Follow-up.** A [second AI-assisted review](../phase-extension/README.md) examines the matching induction. The [companion note](../phase-extension/PHASES.md) extends the spectral argument to unit phases conditional on Theorem A and constructs nonsingular equality cases at every rank. External review remains pending.

[Read the proposed proof](proof.pdf) · [LaTeX](proof.tex) · [Matching census](census.txt) · [Boundary checks](boundary.txt) · [Exceptional case](exception.txt) · [Lower witnesses](witness.txt)

The manuscript is a candidate proof of Andrea and Marco Paone's line-graph signature conjecture (5.4). This draft has received no independent review or formal proof check. No priority claim is made. The project already had exact values through rank 89 and a construction at 90. The main extension here is the minimum-side argument for an acyclic matching at arbitrary order, on pages 4 and 5.

## Reproduce

Use a standard TeX Live installation with the Palatino math fonts, PGF/TikZ and the packages in proof.tex. The checkers require Python 3 and a C++17 compiler with GCC or Clang bit-counting builtins. No Python packages or data downloads are needed. Keep assertions enabled.

```sh
pdflatex -halt-on-error proof.tex
pdflatex -halt-on-error proof.tex
g++ -O3 -std=c++17 -Wall -Wextra -pedantic census.cpp -o census
./census 16 > recomputed.txt
diff -u census.txt recomputed.txt
python3 boundary.py
python3 exception.py
python3 witness.py
```

Expected output for each program is included in the corresponding text file. The full graph census can take several minutes. For a quick check use `./census 12`. The 12-vertex row should have 3,421 graphs, with 286 attaining equality.

## What the checks mean

- The census targets Theorem A on simple connected bridgeless graphs with degrees two and three. It does not assume a transfer in the manuscript. It directly searches selected vertex subsets for an induced forest admitting a perfect matching. Every subset of an acyclic matching is acyclic. An additional pair is therefore enough to distinguish equality from slack. The largest order supported by this implementation is 16.
- The boundary check covers the four distinct exterior vertices of the marked crossing. It tests every selection, every connectivity partition on selected vertices in the exterior forest, and every compatible use of the two shortcut edges. It ignores degree limits on the exterior, which only broadens the test. When dropping a port, all its old external connections among retained vertices are preserved for the cycle test, which is conservative.
- The exception check builds two copies of a bare eight-vertex side, verifies the cut is minimum by testing every subset of at most eight vertices, and checks both possible port choices with and without the switch. In the program q denotes the second port p-prime of the paper.
- The witness check constructs alternating pentagon and square chains and uses sparse rational elimination of the signless Laplacian minus twice the identity. It converts the resulting inertia to line-graph inertia and checks equality at ranks 1 through 100. This checks attainability only.

## Where the next run should try to break the proof

1. Reconstruct the induction from scratch, especially the case when both shortcuts are matched. Check whether connectivity among old vertices can invalidate the order of restoration. On page 5, check that every exceptional component after switching must touch the returned vertex.
2. Audit the passage from the charged path form to the matched subspace, including coincident branch ends and dependent equations. Verify both the original bridge and the split-vertex cases. Consider a formalization of the matching result before the spectral argument.
3. Search for prior work on the equivalent inequality for bridgeless subcubic graphs in terms of order and size. Check any independently published solution against the exact theorem statement.

A tempting approach that failed was to take an arbitrary neighbor of the first port and round up the subcubic matching theorem after three deletions. A residual K(2,3) costs one unit in the theorem's numerator and can defeat rounding when the side order is divisible by four. The switch on page 5 resolves that particular gap. A finite census alone cannot certify the induction.
