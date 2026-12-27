# Quasianalyticity and exact representations of Euclidean balls

**27 December 2026 · proposed theorem for independent evaluation**

[22-page manuscript](paper.pdf) · [Editable source](paper.tex) · [Research handoff](HANDOFF.md) · [Second construction](reviews/universal-plane-blind.md) · [Partial Lean verification](formal/README.md) · [Scalar predecessor](../README.md)

## Size and recursive constructions

[Proposition 17 and Corollary 18](pricing-lower.tex) give the matching width dependence for the auxiliary constraints in one orientation. If the normalized transverse width is β, fixed and small, the optimal count is between d to the powers 1 + bβ² and 1 + Cβ², for sufficiently large transverse dimension d. This restriction concerns the fixed parabolic construction with an independent auxiliary system. It does not lower-bound arbitrary exact lifts.

A [separate paper](Compression/README.md) proposes \(\exp(Cn^{1/3}(\log(2n))^{2/3})\) copies for a suitably chosen plane, with either real or complex linear maps. [Theorem 12](tangent.tex) rules out a fixed intermediate space that can produce its own two-fold Euclidean sum using a finite maximum product, even when the strictly convex starting factors have zero curvature at some points. [Corollary 15](tangent.tex) bounds the number of saturated blocks at **every** unit lift. [Proposition 16](pricing.tex) reduces the cost of each individual orientation in the parabolic construction to a polynomial. See the [correction to the previous research plan](HANDOFF.md).

## Two classes can succeed together

[Theorem 9](mixtures.tex) gives an exact criterion for finitely many prescribed weights. Write \(R_k=\max_i m_k^{(i)}/m_{k-1}^{(i)}\). Planes from the given classes can jointly produce all finite Euclidean dimensions if and only if \(\sum_{k\ge1}1/(kR_k)<\infty\). In particular **two quasianalytic classes can work together while each fails separately**. The proof divides a radial function into Fourier series belonging to the prescribed classes and averages two-dimensional sections with a shared coordinate. [A second proof](reviews/integral-proof.md) uses the minimum of the associated functions.

## The geometric question

Can you describe a high-dimensional Euclidean ball by taking a product of smaller balls, cutting it by linear equations through the center and projecting linearly? Require the result exactly. The answer depends sharply on how smooth the smaller balls are in the sense of bounds on derivatives of every order.

**Analytic balls cannot do it.** Even a product of a million ordinary three-dimensional balls cannot produce a four-dimensional Euclidean ball this way. More generally, for a finite model in the same quasianalytic class, every factor of dimension below the target dimension can be deleted simultaneously. This holds for a general target as long as its norm or dual norm has the same regularity.

**One fixed smooth plane can do it in every finite dimension.** Its boundary can have positive curvature and the norm can be as close to Euclidean through two derivatives as desired. Both the norm and its dual can satisfy every Gevrey order above one at the same time. The construction uses at most \(C^n\) factors in dimension \(n\). It works for real spaces and for complex spaces with complex linear equations.

## The exact threshold

For a positive logarithmically convex weight \(m\), bound derivatives divided by their multi-index factorials on compact subsets off zero by \(AB^k m_k\) at order \(k\). The three conditions of Theorem 1 are equivalent.

1. \(\sum_{k\ge0}m_k/((k+1)m_{k+1})<\infty\). This is nonquasianalyticity by the classical Denjoy–Carleman theorem.
2. One plane with norm and dual norm in the class produces every finite Euclidean dimension by taking finite maximum products and isometric subquotients.
3. At least one Euclidean ball of dimension at least two is obtainable from finitely many factors of strictly smaller dimensions, each with norm or dual norm in the class.

A quasianalytic function is determined locally by all its derivatives at a point. For the obstruction, a supporting measurement forces a unique tuple of points of smaller spheres, up to simultaneous rotation. The first smooth center of a resolution that meets this tuple would have to map onto the target space of lines with odd degree at a regular value. Deforming that map into a smaller space of lines rules this out. [Degree argument](resolution.tex) · [Application and nonattainment](certificates.tex)

For the construction, a tiny parabolic portion of the plane's ball charges exactly a sum of squares. Linear constraints let large coordinates leave that portion while preserving equality on a neighborhood of the selected direction. Finitely many rotations suffice. [Explicit construction](construction.tex) · [Simultaneous classes](simultaneous.tex) · [Real proof and scope relative to cone lifts](discussion.tex)

These results concern fixed-radius balls and homogeneous linear equations. Usual second-order cone lifts permit variable radii. [Internal reviews](reviews) and [exact checks](checks.txt) accompany the proofs. Specialist review and worldwide priority remain open.
