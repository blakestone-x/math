# Literal unrooted parity tree nonisomorphism

Companion to the [universal tree deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md) and sibling `LeanRootedNonisomorphism`.

`parity_simple_noniso (M) (hM : 4≤M) : ¬Nonempty (actualParitySimpleGraph M true ≃g actualParitySimpleGraph M false)` is the literal unrooted finite simple graph nonisomorphism theorem, with Mathlib graph isomorphism. The proof uses actual adjacency neighbor-count cardinalities, not an assumed root-preserving isomorphism: the top center has degree the parity copy count, at least choose(M,2), greater than max(M,4)+1 for M≥4; every off-center vertex in either parity graph has degree at most max(M,4)+1. Any graph isomorphism must therefore send the center to the center. The earlier actual rooted nonisomorphism then gives the contradiction.

Together with siblings `LeanLiteralPolynomialHistogram`, `LeanActualTrees`, and the earlier exact order theorem, this establishes the actual finite nonisomorphic tree pair at every deletion order k by selecting M≥max(4,k+1). The typical exponential-fiber analytic result and ambient substitution remain separate.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; eight exact sibling manifests, 400 dependency source reports, and 17 matching source/fresh imports.
