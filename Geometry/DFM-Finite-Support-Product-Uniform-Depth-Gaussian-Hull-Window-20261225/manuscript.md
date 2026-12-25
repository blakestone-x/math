# Uniform logarithmic reverse-Chernoff and depth estimates for finite-support products, with Gaussian random-hull transition

Private mathematical candidate, 25 December 2026, attribution-only revision v2 after two independent internal mathematical audits. Priority provisional; external review pending. Main contribution is a uniform logarithmic-error estimate for arbitrary independent finite-support factors, not the classical first-order hypercube volume threshold.

## 1. Statements

Let \(Z_1,\ldots,Z_m\) be independent real random variables, each of finite nonempty support, and assume every positive atom probability in every marginal is at least \(p>0\), \(p\le1\). Write \(S=\sum_i Z_i\), \(\Lambda(t)=\log\mathbb E e^{tS}\), and
\[
 I_+(a)=\sup_{t\ge0}\{ta-\Lambda(t)\}.
\]
There are absolute constants \(c,C>0\), independent of \(m,p\), the support values, and \(a\), such that
\[
 c(p/m)^C e^{-I_+(a)}\le \mathbb P(S\ge a)\le e^{-I_+(a)}. \tag{1}
\]
The convention \(e^{-\infty}=0\) applies. In particular the logarithmic discrepancy of the Chernoff bound is at most \(C\log(m/p)+O(1)\), simultaneously for every threshold with nonzero upper-tail probability. No lattice or equal-distribution hypothesis is needed, and neither the magnitude nor the separation of support values enters the bound.

For a product distribution \(\mu=\bigotimes_{i=1}^m\mu_i\) on \(\mathbb R^D=\prod_{i=1}^m\mathbb R^{d_i}\), with \(d_i\ge1\), each \(\mu_i\) finitely supported and atom floor \(p\), let
\[
 K=\prod_i\operatorname{conv}(\operatorname{supp}\mu_i),\quad
 B(x)=\sum_i\Lambda_{\mu_i}^*(x_i),\quad
 q(x)=\inf_{u\ne0}\mu\{z:u\cdot(z-x)\ge0\}.
\]
Here \(\Lambda_\eta(v)=\log\int e^{v\cdot y}\eta(dy)\), and the star denotes its Legendre transform. Then
\[
 c(p/m)^C e^{-B(x)}\le q(x)\le e^{-B(x)} \qquad(x\in K). \tag{2}
\]
The estimate includes boundary points and degenerate lower-dimensional factors. Each coordinate rate satisfies \(0\le \Lambda_{\mu_i}^*(x_i)\le\log(1/p)\) on its convex support.

Take \(N\ge1\) independent \(\mu\)-samples and let \(P_N\) be their convex hull, and put \(L_0=\prod_i|\operatorname{supp}\mu_i|\le p^{-m}\). With probability at least
\[
 1-(L_0+1)^{D+1}\exp\{-cN(p/m)^C e^{-b}\}, \tag{3}
\]
the entire deterministic sublevel \(\{x\in K:B(x)\le b\}\) belongs to \(P_N\). For every fixed \(x\in K\), also
\[
 \mathbb P(x\in P_N)\le \min\{1,N e^{-B(x)}\}. \tag{4}
\]

A consequence in growing dimension is a critical-window law for a fixed finite-support block distribution \(\mu_0\) on \(\mathbb R^k\), and *any* Borel probability \(\nu_0\) on its convex hull. Draw \(N=N(m)\) random points from \(\mu_0^{\otimes m}\); let \(V_m=\nu_0^{\otimes m}(P_N)\). Write
\[
 W=\Lambda_{\mu_0}^*(X),\quad X\sim\nu_0,\qquad
 \kappa=\mathbb EW,\quad \sigma^2=\operatorname{Var}W.
\]
If \(\sigma^2>0\), then, uniformly over positive integer \(N\),
\[
 \mathbb E\left|V_m-\Phi\left(\frac{\log N-m\kappa}{\sigma\sqrt m}\right)\right|
       =O_{\mu_0,\nu_0,k}\!\left(\frac{\log(m+1)}{\sqrt m}\right). \tag{5}
\]
Thus at \(\log N=m\kappa+t\sqrt m+o(\sqrt m)\),
\[
 V_m\longrightarrow\Phi(t/\sigma)
\]
in all finite positive \(L^r\) and almost surely under *any* coupling of the random samples between dimensions. The nondegenerate variance hypothesis is essential for this Gaussian profile; first-order threshold away from \(m\kappa\) holds for all these targets by the LLN, including \(\sigma=0\). We do not claim a universal finer law in the zero-variance case.

More generally, for heterogeneous triangular block products with independent target blocks \(\nu_i\) supported on the corresponding convex supports, put \(B=\sum_i W_i\) under the target measure. Whenever \(D,p^{-1}\) grow at most polynomially in \(m\), one has a deterministic-CDF approximation with an \(O(\log(m+1))\) barrier margin: for suitable constant \(A\) (depending only on the polynomial bounds), with \(a_m=A\log(m+1)\),
\[
 \mathbb E|V_m-\mathbb P(B\le\log N)|
 \le \mathbb P(\log N-a_m<B\le\log N+a_m)+O(m^{-3}), \tag{6}
\]
uniformly in \(N\), for all sufficiently large \(m\). If the standardized sum \(B\) satisfies any CLT with standard deviation \(s_m\) such that \(s_m/\log m\to\infty\), its CDF yields the corresponding Gaussian profile; this also holds almost surely under arbitrary coupling when the deterministic CDF window has a limit. No identical target or sampling law is required.

## 2. The one-sided local interval lemma

Let \(Y_1,\ldots,Y_m\) be independent centered finitely supported real variables. All positive masses in each distribution are at least \(r>0\). Let \(M=\max_i(\max\operatorname{supp}Y_i-\min\operatorname{supp}Y_i)\), \(T=\sum_iY_i\), \(s^2=\operatorname{Var}T\). There are absolute constants \(a,b>0\) such that
\[
 \mathbb P(0\le T\le aM)\ge b\min\{m^{-1/2},r^2\}. \tag{7}
\]
If \(M=0\), \(T=0\) identically. Otherwise \(s>0\), and \(|Y_i|\le M\). The variance of a variable having range \(M\) is at least \(r^2 M^2\), by the formula \(\operatorname{Var}Y=\frac12\mathbb E(Y-Y')^2\) for an independent copy \(Y'\), retaining the two ordered extreme pairs. Also \(s^2\le m M^2\).

For the large-variance case, the non-identical Berry–Esseen inequality gives Kolmogorov distance at most \(C_{\rm BE}M/s\) from a standard Gaussian for \(T/s\), because \(\sum_i\mathbb E|Y_i|^3\le M s^2\). Choose an absolute \(A\ge1\) with \(\phi(1)A>4 C_{\rm BE}\), where \(\phi\) is the standard normal density. If \(s\ge AM\), then the difference of CDF values at \(AM/s\) and zero bounds
\[
 \mathbb P(0<T\le AM)
 \ge [\phi(1)A-2 C_{\rm BE}]M/s
 \ge c_1 m^{-1/2}.
\]
This argument uses \((0,AM]\), so a possible atom at zero causes no error.

If \(s<AM\), independence and centering give \(\mathbb ET^4\le 3s^4+M^2s^2\le (3A^2+1)M^2s^2\). Hölder interpolation gives
\[
 \mathbb ET_+=\tfrac12\mathbb E|T|
 \ge \frac{s^3}{2(\mathbb ET^4)^{1/2}}
 \ge h s^2/M,
 \qquad h=(2\sqrt{3A^2+1})^{-1}.
\]
For \(R\ge2/h\), \(\mathbb E[T_+1_{\{T>RM\}}]\le s^2/(RM)\le (h/2)s^2/M\). Hence
\[
 \mathbb P(0<T\le RM)\ge \frac{h s^2}{2RM^2}\ge \frac h{2R}r^2.
\]
Take \(a=\max\{A,R\}\), with \(b\) sufficiently small. This proves (7) without a local limit theorem, density, or regularity assumption.

## 3. Uniform reverse Chernoff bound

The upper bound in (1) is Markov's exponential bound. Let \(S_{\max}=\sum_i\max\operatorname{supp}Z_i\). If \(a>S_{\max}\), both sides are zero. At equality \(a=S_{\max}\), all coordinates must maximize; \(I_+(a)=-\log\mathbb P(S=S_{\max})\) by the finite sum limit \(t\to\infty\), so equality holds in the exponential upper bound. In particular a deterministic sum is covered by these cases and the next case.

If \(a\le \mathbb ES\), convexity shows \(I_+(a)=0\); apply (7) to the original centered marginals with \(r=p\), or use the deterministic case directly. This gives the required polynomial lower bound for the event \(S\ge a\).

It remains to consider \(\mathbb ES<a<S_{\max}\). The finite-support cumulant is continuously differentiable with strictly increasing derivative (variance under tilt is positive), and derivative limit \(S_{\max}\), so there is a finite \(t>0\) with \(\Lambda'(t)=a\); the optimum is \(I_+(a)=ta-\Lambda(t)\). Under the exponential tilt \(d\mathbb Q/d\mathbb P=e^{tS-\Lambda(t)}\), the marginals remain independent and \(\mathbb E_{\mathbb Q}(tS)=ta\).

For marginal \(i\) define its scaled downward gap
\[
 G_i=t(\max\operatorname{supp} Z_i-Z_i)\ge0 .
\]
The law under \(\mathbb Q\) is proportional to \(e^{-G_i}\) times the original marginal. Its normalizing denominator lies between \(p\) and 1, since at least one maximizing atom has original mass at least \(p\). Set \(\ell=\log(4m/p)\ge1\). Then
\[
 \mathbb Q(G_i>\ell)\le p^{-1}e^{-\ell},\qquad
 \mathbb E_{\mathbb Q}[G_i1_{\{G_i>\ell\}}]\le p^{-1}\ell e^{-\ell}.
\]
The second follows from monotonic decrease of \(g e^{-g}\) for \(g\ge1\). Thus the event \(E=\cap_i\{G_i\le\ell\}\) has probability at least \(3/4\). Conditional on \(E\), the marginals remain independent, with each retained original-support atom having conditional probability at least \(r=p e^{-\ell}\), since the denominator of the truncated tilted measure is at most 1. Coincident projected atoms can be grouped and only increase probabilities.

The conditional mean of \(tS\) is \(ta+d\), where
\[
 0\le d=\sum_i(\mathbb E_{\mathbb Q}G_i-\mathbb E_{\mathbb Q}[G_i\mid G_i\le\ell])
 \le \sum_i\mathbb E_{\mathbb Q}[G_i1_{\{G_i>\ell\}}]\le\ell/4 .
\]
Nonnegativity uses that conditioning on a downward-gap upper bound lowers its mean; the upper bound follows by splitting into good/bad expectations and dropping the nonnegative good mean times bad mass. The conditional centered variables of \(tS\) have ranges at most \(\ell\). By (7), also allowing the zero-range case,
\[
 \mathbb Q(0\le t(S-a)\le (a_0+1)\ell)\ge
 \tfrac34 b_0\min\{m^{-1/2},p^2 e^{-2\ell}\},
\]
where \(a_0,b_0\) are the lemma's constants. Indeed the centered conditional sum lies between zero and \(a_0\ell\), and the conditional mean shift is nonnegative and at most \(\ell/4\).

Change measure back:
\[
 \mathbb P(S\ge a)
 =e^{-I_+(a)}\,
 \mathbb E_{\mathbb Q}[e^{-t(S-a)}1_{\{S\ge a\}}]
 \ge e^{-I_+(a)}e^{-(a_0+1)\ell}
 \tfrac34 b_0\min\{m^{-1/2},p^2 e^{-2\ell}\}.
\]
Since \(p^2 e^{-2\ell}=p^4/(16m^2)\le m^{-1/2}\), the final factor is bounded below by \(c(p/m)^C\) for absolute constants (for instance increase the exponent to \(a_0+5\)). This proves (1). Notably, the truncation is in the *tilted projected value* and not the tilt coefficient, so arbitrarily small projected gaps in higher-dimensional factors and arbitrarily large tilt parameters present no problem.

## 4. Cramér depth and finite sample capture

The product cumulant is the sum of the factor cumulants, so its Legendre transform is \(B(x)\). Finiteness on \(K\) follows either by convexity (the rate at an original-support atom \(v\) is at most minus the log of its mass), or by a convex representation and weighted Jensen. Nonnegativity is the choice of zero tilt. For \(u\ne0\) the directional scalar sum \(S=u\cdot Z\) has independent finite-support projections with atom floor at least \(p\). Apply (1) at \(a=u\cdot x\); its rate \(I_+(a)\) is the supremum of the product cumulant dual over the restricted ray \(\{tu:t\ge0\}\), hence at most \(B(x)\). Taking the infimum over directions gives the lower estimate (2). Conversely for every nonzero \(v\), Markov gives \(q(x)\le e^{-v\cdot x+\Lambda_\mu(v)}\); zero \(v\) gives the trivial bound 1. Infimizing proves the upper estimate even if the maximizing tilt does not exist on the boundary.

For (3), there are at most \((L_0+1)^{D+1}\) distinct intersections of closed affine halfspaces with the finite product support. This follows from the standard VC-dimension bound \(D+1\) for affine halfspaces and Sauer's lemma (and is valid for degenerate supports and closed halfspaces). If any \(x\) in the deterministic sublevel is outside the sample hull, strict separation of a point and a nonempty compact convex set gives a closed halfspace through \(x\) containing no samples. Its mass is at least \(c(p/m)^Ce^{-b}\). Every fixed support subset with this mass is missed with probability at most \(\exp[-cN(p/m)^Ce^{-b}]\); union over the finitely many possible cuts. This does not need general position or measurability of choosing a separating direction. For (4), every closed halfspace through \(x\) must contain some sample if \(x\) belongs to the sample hull: otherwise its affine defining functional is strictly negative throughout that hull. Union bound over the \(N\) samples for an arbitrary halfspace and infimize.

## 5. Quantitative window and random target mass

All convex hulls are Borel, and joint membership in the sample hull is measurable: membership is the projection of a closed set with the compact simplex of coefficients as witness (equivalently use continuity of the distance to the finite sample hull). The rate is lower semicontinuous, hence the deterministic regions are Borel. In all subsequent probabilities involving the barrier only, use the deterministic independent target distribution; it is not newly sampled as part of \(P_N\).

Assume \(D,p^{-1}\) grow polynomially in \(m\). Take \(a_m=A\log(m+1)\) for a fixed sufficiently large \(A\), so that
\[
 c (p/m)^C e^{a_m}\ge
 (D+1)\log(L_0+1)+m^2 .
\]
This is possible since \(\log L_0\le m\log(1/p)\). Also take \(A\ge4\). By (3), with probability at least \(1-e^{-m^2}\) the entire lower region \(B\le\log N-a_m\) is captured. By (4) and Tonelli the expected target mass in \(P_N\cap\{B>\log N+a_m\}\) is at most \(e^{-a_m}\). Consequently the difference of the actual captured target mass and the deterministic CDF at \(\log N\) has absolute value bounded by the target mass of the intervening deterministic window, plus the missing lower-region mass and the captured upper-region mass. This proves (6) with even \(O(m^{-4})\) residual. The three sets partition exactly using the indicated inclusive and strict inequalities; no assumption that the barrier has no atoms is needed. The actual total random outside-window error tends to zero almost surely by the same bounds, Markov and Borel–Cantelli (use threshold \(m^{-1}\)); no cross-dimension independence is required.

For the i.i.d. block case, \(\kappa,\sigma^2\) are finite because \(W\) is bounded. If \(\sigma>0\), Berry–Esseen gives uniformly in the real argument the CDF of \(B=\sum W_i\) within \(O(m^{-1/2})\) of the indicated Gaussian. It bounds the target mass in every window of length \(2a_m\) by \(O((1+a_m)/\sqrt m)\) (take left limits if needed). Together with (6) this proves (5) uniformly in \(N\); all \(L^r\) convergences follow from bounded mass. The same estimates and Borel–Cantelli above prove the asserted almost sure profile. For the heterogeneous CLT, distribution functions of standardized sums converge uniformly to the continuous normal CDF; the standardized window length \(2a_m/s_m\) tends to zero, giving the same result without a quantitative rate. The LLN gives the stated first-order i.i.d. threshold even if \(\sigma=0\), by (6) with margins of smaller order than \(m\).

## 6. Classical cube example and explicit variance

Let \(\mu_0\) be uniform on the two endpoints \(-1,1\), \(\nu_0\) uniform on \([-1,1]\). The sample hull has random normalized Euclidean volume. The rate at \(x=2u-1\), \(0\le u\le1\), is
\[
 I(x)=\log2+u\log u+(1-u)\log(1-u)
\]
with \(0\log0=0\). Hence \(\kappa=\log2-1/2\), the Dyer–Füredi–McDiarmid 1992 threshold exponent, and
\[
 \sigma^2=\frac7{12}-\frac{\pi^2}{18}>0.
\]
Indeed for uniform \(u\), \(\int u\log u=-1/4\) and \(\int u^2(\log u)^2=2/27\). Differentiating the standard beta integral gives
\[
 \int_0^1u(1-u)\log u\log(1-u)\,du
 =B(2,2)\{[\psi(2)-\psi(4)]^2-\psi_1(4)\}
 =37/108-\pi^2/36.
\]
The variance is therefore \(2(2/27)+2(37/108-\pi^2/36)-1/4=7/12-\pi^2/18\).
So the normalized volume at the sample count exponential in \(m(\log2-1/2)+t\sqrt m\) tends to \(\Phi(t/\sqrt{7/12-\pi^2/18})\). The formula also applies to the \([0,1]^m\) cube by affine invariance. This example concerns sampling vertices, not the distinct solid-cube sampling law.

## 7. Prior and scope

- Dyer, Füredi and McDiarmid, *Volumes Spanned by Random Points in the Hypercube*, RSA 3 (1992) 91–106, DOI 10.1002/rsa.3240030107, proves the classical exponential threshold for cube vertices and interior points. We claim neither that first-order exponent nor the classical use of exponential tilt.
- Bárány and Pór, *On 0-1 Polytopes with Many Facets*, https://www.renyi.hu/~barany/cikkek/86.pdf, §4 Lemma4.1 explicitly identifies the DFM exponential rate upper estimate and recounts the lower bound with small linear error; Lemmas4.3 and 8.1 quantitatively sharpen DFM for restricted central cube, with square-root rate error. Their §8 proof explicitly uses exponential centering and Berry–Esseen. The present additional truncation and small-variance moment argument removes these restrictions and yields logarithmic error, arbitrary heterogeneous finite support, and a Gaussian captured-volume profile.
- Gatzouras and Giannopoulos, *Threshold for the volume spanned by random points with independent coordinates* (2009), https://www.aua.gr/gatzouras/ThreshVol.pdf, already generalizes first-order volume threshold to even compactly supported scalar sampling laws satisfying their endpoint Cramér condition. Their Theorem 1.1 and Theorem 1.3(i) explicitly include even finitely supported nondegenerate scalars because the right endpoint is an atom; Theorem 1.4 already provides the below-threshold miss whenever the relative deficit times √m diverges and the rate has finite second moment. Further product-measure first-order thresholds appear in 2023, DOI10.1112/blms.12927. Neither first-order rate in these original scopes is claimed novel here.
- Hayakawa, Lyons and Oberhauser, arXiv2101.04250v2 Thm16, gives general arbitrary-distribution capture median between \(1/(2q)\) and \(\lceil3D/q\rceil\), and general deterministic inner bodies. Our elementary finite support argument (3) is a particular use of the standard VC/Sauer bound, not a first general relation of depth to sampling.
- Pafis arXiv2608.29972, *Cramér transform, half-space depth and threshold phenomena for convex bodies*, already proves uniform \(\Lambda_K^*\le-\log q_K\le\Lambda_K^*+\frac12\log D+C\) for the uniform continuous convex-body distribution. This is a strong adjacent prior; the present theorem treats arbitrary discrete finite-support product factors, with no convex-body density. The finite-support proof does not rely on any continuous log-concavity.
- The 2026 *On the deterministic interior body of random polytopes*, DOI10.1112/jlms.70665, gives general high-probability inclusion of depth level bodies; no general deterministic-inclusion mechanism is claimed novel.
- He, *Halfspace Depth in Products of Convex Bodies and Applications to Random Polytopes*, WRS-P002874-v1, Dec3 2026, DOI10.5281/zenodo.24803387, https://worldresearchstate.com/research/papers/WRS-P002874/v/1/, studies uniform continuous volume on full-dimensional convex factors and compares joint depth with products of marginal depths by cap-homothety arguments. This is adjacent to product geometry, not the present discrete finite-support uniform logarithmic comparison to the Cramér rate.
- Indexed priority searches for exact finite-support polynomial approximation, reverse Chernoff weighted finite support, Gaussian critical window, cube volume, arXiv and Hexagon surfaced the adjacent work above but not a matching logarithmic uniform all-factor bound. Independent current WRS title/abstract and full-text gates found the adjacent He paper and no matching finite-support Cramér result; direct LTS DOI and distinctive terms found no exact match (broad reverse Chernoff query fuzzy and not exhaustive). The current Evidence Press all-releases catalog was directly searched for Chernoff, halfspace depth and random polytopes, with no matching text. Hexagon newest 100 catalog entries were directly checked for halfspace depth, reverse Chernoff, random polytopes and Cramér transform, with no matches; direct general catalog query and API attempts were blocked (HTTP403 or unavailable), so the remainder is indexed-search coverage, not a complete Hexagon search. External priority remains provisional, not a claim of first result.
