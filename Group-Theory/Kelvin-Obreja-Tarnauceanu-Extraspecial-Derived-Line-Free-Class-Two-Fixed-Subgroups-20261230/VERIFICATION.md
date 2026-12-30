# Verification

Two independent analytical reviews reconstructed the derived-line and relatively free classification arguments. The checks cover the class-two additive coordinates, all subgroup graph fibers, the symplectic and similitude constructions including p=3, the extraspecial exponent-p² fixed-coset lifting, the rank-three central dimension cases, and the rank-at-least-four exterior-square obstruction including the exceptional two-Jordan-block case. Source §1 and Winter’s Corollary 1 are credited; these are restricted classifications, not a solution for arbitrary groups.

Two independently formulated exact arithmetic checkers also pass at p=3:

```sh
node checker.js
# {"p":3,"subspaces":28,"GL3":11232,"validProjectionCentralPairs":471,"checks":471}
node independent-checker.js
# {"subspaces":28,"GL":11232,"pairs":471,"misses":0}
```

The first generates subspaces and computes exterior-square matrices explicitly; the second enumerates the lines/planes and computes the central fixed space via the dual determinant relation. The tested objects are admissible projection/central-space pairs, not every possible graph-lift function or arbitrary group. The latter graph maps are covered by the analytic lemma. All tests are finite exact residues modulo 3; no random or floating-point acceptance thresholds. The logarithm in the helper computing subspace dimension is rounded only on the exact cardinalities 1, 3, 9, 27.

The manuscript is a standalone analytic proof; no Lean/formal verification or external publication referee acceptance is asserted.

