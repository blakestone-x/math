# Degree-twenty universal edge-labeling upper bound

An explicit positive integer edge labeling for every finite simple graph, fixed before any orientation, with maximum label bounded by a degree-20 polynomial in maximum degree. Uses square-graph vertex colors and five symmetric mixed-radix digits; equal incoming sums would force the incoming neighbors to have exactly the opposite endpoint's color, contradicting the common edge's orientation.

This is an improvement of the known affirmative answer to Ahadi–Dehghan–Saghafian Problem 1 / MathOverflow 169045, **not** a first solution. The Dec5 2026 accepted Lean proof (Open Math Agents PR174230, julianibarz) gives degree 36. The Dec11 merged product-moment proof (bufoproover batch PR195644, exact immutable blob 91937edbf6893ee90e5811a433230fecf0c176c3) gives degree 30. The proof here uses five direct moment digits to reduce that explicit degree to 20, and O(n^12) for complete graphs. No optimal exponent claimed.

Run the included dependency-free BigInt diagnostic with `node checker.js`. See VERIFICATION.md for exact totals and independent reviews. The whole present theorem is not claimed Lean-formalized.

## Stronger frugal-prime moment companion

The [new companion](frugal-README.md) improves this degree-20 bound to an upper bound of Δ^(11+o(1)), by combining a linear frugal-color palette, prime count recovery and variance-adaptive secondary digit packing. In particular a uniform degree-12 polynomial follows. [PDF](frugal-paper.pdf) · [TeX](frugal-paper.tex) · [verification](frugal-VERIFICATION.md). No first-solve or optimality claim.
