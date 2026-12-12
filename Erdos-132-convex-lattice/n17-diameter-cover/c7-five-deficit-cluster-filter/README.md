# Quantitative collapsed-cluster filter for the 17-point five-deficit seven-cycle

**Scope.** A planar 17-point counterexample to Erdős–Pach #132 has eight distinct distances, each of the seven nondiameters occurring at least 18 times. Starting with the pure seven-core list of 98 ranked placements, the bounded verifier below leaves **59 necessary placements on 28 ranked words**. The rejection uses the distance frequencies of the *whole* 17-point set; the 98 list remains the correct pure-core scope. No surviving placement is asserted realizable.

## Verify each nominal regular anchor set

For a ranked word and assignment of exact distance labels, take \(m=3\) or \(m=5\). Enumerate nondecreasing assignments of base virtual angles \(0\) or \(\pi/m\) to the five old levels. Keep only the assignments giving a multiplicity-weighted total of \(\pi\). The three-edge chord outputs are prescribed by their input bases: if either input is zero, the output is \(\pi/3\). When both inputs are nonzero, the output is zero for \(m=3\), and \(\pi/5\) for \(m=5\). These follow directly from the same \(F\) formula used in the interval checker. If any output base is inconsistent across label occurrences or with an old level, skip this nominal assignment altogether.

Write \(z=e^{-i\pi/m}\). The seven nominal directed edges are \((-1)^j z^{k_j}\), where \(k_j\) is the number of nonzero base turns in the first \(j\) slots. Calculate all their cumulative positions as exact integer vectors reduced by \(\Phi_6=z^2-z+1\) or \(\Phi_{10}=z^4-z^3+z^2-z+1\). Check that the final cumulative sum is zero and that the set of distinct nominal positions **equals** the set obtained by the regular unit diameter star with \(m\) vertices, or its reflection. These equality checks include all required anchors and cannot mistake closure alone for a regular polygon.

At each surviving nominal assignment the checker counts the labels based at zero, and checks that the [quantitative cluster theorem](../c7-quantitative-cluster/README.md) covers the count. The count test uses at most four short levels for a triangle and three for a pentagon. It independently evaluates cluster capacities \(1,3,5,7,9\) and the maximizing convex sum of within-cluster pair counts, allocating the remaining points to clusters up to capacity after giving each nominal cluster one point.

## Check every box before using the theorem

The old and novel virtual angles still lie in outward integer-rational boxes normalized by \(\pi\), on the grid with denominator \(D=15\cdot2^{24}\). The nominal \(\pi/3\) and \(\pi/5\) are exact grid points. Let \(g\) be the largest absolute difference between any endpoint and its corresponding nominal coordinate in grid units. A box is removed by the cluster theorem only if \(21000g\le D\). This certifies that *every* candidate in the box meets the normalized \(1/21000\) angle tolerance. A sampled almost-collapsed geometry or the first unresolved box of a row is not used as a substitute.

The standalone checker starts with the exact 98-key list from the [pure-core quadratic cone proof](../c7-five-deficit-small-angle-cones/README.md), compares its SHA-256 digest, and applies the previous pure-core cuts with the added cluster condition, at a budget of 800 boxes and depth 32 per profile. It visits 20,128 boxes and eliminates 39 of the 98 placements; that improvement includes both the cluster gate and the larger finite box workload. The retained gaps 2 through 5 have counts \(3,24,13,19\). Pass --profiles to print the canonical exact list.

The canonical residual list SHA-256 is `216395b3fe23bdf6a240d5d23cd1fb992e9363dfe336d0aa62eaac9dead6ca2a`.
