# A cap induction in every fixed dimension

For a positive integer \(n\), choose \(m\) distinct ordered free marks between the true endpoints \(0,n\). A **cap** at a free mark is an upper bound, with a harmless integer enlargement, on its exponent in a chosen representative of every component of every homogeneous fiber. We use simultaneous caps: the component can reach a representative meeting all bounds. We will prove
\[
 \sum_{0<q_1<\cdots<q_m<n}\prod_{i=1}^m C_i(q;n)
       \ll_{m,\varepsilon} n^{m+1+\varepsilon}.\tag{1}
\]
This is a sum over local mark tuples, not a pointwise cap of that size.

The induction also supplies its move property. Each step preserves total degree and weighted sum, never consumes copies of the two true endpoints, and preserves the component by directly retaining a variable in common (the consumed variable is retained by using the move only over its cap). A fixed finite tuple of nonnegative integer counts strictly decreases lexicographically while a violation is repaired; its first entry is the total of all free exponents. We allow single-point endpoint circuits, which use the fact that \(n\) copies of an internal mark can be exchanged for true endpoint copies.

## Counts and ordinary moves

Work with a fixed local dimension throughout. For primitive marks and modulus \(n\), let \(\Lambda\) be the last successive minimum of the integer congruence lattice and \(U=n/\Lambda\). Since \(n e_i\) are in the lattice and nonzero vectors are integral, \(1\le \Lambda\le n\) and \(1\le U\le n\). We use the [ordinary caps and nested dual rectangles](../eight-mark-five-free-cap-and-ray-3963/theorem.md): for oriented deficit \(\delta_i=\min(q_i,n-q_i)\), the cap is \(O(n^2/(U\delta_i))\). In fact by rounding a suitably signed and padded real target in short spanning vectors, this move strictly decreases the free sum and adds both endpoint completions. For an exact short-dual order \(\ell\mid n\), the numerator width for every rectangle is \(U'\asymp U\ell/n\), with fixed-dimensional padding to ensure the nonempty cases have width at least one. Sort boxes by their physical positive heights. For a fixed unit multiplier modulo \(\ell\), a rank-two rectangle of height \(H\) contains \(O(U'H/\ell)\) points. Summing one positive rectangle over units costs \(O(U'H)\) regardless of its rank, by summing the unit fibers over numerators, and counting positive multiples of \(\ell\) for the zero numerator. These are the elementary two-dimensional rectangle counts used in [3957](../seven-mark-unrestricted-mean-convergence-3957/theorem.md).

An initial rank-one prefix lies along a common nonaxial ray \((a,y)\), where \(y>0\) and \(a\ne0\). Horizontal rays cannot supply a positive height; a vertical positive point would force height at least \(\ell\), and then the rectangle also contains a point with first coordinate one, precluding rank one. For dyadic \(X\asymp |a|,\ Y\asymp y\), the number of generator/unit choices is \(O_\varepsilon(n^\varepsilon XY)\). Indeed \(f=\gcd(a,\ell)\) divides \(y\), there are at most \(f\) units per generator, and the numbers of possible nonzero multiples in the respective ranges are \(O(X/f)\) and \(O(Y/f)\). Sum \(f\mid\ell\). Do not assume that an initial ray prefix has unit ordinate. The constants permit a finite partition by endpoint sides and by rank/height conventions. All dyadic and divisor losses can be absorbed in arbitrarily small powers for each fixed dimension.

For the unrestricted tuple, multiplying a rank-two count by its ordinary cap costs \(O(n)\) per unit. If no more than one box is rank one, sum that first box over units and multiply its ordinary cap, at cost \(O(n^2)\), then use the other neutral factors. If an initial rank-one prefix is longer, all selected positions in it have oriented deficits \(y t_i\), with positive integer multipliers bounded by a constant times
\[
 M=\min(U/X,n/Y)
\]
(up to a fixed harmless padding of the two terms). There are \(O(XY)\) generator/unit choices apart from divisor losses, \(XY M^2\ll U n\), and the ordinary cap on such a position is \(O(K/t_i)\) with \(K=n^2/(UY)\). Thus summing a single unused multiplier by the ordinary cap costs \(O(K\log(2n))\). Along a given endpoint side the multipliers are distinct. With two endpoint sides their coordinate groupings are treated separately.

## Supported same-side induction step

Assume (1) for \(r-1\) or fewer free marks, with its move property. Fix a positive strength \(s\), and \(r\ge2\) same-side marks at physical deficits \(s t_i\), \(0<t_1<\cdots<t_r\le M\), \(s t_r\le n/2\). We claim a supported product cap sum
\[
 O_{r,\varepsilon}\big(n^{1+\varepsilon}M^r+n^{r-1+1/r+\varepsilon}M\big).\tag{2}
\]
Use the stronger congruence \(\sum t_i z_i=0\bmod n\) in the move lattice. This guarantees integral true endpoint completions after multiplication by \(s\), even if \(s\) is not a unit. Reduce a common \(g=\gcd(n,t_1,\dots,t_r)\) by dividing \(n,t_i,M\) by \(g\); scale the resulting physical positions back by \(g\) with the same \(s\). Allowed moves lift and divisor sums preserve (2). Then the congruence lattice has index \(n\).

On dyadic multiplier bands put \(M_0\asymp t_r\le O(M)\) for the top width. In place of the unrestricted ordinary caps, use \(O((n/U)M_0/t_i)\): consuming that many copies of the focal variable while padding other variables by \(O(n/U)\) has positive endpoint surpluses on both affine forms, since the weights on this side are at most \(sM_0\), and each distance from the other endpoint is at least \(n/2\). Rounding and a larger fixed constant make these exact integral moves with both endpoints nondecreasing. Thus a rank-two weighted factor is now \(O(M_0)\), and the sum-over-units first factor is \(O(nM_0)\). This settles zero or one initial rank-one factor within \(O(nM_0^r)\).

Suppose \(2\le k<r\) initial boxes are rank one, in a generator shell \((X,Y)\). Write \(t_i=y z_i\) on that prefix and let \(L\ll\min(U/X,M_0/Y)\) bound the positive \(z_i\). At fixed last prefix multiplier \(z_k\), use (1) on \(z_1,\dots,z_{k-1}\) with local endpoints \(0,z_k\), scaling positions by \(s y\). Its product sum is \(O_\varepsilon(z_k^{k+\varepsilon})\). Use the ordinary cap at \(t_k=y z_k\), of size \(O(n M_0/(U Y z_k))\). Sum \(z_k\le L\), multiply by the generator/unit count and the \(r-k\) neutral factors. The bound, apart from \(n^\varepsilon\), is
\[
 XY\frac{nM_0}{UY}L^k M_0^{r-k}
     =nM_0^{r-k+1}\frac{XL^k}{U}\ll nM_0^r ,
\]
since \(XL\ll U\) and \(L\ll M_0\).

If all \(r\) boxes lie on the ray, the occupied top band gives \(M_0/Y\ll L\) as well as \(L\ll M_0/Y\). The same local-endpoint descent uses last cap \(O(n/U)\) and gives
\[
 XY (n/U)L^{r+1}\ll nM_0 L^{r-1}
\]
by \(XY L^2\ll U M_0\). Alternatively all ordinary caps are harmonic with numerator \(O((n/U)L)\), giving
\[
 XY(n/U)^r L^r\ll n^r M_0 L^{r-2}/U^{r-1}
 \ll n^r M_0/L,
\]
apart from logarithms; use \(L\ll U\). Use the scheme with the smaller aggregate bound on each dyadic generator shell, fixed before counting or applying moves, splitting at \(L=n^{1-1/r}\), to get \(O_\varepsilon(n^{r-1+1/r+\varepsilon}M_0)\). Summing the shells and then the bands yields (2). The one-supported case has the simpler \(O(nM)\) bound and is not needed below as a nontrivial supported block.

For move compatibility in the local-endpoint descent, the inner moves never consume either of their own endpoints. One is a true endpoint of the supported problem and the other is \(t_k\), a free variable of the outer problem. The outer total of free exponents cannot increase, because total degree is preserved and the actual true endpoints never decrease. If the outer total is unchanged, the already established inner lexicographic tuple strictly decreases. An ordinary outer move decreases the outer total strictly. Prepend that total to the inner tuple. This argument preserves true endpoint monotonicity for the next induction.

## Unrestricted induction step

The case \(m=1\) follows from the single-mark \(n\)-copy endpoint circuit. Assume (1) and its move property in every smaller dimension, so (2) is available for each supported size \(2\le r\le m-1\). Only an initial ray prefix of length \(k\ge2\) remains after the neutral rank-two factors; prove its product sum across rays at most \(O_\varepsilon(n^{k+1+\varepsilon})\). The following covers every side split, with the trivial one-supported bound when \(k=2\). Group and shell choices are fixed before moves begin; dropping order constraints between disjoint groups is used only for upper estimates.

When all \(k\) are on the same side or the split is \(k-1,1\), use a block of \(r=k-1\) supported positions and one ordinary harmonic factor. For the first term of (2) the dyadic bound is
\[
 XY\, n M^{k-1} K\ll n^3 U^{k-2}/X^{k-2}\ll n^{k+1}.
\]
For \(r\ge2\) the second term is \(XY\,n^{r-1+1/r} M K\ll n^{r+1+1/r}=n^{k+1/(k-1)}\). These powers are at most \(k+1\). For \(r=1\) the one-supported bound \(O(nM)\) uses the \(n\)-copy circuit and no second term is needed.

Otherwise let the sizes be \(r\ge s\ge2\), \(r+s=k\). Put \(v=\log_n U\). For \(v\le1-1/(k-1)\) use both supported groups. Absorb \(XY M^2\ll Un\). Two first terms give \(O(n^3U^{k-1})\le O(n^{k+1})\). A first term from the \(r\)-block and second from the \(s\)-block give \(O(n^{s+1+1/s}U^r)\); relative to \(n^{k+1}\) the exponent is \(1/s-r(1-v)\le0\), since \(rs\ge k-1\). The exchanged term is analogous. Two second terms give \(O(n^{k-1+1/r+1/s}U)\le O(n^{k+1})\), since \(1/r+1/s\le1\).

For \(v\ge1-1/(k-1)\), use the larger supported group and \(s\) ordinary harmonic factors. Its first term is
\[
 XY\, n M^r K^s\ll n^{1+2s} U^{r-s}X^{1-r}Y^{1-s}\le n^{k+1}.
\]
For its second term, the exponent relative to \(n^{k+1}\) is \((s-1)(1-v)-1+1/r\). It is nonpositive at \(v=1-1/(k-1)\) because \(r^2\ge k-1\), and never increases thereafter. The remaining ordinate factor is \(Y^{1-s}\le1\). This finishes the ray-prefix bound.

Two supported blocks, when used, have disjoint free sets and may share only the true endpoints; a move never consumes those endpoints and does not affect the other block's free-coordinate counts. Prepend the whole total to the concatenated child lexicographic tuples. When it is unchanged, only one child's tuple decreases; an ordinary move strictly decreases the whole total. For a supported block and ordinary or neutral factors the same argument applies. This guarantees simultaneous caps and the required induction property. Each block used has size at most \(m-1\), so (2) only depends on previously proved unrestricted dimensions. The induction is not circular.
