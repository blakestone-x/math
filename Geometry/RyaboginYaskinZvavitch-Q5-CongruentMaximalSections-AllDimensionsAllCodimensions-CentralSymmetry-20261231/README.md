# Congruent maximal sections force a ball (all dimensions and codimensions)

Complete affirmative answer to [Ryabogin–Yaskin–Zvavitch, Question 5 (2013)](https://www.math.kent.edu/~ryabogin/RYZ.pdf), which asks about congruent maximal hyperplane sections of a convex body.

The theorem holds in every ambient dimension and more broadly for every proper section dimension:

- **k = 1:** all maximal chord lengths are equal exactly for bodies of constant width.
- **2 ≤ k < d:** congruence of maximal k-sections in every direction forces a Euclidean ball.
- **3 ≤ k < d:** central symmetry of maximal sections is itself equivalent to central symmetry of the full body. Similarity rather than congruence still forces a ball; affine equivalence forces central symmetry, with the residual ellipsoid question belonging to the classical Banach conjecture.
- **Stability:** approximate section symmetry at Hausdorff scale εD (D = ambient diameter) yields ambient reflection error at most D(ε + √(2ε+ε²)) about the midpoint of any diameter.

No strict convexity, smoothness, fixed offset or unique maximizer is required. Only one maximizing slice per direction needs the stated property.

The proof combines the established [Makai–Vrećica–Živaljević maximal transversal theorem](https://doi.org/10.1007/s004540010070), Theorem 6 and its prescribed-plane consequence, and [Montejano's complete-turning symmetry theorem](https://doi.org/10.4171/8ECM/24), Sections 3.1–3.2. The new geometric step uses a maximal section through a diameter pair and any third point to force the common center of symmetry. The older complete-turning, planar disk, central-section similarity and Radon injectivity results are explicitly credited.

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)
