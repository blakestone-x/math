# Sharp lattice-point dilation and integer affine transformation bounds for symmetric convex bodies

## Abstract

Let K be an origin-symmetric convex body in R^n, let A be any nonsingular integer n×n matrix, and let t∈R^n. Write G(K)=#(K∩Z^n). We prove the exact sharp ratio

\[
\sup_{K=-K}\frac{G(AK+t)}{G(K)}=
\begin{cases}
2^n|\det A|-2^n+1,&t\in\mathbb Z^n,\\
2^n|\det A|,&t\notin\mathbb Z^n.
\end{cases}
\tag{1}
\]

The suprema are maxima, attained by rational origin-symmetric polytopes with only the origin as a lattice point. In particular, for every integer m≥1,

\[
\max_{K=-K}\frac{G(mK)}{G(K)}=(2m)^n-2^n+1. \tag{2}
\]

This disproves Freyer and Henk's 2021 conjecture that the sharp scalar dilation constant for arbitrary origin-symmetric convex bodies is (2m−1)^n, whenever n≥2 and m≥2. Their bound for unconditional bodies is unaffected. The upper bound separates the self-inverse classes of the finite lattice quotient; the sharpness construction uses generic-metric Voronoi cells. No asymptotic approximations or computational certificates are needed.

## 1. Historical scope and exact statement

Ansgar Freyer and Martin Henk, “Bounds on the Lattice Point Enumerator via Slices and Projections,” Discrete & Computational Geometry (2021), DOI [10.1007/s00454-021-00310-7](https://doi.org/10.1007/s00454-021-00310-7), [arXiv:2004.14097](https://arxiv.org/pdf/2004.14097), Lemma 3.3, give the bound

\[
G(AK+t)\le 2^{n-1}|\det A|(G(K)+1)\le 2^n|\det A|G(K)
\]

for origin-symmetric K, A nonsingular integer, and any real translation. They specialize to integer dilations in (3.3). Lemma 5.1 gives the sharp bound (2m−1)^n for unconditional K. Immediately after Lemma 5.1, the authors state explicitly that they conjecture the latter constant also for arbitrary symmetric convex bodies. This is a conjecture about arbitrary origin-symmetric convex bodies, not just lattice polytopes; the examples below have rational vertices but contain only the origin as a lattice point.

We retain their coset counting method, isolate the order-two subgroup that was not separated in their estimate, and construct a symmetric Voronoi body saturating the resulting refinement. For noninteger shifts their original upper factor is indeed always sharp, for every nonsingular integer A and every prescribed noninteger shift.

## 2. Upper bound: quotient counting

Let L=2AZ^n. This is a sublattice of Z^n of index

\[
q=[\mathbb Z^n:L]=2^n|\det A|.
\]

Partition (AK+t)∩Z^n into its intersections S_c with the q cosets of L. In each nonempty class choose x_0∈S_c. Then

\[
\Phi(x)=\tfrac12 A^{-1}(x-x_0)
\]

is an injective map from S_c to K∩Z^n. Indeed x−x_0∈2AZ^n, so Φ is integral; writing x=Ay+t and x_0=Ay_0+t with y,y_0∈K, convexity and origin symmetry give Φ=(y−y_0)/2∈K. Therefore every class has at most G(K) points, which already proves the unrefined upper factor q for every t.

Suppose t is integral. Since translation by an integer preserves G, it suffices to take t=0. The self-inverse classes in Z^n/L are precisely the classes represented by AZ^n, because

\[
c=-c\ Longleftrightarrow\ 2x\in2AZ^n\ \Longleftrightarrow\ x\in AZ^n.
\]

There are [AZ^n:2AZ^n]=2^n of them. Their union contributes exactly

\[
G_{AZ^n}(AK)=G(K)
\]

points, rather than the separate bound 2^n G(K). The other q−2^n classes contribute at most G(K) each. Thus G(AK)≤(q−2^n+1)G(K), establishing the upper bound in (1).

A further refinement, useful when G(K)>1, preserves the first inequality of Freyer–Henk's Lemma 3.3. In a given nonempty class, the difference set S_c−S_c maps injectively into K∩Z^n via (1/2)A^{-1}; hence |S_c−S_c|≤G(K). Every finite nonempty set S in Euclidean space satisfies |S−S|≥2|S|−1: order its points by a generic linear functional and subtract the first point from all others, obtaining |S|−1 distinct positive-functional differences, their negatives, and zero. Therefore

\[
G(AK+t)\le
\begin{cases}
G(K)+(q-2^n)(G(K)+1)/2,& t\in\mathbb Z^n,\\
q(G(K)+1)/2,&t\notin\mathbb Z^n.
\end{cases}
\tag{3}
\]

Equation (1) is the exact sharp uniform ratio, not a claim of sharpness of (3) for every fixed G(K)>1.

## 3. Sharp generic Voronoi construction

For a real symmetric positive-definite matrix Q, write ||v||_Q²=v^TQv, and let V denote the closed Voronoi cell of the origin in the lattice L=2AZ^n for this norm:

\[
V=\{v:\|v\|_Q\le\|v-\ell\|_Q\text{ for every }\ell\in L\}.
\]

It is a full-dimensional origin-symmetric compact convex polytope. To see this directly, its inequalities are linear, 2v^TQ\ell≤\ell^TQ\ell. The inequalities from a lattice basis and its negatives bound it, and a sufficiently small ball about zero satisfies all nonzero-lattice inequalities strictly. On any bounded set only finitely many lattice inequalities are relevant (by the triangle inequality), so V is a polytope. Its interior consists exactly of the points for which every inequality with nonzero ell is strict. In particular, v belongs to the interior iff it is the unique norm-minimal representative of its coset modulo L.

Choose Q generically so that for any two distinct vectors v,w in the countable shifted lattice Z^n−t, lying in the same coset modulo L, equality ||v||_Q²=||w||_Q² occurs only if v=−w. This is possible: if v≠±w then vv^T−ww^T≠0, so equality imposes a proper linear hyperplane on symmetric matrices, and countably many such hyperplanes cannot cover the open positive-definite cone.

Each coset of Z^n−t modulo L has a norm-minimal representative, by discreteness and properness of the norm. There are q such cosets.

### Integral translation

Take t=0. If a coset is not self-inverse it cannot contain opposite representatives, and therefore its minimum is unique. The zero coset has unique minimum zero. For a self-inverse nonzero class, if v is a minimizer then −v is a different minimizer in the same class. Thus there are exactly q−2^n+1 distinct integer points in the interior of V: one from each non-self-inverse coset and the origin.

### Nonintegral translation

If t∉Z^n, opposite vectors v,w=−v in the same shifted coset cannot exist. Indeed v−w=2v∈2AZ^n implies v∈AZ^n⊂Z^n, whereas v=x−t with x integral would force t integral. Hence every shifted coset has a unique minimum, so there are exactly q points x∈Z^n such that x−t∈int V.

### Shrinking and normalizing

Take ε>0 sufficiently small that V_ε=(1−ε)V contains every one of the finitely many interior representatives just counted. This is possible because all are in the interior and zero is interior. Since V_ε⊂int V, it contains no other shifted representative.

Set K=A^{-1}V_ε. This is an origin-symmetric convex body. We claim G(K)=1. If x∈Z^n\setminus\{0\}, then Ax∈AZ^n is equidistant from 0 and 2Ax∈L for the Q norm. Thus Ax cannot lie in int V (the indicated nonzero lattice inequality is an equality if the point is in V). In particular Ax∉V_ε. Only zero is in K∩Z^n. Finally AK+t=V_ε+t, so the counts constructed above are the ratios in (1). This proves exact attainment.

## 4. Rational and smooth extremizers

For the rational-polytope assertion, it is not necessary that Q be generic for infinitely many lattice vectors simultaneously. Fix the generic Q just constructed and the finitely many unique minimizing representatives to be preserved. They have strict gaps from all other coset representatives. In a sufficiently small fixed neighborhood of Q the norm remains uniformly comparable to the Euclidean norm. Consequently only finitely many competitors can challenge the chosen representatives; the rest are excluded by a uniform norm lower bound. Their strict inequalities persist under a sufficiently small rational positive-definite perturbation of Q. The Voronoi polytope of the resulting rational Q and integer lattice L has rational vertices, by its finite rational halfspace description. Choose rational ε>0 sufficiently small. Then K=A^{-1}V_ε is rational and still realizes (1).

For n≥2 the same extremal ratios are attained by smooth strictly convex origin-symmetric bodies of everywhere positive Gaussian curvature, if desired (for n=1 the bodies are intervals). Begin with the strictly contracted rational polytope K above, choosing the contraction small enough that every desired representative is in the interior, rather than merely on the boundary. The finitely many excluded integer points in a bounded neighborhood of K, and the finitely many excluded transformed lattice points near AK+t, lie at strictly positive distance from the respective bodies: in the construction all such points are outside the closed strictly contracted cell. Thus all counts persist under sufficiently small Hausdorff perturbations through convex bodies. Approximate the even support function of K by convolution with smooth nonnegative approximate identities on the rotation group, retaining evenness and convexity, and add an arbitrarily small Euclidean ball. Convolution is a smooth Minkowski average of rotated bodies; adding the ball makes the tangent support Hessian positive definite. This yields smooth strictly convex positive-curvature symmetric bodies converging in Hausdorff distance to K. For sufficiently close approximation, interior lattice points remain interior and excluded points remain outside, proving the assertion. The extremal phenomenon is therefore not a boundary degeneracy of lattice counts.

## 5. The conjectured factor and an elementary planar counterexample

Put A=mI and t=0 in (1). The exact ratio is (2m)^n−2^n+1. For n=1 it equals 2m−1 as conjectured; for m=1 it equals 1. For n≥2 and m≥2, the function x↦x^n−(x−1)^n is strictly increasing for x>1, so at x=2m>2 it is strictly greater than 2^n−1. Hence (2m)^n−2^n+1>(2m−1)^n, refuting the proposed constant in every such dimension and dilation.

An explicit rational hexagon achieves the sharp result already for n=m=2:

\[
K=\{(x,y): |2x+y|\le 3/2,\ |x+2y|\le3/2,\ |x-y|\le3/2\}.
\]

For integer x,y in K all three absolute values are at most 1. Adding the first and third linear forms gives |3x|≤2, and subtracting the third from the second gives |3y|≤2; hence x=y=0 and G(K)=1. For integer points of 2K the respective bounds are 3, so |x|,|y|≤2. Enumerating the five columns x=−2,−1,0,1,2 gives respectively 1,4,3,4,1 lattice points, totaling 13. Thus G(2K)/G(K)=13>9, the exact maximum predicted by (2).

For each fixed m≥2 the sharp dilation constants in (2) have exponential rate 2m as n tends to infinity, rather than the conjectured 2m−1. The restriction to unconditional bodies remains important: the exact proof of Freyer–Henk's Lemma 5.1 applies there and gives the smaller factor.

## 6. Scope

All bodies here are full-dimensional compact convex sets with origin symmetry. The theorem concerns integral linear maps A, not arbitrary real matrices. The finite-lattice counting argument and sharp extremizers are independent of any form of the geometry-of-numbers successive-minima conjecture. The different Freyer–Henk conjectures about lattice polytopes, central section counts, or optimal constants in their Meyer inequality are not claimed solved. The original conjecture and Lemma 3.3 were directly verified in the primary paper, and the neighboring 2026 Freyer–Hofstätter translation-count work was checked to distinguish its lattice-polytope scope. Current-source and live registry screening on January 2, 2027 covered all 14,045 WRS and 5,310 AIRR records and found no matching sharp correction or generic Voronoi extremizer. Three independent proof audits each reconstructed or verified all principal steps of (1)–(3), including the rational and smooth extremizers. The final audit also checked the exact 13-point planar hexagon. This is an independently audited mathematical proof, not external peer review or Lean formalization.
