# Disjointness of the Gutkin resonance spectra

December 17, 2026. This proves the nonintersection of the nontrivial resonance sets in Eugene Gutkin, *Capillary floating and the billiard ball problem*, Conjectures 1 and 2. The consequence for the nonlinear fence problem is only about the possible frequencies of a deformation at a circle, not that the global fence conjecture is solved.

## Theorem

For integers \(2\le m<n\), the equations
\[
\tan(m\delta)=m\tan\delta,\qquad \tan(n\delta)=n\tan\delta
\]
have no common solution \(0<\delta<\pi/2\). Equivalently, the resonance polynomials of Gutkin have no common roots other than their excluded roots \(1,-1\). In particular any circular baseline in the equal-length fence compatibility problem has at most one nontrivial positive resonant Fourier index.

## 1. Unit-circle conjugates and the height upper bound

For \(j\ge2\), put
\[
P_j(Z)=(j-1)Z^{j+1}-(j+1)Z^j+(j+1)Z-(j-1).
\]
At \(z=e^{2i\delta}\), the tangent equation is equivalent to
\[
 z^j=\frac{(j+1)z-(j-1)}{(j+1)-(j-1)z},\tag{1}
\]
by \(i\tan\delta=(z-1)/(z+1)\) and \(e^{2iu}=(1+i\tan u)/(1-i\tan u)\). For \(z\ne\pm1\) on the unit circle the right-hand denominator never vanishes, and equality cannot give \(z^j=-1\): the latter equation would reduce to \(2z+2=0\). Thus there is no angle-pole loophole. Equation (1) implies \(P_j(z)=0\). At \(1\), the polynomial has a triple root: its value and first two derivatives vanish, and \(P_j'''(1)=(j+1)j(j-1)>0\).

Every other root is on the unit circle. Indeed \(w(\theta)=\cos\theta+i j\sin\theta\), \(0\le\theta\le\pi\), has a continuous argument \(\beta\) increasing from \(0\) to \(\pi\), and \(\beta'=j/(\cos^2\theta+j^2\sin^2\theta)\). The strictly increasing \(\theta\mapsto j\theta-\beta(\theta)\) runs from \(0\) to \((j-1)\pi\); each intermediate integer multiple of \(\pi\) gives a distinct root \(e^{2i\theta}\) by (1), as the right side there is \(w/\overline w\). These \(j-2\) roots, and the triple root, account for degree \(j+1\). This also justifies the polynomial formulation, by reflection in the real axis when necessary. The possible root \(-1\) is deliberately excluded.

Suppose both \(m,n\) resonate at \(\delta\). The algebraic number \(z=e^{2i\delta}\) has degree \(d\le m-2\) and all conjugates of modulus one. Cyr's theorem [2] excludes a rational \(\delta/\pi\) in the interior range, so \(z\) is not a root of unity. By Kronecker's theorem it is not an algebraic integer. Hence its primitive integral minimal polynomial has positive leading coefficient \(c\ge2\), and the absolute logarithmic Weil height is
\[
h(z)=\frac{\log c}{d}.
\]
In particular \(m\ge4\), because \(m=2\) leaves no nontrivial roots, and the \(m=3\) polynomial has only one root apart from \(1\), namely \(-1\).

Let \(M_n[X:Y]=[(n+1)X-(n-1)Y:-(n-1)X+(n+1)Y]\). The two rows have archimedean coefficient absolute sums \(2n\); at nonarchimedean places all coefficients have absolute value at most \(1\). By the projective-height definition in a number field containing \(z\), the local max norm of the image is at most \(2n\) times the original norm at every archimedean place, and at most the original norm at each finite place. The archimedean local-degree weights sum to the field degree. (The matrix determinant is \(4n\ne0\).) Therefore
\[
  n h(z)=h(z^n)=h(M_n[z:1])\le h(z)+\log(2n).
\]
It follows that
\[
 2^{n-1}\le c^{n-1}\le (2n)^d\le(2n)^{m-2}. \tag{2}
\]

## 2. Exact nonarchimedean spacing of resonant indices

Since \(z\) is not an algebraic integer there is a rational prime \(p\) and a finite-place valuation \(v\) on a field containing \(z\), normalized by \(v(p)=1\), such that \(v(z)=-r<0\). For any resonant integer \(j\), use \(g_j=\min(v(j-1),v(j+1))\), which is \(0\) or \(1\), and divide both coefficients \(j\pm1\) in (1) by \(p^{g_j}\). At least one resulting coefficient is a unit. If the normalized \(j-1\) is a unit, then the denominator's valuation is \(-r\) and the numerator's valuation is at least \(-r\); their quotient cannot have valuation \(-jr\). Thus the normalized \(j-1\) is not a unit and the normalized \(j+1\) is a unit. The numerator now has valuation \(-r\), by its unique least-valuation term. The denominator therefore has valuation \((j-1)r>0\). The latter positive valuation requires the normalized terms of the denominator to cancel modulo the maximal ideal, hence \(v(j-1)-g_j=r\). This also shows \(r\) is a positive integer.

Consequently \(v(j+1)=g_j,\ v(j-1)=g_j+r\), and \(g_j=v(2)=:g\) follows from the difference of \(j+1,j-1\), which have unequal valuations. For the unnormalized denominator \(D_j=(j+1)-(j-1)z\), we have
\[
 v(j-1)=g+r,\qquad v(D_j)=g+(j-1)r.
\]
Compare resonances \(n>m\) by the exact identity
\[
 (m-1)D_n-(n-1)D_m=2(m-n).
\]
The two terms on the left have distinct valuations \(2g+nr\) and \(2g+mr\), so
\[
 v_p(n-m)=mr+g.
 \tag{3}
\]
Because \(n-m\) is a positive integer, \(n\ge m+p^{mr+g}\ge m+2^m\).

## 3. Contradiction

Put \(N=m+2^m\), so \(N\ge 2(m-2)+1\). The sequence \(2^{j-1}/(2j)^{m-2}\) is strictly increasing for integers \(j\ge N\): its ratio at consecutive terms is \(2/(1+1/j)^{m-2}>2e^{-1/2}>1\). But \(2N\le2^{m+2}\), and \(2^m\ge m^2\) for integer \(m\ge4\) by induction. Thus
\[
 (m-2)\log_2(2N)\le m^2-4<N-1.
\]
For all \(n\ge N\), this contradicts (2). This proves the theorem.

## Consequence for constant-angle billiards and capillary floating

In the published journal version [1, §8], Gutkin's Proposition 8 and Theorem 4 deduce the noncircular, non-right-angle classification using this disjointness conjecture. In his regularity class that deduction is now unconditional: a noncircular regular planar billiard with constant-angle caustic at a non-right angle has radius of curvature, as a function of its tangent angle, of the form \(c+a\cos(n\theta)+b\sin(n\theta)\) with one uniquely determined \(n\ge4\), \(0<\sqrt{a^2+b^2}<c\), and \(\tan(n\delta)=n\tan\delta\). The same family gives Gutkin's non-right-angle, noncircular capillary-neutral domains in the model of [1, Theorem 6(1), journal version]. This makes the existing classification deductions unconditional; it does not purport to reprove their geometric equivalences or address right angles, other floating models, or general billiard integrability.

[1] Eugene Gutkin, *Capillary floating and the billiard ball problem*, especially the equivalence of his Conjectures 1 and 2, [journal article](https://doi.org/10.1007/s00021-011-0071-0), [arXiv version](https://arxiv.org/abs/1012.2448).
[2] Van Cyr, *A number theoretic question arising in the geometry of plane curves and in billiard dynamics*, Theorem 1, [arXiv:1103.5072](https://arxiv.org/abs/1103.5072). This supplies rational-angle exclusion, not disjointness for a single irrational angle.
[3] For absolute/projective logarithmic height and Kronecker's theorem, see Bombieri and Gubler, *Heights in Diophantine Geometry*, [Chapter 1](https://doi.org/10.1017/CBO9780511542879). The only height facts used are the product-formula definition, its power identity, and the leading-coefficient formula for an algebraic number all of whose conjugates have modulus one. The matrix inequality has been derived directly above.

No numerical computation is needed. At an interior circular fence baseline, the Fourier linearization of the independently audited nonlinear moments agrees with the resonance condition, so the theorem identifies the only possible nonconstant first-order pressure frequency, if any. It does not eliminate corrections at nonlinear order, where the previously proved forced second harmonic applies, or settle general nonlinear/global rigidity. Literature priority for any claim needs separate checking.
