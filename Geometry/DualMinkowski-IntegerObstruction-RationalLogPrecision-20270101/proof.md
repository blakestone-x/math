# Exponential coefficient-precision obstruction for rational log-support and scientific-notation dual Minkowski outputs

This is a companion to the exact fixed-dimensional computational phase theorem, immutable https://github.com/blakestone-x/math/blob/d70703629011e7f3a348ed4b1685dc24373123aa/Geometry/DualMinkowski-FixedDimensionBitComplexity-NonintegerAlgorithm-IntegerOutputObstruction-20270101/paper.pdf . For this standalone planar proof, write \(J_1(K)=\int_K |z|^{-1}dz\). Normalized degree-one dual masses are fractions of this integral in the radial cones over each normal pair's facets. The same elementary derivative of \(J_1(K(e^x))\) in \(x_i\) is the corresponding radial cone integral, and their sum is \(J_1\) by homogeneity. This follows directly by polar integration and almost-everywhere unique active label, with dominated convergence as in the parent paper. No all-dimensional log-BM theorem is assumed here.

## 1. Rational logarithmic supports can be exponentially long

The parent theorem's first obstruction rules out standard rational supports. A proposed workaround is to output explicitly rational logarithms \(x_i\), defining the actual support to be \(e^{x_i}\), so even huge aspect ratios are representable by a short binary exponent. We now show that this representation still fails on a strictly feasible family with only three unoriented directions in \(n=2,q=1\). The result is unconditional; it does not assert impossibility of general symbolic expressions such as sums of separated scales.

**Theorem.** For \(n=2,q=1\), consider \(u_1=(1,0),u_2=(1,1),u_3=(-1,1)\), masses \(p=(1-\delta,\delta/3,2\delta/3)\), tolerance \(\epsilon=\delta/100\), with \(\delta=2^{-B}\). These have input length \(O(B)\) and satisfy the classical strict subspace concentration condition. Every explicit rational-log list \(x_i\in\mathbb Q\), defining positive supports \(h_i=e^{x_i}\) and meeting the mass tolerance, has binary length at least \(c2^B\) for all sufficiently large \(B\). The same conclusion holds for rational logarithms to any fixed integer base greater than one. It also holds for explicit floating/scientific notation with an arbitrary binary-encoded integer exponent and rational normalized mantissa in any fixed integer base.

All directions are distinct and the classical strict condition for \(q=1\) is simply that every proper nonzero subspace has mass less than one, immediate from positivity. We first note exact real solvability independently of any log-BM assumption. With \(x\) ordered, choose a greedily accepted basis with widths \(a_1\le a_2\). The body is contained in its basis parallelogram; after a fixed invertible linear transformation, its \(J_1\) is bounded by a data-dependent constant times the weighted moment of a coordinate rectangle with halfwidths \(a_1,a_2\). That integral is at most \(C a_1(1+\log(a_2/a_1))\): for each first-coordinate \(y\ne0\), integrate the second coordinate using the bound \(C(1+\log_+(a_2/|y|))\) and then integrate over \(|y|\le a_1\). Hence
\[
 \log J_1(K(e^x))\le C_0+x_{\min}+\log(1+x_{\max}-x_{\min}).
\]
The first greedy accepted index is the first nonzero normal, so indeed \(a_1=e^{x_{\min}}\). The objective \(p\cdot x-\log J_1(K(e^x))\) is at least \(-C_0+p_{\min}(x_{\max}-x_{\min})-\log(1+x_{\max}-x_{\min})\). The linear lower term follows from the contribution of an index of maximal \(x_i\), and all remaining terms relative to \(x_{\min}\) are nonnegative. Thus the objective is coercive on \(H\), has a minimizer, and the elementary radial derivative described above gives all the required masses by stationarity, whether or not the objective is convex. Rational log lists can approximate any real solution in mass by continuity.

For every approximate solution satisfying tolerance, all three directions are genuine facets because their target masses are positive and exceed the tolerance. Write the widths \(a,b_2,b_3\). By common scaling (which does not change normalized masses), take \(a=1\), and set
\[
 M=(b_2+b_3)/2,\qquad e=(b_2-b_3)/2 .
\]
This normalization is used only geometrically; it does not require the original output logs to be integers or rationally scaled by some inexact computation. The body is
\[
 |x|\le1,\qquad |x+y|\le M+e,\quad |-x+y|\le M-e .
\]
At fixed \(x\), its upper boundary is \(M-|x-e|\) and its lower boundary is \(-M+|x+e|\). Their separation is \(2(M-\max(|x|,|e|))\), since \(|x-e|+|x+e|=2\max(|x|,|e|)\). The strip \(|x|\le1\) has genuine vertical edges only if \(M>1\) (and both widths positive), while both opposite high-facet pairs are genuine only if \(|e|<1\): the switch of the two top lines occurs at \(x=e\), and the bottom switches at \(-e\). If \(|e|\ge1\), one pair has no positive-length intersection with the strip. Reflecting \(x\mapsto-x\) if necessary, assume \(0\le e<1\); the high masses may thereby exchange labels, which is immaterial to the bounds.

Let \(L,H\) be the respective derivatives of \(J_1\) under low and combined high log-width scaling. By the elementary radial derivative or the facet first-variation formula, these derivatives are integrals of \(|z|^{-1}\) on each corresponding facet weighted by its distance from the origin; they are nonnegative and \(L+H=J_1\) by degree-one homogeneity. In particular \(p_2(K)+p_3(K)=H/J_1\).

At \(x=1\), the vertical edge has center \(e\) and length \(2(M-1)\), and the edge at \(x=-1\) is its opposite. Its distance from zero is one and all its points have norm at least one, so
\[
 L\le4(M-1).
\]
The smaller high width is \(b_3=M-e\). Its top edge occupies \(x\in[-1,e]\), with \(y=M-e+x\), so its Euclidean length is at least \(\sqrt2\); its distance from the origin is \(b_3/\sqrt2\). All its points have norm at most \(M+2\): indeed \(|x|\le1\), \(|y|\le M+1\), and \(\sqrt{1+(M+1)^2}\le M+2\). This single edge contributes at least
\[
 H\ge\frac{M-e}{M+2}\ge\frac{M-1}{M+2}. \tag{24}
\]
For \(1<M\le2\), this gives \(H\ge(M-1)/4\), hence \(H/(L+H)\ge1/17\).

For \(M\ge2\), (24) gives \(H\ge1/4\). The body lies in the rectangle \([-1,1]\times[-M-1,M+1]\), whose \(J_1\) is at most \(C(1+\log M)\), by the same elementary coordinate integral used above. Therefore in all cases
\[
 p_2(K)+p_3(K)\ge\frac{c}{1+\log M}.
\]
Our target and tolerance require the left hand side at most \(2\delta\). For large \(B\), we obtain \(M\ge \exp(c'/\delta)\) after absorbing the additive one. On the other hand if \(b_2=b_3\), reflection \(x\mapsto-x\) preserves the body and exchanges the two high labels, forcing their masses equal. The prescribed high masses differ by \(\delta/3\), and the error tolerance is \(\delta/100\), so their actual masses cannot be equal. Consequently \(b_2\ne b_3\), while \(|b_2-b_3|=2|e|<2\) and \(\min(b_2,b_3)\ge M-1\). Therefore
\[
 0<|\log b_2-\log b_3|\le \frac{2}{M-1}
 \le \exp(-c''/\delta) \tag{25}
\]
for all sufficiently large \(B\). The difference in (25) equals the difference of the original output logarithms, since common scaling subtracts the same number from both. A nonzero difference of two explicitly encoded rational numbers whose joint numerator/denominator binary length is \(L_{\rm out}\) has absolute value at least \(2^{-L_{\rm out}}\): its numerator is a nonzero integer after taking the product denominator, whose binary length is at most the sum of the two denominator lengths. Applying this to (25) yields \(L_{\rm out}\ge c'''2^B\). For base \(k>1\), divide the log difference by the constant \(\log k\), with the same conclusion.

This second lower bound concerns coefficient precision, not only numerical magnitude: after common normalization the two large high supports must be distinct but separated by an exponentially small difference in logarithmic coordinates. It prevents a general polynomial Turing-bit solver even if the chosen output format consists of explicitly rational exponents of an exponential. It still does not exclude richer compressed encodings with symbolic separated-scale expressions or real-arithmetic access.


**Scientific-notation consequence.** Suppose supports are encoded by pairs \(h_i=k^{E_i}m_i\) for a fixed integer \(k\ge2\), with arbitrary integer exponents \(E_i\) in binary and positive rational mantissas \(1\le m_i<k\). The same target requires exponential total mantissa precision, regardless of how large an exponent is allowed. Indeed (25) implies the support ratio is \(1+O(e^{-c/\delta})\) and is not exactly one. Since the two mantissas lie in \([1,k)\), once that ratio lies in \((1/k,k)\), the integer difference \(E_2-E_3\) must be in \(\{-1,0,1\}\); a difference of magnitude at least two would give ratio outside this interval. Thus the ratio is the rational number \(k^{E_2-E_3}m_2/m_3\), with numerator and denominator binary lengths at most the sum of the four mantissa numerator and denominator lengths plus a constant depending on \(k\). The difference of this rational number from 1 is a nonzero rational of magnitude at least \(2^{-L_{\rm out}-O_k(1)}\). But (25) gives the upper bound \(C e^{-c/\delta}\) by the mean value theorem applied to the exponential on \([-1,1]\). This implies \(L_{\rm out}\ge c_k2^B\) again. Thus replacing an explicit rational width by a conventional arbitrary-exponent floating-point encoding is also insufficient: the large two widths have to agree to exponentially many mantissa bits.

## Review receipt

Comb, discovery and prior reviewers independently reconstructed the exact 8,417-byte mathematical core: HARD, including elementary existence without any convexity premise, genuine facet inequalities for both high normals and both signs of the switch, the high derivative lower bound even as one high width tends to zero, the bit-size argument for the nonzero logarithmic difference, and the bounded exponent-difference argument for scientific notation. Current prior gate GREEN: live WRS14,045 and AIRR5,295 broad dual Minkowski plus algorithm/bit/output-obstruction/mantissa aliases zero relevant; targeted current search found only ordinary Minkowski algorithms, no rational log coefficient-precision lower bound. Own exact computational theorem explicitly cited above. Root review pending. The parent theorem's explicit rational width obstruction is credited; this companion addresses a different proposed output representation. No arbitrary symbolic or general compressed encoding lower bound is asserted.
