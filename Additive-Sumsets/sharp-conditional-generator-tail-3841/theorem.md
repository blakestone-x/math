# Sharp conditional cusp tail for the four-mark limiting generator count

December 19, 2026 UTC. Independently cold-audited. Write x,y for the two normalized interior weights, 0<x<y<1. Let L have normalized Haar law on unimodular planar lattices, and let G be the first Betti count of the four-mark limiting lattice model ([full Betti law, 3835](../fixed-degree-monomial-curve-betti-law-3835/README.md)). Define P=x(1−y)/(y(1−x)). Then
\[
 \lim_{N\to\infty} N\,\mathbb P_L(G\ge N)
  =\frac{\log(1/P)}{\zeta(2)}.
\]

The estimate also holds averaged over any weight probability measure supported in a compact subset of 0<x<y<1, with RHS the corresponding average (in particular, ordinary conditioned windows with compact closure). This is a theorem for the limiting law, not a uniform estimate in the finite degree b or dimensional variants. For the full ordered-uniform weight law we prove a lower limit at least 2/ζ(2), not a matching upper bound; compact-window domination does not cover degenerating weights.

## Geometric and counting proof

Use coordinate forms f_0(z)=−(1−x)z_1−(1−y)z_2, f_1(z)=z_1, f_2(z)=z_2, f_3(z)=−xz_1−yz_2, writing T(z)=(f_i(z))_i. In the cusp use basis v=r e, w=r^(−1)Je+τ v, where e=(cosθ,sinθ), θ∈[0,π), J rotates by +π/2, |τ|≤1/2, and r small. The shortest primitive direction is ±v because any w-coefficient other than zero forces perpendicular displacement ≥1/r; τ is taken modulo 1 by shear. The complement of a sufficiently deep cusp is compact: for a shortest primitive v, choose the other basis vector with the parallel coordinate |τr|≤r/2 and perpendicular coordinate 1/r; the shortest vector condition implies r is bounded above by (4/3)^(1/4). In this chart normalized measure is r dr dθ dτ / ζ(2), as in [3830](../four-mark-cohen-macaulay-density-3830/theorem.md) (determinant-slice volume d²v dτ, quotient volume ζ(2), angle modulo π). Outside cusp G uniformly bounded for weights in any compact subregion by degree cutoff and compactness of lattice bases.

Fix x,y and a θ at which each f_i(e)≠0. At generic lattices, up to sign, each generator corresponds exactly to a nonzero difference u for which the fiber T(u)^+ + T(L) has exactly the two points T(u)^+ and T(u)^−. At nongeneric lattices we may define G by the divisor complexes, but the exceptional set has Haar measure zero at each weight. At fixed generic θ, the remaining bad r,τ also have measure zero: for m≠0 and integer n the expression f_i(mw+nv)=m r^(-1) f_i(Je)+(mτ+n)r f_i(e) is affine nonconstant in τ; for m=0 it is nonzero. These exceptional sets can be discarded before integration.

For any compact-separated weight region, a uniform bound G≤K/r² holds throughout a sufficiently small cusp on the generic domain. Indeed T has uniformly bounded operator norm and preserves two coordinates; the lifted lattice covering radius is ≤(∥T(v)∥∞+∥T(w)∥∞)/2=O(r^−1). The uniform degree cutoff from the [Betti law](../fixed-degree-monomial-curve-betti-law-3835/review.md) gives ∥T(u)∥∞=O(r^−1), hence ∥u∥∞=O(r^−1). Write u=mw+n v, choosing sign m≥0 (m=0 treat n>0). Projecting along Je gives |m| bounded by an absolute constant depending only on weight compact. Projecting along e gives |n|=O(r^−2). This uniform angle-free majorant deliberately does not divide by any f_i(e).

Let C≥1 be the uniform bound on m, and D=max_i |f_i(e)|. For each integer 1≤m≤C, the number of exceptional n for which some |f_i(mw+nv)|≤2 C D r is O_{x,y,θ}(1), independent of τ or r: divide by the progression step r|f_i(e)|. Retain the generic domain and discard those n just for asymptotic counting (their total is bounded). For all remaining u, write U=T(u), V=T(v). If the group of negative coordinates of U has only one sign of V, add the appropriate ±V to U⁺: all originally zero coordinates become positive, and all originally positive coordinates remain positive since U_i>2 C D r. This is a third point. If the positive group of U has only one sign of V, apply the same argument to U⁻. Thus both sign groups of U must contain both V signs. If m≥2, use the real point U⁺−U/m with all coordinates at least |U_i|/m. Replace −u/m by the lattice vector −w−round(n/m)v, changing each lifted coordinate by at most Dr/2. The resulting point is strictly positive, a third point. If m=0 only n=1 can contribute, since higher multiples have an obvious intermediate lattice point. If m=1 and both sign groups split V signs, all points are U⁺+iU+jV: i≥1 impossible in two opposite-sign V coordinates with U<0; i≤−2 impossible in the U>0 group. At i=0 the two opposite V signs in U<0 force j=0; at i=−1 use U>0 to force j=0. This is exactly an empty fiber. Consequently
\[
 G(r,\theta,\tau;x,y)=r^{-2}\ell(\theta;x,y)+O_{x,y,\theta}(1)
\]

on the generic domain, uniformly in τ, where ℓ is the length of s for which (f_i(Je+s e)) has both sign groups split the signs of (f_i(e)). Indeed s=(n+τ)r² for m=1, and the target is a single open interval or empty, as follows directly below. Even m=1 vectors not initially retained by the progression estimate are included up to bounded error; direct empty-fiber proof for every m=1 split signature also ensures none lies outside the proven geometric cutoff.

## Angular integration

Let t_i=−f_i(Je)/f_i(e). For s<t_i, f_i(Je+s e) is opposite in sign to f_i(e), and for s>t_i they agree. Splitting both sign groups of U means both sign classes of V contain one U of each sign. Thus V must be 2+2, and s is in the intersection of the two open root intervals for these classes.

For θ∈(0,π/2) the groups are {1,2} and {0,3}. Each of t_0,t_3 is a positive weighted average of t_1,t_2, since f_0 and f_3 are negative combinations of f_1,f_2, which are both positive on e. Thus ℓ=t_0−t_3: t_0>t_3 follows at θ→0 and cannot reverse, since equality of roots would force the nonzero vector Je+s e in the common kernel of two independent forms. Since d(log|f_0(e)/f_3(e)|)/dθ=t_3−t_0, integrating over this quadrant yields log(((1−x)/x)/((1−y)/y))=log(1/P).

For θ∈(π/2,π), the groups are 2+2 only when x/y<tan(π−θ)<(1−x)/(1−y), when they are {2,0} and {1,3}. Throughout this connected interval t_0<t_1<t_2<t_3 (check θ=3π/4, which lies inside because x/y<1<(1−x)/(1−y); again roots cannot cross). Hence ℓ=t_2−t_1=d(log|cotθ|)/dθ. The lower-angle endpoint has |cotθ|=(1−y)/(1−x), the upper-angle endpoint has |cotθ|=y/x, yielding log(1/P) again. Other angles contribute zero. Therefore ∫_0^π ℓ dθ=2 log(1/P).

## Tail integration and limitations

Apply r=s/√N in the normalized cusp measure, using a new radial variable s≥0, so N r dr=s ds. The uniform angle-free majorant G≤K/r² bounds contributing s by √K for compact weights. For each allowed angle and τ, away from the null set s²=ℓ and lattice degeneracy, the event G(s/√N,θ,τ)≥N tends to s²<ℓ. The lattice degeneracy is a common null exceptional set when taking integer N (countable union); the asymptotic formula could instead be used to squeeze indicators uniformly in τ off the degeneracies. Dominated convergence now gives ∫ℓ dθ/(2ζ(2)) = log(1/P)/ζ(2), and allows averaging over compact weight windows. Fatou without uniform domination gives unconditional liminf at least E log(1/P)/ζ(2)=2/ζ(2), since expected log(y/x)=1 for the two ordered uniforms and reflection gives the other 1. None of this proves the unconditional upper or a finite-degree log-rate. Applicable prior foundation: 3830 for Haar normalization, 3835 for the deterministic empty-fiber / degree inequalities and equidistributed random model; Roberts 2015 asked about a limiting generator distribution and conjectured logarithmic mean growth, not this conditional cusp coefficient.


## Reproduction

Run **node check-split-fibers.cjs**. At the diagonal cusp angle it tests 36,649 candidate lattice vectors over 335 exact rational weight/basis choices. For the 6,623 split-sign vectors, exhaustive integer-coordinate enumeration finds precisely the two claimed points. These tests validate that construction, not asymptotic convergence or the angular analytic integral. The latter was independently checked by direct root integration and by switching to projective directions. No external peer review.
