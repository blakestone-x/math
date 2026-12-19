# A four-free-coordinate local endpoint-cluster cap bound

December 19, 2026 UTC. Independently internally audited. Let \(r=4\), \(0<q_1<\cdots<q_4<n\), and \(\gcd(q_1,\ldots,q_4,n)=1\). In the homogeneous weighted-degree configuration \(0,q_1,\ldots,q_4,n\), each common-variable component of any larger monomial fiber has a representative whose four free exponents have simultaneous caps \(C_i\). The caps may be chosen to depend only on the local tuple, with
\[
 \sum_{\text{primitive ordered }q}\prod_{i=1}^4 C_i \ll_\epsilon n^{16/3+\epsilon}.
\]
This is a restricted local estimate, not seven-mark arithmetic mean convergence. In particular the stronger putative exponent \(5+\epsilon\) is not asserted.

## Validated component-preserving moves

The projected relation lattice \(M=\{z:q\cdot z\equiv0\bmod n\}\) has index \(n\). Write \(\Lambda=\lambda_4(M)\), and let \(\delta_i=\min(q_i,n-q_i)\). Round targets in four independent lattice vectors of lengths at most \(\Lambda\), at error \(O(\Lambda)\). With \(z_i=-K\Lambda n/\delta_i\), and all other free targets \(+C\Lambda\), the rounded changes at the other frees are positive and the two completion changes \(-\sum_i q_i z_i/n\) and \(-\sum_i(1-q_i/n)z_i\) are nonnegative for suitable absolute constants \(K\gg C\). The total free sum strictly decreases. The single-mark \(n\)-copy circuit also decreases it. Thus take ordinary caps \(O(\min(n,\Lambda n/\delta_i))\).

For same-side marks whose oriented deficits are \(t_i y_0<t_j y_0\), consume \(t_j\) of the nearer mark and produce \(t_i\) of the farther mark, and \(t_j-t_i\) at their common endpoint. This also decreases the total free sum. All moves apply only if the consumed exponent strictly exceeds consumption, so the originating and resulting monomial share a variable. Terminate by strict decrease of the total free sum, allowing all moves that provide the desired bounds.

## Mixed shape shells

Set \(U\asymp n/\Lambda\). Then \(1\ll U\ll n^{3/4}\), since \(\Lambda\le n\) and the determinant of four independent lattice vectors is at least \(n\). Split into dyadic \(U\) and nearest-endpoint widths \(H_i\) with \(\delta_i\in(H_i/2,H_i]\), sorted ascending after relabeling and recording each original side. Transference gives a nonzero dual numerator with integer entries \(O(U)\); at exact order \(\ell\mid n\), its congruence witness takes the form \(y\equiv h x\bmod\ell\), \(h\) a unit, with numerator width \(U'=C U\ell/n\ge1\) and \(y=\delta_i\) for each of the four coordinates. Negate numerator coordinates where reflecting the deficit. Ordinary caps then cost \(O(n\,m_i)\), \(m_i=\min(1,n/(U H_i))\).

A rank-two symmetric rectangle contains \(O(U'H_i/\ell)\) congruence points by the standard lattice count in rescaled coordinates. Its factor times ordinary cap is \(O(n)\), since \(H_i m_i\le n/U\) and \(U'/\ell\asymp U/n\). Across unit multipliers, one positive mark rectangle has \(O(U'H_i)\) points, because for each \(x\ne0\) each possible positive \(y\) is a multiple of \(f=\gcd(x,\ell)\) and can have at most \(f\) unit multipliers; \(x=0\) costs at most \(H_i\). In a nested rank-one run with positive marks the ray is not axial: vertical positive marks would force \(H_i\ge\ell\), in which case \(U'\ge1\) gives an independent point from the unit \(h\); horizontal marks have no positive ordinates. For \(j\) rank-one rectangles, take their common generator \((x_0,y_0)\) with \(y_0>0\). The product of point counts is at most \(H_{\min}(U')^{j-1}/(y_0 |x_0|^{j-1})\). Given that generator there are at most \(f=\gcd(x_0,\ell)\) possible multipliers, with \(f\mid y_0\), so by summing reciprocals after division by \(f\) the count is \(O_\epsilon(n^\epsilon H_{\min}(U')^{j-1})\).

Normalize by \(n^4\). Each rank-two factor times its cap cancels a factor \(n\) from the normalization. For just one remaining narrow factor its average times cap is \(O(n)\) because \(U'Hm\le n\). For two narrow rank-one factors the estimate is \(O(n^\epsilon U H_{\min}m_1m_2)\ll n^{1+\epsilon}\). For three narrow rank-one factors two of the marks have the same side. Circuit-cap the nearer one by the multiplicity of the farther one, at most \(H_j\) for that partner \(j\), while retaining its ordinary cap. The other ordinary factor is indexed \(k\). Now \(H_jm_j\le n/U\) and \(H_{\min}m_k\le n/U\); the normalized ray product bound \(O(n^\epsilon U^2 H_{\min}/n^3)\) multiplies \(H_j n^2 m_jm_k\), yielding \(O(n^{1+\epsilon})\). With no narrow factor use the sum over units for one coordinate and rank-two bounds for the other three, yielding the same bound.

## Fully rank-one shell

Now all oriented deficits \(t_i y_0\) have the common generator. Primitivity forces \(\gcd(y_0,n)=1\), so \(x_0\) is a unit modulo \(\ell\) (since \(y_0\equiv h x_0\bmod\ell\)). Each generator gives at most one multiplier. Split \(|x_0|,y_0\) into dyadic widths \(X,Y\). There are \(O(XY)\) choices. Every multiplicity is at most \(M=O(U/X)\); the ordinary cap is \(O(K/t_i)\) for \(K=n^2/(U Y)\). Partition by the \(g\in\{1,2\}\) nonempty endpoint-side groups. Within each group order by increasing deficit; circuit-cap every non-last by its immediate successor multiplicity, at most \(M\). Summing the ordinary cap on the last mark of each group contributes \(O(K\log(2n))\); each other mark costs \(O(M^2)\), including choices. The purely ordinary cap bound also gives \(O(K^4\log^4(2n))\), so the total bound in this ray is
\[
 O_\epsilon(n^\epsilon K^g\min(M^{2(4-g)},K^{4-g})).
\]
One may drop the width restrictions on the \(t_i\) for this bound. Let \(x=\log_n X\), \(y=\log_n Y\), \(u=\log_n U\), up to \(O(1/\log n)\) for constants. Multiplication by \(XY/n^4\) gives for \(g=1\) charge exponent at most
\[
 \min(5u-5x-2,\ 4-4u+x),
\]
and for \(g=2\) exponent at most
\[
 \min(2u-3x,\ 4-4u+x).
\]
Here both estimates dropped only nonpositive terms in \(y\). For \(u\le2/3\) the first term in either minimum is at most \(4/3\), since \(x\ge0\). For \(u\ge2/3\), use respective weighted averages of the two entries with weights \(1/6,5/6\) or \(1/4,3/4\); both yield \(3-5u/2\le4/3\). This proves the shell estimate. Summing the divisor and dyadic factors absorbs them into \(n^\epsilon\).

## Global tiny cluster

In the full degree-\(b\) model with \(d\ge5\), condition on \(p_5=a\) and \(p_1,\ldots,p_4<a\). Divide the local lower marks and \(a\) by their common gcd; the local cap-product total, summed over the exact strata \(n\mid a\), is \(O_\epsilon(a^{16/3+\epsilon})\). For each disconnected fiber choose a spanning tree of its common-variable components and use the capped representatives. The two supports on an edge are disjoint, so their difference fixes the fiber and ordered component pair. The standard primitive balanced pairing argument bounds their common degree by \(2b\) (batch 3896); moves preserve degree. Count the difference in the four capped free coordinates and the \(d-5\) external active coordinates, and solve the congruence for the \(p_5\)-coordinate in the height box; this costs a factor \(O(\gcd(a,b))\). After summing the \(O_d(b^{d-5})\) outside mark choices and dividing by the \(\gg_d b^d\) primitive sample size, use \(\sum_{a\le A}\gcd(a,b)\le A\tau(b)\). Thus
\[
 \mathbb E[G_b;p_5\le A]\ll_{d,\epsilon} b^{d-10+\epsilon}A^{19/3}.
\]
For seven marks this makes the unrestricted tiny five-mark strip negligible for \(A\le b^{15/19-\epsilon}\). The full seven-mark mean remains open. All estimates use ordinary full-positive rounding targets, not the unjustified restriction of full-lattice rounding to a two-coordinate support.


Run `node check.cjs` for 506,506 shell checks, 57,800 same-side weighted lifts, and 338,349 dyadic-width inequalities. These are checks of the finite algebra, not a proof of the asymptotic result.
