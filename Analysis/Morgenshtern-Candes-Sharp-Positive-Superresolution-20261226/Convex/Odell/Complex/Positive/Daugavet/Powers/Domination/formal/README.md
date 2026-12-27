# Conditional parts of the ordered-product proof in Lean

**27 December 2026** · [Paper proof](../ordered.tex) · [Rebuild](check.sh) · [Receipt](receipt.txt)

* [Telescope.lean](Telescope.lean) checks the reversed-prefix contraction and both quadratic form estimates on test vectors, for every finite length. The one-step energy inequalities and the contraction of the adjoints are hypotheses. The maps need no linearity for this implication. For the right square sum take u to be the right factors, v the left factors, ua and va their adjoints, y the inserted operator and ya its adjoint. The composed pull is exactly the transformed input, and the other pull is its adjoint by the usual operator identities.
* [Average.lean](Average.lean) proves the splitting identity for a sum of arbitrary readings of the prefix, current letter and suffix under product weights. The alphabet is any finite type, including a possible blank. Past and future weights factor independently for every length. In the article take zero readings at blanks and use the mixed polynomial reading at each nonblank position. The theorem works even for arbitrary complex weights.

These are partial checks of Theorem 9. The operator identities identifying these hypotheses with the particular projection and damping maps, the analytic perturbation and absorption bounds, and the rest of the manuscript are paper arguments.

The build used Lean 4.37.1 and mathlib4 commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf with its dependencies and built modules. The two files import the inner product space basics and the ring and linear arithmetic tactics, transitively via Telescope. From this directory run

```bash
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script builds both modules in a fresh directory with warnings fatal and audits five theorem dependencies. All use only propext, Classical.choice and Quot.sound.
