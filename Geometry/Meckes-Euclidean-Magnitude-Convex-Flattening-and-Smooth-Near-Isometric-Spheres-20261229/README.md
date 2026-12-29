# Magnitude discontinuity even for smooth near-isometric Euclidean spheres

**Status:** both theorem statements independently reconstructed by two internal mathematical auditors. Not formally verified in Lean or independently peer reviewed; priority provisional. Substantial AI assistance.

- In every ambient dimension n ≥ 3, smooth embedded radial graphs of a sphere can approach that sphere in both Hausdorff and Lipschitz distance, with strictly positive limiting lower magnitude gap. They retain sphere topology, Hausdorff dimension and affine dimension. For n ≥ 5 this can happen even for C²-convergent strictly convex hypersurfaces (boundaries, not bodies).
- In dimension n ≥ 5, flattening convex slabs to a compact convex hyperplane set with relative interior yields a strict positive magnitude gap. Oscillatory smooth near-isometric graphs above a flat compact set also yield a strict lower gap.
- The proof uses a Sobolev/RKHS variational formulation and an additional forced normal-trace condition caused by fine oscillations.

[Standalone manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Sphere proof](sphere-proof.md) · [Flat/slab proof](flat-proof.md) · [Audit](audit.md).

This strengthens specific Euclidean scopes of [Meckes Conjecture 10](https://arxiv.org/abs/1904.08923) and [Katsumasa–Roff–Yoshinaga Question 1.2](https://arxiv.org/abs/2501.08745); Pendyala already found general negative-type and non-Euclidean convex counterexamples in [arXiv:2610.13958](https://arxiv.org/abs/2610.13958). Prior Euclidean sphere-shell examples change topology/dimension, and He WRS-P005035 treats continuity in the convex/full or fixed-affine-dimension scope. No first broad disproof, n=2 result, full-dimensional convex-body counterexample, actual magnitude limit for graphs, or optimal regularity claim.
