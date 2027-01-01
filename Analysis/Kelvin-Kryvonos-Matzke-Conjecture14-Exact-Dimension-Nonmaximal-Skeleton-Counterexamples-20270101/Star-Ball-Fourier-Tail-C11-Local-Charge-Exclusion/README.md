# Star-ball Fourier-energy regularity and local smooth charge exclusion

Two distinct general theorems extending the [affine-plane mass exclusion](https://github.com/blakestone-x/math/tree/d9e4ae121e070a47477da92b0498c51c74b299df/Analysis/Kelvin-Kryvonos-Matzke-Conjecture14-Exact-Dimension-Nonmaximal-Skeleton-Counterexamples-20270101/No-Lower-Face-Mass-Global-Top-Stratum-Absolute-Continuity) and exact polytope dimension result (immutable #1212, 9b650dceff2f04eb56e501df2e71a1758dd078bc).

1. **Global inward-ball geometry.** If a compact constraint is star-shaped with respect to an interior ball (in particular any convex body), its positive s-Riesz equilibrium, 0<s<d, has weighted Fourier-energy tail O(R⁻¹). It therefore has finite t-energy for every 0<t<min(s+1,d); it annihilates all Borel sets of smaller Hausdorff dimension. Pair correlation is O(r^(s+1)) for s<d−1, O(r^d(1+|log r|)) for s=d−1, O(r^d) for s>d−1. It belongs to H^β for β<(s+1−d)/2, giving an L² density when s>d−1. Sharp one-order exponent at the positive integer skeletal endpoints on convex polytopes, including the classical Newtonian ball. No pointwise uniform Frostman claim.
2. **Local convex thickening.** On any compact constraint, a C^{1,1} embedded j-dimensional manifold patch that is entirely contained in some full-dimensional convex subset of the constraint has zero equilibrium mass when j<d and j<s+1. Arbitrary other mass may accumulate near the patch. The proof uses normal displacement, random jitter, projected measure differentiation and record scales.

These hypotheses are different: global star-ball geometry is unnecessary in theorem 2, but theorem 1 gives a stronger conclusion about arbitrary sets of smaller dimension. Neither includes arbitrary nonconvex global regularity or general rectifiable patches, and neither treats the logarithmic exponent.

Build: pdflatex twice or latexmk -pdf.

