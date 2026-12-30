# Verification

**Status:** two independent analytical reviews passed the full component concentration, boundary-trace stability, triple-distance variant, instability spectrum and weight corollary on December 30, 2026. The proof is analytical; no numerical evidence or Lean formalization is asserted.

## Reviewed points

- Direct source arXiv:2612.46718v1, Section 2.1(4), W1–W3, source marked relocation condition and distinct-copy pair identifications. Source Theorem 1.2 and Lemma 3.4 give the exact active extremizer set and nonempty marked-zero sets. Source Theorems 1.3 and 1.4 provide the individual stability dependency and already-known gluing counterexample.
- Independent derivations of both component concentration inequalities and the faster squared L2 off-component bound. Weighted constants and finite-gap activity threshold checked.
- Uniform all-scale pointwise estimate from source (2.4), (2.6), (2.7), (2.12). All exponents are positive; no hidden dilation symmetry.
- Dominant-branch approximation and off-branch mark controls, including arbitrary continuous quotient functions of either sign.
- Necessity via truncating exact component extremizers. Nash optimality forces relative mass and energy losses to vanish. The normal-contraction argument controls the energy of the removed function without assuming an additional strong-locality identity.
- Exact energy distance in the ambient direct sum, including comparison tuples that do not themselves satisfy gluing continuity. Different component extremizers are orthogonal; distance to a fixed subset is Lipschitz without assuming existence of nearest points.
- Full spectrum identity, maximum-index formula, and weight invariance. The zero-trace sets and all decreasing suprema are nonempty by source relocation.
- Triple-norm criterion independently verified as distinct from the energy-only assertion.

## Prior-art and repository overlap

The primary source's existence, sharp constant formula, extremizer classification, single-component stability and counterexample are prior, as is its mass-square inequality (2.20). Classic Euclidean Nash inequality and related metric-graph variational work are acknowledged; no corresponding novelty is asserted.

The actual canonical repository main at commit `68fc4664404b26e6f3c47fb4644050` was checked using recursive relevant trees plus the exact Kelvin research, top-result and lane indexes. No matching Ji–Sheng source or theorem was located. Targeted rolling ninety-day and older primary/registry searches (including AIxiv, Omega and EulerSolve) found the direct source and adjacent older work but no exact boundary-trace criterion or instability spectrum. This is not exhaustive priority certification.

No assertion of external acceptance, first discovery, formal verification or applicability outside the precise source class is made.

