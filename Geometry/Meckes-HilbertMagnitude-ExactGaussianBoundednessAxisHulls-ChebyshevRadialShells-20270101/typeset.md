# An exact Gaussian-boundedness criterion for Hilbert-space axis hulls via Chebyshev radial-shell competitors

Blake Stone — January 1, 2027

## 1. Results

All the metrics in this paper on subsets of a Hilbert space are its **ordinary norm metric**, rather than its squared norm or an independently given metric of negative type. For \(X\) compact write
\[
 \operatorname{Mag}(tX)=
 \sup_{\substack{x_i\in X,\ w_i\in\mathbb R\\\sum_iw_i=1}}
 \left(\sum_{i,j} w_i w_j e^{-t\|x_i-x_j\|_2}\right)^{-1}.
 \tag{1}
\]
The supremum is over finite lists (or signed finitely supported measures); positive definiteness gives a positive denominator. The value may be infinite. We also use this same supremum on bounded sets without assuming compactness; all conclusions about compactness are made separately.

Let \(a_1\ge a_2\ge\cdots>0\) with \(a_i\to0\), and put
\[
 \begin{aligned}
 X_a&=\bigcup_{i\ge1}[0,a_i]e_i,&
 K_a&=\overline{\operatorname{conv}}\left(\{0\}\cup\{a_i e_i:i\ge1\}\right)
       \subset\ell_2,\\
 K_a^\pm&=\overline{\operatorname{conv}}\left(\{\pm a_i e_i:i\ge1\}\right),&
 B(a)&=\sup_{i\ge1}a_i\sqrt{\log(i+1)}.
 \end{aligned}
 \tag{2}
\]
These three sets are compact.

**Theorem 1 (exact phase for all three axis models).** The following are equivalent:
1. \(B(a)<\infty\).
2. \(K_a\) is a Gaussian-bounded convex body in its Hilbert space (its extended first intrinsic volume is finite).
3. \(K_a^\pm\) is Gaussian bounded.
4. For any one of \(X_a,K_a,K_a^\pm\), magnitude is finite at some positive scale.
5. For each of these three sets, magnitude is finite at every positive scale.

In particular there are compact convex, centrally symmetric, Hilbert-space sets of infinite magnitude at every positive scale, and the necessity direction of the Gaussian-boundedness criterion holds throughout this infinite-dimensional class. For example take \(a_i=(\log(i+1))^{-\beta}\): the phase is finite for \(\beta\ge1/2\) and infinite at every scale for \(0<\beta<1/2\).

The quantitative ingredient is a signed competitor supported on finitely many equal-radius shells along coordinate axes. It is stated explicitly since it also proves a dimension-divergence theorem and topological consequences.

**Theorem 2 (uniform radial-axis lower bound).** Let
\[
 A_{n,r}=\bigcup_{i=1}^{n}[0,r]e_i\subset\mathbb R^n,
\]
where \(r>0\). For every fixed \(R,T>0\) there are absolute positive constants \(c,C\) and a threshold \(N(R,T)\) such that for \(n\ge N(R,T)\), \(0<r\le R\), and \(0<t\le T\),
\[
 \operatorname{Mag}(t A_{n,r})
 \ \ge\ C^{-1}\exp\bigl(c(t^2r^2\log n)^{1/3}\bigr),
 \tag{3}
\]
whenever \(t^2 r^2\log n\ge1\). A slightly stronger estimate with an explicit second error \(n^{-1/2}\) is proved below. Since \(A_{n,r}\subset rB_2^n\), this implies \(\operatorname{Mag}(t rB_2^n)\to\infty\) for every fixed \(r,t>0\), uniformly for \(t\) in compact subintervals of \((0,\infty)\). We do not claim that the dimension-growth rate (3) is optimal.

**Corollary 3.** There exist compact ordinary Hilbert ellipsoids with infinite magnitude at every positive scale. More precisely, any ellipsoid
\[
 E_a=\left\{x\in\ell_2:\sum_{i\ge1}\frac{x_i^2}{a_i^2}\le1\right\}
 \tag{4}
\]
with the sequence in (2) and \(B(a)=\infty\) has that property. No claim of a complete phase for ellipsoids is made when \(B(a)<\infty\) and \(\sum_i a_i^2=\infty\).

**Theorem 4 (generic all-scale infiniteness).** Let \(H\) be infinite-dimensional separable Hilbert space. In the Hausdorff hyperspace of nonempty compact convex subsets of \(H\), the sets for which magnitude is infinite at every positive scale form a dense \(G_\delta\). The sets with finite magnitude at every positive scale are dense as well. The same assertions hold for the closed subspace of origin-symmetric compact convex sets. Statements about residuality refer to these complete metric hyperspaces, not to any measure on the space of convex bodies.

For general compact spaces of negative type, the analogous result holds in the Gromov--Hausdorff space of isometry classes: infinite magnitude at every positive scale is residual and dense, whereas finite magnitude at every scale is dense. The latter density can in fact be achieved on the same set with arbitrarily small bi-Lipschitz distortion by the radial regularization in our companion result.

### Antecedents and distinct scope

The finite-magnitude implication for Gaussian-bounded compact Hilbert bodies is already proved by M. W. Meckes, *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, Mathematika 66 (2020), 343--355, [arXiv:1904.08923](https://arxiv.org/abs/1904.08923), Corollaries 2 and 3. We use it as an input. Gaussian boundedness of the axis hulls has a simple independent Gaussian-tail characterization; this characterization is not claimed as new. The new step establishes the reverse magnitude implication for the axis class by the signed radial competitor (3), which also supplies all-scale generic infinite magnitude. The argument does not rely on the Euclidean-ball first variation, since information at a shrinking scale alone would not yield divergence at a fixed positive scale with rising dimension.

We distinguish this from T. Leinster and M. W. Meckes, *Spaces of extremal magnitude*, [arXiv:2112.12889](https://arxiv.org/abs/2112.12889), Theorem 2.1, their compact infinite-magnitude examples using simplex geometry in the taxicab metric. We also distinguish the ordinary Hilbert result from Z. He, *A compact convex L1 set with finite magnitude and infinite Holmes--Thompson width*, December 10, 2026, [WRS-P006993-v1](https://worldresearchstate.com/research/papers/WRS-P006993/v/1/), which disproves Meckes's broader \(L_1\) finiteness conjecture by products of fixed-mass simplices. Our Hilbert axis result instead verifies necessity in a specified Hilbert class. Neither a universal Hilbert finiteness criterion nor a general conclusion about Hadwiger intrinsic volumes is asserted.

## 2. A signed shell computation

We first prove Theorem 2. A useful representation of the exponential of Euclidean distance is the classical one-sided stable subordination identity
\[
 e^{-t\sqrt{s}}=\int_0^\infty e^{-v s}\,\eta_t(dv),\qquad
 \eta_t(dv)=\frac{t}{2\sqrt\pi}v^{-3/2}e^{-t^2/(4v)}\,dv
 \quad(s\ge0,\ t>0).
 \tag{5}
\]
This is the elementary Gaussian integral after the substitution \(u=t/(2\sqrt v)\) (or the Laplace transform of the standard Lévy density); its mass at \(s=0\) is one. In particular
\[
 \eta_t((0,v_0))=\frac2{\sqrt\pi}
           \int_{t/(2\sqrt{v_0})}^\infty e^{-u^2}\,du
    \le e^{-t^2/(4v_0)} .
 \tag{6}
\]
The last inequality follows, for example, by differentiating \(e^{-u^2}-\operatorname{erfc}(u)\): it vanishes at zero and infinity and has only one interior maximum.

Fix an integer \(m\ge1\). For coefficients \(w_0,\ldots,w_m\in\mathbb R\) with \(\sum_{j=0}^m w_j=1\), let
\[
 s_j=\frac{jr^2}{m},\quad r_j=\sqrt{s_j},\quad
 P(z)=\sum_{j=0}^m w_j z^j.
\]
Put mass \(w_0\) at the origin and mass \(w_j/n\) at each of \(r_j e_i\), \(1\le i\le n\), for \(j=1,\ldots,m\). This is an admissible signed mass-one measure on \(A_{n,r}\). The points with \(j>0\) are distinct except for identical indices; the origin receives just the single weight \(w_0\).

For different coordinates \(i\ne i'\), the distance between \(r_j e_i\) and \(r_k e_{i'}\) is \(\sqrt{s_j+s_k}\). The fraction of pairs of coordinate indices which agree is \(1/n\), and their distance is \(|r_j-r_k|\). When either shell is the origin the two distances coincide. Hence the kernel energy of this competitor is exactly
\[
 \begin{aligned}
 {\cal E}_{n,t}(w)
 &=\sum_{j,k=0}^m w_j w_k e^{-t\sqrt{s_j+s_k}}\\
 &\quad+\frac1n\sum_{j,k=1}^m w_j w_k
       \left(e^{-t|r_j-r_k|}
                    -e^{-t\sqrt{s_j+s_k}}\right)\\
 &\le \int_0^\infty P(e^{-r^2 v/m})^2\,\eta_t(dv)
                 +\frac1n\left(\sum_{j=0}^m|w_j|\right)^2.
 \end{aligned}
 \tag{7}
\]
The integral equality for the first line follows by (5) and the finite expansion of the square. The remaining inequality is valid for signed weights: each kernel difference lies between zero and one, so its absolute weighted sum is bounded by the square of the coefficient \(\ell_1\)-norm. The possible space dimension in (7) is simply \(n\); no high-dimensional independence or limit of random shell centers is required.

## 3. Endpoint-concentrated Chebyshev polynomial

Choose a number \(v_0>0\), and write
\[
 q=\frac{r^2 v_0}{m},\qquad z_0=e^{-q}.
\]
For the Chebyshev polynomial \(T_m\) of the first kind set
\[
 P_m(z)=\frac{T_m(2z/z_0-1)}{T_m(2/z_0-1)}.
 \tag{8}
\]
The denominator is positive since \(2/z_0-1>1\), and \(P_m(1)=1\), giving exactly the mass condition in (7).

Assume temporarily \(q\le1/4\), which in our choice below will hold uniformly. For \(z\in[0,z_0]\), the numerator argument belongs to \([-1,1]\), so \(|P_m(z)|\le 1/T_m(2/z_0-1)\). For \(z\in[z_0,1]\), the argument belongs to \([1,2/z_0-1]\), and \(T_m\) is positive increasing there. Thus \(|P_m(z)|\le1\) over the entire \([0,1]\).

Let \(x=2/z_0-1=2e^q-1\). We have
\[
 \operatorname{arcosh} x\ \ge\ \sqrt q\qquad(0<q\le1/4).
 \tag{9}
\]
For instance \(\cosh\sqrt q\le1+q\) when \(q\le1\), by its series and \(\sum_{k\ge1}1/(2k)!<1\), while \(x\ge1+2q\). Since \(T_m(x)=\cosh(m\operatorname{arcosh}x)\), (9) gives
\[
 \sup_{0\le z\le z_0}|P_m(z)|^2
     \le 4e^{-2m\sqrt q}=4e^{-2r\sqrt{m v_0}}.
 \tag{10}
\]

The coefficient norm also has a simple uniform bound. For a polynomial \(p\), write \(\|p\|_{\mathrm{coef},1}=\sum|\operatorname{coeff}(p)|\). It is submultiplicative for ordinary polynomial multiplication. Because \(z_0\ge e^{-1/4}>1/2\), the affine substitution \(u(z)=2z/z_0-1\) has norm at most \(5\). The recurrence \(T_{k+1}(u)=2u T_k(u)-T_{k-1}(u)\) therefore gives inductively
\[
 \|T_k(u)\|_{\mathrm{coef},1}\le11^k\qquad(k\ge0),
\]
using \(T_0=1\), \(T_1=u\), and \(10\cdot11^k+11^{k-1}\le11^{k+1}\). Division by the denominator in (8), which is at least one, implies
\[
 \sum_{j=0}^m|w_j|=\|P_m\|_{\mathrm{coef},1}\le11^m.
 \tag{11}
\]

Substitute \(P_m\) into (7). For \(v\le v_0\), its argument lies in \([z_0,1]\); for \(v\ge v_0\), in \([0,z_0]\). By (6), (10), (11),
\[
 {\cal E}_{n,t}(w)
   \le e^{-t^2/(4v_0)}+4e^{-2r\sqrt{m v_0}}+\frac{11^{2m}}{n}.
 \tag{12}
\]
Take the balanced threshold
\[
 v_0=\left(\frac{t^2}{r\sqrt m}\right)^{2/3}.
\]
Then
\[
 t^2/v_0=r\sqrt{m v_0}=(t^2r^2 m)^{1/3}=:L,
 \qquad q=(tr/m)^{4/3}.
 \tag{13}
\]
In particular \(q\le1/4\) once \(m\ge C_0TR\), uniformly even as \(r\downarrow0\) or \(t\downarrow0\). For sufficiently large \(n\), let \(m=\lfloor(\log n)/(4\log11)\rfloor\). Then \(m\ge(\log n)/(8\log11)\), and \(11^{2m}/n\le n^{-1/2}\). It follows that
\[
 \boxed{\quad
 \operatorname{Mag}(t A_{n,r})\ge
       \left(5e^{-(t^2r^2 m)^{1/3}/4}+n^{-1/2}\right)^{-1}.
 \quad}
 \tag{14}
\]
The energy positivity of the chosen competitor follows automatically from the strictly positive definite kernel and its nonzero total weight, so inversion in (14) is legitimate. For \(t\le T,r\le R\) and all sufficiently large \(n\), the \(n^{-1/2}\) term is at most \(e^{-L/4}\), since \(L\le (T^2R^2 m)^{1/3}=O_{T,R}((\log n)^{1/3})\). Thus (14) proves (3) with absolute \(C=6\) and an absolute positive \(c\). In fact the bound, with that threshold, holds also when the parameter in (3) is smaller than one (and one may always substitute the trivial lower bound 1). The uniform divergence assertion follows immediately if \(tr\) is bounded below by a positive constant.

The role of the signed weights is essential; positive shell weights could not concentrate the Laplace energy near \(v=0\). The estimate uses only the axis segments, not the interior of a ball, and separates the approximation error \(n^{-1}\) from the polynomial coefficient growth. This is why the argument still works in shrinking-radius regimes.

## 4. The exact axis-hull phase

The set \(X_a\) is compact: the finite head is a compact union of line segments and the infinite tail lies in the ball of radius tending to zero about its common origin. Its closed convex hull is compact by completeness and the finite-net argument for the closed convex hull of a compact set in a Banach space. The symmetric hull is dealt with identically.

For each \(n\), \(X_a\) contains \(A_{n,a_n}\). If \(B(a)=\infty\), there is a sequence \(n\to\infty\) such that
\[
 a_n^2\log n\longrightarrow\infty.
\]
The use of \(\log n\) instead of \(\log(n+1)\) has no effect here. For any fixed \(t>0\), apply (14) with \(r=a_n\le a_1\). Its denominator tends to 0 along the chosen sequence, since \(m\asymp\log n\). Monotonicity of magnitude under inclusion then proves
\[
 \operatorname{Mag}(tX_a)=\operatorname{Mag}(tK_a)
     =\operatorname{Mag}(tK_a^\pm)=\infty.
 \tag{15}
\]
The same sequence works simultaneously for every \(t\in[\epsilon,T]\) for any \(0<\epsilon<T<\infty\).

For the converse, let \(g_i\) be independent standard real Gaussian variables. If \(B=B(a)<\infty\), then for \(u>0\),
\[
 \mathbb P\{\sup_i a_i |g_i|>u\}
    \le 2\sum_{i\ge1}\exp(-u^2/(2a_i^2))
    \le 2\sum_{i\ge1}(i+1)^{-u^2/(2B^2)}.
 \tag{16}
\]
For \(s\ge2\),
\(\sum_{i\ge1}(i+1)^{-s}\le 2^{-s}+2^{1-s}/(s-1)\le3\cdot 2^{-s}\), by the integral comparison. Hence the bound (16) is integrable for \(u\ge2B\), and
\[
 \mathbb E\sup_i a_i|g_i|<\infty.
 \tag{17}
\]
The support function of the finite hull of \(\{0,a_ie_i:1\le i\le n\}\) evaluated on a standard Gaussian vector is \(\max(0,\max_{i\le n}a_i g_i)\); for the symmetric hull it is \(\max_{i\le n}a_i|g_i|\). The usual Gaussian first intrinsic volume formula is a fixed dimensional-normalization factor times the expectation of the isonormal Gaussian support supremum. Consequently (17) gives finite extended \(V_1\) for both infinite hulls. To justify passage to the extended intrinsic volume without assuming sample boundedness of the Gaussian functional on the whole Hilbert space, one can first use the finite hulls and then approximate arbitrary finite collections of points of either compact hull by finite combinations of generating points. Their isonormal Gaussian values converge in \(L_2\) because the variances of their differences are the squared norm errors. Expectations of the maxima of each fixed finite list therefore converge. Any fixed finite-dimensional compact convex subset is in turn approximable by finite collections within its affine hull, to which the standard Gaussian support formula applies. Taking suprema over such subsets gives the required bound.

Conversely, if \(B(a)=\infty\) the expectation of the finite nonnegative Gaussian maximum is at least
\[
 a_n\,\mathbb E\max(0,g_1,\ldots,g_n)\ge c_1 a_n\sqrt{\log(n+1)} .
\]
The classical last bound follows from Gaussian tail estimates and independence (one may take threshold \(\sqrt{\log n}\) for sufficiently large \(n\)). Thus both extended \(V_1\)'s are infinite. This proves the asserted Gaussian-boundedness equivalences.

Now apply Meckes's cited 2020 Corollaries 2--3: a compact Gaussian-bounded convex Hilbert set has finite magnitude after every rescaling, since the rescaled set is still Gaussian bounded. This proves finite magnitude for \(K_a,K_a^\pm\) when (17) holds, and inclusion gives it for \(X_a\). Together with (15) this proves Theorem 1. Notice that the necessity proof did not take a limit of derivatives or require a monotonic magnitude function on arbitrary compact metric spaces.

The ellipsoid in (4) is closed (the defining nonnegative series is the supremum of its continuous finite partial sums), convex, bounded, and compact: after the first \(N\) coordinates its Euclidean tail norm is bounded by \(a_{N+1}\), uniformly over the ellipsoid. It contains \(A_{n,a_n}\) for every \(n\), indeed all the segments of \(X_a\) (as well as their convex hull). This proves Corollary 3. In particular taking \(a_i=(\log(i+1))^{-1/4}\) gives an explicit compact convex centrally symmetric ellipsoid of all-scale infinite magnitude.

## 5. Topological consequences

We give details for the uniform all-scale assertion, since monotonicity in the scale parameter is not needed.

If \(X_j\to X\) in Gromov--Hausdorff distance, with \(X_j,X\) compact of negative type, and \(t_j\to t>0\), then
\[
 \operatorname{Mag}(tX)\le\liminf_j\operatorname{Mag}(t_jX_j).
 \tag{18}
\]
Indeed, a configuration of finitely many distinct points of \(X\) can be transferred to \(X_j\) with distance errors tending to zero; the points are distinct for sufficiently large \(j\). For any fixed signed mass-one coefficients its kernel energy converges to the positive kernel energy on \(X\), so its reciprocal is bounded above by the liminf of the magnitudes. Taking the supremum as in (1) gives (18). Hausdorff convergence of compact subsets of a common metric space is a particular case. The same proof gives joint lower semicontinuity in \(X,t\).

For positive integers \(b,j\), let
\[
 {\cal U}_{b,j}=\{X:\operatorname{Mag}(tX)>b
                         \ \text{for every }t\in[1/j,j]\}.
 \tag{19}
\]
It is open in the relevant hyperspace: otherwise there exist \(X_k\to X\) and \(t_k\in[1/j,j]\) violating the inequality; a convergent subsequence of scales and (18) contradict the defining property of \(X\). Equivalently the projection of the closed sublevel set of magnitude in \(X\times[1/j,j]\) is closed by compactness of the second factor.

In the compact convex Hilbert hyperspace, fix a nonempty compact convex set \(K\) and \(\epsilon>0\). Approximate \(K\) within \(\epsilon/4\) by a compact convex set \(K'\) in a finite-dimensional linear subspace \(F\), for instance by orthogonally projecting onto the linear span of a finite \(\epsilon/4\)-net. Projection errors are then uniformly at most \(\epsilon/4\), giving the Hausdorff estimate. Choose \(x_0\in K'\), a number \(0<r<\epsilon/4\), an \(n\)-dimensional subspace \(G_n\subset F^\perp\), and put
\[
 Q_n=\operatorname{conv}\bigl(K'\cup (x_0+r B_{G_n})\bigr).
\]
The displayed convex hull is compact (a continuous image of \(K'\times r B_{G_n}\times[0,1]\)); it contains \(K'\) and lies within distance \(r\) of \(K'\), since convex combinations of points of \(K'\) remain in \(K'\). Thus \(d_H(Q_n,K)<\epsilon\). By Theorem 2, with sufficiently large \(n\), the translated ball \(x_0+r B_{G_n}\) has magnitude larger than \(b\) at every scale \(t\in[1/j,j]\). Inclusion then gives \(Q_n\in{\cal U}_{b,j}\). This establishes density of (19). For origin-symmetric \(K\), use its symmetric orthogonal projection \(K'\), \(x_0=0\), and the same centered ball; \(Q_n\) is again origin-symmetric. The argument preserves compactness and convexity throughout.

The nonempty compact-subset hyperspace of a complete metric space, with Hausdorff metric, is complete. Convexity and origin symmetry are closed conditions there. The Baire category theorem therefore shows that
\[
 \bigcap_{b,j\ge1}{\cal U}_{b,j}
 \tag{20}
\]
is a dense \(G_\delta\) in the corresponding nonempty compact convex (or origin-symmetric) Hilbert hyperspace. By definition (20) is exactly the class of sets with infinite magnitude at every positive scale. Finite-magnitude compact convex sets are also dense by the finite-dimensional orthogonal-projection approximation, using Meckes's finite-dimensional result; indeed their magnitudes are finite at every scale.

For the Gromov--Hausdorff space of compact negative-type metrics, the class is a closed subspace of the complete Gromov--Hausdorff space of compact metric spaces. To see closedness, transfer each finite list from a limit space to an approximating space, and pass to the limit in the conditional negative-definiteness inequalities; labels which coincide cause no problem. Thus this is a Baire space as well. The analogue of (19) is open by (18).

For density, fix a compact negative-type space \(X\) with a basepoint \(o\) and glue at \(o\) a finite \(\ell_1\) star of radius \(r<\epsilon\) (leaves have distance \(r\) from \(o\), and pairwise distance \(2r\)). Set distances across the two branches to be their sum of distances to \(o\). This is negative type, since the basepointed Schoenberg embeddings from the branches can be placed in orthogonal Hilbert summands and their squared distances across branches then add. The glued space is compact, and \(X\) is an isometric subspace of it with Hausdorff distance at most \(r<\epsilon\); thus their Gromov--Hausdorff distance is at most \(r\). A finite \(\ell_1\) star with \(n\) leaves has exact magnitude \(1+n\tanh(tr/2)\) (use a rank-one kernel plus diagonal positive leaf excess, as in the classical star calculation and our radial-regularization companion). Taking \(n\) sufficiently large makes that value exceed \(b\) uniformly on \(t\in[1/j,j]\). Hence (19) is dense, and the same Baire argument proves the stated all-scale residuality. Finite negative-type spaces are dense by finite nets, so all-scale finite magnitude is dense; our companion regularization also gives density with arbitrarily low distortion on the same underlying compact space.

The Gromov--Hausdorff category assertion uses no claim about a generic fixed underlying set, and the Hilbert version is in Hausdorff rather than Gromov--Hausdorff topology. No magnitude monotonicity in the scale has been assumed.

## 6. Scope

The exact phase in Theorem 1 holds for the orthogonal-axis construction and its two convex hulls. It is not a proof that every compact convex Hilbert set of infinite first intrinsic volume has infinite magnitude. The corresponding necessity for ordinary Hilbert ellipsoids with slowly divergent square-sum of semiaxes can likewise remain outside Corollary 3. We make no high-dimensional ball sharp-growth claim: (14) is a uniform explicit lower bound obtained without knowing the exact magnitude of any even-dimensional ball. The all-scale and residual constructions are consequences of that fixed-scale lower bound, rather than assumptions about derivatives or continuity of magnitude.


### Current-source comparison

V. S. Pendyala, [*Thirteen Results in Magnitude Theory*, 2610.13958](https://borowiecki.dev/pdf/2610.13958), Theorem 3.1, and Z. He's [WRS-P005029-v1](https://worldresearchstate.com/research/papers/WRS-P005029/v/1/) concern maximal signed distance energy and first variation in compact Euclidean convex sets. They do not establish the uniform fixed-positive-scale estimates with growing dimension used here. He's [WRS-P006827-v1](https://worldresearchstate.com/research/papers/WRS-P006827/v/1/) concerns distinct small-scale phenomena in compact taxicab-metric spaces, where all-scale finiteness need not itself imply the one-point property. Those results are complementary to the present ordinary Hilbert phase theorem. Current source comparisons and independent mathematical reviews found no overlap with the precise fixed-scale finiteness phase proved here and no unresolved issue in the proof.

