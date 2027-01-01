# Lean formalization of the interlace affine evaluations and proxy rank mechanism

Source: [Bläser–Hoffmann interlace manuscript](https://github.com/blakestone-x/math/tree/8c91e6774343cd21214ec724ec5858dfb28e72b5/Theoretical-Computer-Science/BlaserHoffmann-InterlacePolynomial-CompleteAlgebraicPointDichotomy-LoopedRankParityProxyGadgets-20270101), §§4.1, 5 (rank update), 6 (isolated affine evaluations). The formal matrix model is over the exact field ZMod 2, with arbitrary finite vertex types and literal principal submatrix ranks.

- `InterlaceGF2.interlaceQ_zero_negone` is the full affine character formula at (0,-1) for arbitrary finite binary adjacency.
- `InterlaceGF2.interlaceQ_two_negone` is the full affine character formula at (2,-1), for arbitrary symmetric binary adjacency including arbitrary loops. The proof gives exact weighted cancellation, diagonal-in-range, and diagonal/rank parity.
- `InterlaceGF2.alternating_rank_even` proves even rank of arbitrary symmetric zero-diagonal binary matrices by counting cyclically permuted ordered pairs of bilinear product 1; the order-three rotation has no fixed points.
- `InterlaceGF2.update_rank_eta_zero`, `update_rank_eta_one`, and `update_rank_outside` give general literal rank-one update formulas via kernel equivalence.
- `InterlaceGF2.block_rank_eta_zero`, `block_rank_eta_one`, `block_rank_outside` prove all three rank proxy identities of (4.1), even for arbitrary attaching vector e and arbitrary C. The looped result is stated without truncated natural subtraction as rank(block)+1=rank(D)+rank(proxy). The proxy is a literal one-coordinate matrix block, not a hand-entered rank.

The package does not formalize the complete algebraic-point complexity dichotomy, all interpolation gadgets, graph reliability reduction, complexity-class transfers, or the polynomial-time evaluation algorithm. Its scope is the actual affine and rank statements above. The paper's congruence-based block proof is replaced by direct explicit kernel equivalences.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; with those dependencies built, run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The build checks the manifest and compares 57 theorem axiom reports from source with 57 reports from an independent import of the generated oleans. The whitelist is standard axioms only.
