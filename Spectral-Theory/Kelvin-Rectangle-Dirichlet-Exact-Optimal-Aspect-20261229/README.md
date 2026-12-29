# Exact higher-index Dirichlet eigenvalue ratios and optimal rectangle shapes

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact Python certificate](verify_author.py) · [Independent JavaScript certificate](verify_independent.js) · [Executed output](exact-output.txt)

**Internally independently audited sharp theorem for every index.** Let λ₁≤λ₂≤… be Dirichlet Laplacian eigenvalues, with multiplicity. For every positive integer m, the exact maximum over planar rectangles R is

```
max_R λ_(2m)(R)/λ_m(R) = (16m²−1)/(7m²−1).
```

The unique optimizing rectangle up to similarity and exchange of sides has long-to-short side ratio √((4m²−1)/3). Thus the sharp uniform all-index constant is 5/2 (square and m=1 only), while the sharp shape-uniform large-index limit is 16/7; fixed rectangle shape instead gives limit 2.

For finite or countable disjoint unions of open rectangles with finite total area, the ratio is at most 5/2, sharp at every fixed index (m identical squares attain it). The individual-rectangle formula does not extend to arbitrary unions, and full union equality classification is not claimed.

Proof: exact optimization in the one-transverse-mode regime, two separate analytic thin-regime arguments, rigorous uniform area/profile bound for the thick regime, and finite exhaustive integer/rational interval and arrangement certificates. All thick-regime shapes and eigenvalue multiplicities are covered, not just sampled aspects.

This gives an exact answer in a restricted geometric class after the general higher-index conjecture was disproved by He–Tang–Zhang. It does not settle the nonrectangular convex-domain class.

Two independent full mathematical reviews and two different exact arithmetic procedures passed. Root ran both published scripts from their exact contents. No definitive historical priority, external referee acceptance or formal Lean proof claimed.
