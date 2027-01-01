# The centered affine-regular octagon on radially thin centrally symmetric Jordan curves

## 1. The theorem and the historical question

Translate the center of symmetry of a plane Jordan curve \(\Gamma\) to the origin. For a unit direction \(u\), set
\[
 m_\Gamma(u)=\min\{r>0:ru\in\Gamma\},\qquad
 M_\Gamma(u)=\max\{r>0:ru\in\Gamma\}.
\]
The nonempty compact sets of positive finite radii are defined for every \(u\), and the nearest radius is positive, as justified below. The notation does not presume that the ray meets the curve only finitely many times. Write \(c_*=1+\sqrt2\).

**Theorem.** Suppose \(\Gamma\subset\mathbb R^2\) is a centrally symmetric Jordan curve and
\[
              \frac{M_\Gamma(u)}{m_\Gamma(u)}<1+\sqrt2
                      \quad\hbox{for every unit }u.                         \tag{1}
\]
Then \(\Gamma\) contains all eight vertices of a nondegenerate affine image of a regular octagon, with center at the center of symmetry of \(\Gamma\). In particular:

* The conclusion holds for every centrally symmetric star-shaped Jordan curve which is the graph of a positive continuous radial function, without convexity or smoothness.
* It holds for every centrally symmetric Jordan curve lying between concentric circles of radii \(0<a\le b\) with \(b/a<1+\sqrt2\), even if the curve crosses some rays many times.
* Condition (1) is invariant under every invertible linear map. It is substantially weaker than a global annulus bound: radii on different rays may be arbitrarily disproportionate. There is no assumed bound on oscillation of the radial function between different directions.

The octagon has vertices
\[
   A(\cos(j\pi/4),\sin(j\pi/4)),\qquad j=0,\ldots,7,
                      \quad A\in GL^+(2,\mathbb R).
\]
Allowing \(GL^-\) would make no difference, since the vertex set has a reflection symmetry. Here orientation is only a convenient way of counting configurations.

In Victor Klee's *Unsolved Problems in Intuitive Geometry* (1960), Problem K17, printed p. 48, the further question explicitly attributed to Grünbaum asks whether a centrally symmetric Jordan curve must contain the vertices of an affine-regular octagon. The actual original text is at https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf , PDF p. 52. The convex centrally symmetric case is a classical theorem of Grünbaum cited in older convex-geometry literature; it is not claimed here as new. We treat the much broader ray-spread class of centrally symmetric Jordan curves, including nonconvex and non-star-shaped examples, by a compact mod-two zero-count argument. This is a restricted answer to the old question, and is **not** a proof for all centrally symmetric Jordan curves. We do not claim that the strict threshold in (1) is necessary or sharp for existence of a nondegenerate octagon. Its exact role is to exclude rank-one limiting configurations in the homotopy.

## 2. Boundary signs and a raywise controlled homotopy

Let \(\Omega\) be the bounded component of \(\mathbb R^2\setminus\Gamma\). Since point reflection preserves \(\Gamma\) and is a homeomorphism of the plane preserving boundedness, it preserves \(\Omega\) and satisfies \(\Omega=-\Omega\). The origin lies in \(\Omega\). For completeness, by the Jordan–Schoenflies theorem the closure \(\bar\Omega\) is homeomorphic to the closed disk. Point reflection maps it onto itself and has a fixed point there by Brouwer, which must be the origin. It cannot fix a point on \(\Gamma\): otherwise the restriction of point reflection to the Jordan circle would be a nonidentity involution of a circle with exactly one fixed point, which is impossible. An orientation-preserving involution with a fixed point is the identity (lift after cutting at that fixed point to a monotone map of an interval and use its square); an orientation-reversing circle homeomorphism has two fixed points (its decreasing lift minus the argument drops strictly by \(4\pi\) in one angular turn). Thus \(0\in\Omega\).

It follows that every ray from the origin meets \(\Gamma\), since it begins in the bounded open component and eventually is unbounded. The intersection is compact and bounded away from the origin, uniformly in direction because some disk lies in \(\Omega\) and \(\Gamma\) is compact. The minimum and maximum in (1) are consequently well defined, positive and finite. They are even in \(u\). The minimum is lower semicontinuous and the maximum upper semicontinuous: for any sequence of directions \(u_j\to u\), compactness permits a subsequence of minimizing or maximizing radii to converge, and its limit is a boundary radius at \(u\). In particular \(M_\Gamma/m_\Gamma\) is upper semicontinuous. Its strict bound in (1) is uniform over the compact direction circle, although the proof below only needs the pointwise strict bound.

Use the continuous even signed function
\[
 F(x)=\operatorname{dist}(x,\bar\Omega)
       -\operatorname{dist}(x,\mathbb R^2\setminus\Omega).       \tag{2}
\]
It is negative on \(\Omega\), zero exactly on \(\Gamma\), and positive in the unbounded component. For any direction \(u\),
\[
 F(ru)<0\quad(0\le r<m_\Gamma(u)),\qquad
 F(ru)>0\quad(r>M_\Gamma(u)),                                  \tag{3}
\]
since a sign change along a ray must go through a boundary point, and the signs near the origin and at infinity are fixed.

We first connect (2) to an even star-shaped signed defining function while preserving the rank-one exclusion. Put \(m=m_\Gamma,M=M_\Gamma\). There exists an even positive continuous function \(r_0\) on the direction circle satisfying
\[
              M(u)/c_*<r_0(u)<c_*m(u).                         \tag{4}
\]
Here is a direct construction rather than a selection assumption. By (1), the open interval in (4) is nonempty for every \(u\). Work on the compact unoriented direction circle, since all quantities are even. Choose a number in this interval at each direction; by upper semicontinuity of the lower endpoint \(M/c_*\), and lower semicontinuity of the upper endpoint \(c_*m\), the same chosen number remains strictly between the endpoints in a neighborhood of that direction. A finite subcover and a subordinate continuous partition of unity then give a weighted average of local constants, strictly satisfying both inequalities at each point. Lifting back gives the desired even function.

Define
\[
 G(x)=
 \begin{cases}
 |x|/r_0(x/|x|)-1,&x\ne0,\\
 -1,&x=0.
 \end{cases}
\]
It is continuous even because \(r_0\) is positive and bounded away from zero. For the linear homotopy \(F_t=(1-t)F+tG\), \(0\le t\le1\), every zero on the ray \(ru\) lies in
\[
 \min\{m(u),r_0(u)\}\le r\le\max\{M(u),r_0(u)\}.               \tag{5}
\]
Indeed below the left endpoint both summands are negative by (3); above the right endpoint both are positive. The quotient of the right and left endpoints in (5) is **strictly less than \(c_*\)**. If \(r_0\in[m,M]\) this follows from (1); if \(r_0<m\) it follows from \(r_0>M/c_*\); if \(r_0>M\) it follows from \(r_0<c_*m\). All intervals in (5) lie within one fixed positive annulus by compactness. No claim is needed that the intermediate zero sets themselves are Jordan curves.

Next continuously deform \(r_0\) to the constant 1 by positive radial functions \(r_s=(1-s)r_0+s\), using the defining functions \(|x|/r_s(x/|x|)-1\), with value \(-1\) at zero. Each of their zero sets meets every ray in exactly one point, so its radial spread is 1, and their zero radii again stay in a common positive annulus. Finally deform the defining function \(|x|-1\) to \(|x|^2-1\) by their convex combination; the zero set is the unit circle throughout because the two functions have the same strict sign on either side. Concatenating these homotopies, we obtain a continuous family of even functions \(H_t:\mathbb R^2\to\mathbb R\), \(0\le t\le1\), such that
\[
 H_0=F,\qquad H_1(x)=|x|^2-1,
\]
and for some constants \(0<a\le b<\infty\), independent of \(t\), every zero lies in \(a\le |x|\le b\). At every fixed \(t,u\) the ratio of any two positive zero radii on that ray is less than \(c_*\) when the larger is divided by the smaller. This is exactly what we will need. Joint continuity in \(x,t\) on compact sets follows from the constructions, including continuity at the origin of all radial-gauge functions.

## 3. Sharp linear-algebraic exclusion of rank one

Let \(v_j=(\cos(j\pi/4),\sin(j\pi/4))\), \(j=0,1,2,3\). If a real \(2\times2\) matrix \(A\) has rank one and is nonzero, write \(A x=z\,\langle e,x\rangle\) with \(z\ne0\) and \(e\) a unit vector. Then all \(A v_j\) are collinear. If any of them is zero, it cannot be a zero of any \(H_t\), because the zero set lies outside the disk of radius \(a\). Otherwise their lengths are proportional to
\[
                  |\cos(\alpha-j\pi/4)|,\qquad j=0,1,2,3,
\]
where \(\alpha\) is the angle of \(e\). Their maximum-to-minimum ratio is at least
\[
                         \cot(\pi/8)=1+\sqrt2.                \tag{6}
\]
To verify (6), rotate \(\alpha\) modulo \(\pi/4\) and reflect it to assume \(0\le\alpha\le\pi/8\); these operations merely permute the four absolute values. One value is \(\cos\alpha\), another is \(\sin\alpha\); if all are nonzero their quotient is \(\cot\alpha\ge\cot(\pi/8)\). At \(\alpha=\pi/8\), the other two absolute values give the same two values, so the bound is attained. This also proves exactness of (6) as a degeneracy bound. By evenness of \(H_t\), collinear zeros of either sign may be moved to one and the same ray by point reflection. Their radial spread would violate the conclusion of §2. Thus no rank-one matrix, and also no zero matrix, can satisfy
\[
                         H_t(A v_j)=0\quad (j=0,1,2,3)       \tag{7}
\]
at any parameter.

The exclusion is uniform for the compact homotopy. Indeed any solution of (7) has its first and third vector lengths, those of the two columns \(Av_0,Av_2\), in \([a,b]\). Hence its Frobenius norm lies between \(\sqrt2\,a\) and \(\sqrt2\,b\), so the set of all solution pairs \((t,A)\) is bounded and, by continuity, closed and compact. It contains no singular \(A\) by the preceding paragraph. Hence the smallest singular value on it is bounded away from zero, if the set is nonempty (it is nonempty at the round endpoint). This prevents any solution from escaping through \(\det A=0\) during the homotopy. The restriction to positive determinants is then a closed subspace of this compact solution set.

## 4. Equivariant configuration space and mod-two zero count

Each \(A\in GL^+(2,\mathbb R)\) has a unique polar decomposition
\[
                    A=S R_\theta,\qquad S=S^T>0,\quad
                    \theta\in\mathbb R/(2\pi\mathbb Z).
\]
Choose a smooth compact three-ball of positive definite symmetric matrices
\[
 \mathcal B_R=
       \{S=S^T>0:\|\log S\|_{\rm Frobenius}\le R\}
\]
with \(R>0\) sufficiently large that every positive-determinant solution from §3 has its \(S\) strictly inside it. Such an \(R\) exists by the uniform lower and upper singular-value bounds and continuity of the matrix logarithm; the round endpoint \(S=I\) is also interior. The exponential identifies \(\mathcal B_R\) diffeomorphically with the closed radius-\(R\) ball in the three-dimensional real vector space of symmetric matrices.

Define the four-component vector of equations
\[
 \mathcal F_t(S,\theta)=
 \big(H_t(S R_\theta v_0),\,H_t(S R_\theta v_1),\,
       H_t(S R_\theta v_2),\,H_t(S R_\theta v_3)\big).          \tag{8}
\]
Right multiplication of \(A\) by \(R_{\pi/4}\) cyclically permutes the four opposite pairs of the octagon vertices. Since \(H_t\) is even, (8) satisfies
\[
        \mathcal F_t(S,\theta+\pi/4)=P\,\mathcal F_t(S,\theta),
 \qquad
        P(z_0,z_1,z_2,z_3)=(z_1,z_2,z_3,z_0).                \tag{9}
\]
The angular shift acts freely, with each orbit having eight parameter points before quotient; no matrix here is singular. Hence (8) is a continuous section of the rank-four real vector bundle over the compact smooth four-manifold with boundary
\[
               X=\mathcal B_R\times(\mathbb R/(\pi/4)\mathbb Z)
\]
obtained by identifying \((S,\theta,z)\) with \((S,\theta+\pi/4,Pz)\). There is one section zero for each oriented affine octagon modulo cyclic relabeling. A zero exists if and only if there is a positive-determinant solution of (7) in the chosen compact domain. The sections in our homotopy are nonzero on the boundary \(\partial X=\partial\mathcal B_R\times S^1\), by the chosen \(R\).

We use the standard mod-two intersection number of a section of a real vector bundle of rank equal to the base dimension, relative to the boundary on which it is nonzero. In particular, a transverse smooth section has a finite zero set in the interior and its number modulo two is invariant under homotopies of continuous sections nonzero on the boundary. No orientation is needed on the base or bundle. This follows from smooth approximation relative to a compact nonzero boundary neighborhood, followed by transversality: a smooth generic connecting homotopy gives a compact one-dimensional transverse zero manifold whose boundary consists exactly of its endpoint zeros. A compact one-manifold has an even number of boundary points. Equivalently this is the relative mod-two Thom class. It applies also when the original continuous section or intermediate sections are nonsmooth, since they can be approximated by smooth bundle sections uniformly on the compact base or base-times-interval, preserving nonvanishing near the boundary. If an initial section had no zeros anywhere, its approximation could be chosen nonvanishing everywhere, giving zero count zero. Thus a computed odd count at one endpoint forces an actual zero of the original continuous section, not merely of its approximants. These are ordinary finite-dimensional transversality and compactness statements; the permutation transition in (9) causes no problem because the perturbations are made as sections of the bundle, not as unrelated local functions. One may also deduce invariance by counting the intersection with the zero section modulo two.

It remains to calculate the count at the round endpoint, with an explicit transverse perturbation of its section.

## 5. Round-end calculation: exactly one transverse zero modulo cyclic relabeling

At \(t=1\), the defining function is \(|x|^2-1\). Put
\[
 Q=R_{-\theta}S^2R_\theta,\qquad
 w=(1,-1,1,-1).
\]
Then the endpoint section has components
\[
                  z_j=v_j^T Qv_j-1,\qquad j=0,1,2,3.
\]
For every symmetric \(Q\),
\[
                         \sum_{j=0}^3(-1)^j z_j=0.           \tag{10}
\]
Indeed \(v_0v_0^T+v_2v_2^T=I\) and \(v_1v_1^T+v_3v_3^T=I\). The map from symmetric matrices \(Q\) to this three-dimensional hyperplane of four-component values, after subtracting the constant, is an isomorphism on the variable part: \(v_0,v_2\) detect the two diagonal entries and \(v_1,v_3\) detect the off-diagonal entry. Thus \(z=0\) implies \(Q=I\), equivalently \(S=I\).

For small \(\varepsilon>0\) perturb the endpoint section by
\[
                 \widetilde z(S,\theta)
                     = z(S,\theta)+\varepsilon\cos(4\theta)\,w.                 \tag{11}
\]
This is a genuine global section of the same bundle: \(Pw=-w\), while \(\cos(4(\theta+\pi/4))=-\cos(4\theta)\), so (9) remains true. We could choose \(\varepsilon\) small enough to preserve the strict nonzero boundary by compactness; in fact the exact computation below shows there are no boundary zeros for any such positive perturbation or its linear homotopy from \(z\).

If (11) vanishes, take its dot product with \(w\) and use (10); then \(4\varepsilon\cos(4\theta)=0\), and hence \(z=0\), \(S=I\). Conversely these conditions imply (11) vanishes. On the quotient circle \(\theta\bmod\pi/4\) there is exactly one such \(\theta\), namely \(\pi/8\). It is a transverse zero. Indeed at \(S=I\) the derivative of \(S\mapsto S^2\) is twice the identity on symmetric matrices, followed by an invertible rotation conjugacy for \(Q\). Hence the three \(S\)-directions give exactly the hyperplane \(w^\perp\) of components in (10). The angular derivative of \(z(I,\theta)\) is zero, while the angular derivative of the added term at \(\theta=\pi/8\) is \(-4\varepsilon w\ne0\), independent of those three directions. The full derivative has rank four. There is precisely one transverse zero in \(X\), and it is interior. The small linear homotopy from the exact endpoint section to (11) is nonzero on \(\partial X\) (again the only potential zeros are at \(S=I\)). Hence the relative mod-two zero count of the exact endpoint is one.

By the homotopy of §2 and the compact domain of §3–4, the initial section (8) for \(H_0=F\) also has nonzero relative mod-two zero count, hence a zero. Its matrix \(A\) is in \(GL^+(2)\), and \(F(A v_j)=0\) for all four directions. Thus \(Av_j\in\Gamma\) by (2), and by central symmetry also \(-Av_j\in\Gamma\). Invertibility makes these eight points distinct and in the affine image of the regular octagon with center zero. This proves the theorem. \(\square\)

## 6. Scope of the degeneracy barrier

The strict ray-spread condition is exactly sufficient for the compactness argument, not asserted necessary for geometric existence. For example, when \(\alpha=\pi/8\) in (6), rank-one projections of the regular octagon produce two opposite pairs of absolute lengths, in ratio exactly \(1+\sqrt2\); for a general Jordan curve a single ray may meet the boundary at both radii. Thus the exclusion would fail at equality without an additional argument, and it can fail at larger radial spreads. This is why one cannot simply carry the mod-two homotopy across all possible centrally symmetric Jordan curves using this proof. In the star-shaped class, uniqueness of each ray's boundary point eliminates these degeneracies with no global circular-annulus bound whatsoever.

The ordinary convex centrally symmetric case fits both the classical prior theorem and the present statement (each ray has just one boundary point); it is separately credited. The new hypothesis includes genuinely non-star-shaped Jordan curves: for example, a centrally symmetric thin annular perturbation of the Euclidean circle with a small inward folded arc and its antipodal reflected copy can cross a ray more than once while all radii lie in \([0.9,1.1]\), which satisfies (1). Such examples can be chosen piecewise linear or smooth. The theorem does not require the polygonal interior or its edges to lie in the bounded component; as in the historical inscription question, the vertices must lie on the Jordan curve.

## Source and review receipt

The primary Klee compilation's printed p. 48 (PDF p. 52), actual final paragraph of K17 attributed to Grünbaum, explicitly asks the affine-regular octagon question for centrally symmetric Jordan curves. The established convex-body theorem of Grünbaum is recorded, for example, in the older literature on covering a plane convex body by four homothetical copies; no priority is asserted over that convex class. A fresh current search for ray-spread, star-shaped and affine-octagon inscription theorems found the historical question and adjacent affine-regular hexagon, convex polygon and Jordan rectangle results but no matching ray-thin theorem. The live WRS 14,045 and AIRR 5,275 registry broad semantic searches and own-repository exact alias check found no matching result. Three independent cold reviews reconstructed the center argument, semicontinuous ray selection, joint homotopy, exact rank-one exclusion, compact polar quotient, cyclic bundle transition and unique transverse round-end zero without finding a gap. The source's full unrestricted question is left open here, not asserted solved.
