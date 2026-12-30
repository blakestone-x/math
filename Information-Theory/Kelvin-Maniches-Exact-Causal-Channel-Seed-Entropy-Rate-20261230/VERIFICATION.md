# Verification

Two independent analytic checks reviewed the source definition, residual consistency, causal max-min recursion, adaptive policy mass conservation, finite nonnegative peeling, conditional Hoeffding bound, entropy right-endpoint integrals, constants, uniform-row refinement and monotonic excess corollary. No defect was found. The lower bound and excess monotonicity are classical path arguments already stated in the source.

The accompanying integer checker implements residual subtraction on every fixed input/output path with a common exact integer denominator. For binary horizons at most two, it also independently enumerates all deterministic response trees at every peeling step to verify the maximum feasible weight. It tests 24 fixtures up to horizon six, including deterministic rows, zero probabilities, nonuniform binary channels, and rectangular channels. Run with Python 3:

```sh
python check.py
```

Every exact path identity and finite residual mass check passes. Entropy comparisons are numerical diagnostics only; the proof of the inequality is analytic. On the source channel, the deterministic tie-breaking convention yields successive horizon seed supports 3, 8, 20, 46, 107, 241 for T=1..6, with entropies approximately 1.5, 2.75, 3.875, 4.93233, 6.00053, 7.02494 bits. This is not a certificate of the finite-horizon optimum.

The separate author implementation `node check-author.js` was independently replayed: 15 fixtures, 29,564 exact terminal path checks and 1,088 relative-atom lower-bound checks passed, including W₀ through horizon seven (539 atoms, diagnostic entropy 8.04306 bits). JavaScript arithmetic is exact for these retained integer fixtures; entropy calculations use floating-point.

The source's latest v2 statement was directly checked. Recent and older literature searches found substantial ordinary-coupling predecessors; these are explicitly cited. No exact prior solution for the same precommitted causal input-prefix model was identified. This is a provisional priority assessment, not an external review or exhaustive guarantee.
