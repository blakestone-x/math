# Exact finite-magnitude and Gaussian-boundedness phases for all compact Hilbert ellipsoids

Blake Stone — January 1, 2027

## 1. Main result

All metrics here on subsets of a Hilbert space are its ordinary norm metric. Write \(\operatorname{Mag}(tK)\) for magnitude defined by the reciprocal of the infimum of
\[
 \sum_{i,j} w_iw_j e^{-t\|x_i-x_j\|_2},
 \qquad x_i\in K,\quad w_i\in\mathbb R,\quad \sum_iw_i=1,
 \tag{1}
\]
over finite lists and signed mass-one weights. The exponential norm kernel on a Hilbert space is strictly positive definite on distinct finite lists. Magnitude may be infinite.

For a sequence of positive semiaxes \(a_1,a_2,\ldots\to0\), define
\[
 E_a=\left\{x\in\ell_2:\sum_{i\ge1}\frac{x_i^2}{a_i^2}\le1\right\}.
 \tag{2}
\]
This is a compact convex centrally symmetric Hilbert ellipsoid. Without loss of generality we may reorder the axes in nonincreasing order; let \(A=\sup_i a_i\). The zero-axis and finite-rank cases can simply be treated in their closed linear spans.

**Theorem 1 (complete ellipsoid finiteness phase).** The following are equivalent for (2):
* \(\sum_i a_i^2<\infty\);
* \(E_a\) is Gaussian bounded (its extended first intrinsic volume in its Hilbert space is finite);
* \(\operatorname{Mag}(t E_a)<\infty\) for some \(t>0\);
* \(\operatorname{Mag}(t E_a)<\infty\) for every \(t>0\).

If the square-sum diverges, magnitude is infinite at every positive scale. For example the ellipsoid with \(a_i=i^{-1/2}\) has infinite magnitude at every scale, although all coordinate-axis segments alone, and their positive and symmetric convex hulls, are Gaussian bounded and have finite magnitude.

The quantitative lower bound that yields the result also improves the fixed-radius high-dimensional ball divergence. Put
\[
 E_n=\left\{x\in\mathbb R^n:\sum_{i=1}^n\frac{x_i^2}{a_i^2}\le1\right\},
 \quad W_n^2=\sum_{i=1}^n a_i^2,\quad A_n=\max_{i\le n}a_i.
\]
For fixed upper bounds \(A_n\le A_*,\,0<t\le T_*\) and all sufficiently large \(n\) (threshold depending only on these upper bounds), let
\[
 m=\left\lfloor\frac{n}{16\log11}\right\rfloor,\qquad
 b^2=\frac{W_n^2}{4n},\qquad L=(t^2b^2m)^{1/3}.
 \tag{3}
\]
Then
\[
 \boxed{\quad
 \operatorname{Mag}(t E_n)\ge
 \left(5e^{-L/8}
       +e^{-W_n^2/(16 A_n^2)}
       +4e^{-3n/8}\right)^{-1}.
 \quad}
 \tag{4}
\]
In particular (4) is uniform for \(t\) in any compact interval in \((0,\infty)\) and for arbitrary lists of positive axes bounded by \(A_*\). It proves infinite magnitude whenever \(W_n^2\to\infty\) under such an upper bound.

**Corollary 2 (dimension lower bound for ordinary Hilbert balls).** There are absolute constants \(c,C>0\) such that, for \(0<t\le T_*,\,0<r\le R_*\) and \(n\) sufficiently large in terms only of \(T_*,R_*\),
\[
 \operatorname{Mag}(t r B_2^n)\ge
       C^{-1}\exp\bigl(c(t^2 r^2 n)^{1/3}\bigr).
 \tag{5}
\]
No optimal growth rate is asserted. The estimate is valid for joint shrinking-radius/high-dimensional regimes as well as fixed radius.

### Exact prior and distinction

Meckes's *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, Mathematika 66 (2020), 343--355, [arXiv:1904.08923](https://arxiv.org/abs/1904.08923), Corollaries 2--3, proves the positive implication from Gaussian boundedness for general compact Hilbert bodies. We use that theorem; its proof and this sufficient direction are not new. The equivalence of Gaussian boundedness of the diagonal ellipsoid with square-summability of the semiaxes is also immediate from the classical Gaussian first intrinsic volume formula, reviewed in §4. Our contribution is necessity of that condition for finite magnitude for the entire ellipsoid class at arbitrary fixed positive scale. It is different from a divergence of first derivatives at zero: such derivative information alone would not suffice.

This is also different from the taxicab simplex examples in Leinster--Meckes's *Spaces of extremal magnitude*, [arXiv:2112.12889](https://arxiv.org/abs/2112.12889), and Z. He's December 10, 2026 [WRS-P006993-v1](https://worldresearchstate.com/research/papers/WRS-P006993/v/1/), which gives compact convex \(L_1\) counterexamples to the general first Holmes--Thompson width finiteness conjecture. Here the metric is ordinary Hilbert, and we prove the corresponding necessity for every ellipsoid, not a general assertion on all compact Hilbert convex sets.

Our preceding Chebyshev axis-shell argument treated orthogonal axis hulls and gave a lower bound involving \(\log n\). The new idea is to use full Gaussian probability measures as the individual radial competitors, which exactly keep the Laplace kernel dependent on the sum of the variance parameters. They can be truncated into the ellipsoid at exponentially small error even after multiplying by signed coefficients of exponential size in \(m\). This permits degree \(m\) proportional to dimension, rather than to its logarithm.

## 2. Gaussian shell mixture and exact signed energy

Fix \(n\) positive axes and integer \(m\ge1\). Let \(D=\operatorname{diag}(a_1,\ldots,a_n)\), and for \(j=0,\ldots,m\) let \(\gamma_j\) denote the probability law of
\[
 Y_j=\sqrt{\frac{j}{4nm}}\,D Z,\qquad
 Z\sim N(0,I_n).
 \tag{6}
\]
In particular \(\gamma_0=\delta_0\) and all covariance factors are at most \(1/(4n)\). For coefficients \(w_j\in\mathbb R\) satisfying \(\sum_{j=0}^m w_j=1\), let \(P(z)=\sum_{j=0}^m w_j z^j\). The signed mixture \(\sum_j w_j\gamma_j\) has total mass one, though it is not yet supported on \(E_n\).

Let \(Z'\) be independent standard Gaussian. For any pair of indices \(j,k\), the difference of independent draws from \(\gamma_j,\gamma_k\) has the same law as
\[
 \sqrt{\frac{j+k}{4nm}}\,D Z.
\]
This identity applies also when \(j=k\), in which case the draws within that law are independent. Hence writing
\[
 Q=\sum_{i=1}^n a_i^2 Z_i^2,\qquad S=\frac Q{W_n^2},
\]
the signed energy of the untruncated mixture is exactly
\[
 \begin{split}
 {\cal E}^{\rm untr}_t
 &=\sum_{j,k=0}^m w_jw_k\,\mathbb E
       \exp\left(-t\sqrt{\frac{j+k}{4nm}Q}\right)\\
 &=\mathbb E\int_0^\infty
       P\left(e^{-b^2 v S/m}\right)^2\,\eta_t(dv).
 \end{split}
 \tag{7}
\]
Here \(b^2\) is as in (3), and we used the usual one-sided stable subordination identity
\[
 \eta_t(dv)=\frac{t}{2\sqrt{\pi}}v^{-3/2}
             e^{-t^2/(4v)}\,dv,\qquad
 e^{-t\sqrt{s}}=\int_0^\infty e^{-v s}\,\eta_t(dv).
 \tag{8}
\]
The probability \(\eta_t\) is on \((0,\infty)\). Formula (7) follows by applying (8) to each pair and interchanging the finite sum, expectation, and integral; the resulting integrand is the square of the real polynomial. In particular no approximate Gaussian orthogonality or cancellation of a signed error is presumed.

We need the weighted Gaussian lower-tail bound
\[
 \mathbb P\{S<1/2\}\le
       \exp\left(-\frac{W_n^2}{16A_n^2}\right).
 \tag{9}
\]
Indeed set \(u=1/(4A_n^2)\); then \(2u a_i^2\le1/2\). The elementary inequality \(\log(1+z)\ge3z/4\) for \(0\le z\le1/2\) follows from \(\log(1+z)\ge z-z^2/2\). Using the exact Gaussian Laplace transform and Markov's inequality for \(e^{-uQ}\) gives
\[
 \begin{split}
 \mathbb P\{Q<W_n^2/2\}
 &\le e^{uW_n^2/2}
       \prod_{i=1}^n(1+2u a_i^2)^{-1/2}\\
 &\le \exp\left(\frac{uW_n^2}{2}-\frac{3uW_n^2}{4}\right)
   =\exp\left(-\frac{W_n^2}{16A_n^2}\right).
 \end{split}
\]
This bound becomes small precisely when the total squared semiaxis sum is large compared with the largest squared semiaxis; no lower bound on individual axes or empirical distribution assumption is required.

## 3. Truncation and the Chebyshev choice

Let \(\widetilde\gamma_j\) be \(\gamma_j\) conditioned on \(E_n\) for \(j>0\), and let \(\widetilde\gamma_0=\delta_0\). From (6), failure of \(Y_j\in E_n\) implies
\(\chi_n^2>4nm/j\ge4n\). Applying Markov's inequality to \(e^{\chi_n^2/4}\),
\[
 \gamma_j(E_n^c)\le e^{-n} 2^{n/2}\le e^{-n/2}.
 \tag{10}
\]
With total variation norm on signed measures (the convention \(\|\mu\|_{\rm TV}=|\mu|(\mathbb R^n)\)), conditioning a probability of failure probability \(p\) changes it by exactly \(2p\) in that norm. Hence \(\|\widetilde\gamma_j-\gamma_j\|_{\rm TV}\le2e^{-n/2}\). Since the kernel lies in \([0,1]\), each pair integral changes by at most \(4e^{-n/2}\): replace the two probability factors successively and bound by their individual total variation changes. The signed mixture \(\widetilde\nu=\sum_jw_j\widetilde\gamma_j\), supported on \(E_n\), therefore obeys
\[
 {\cal E}_t(\widetilde\nu)\le
       {\cal E}^{\rm untr}_t+
       4e^{-n/2}\left(\sum_j|w_j|\right)^2.
 \tag{11}
\]
All errors here control actual signed energy, not just positive-probability weights; this is the reason the exponential tail estimate is needed.

It is legitimate to use the signed Borel measure \(\widetilde\nu\) in deriving a lower bound on magnitude as defined in (1): partition its compact support into finitely many nonempty Borel sets of diameter tending to zero, replace the restriction of the signed measure to each set by its total mass at a selected point, and take a limit. Total mass stays one and total variation does not increase. Uniform continuity of the kernel on \(E_n\times E_n\) shows convergence of the energies. Thus any positive upper bound on \({\cal E}_t(\widetilde\nu)\) also bounds above the infimum of energies in (1); zero energy would imply infinite magnitude directly. We do not need a separate strict positive-definiteness result for arbitrary signed measures in this approximation.

Choose
\[
 v_0=\left(\frac{t^2}{b\sqrt m}\right)^{2/3},
 \quad q=\frac{b^2 v_0}{m}=(tb/m)^{4/3},
 \quad z_0=e^{-q},
 \quad
 P_m(z)=\frac{T_m(2z/z_0-1)}{T_m(2/z_0-1)} ,
 \tag{12}
\]
with \(T_m\) the Chebyshev polynomial of the first kind. Its coefficient sum is \(P_m(1)=1\). If \(q\le1/4\), then
\[
 |P_m(z)|\le1\quad(0\le z\le1),\qquad
 |P_m(z)|^2\le4 e^{-2 b\sqrt{m v_0}}
                  \quad(0\le z\le z_0),
 \quad
 \sum_j|w_j|\le11^m.
 \tag{13}
\]
For clarity these elementary facts follow as follows. The affine argument in the numerator maps \([0,z_0]\) onto \([-1,1]\), on which \(|T_m|\le1\); on \([z_0,1]\) its argument runs from 1 to \(2/z_0-1\), where \(T_m\) is positive increasing. Also
\[
 \operatorname{arcosh}(2e^q-1)\ge\sqrt q
\]
since \(\cosh\sqrt q\le1+q\le2e^q-1\) for \(q\le1/4\). The hyperbolic cosine formula for \(T_m\) gives the exponential bound. Finally \(z_0>1/2\) implies that the absolute coefficient sum of \(2z/z_0-1\) is at most 5. Induct in the Chebyshev recurrence \(T_{k+1}=2(2z/z_0-1)T_k-T_{k-1}\) and use submultiplicativity of the absolute coefficient sum to bound the numerator by \(11^m\); the denominator is at least one. This also shows explicitly that signed coefficients may be exponentially large.

The balanced threshold satisfies
\[
 b\sqrt{m v_0}=t^2/v_0=L
\]
as in (3). In (7), for \(S\ge1/2\) and \(v\ge2v_0\), one has \(vS\ge v_0\), so the argument of the polynomial is at most \(z_0\) and the smaller bound in (13) applies. Elsewhere use \(|P_m|\le1\). The Gaussian tail substitution \(y=t/(2\sqrt v)\) in (8) gives \(\eta_t((0,2v_0))=\operatorname{erfc}(t/(2\sqrt{2v_0}))\le e^{-t^2/(8v_0)}\). Combining with (9),
\[
 {\cal E}^{\rm untr}_t
 \le e^{-L/8}+4e^{-2L}
                +e^{-W_n^2/(16A_n^2)}
 \le 5e^{-L/8}+e^{-W_n^2/(16A_n^2)}.
 \tag{14}
\]
For \(m=\lfloor n/(16\log11)\rfloor\), the error in (11) is at most \(4e^{-n/2}11^{2m}\le4e^{-3n/8}\). Moreover \(m\ge n/(32\log11)\) for sufficiently large \(n\), and \(b\le A_n/2\). Thus \(q=(tb/m)^{4/3}\le1/4\) uniformly under the stated bounds \(t\le T_*,\, A_n\le A_*\) once \(n\) is sufficiently large. Substitute (14) in (11) and use the admissible finite atomic approximation to invert the bound. This proves (4).

For the ball with all \(a_i=r\), the middle error in (4) is exactly \(e^{-n/16}\) and \(b=r/2\). Also \(L\ge c_0(t^2r^2 n)^{1/3}\) for an absolute \(c_0>0\). For bounded \(t,r\) and all sufficiently large \(n\), both additional errors are at most constant multiples of \(e^{-L/8}\), since \(L\le C_{T_*,R_*}n^{1/3}\). Inverting then gives (5) with absolute constants. This proves Corollary 2 uniformly even if \(t,r\) vary in the indicated intervals.

## 4. Compact ellipsoids and the exact phase

The set (2) is norm closed, because its defining nonnegative series is the supremum of its continuous finite partial sums. It is convex and origin-symmetric. If the axes are ordered, the squared Euclidean norm of any tail beyond \(N\) is at most \(a_{N+1}^2\) throughout (2); the finite-coordinate projections are compact. This gives total boundedness and hence compactness. The finite ellipsoid \(E_n\), extended by zero tail, is an actual subset of \(E_a\).

If \(\sum_i a_i^2=\infty\), then \(W_n^2\to\infty\) and \(A_n\le A<\infty\). At every fixed \(t>0\) the quantity \(L\) in (3) grows without bound since \(m\asymp n\). Each term in the denominator of (4) therefore tends to zero. Monotonicity of magnitude under inclusion gives
\[
 \operatorname{Mag}(tE_a)\ \ge\ \sup_n\operatorname{Mag}(tE_n)=\infty
 \qquad(t>0).
\]
The estimates are uniform at scales \(t\) in compact subintervals of \((0,\infty)\). No exchange of a small-scale derivative with a dimension limit has occurred.

For Gaussian boundedness, the Gaussian support maximum of \(E_n\) is
\[
 \sup_{x\in E_n}\langle Z,x\rangle
       =\left(\sum_{i=1}^n a_i^2 Z_i^2\right)^{1/2}
       =\sqrt Q .
 \tag{15}
\]
Its expectation is bounded above by \(W_n\) by Cauchy--Schwarz. It is bounded below by an absolute positive multiple of \(W_n\), for example using \(\mathbb E Q=W_n^2\), \(\mathbb E Q^2=W_n^4+2\sum_i a_i^4\le3W_n^4\) and Paley--Zygmund's inequality. If the series of squared semiaxes is finite, the full infinite Gaussian series \(\sum_i a_i^2 Z_i^2\) is finite almost surely with finite expectation. Cauchy--Schwarz gives the infinite support supremum as the square root of that series (attained by the corresponding proportional vector, or by limits of finite maximizers), so it has finite expectation. The standard Gaussian support formula for first intrinsic volume gives finite extended \(V_1(E_a)\). Conversely the divergent expectations in (15) imply infinite extended first volume because the actual finite sections \(E_n\) are among the competitors in the definition. Thus Gaussian boundedness is equivalent to square summability.

If that sum is finite, Meckes's Gaussian-boundedness theorem already gives finite magnitude for every dilation of \(E_a\), since square summability and Gaussian boundedness are invariant under a fixed finite rescaling. This completes the proof of Theorem 1.

The argument also yields a general sufficient geometric obstruction to finite magnitude: if a compact convex subset of a Hilbert space contains translated finite-dimensional ellipsoids with bounded largest axes and unbounded sum of squared semiaxes, its magnitude is infinite at every scale. Rotations, translations and inclusion preserve the comparisons above. This is an obstruction only, not a characterization of arbitrary convex sets; in particular, Gaussian boundedness of an arbitrary body is not reduced here to its inscribed ellipsoids.

## 5. References and scope

* M. W. Meckes, *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, Mathematika 66 (2020), 343--355, [1904.08923](https://arxiv.org/abs/1904.08923), Corollaries 2 and 3 (Gaussian boundedness implies finite magnitude).
* M. W. Meckes, *Magnitude and Holmes--Thompson intrinsic volumes of convex bodies*, Canad. Math. Bull. 66 (2023), 854--867, [2206.02600](https://arxiv.org/abs/2206.02600), Conjecture 1.5 is the wider \(L_1\) criterion, already disproved by He.
* T. Leinster and M. W. Meckes, *Spaces of extremal magnitude*, [2112.12889](https://arxiv.org/abs/2112.12889).
* Z. He, *A compact convex L1 set with finite magnitude and infinite Holmes--Thompson width*, December 10, 2026, [WRS-P006993-v1](https://worldresearchstate.com/research/papers/WRS-P006993/v/1/).
* S. Willerton, *The magnitude of odd balls via Hankel determinants of reverse Bessel polynomials*, [1708.03227](https://arxiv.org/abs/1708.03227), and J. Barceló and A. Carbery, *On the magnitudes of compact sets in Euclidean spaces*, Amer. J. Math. 140 (2018), 449--494. Their exact odd-dimensional formulas and finite-dimensional potential theory are distinct from the uniform fixed-scale lower bound above.

The exact finiteness phase is for Hilbert ellipsoids. Its proof does not settle Gaussian-boundedness necessity for every compact convex set of a Hilbert space. No claim is made about the sharp high-dimensional rate, nor about finite magnitude in non-Hilbert \(\ell_p\) ellipsoids with a different ambient norm.


### Current-source comparison

V. S. Pendyala, [*Thirteen Results in Magnitude Theory*, 2610.13958](https://borowiecki.dev/pdf/2610.13958), Theorem 3.1, and Z. He's [WRS-P005029-v1](https://worldresearchstate.com/research/papers/WRS-P005029/v/1/) concern maximal signed distance energy and first variation in compact Euclidean convex sets. They do not establish the uniform fixed-positive-scale estimates with growing dimension used here. He's [WRS-P006827-v1](https://worldresearchstate.com/research/papers/WRS-P006827/v/1/) concerns distinct small-scale phenomena in compact taxicab-metric spaces, where all-scale finiteness need not itself imply the one-point property. Those results are complementary to the present ordinary Hilbert phase theorem. Current source comparisons and independent mathematical reviews found no overlap with the precise fixed-scale finiteness phase proved here and no unresolved issue in the proof.

