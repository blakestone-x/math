# Exact logarithmic tail constant and second high-moment term for multivariate broken Pareto records

Candidate for independent mathematical and source audit, 2026-12-27. Complements the sharp Weibull-power theorem in this program with the exact leading tail-rate constant in all fixed dimensions d≥3. No external acceptance or settled priority.

## 1. Source and result

J. A. Fill, *Breaking Multivariate Records*, EJP 28 (2023), DOI 10.1214/23-EJP968, arXiv:2109.14846v2, https://arxiv.org/pdf/2109.14846, Theorem 1.3′ identifies the limiting conditional law \(K_d\) of the broken-record count in fixed dimension d. Section 4.2 Theorems4.4–4.5 and §4.1 Remark4.3(b)/§4.2 Remark4.7(b) leave the leading tail power and high-order moment exponent open for d≥3; the source has a stronger one-sided constant in (4.8), namely an upper bound on the logarithmic decay coefficient equivalent to \([e(d-1)!/(e-1)]^{1/(d-1)}\). Its conditional mean/variance argument for a truncated region is credited. For d=2 exact \(P(K_2\ge k)=2^{-k}\) is prior, and the source explicitly notes its lower-bound coefficient \(e/(e-1)\) is not sharp. Our independently derived strict-log-cell antichain companion in this program proves the matching Weibull power without a precise constant. We now sharpen further by fixed-radius local minima and conditional concentration, rather than counting possible antichain configurations.

**Theorem.** For each fixed d≥3,
\[
\lim_{k\to\infty}\frac{-\log P(K_d\ge k)}{k^{1/(d-1)}}
=((d-1)!)^{1/(d-1)}.
\tag{1}
\]
More precisely let \(\beta=1/(d-1)\) and \(C_d=((d-1)!)^\beta\). For real \(r\to\infty\),
\[
\log \mathbb E K_d^r
=\frac r\beta\log r-\frac r\beta(1+\log(\beta C_d))+o(r).
\tag{2}
\]
Thus the second, linear-in-r term is determined as well as the leading logarithmic term. The moment-generating function of \(K_d^\beta\) is finite at t<C_d and infinite at t>C_d; equality is not claimed. The conditional broken count given G=g, in the source's Gumbel-mixture representation, concentrates in probability at \(g^{d-1}/(d-1)!\) as \(g\to+\infty\). In d=2 the corresponding conditional concentration also holds, but exact unconditional decay is \(\log 2\), not the d≥3 formula. We explicitly distinguish this because the scale of intrinsic conditional fluctuations is exponentially comparable with the mixture loss in dimension two.

## 2. Exact mixture and log-coordinate local minimum upper bound

As in source Theorem 1.3′, take \(A\sim{\rm Exp}(1)\) and let \(G=-\log A\) be standard Gumbel. Conditional on A=a, scale the unit-rate orthant Poisson process outside the lower box of corner \(a^{1/d}\mathbf1\) to the rate-a process on \((0,\infty)^d\setminus(0,1)^d\). The broken count K counts global minima (under coordinatewise strict comparison) with all z_i>1. Transform \(v_i=\log z_i\); the intensity is
\[
a e^{\sum_i v_i}\,dv,\qquad v\in\mathbb R^d\setminus(-\infty,0)^d .
\tag{3}
\]
Conditional on g (a=e^{-g}), all disjoint cells are conditionally independent. The negative orthant is removed, not the entirety of mixed-sign space. Conditioning here always means this directly specified conditional Poisson law; no asymptotic conditional version of a different process is used.

Fix R≥2, independent of g and k. A candidate v in the positive orthant is a *local minimum* if no other point from (3) lies in \(\prod_i[v_i-R,v_i)\). Every global minimum is local. Partition the positive orthant into half-open unit cubes \(C_m=\prod_i[m_i,m_i+1)\) with \(m\in\mathbb N_0^d\). For each \(m\ne0\), let \(W_m\) count the local minima in its cube; put
\[
H_R=\sum_{m\in\mathbb N_0^d\setminus\{0\}}W_m.
\]
Let \(N_m\) be the raw count of atoms in cube \(C_m\) in log space and \(N_0\) the origin cube's raw count. All killed points in the origin cube are bounded by \(N_0\), hence
\[
K\le H_R+N_0
\tag{4}
\]
pathwise. We use an upper approximation to global minima, not an unproved approximation to their lower-tail probabilities.

For m≥0, conditional cell mean is \(\lambda_m=a(e-1)^d e^{\sum_i m_i}\). If \(m\ne0\) its predecessor \(C_{m-\mathbf1}\) has at least one nonnegative coordinate and is entirely present in process domain (3), with mean \(e^{-d}\lambda_m\). For every \(v\in C_m\) with R≥2, its entire predecessor cube is strictly lower than v and contained in the local comparison cube (up to null boundaries). Thus
\[
0\le W_m\le N_m \mathbf1_{\{N_{m-\mathbf1}=0\}},
\tag{5}
\]
where the two counts on the right are independent Poisson variables conditional on a. This predecessor constraint is essential for uniform control even when \(\lambda_m\) is very large. Boundary cases with some zero coordinates still have a retained predecessor precisely when m≠0; we never charge an empty-box cost to the origin. Half-open cubical convention and Poisson diffuseness remove all ties. Moreover \(W_m\) is a measurable function only of the Poisson restriction to \(\prod_i[m_i-R,m_i+1)\), intersected with its domain. Thus if cell indices belong to one residue class modulo any integer \(D>R+1\) in all coordinates, the variables \(W_m\) within that class are conditionally independent. There are \(D^d\) classes.

## 3. Conditional exponential and variance bounds, uniformly in the mixing parameter

Let \(\theta_0=\log(1+e^{-d}/2)>0\) and \(c_0=e^{-d}/2\). On account of (5),
\[
\begin{aligned}
\mathbb E_a[W_m^2 e^{\theta_0 W_m}]
&\le e^{-e^{-d}\lambda_m}\mathbb E_a[N_m^2 e^{\theta_0 N_m}]\\
&= (\lambda_m e^{\theta_0}+\lambda_m^2 e^{2\theta_0})
\exp[-\lambda_m(e^{-d}-(e^{\theta_0}-1))]\\
&\le C_d(\lambda_m+\lambda_m^2)e^{-c_0\lambda_m}.
\end{aligned}
\tag{6}
\]
The zero factor if the predecessor is nonempty poses no problem because then \(W_m=0\). Similarly \(\mathbb E_a W_m\le \lambda_m e^{-e^{-d}\lambda_m}\).

We check the sum of these bounds uniformly over every real g, setting \(g_+=\max(g,0)\):
\[
\sum_{m\ne0} (\lambda_m+\lambda_m^2)e^{-c_0\lambda_m}
\le C_d(1+g_+)^{d-1}.
\tag{7}
\]
Indeed the number of m with integer coordinate sum s≥0 is \(\binom{s+d-1}{d-1}\le C_d(1+s)^{d-1}\), and \(\lambda_m=(e-1)^d e^{s-g}\). If g≥0, put \(s=\lfloor g\rfloor+j\). For j≤0, the factor in (7) is \(O_d(e^j)\) and \(1+s\le 1+g\), summably; for j>0 it is bounded by \(C_d\exp(2j-c_d e^j)\) times \((1+g+j)^{d-1}\le(1+g)^{d-1}(1+j)^{d-1}\), summably. If g<0, \(s-g\ge s\); the bounded continuous function \((\lambda+\lambda^2)e^{-c_0\lambda}\) is dominated on \(\lambda\ge (e-1)^d e^s\) by \(C_d e^{-c_d e^s}\) (polynomial absorbed in the exponential), again summably. This also proves finite conditional expectation of H_R. In particular H_R is finite a.s. for every a>0, independent of the global-minima count.

For a nonnegative random variable W, Taylor's theorem gives
\[
\log\mathbb E e^{t(W-\mathbb EW)}
\le \frac{t^2}2\,\mathbb E[W^2e^{tW}]\qquad (t\ge0)
\]
whenever moments on the right are finite, using \(e^{tW}\le1+tW+\frac{t^2}2W^2e^{tW}\) and \(\log(1+x)\le x\). Apply this to each W_m at \(Dt\) replaced by \(D^dt\), and use independence within each of the \(D^d\) color classes, followed by Hölder across classes. For \(0\le t\le\theta_0/D^d\) this yields
\[
\log\mathbb E_a e^{t(H_R-\mathbb E_a H_R)}
\le C_{d,R} t^2 (1+g_+)^{d-1}.
\tag{8}
\]
For precision, first apply to a finite index set, using product mgfs within each color and Hölder with exponent \(D^d\); the \(D^d\) factors introduce only a fixed multiplicative constant. Then pass to all cells by monotone convergence of the sum and its finite mean, or Fatou after exact centering. No global/minimal cell independence is asserted. Similarly for finite sums variance of a sum over colors is at most \(D^d\) times the sum of variances of the individual cells; disjoint boxes within colors are independent, and (6),(7) are summable. Applying this to tail index sets and passing in L² proves
\[
\operatorname{Var}_a H_R\le C_{d,R}(1+g_+)^{d-1}.
\tag{9}
\]
Equations (8),(9) are the needed conditioning-uniform fluctuation controls for an upper bound on all global minima. They do not require error estimates for rarely missing global dominators. In particular (8) yields the Chernoff bound
\[
P_a(H_R-\mathbb E_aH_R\ge x)\le
\exp[-t x+C_{d,R}t^2(1+g_+)^{d-1}]
\]
throughout that fixed positive interval of t.

The omitted origin raw count is \(N_0|A=a\sim{\rm Pois}((e-1)^d a)\). After exponential mixing its exponential moment is finite for sufficiently small positive argument, so \(P(N_0\ge x)\le C e^{-c x}\). When g tends to positive infinity, its conditional mean and variance are \(O_d(e^{-g})\). Retaining it separately avoids a false conditional concentration bound near the removed lower box for large a.

## 4. Conditional mean bound asymptotically arbitrarily close to the exact global mean

Let \(s=\sum_i v_i\) on the positive orthant. The local lower box in original z-coordinates has Euclidean volume \(q_R e^s\), \(q_R=(1-e^{-R})^d\), before removal of the unit box. At most 1 unit volume is removed. Fix any \(0<\delta<q_R\) and put \(b=q_R-\delta\in(0,1)\). When \(s\ge\log(1/\delta)\), the volume remaining in the local lower box is at least \(b e^s\). The Mecke formula then bounds the expected local-minimum count over that region by
\[
\begin{aligned}
a\int_{\mathbb R_+^d} e^s e^{-ab e^s}\,dv
&=\frac{a}{(d-1)!}\int_0^\infty s^{d-1} e^s e^{-ab e^s}\,ds\\
&=\frac1{b(d-1)!}\int_{ab}^\infty(\log(y/(ab)))^{d-1}e^{-y}\,dy.
\end{aligned}
\tag{10}
\]
Extending the domain in the first integral only enlarges the upper bound. The region \(s<\log(1/\delta)\) meets only a fixed finite number of cells; in H_R the origin is excluded, each other cell has expectation at most \(\lambda_m e^{-e^{-d}\lambda_m}\le C_d\) uniformly a by (5). Thus this part contributes \(O_{d,R,\delta}(1)\).

For g≥0, bounding \((g-\log b+\log y)_+\) by \(g+|\log b|+|\log y|\) in (10) and expanding the integer power proves a uniform upper bound with leading coefficient as specified; for g<0 drop its negative contribution. All \(|\log y|\) moments under exponential measure are finite. Consequently
\[
\mathbb E_a H_R\le
\frac{g_+^{d-1}}{b(d-1)!}+C_{d,R,\delta}(1+g_+)^{d-2}.
\tag{11}
\]
The coefficient \(b^{-1}\) can be made arbitrarily close to one by first increasing the fixed R and then decreasing the fixed δ; constants thereafter are fixed. In contrast no choice of R growing with g or k is used, which is how the dependence range in (8) stays bounded for the large-deviation estimate.

For the true global mean the analogous Mecke computation is exact: a candidate z>1 has lower box of volume \(\prod z_i\) minus removed volume 1. Hence at \(a=e^{-g}\),
\[
\begin{aligned}
\mu(g):=\mathbb E_a K
&=\frac{a}{(d-1)!}\int_0^\infty s^{d-1} e^s e^{-a(e^s-1)}\,ds\\
&=\frac{e^a}{(d-1)!}\int_a^\infty(g+\log y)^{d-1}e^{-y}\,dy
\sim\frac{g^{d-1}}{(d-1)!}\quad(g\to+\infty).
\end{aligned}
\tag{12}
\]
This is also a direct version of the conditional-mean mechanism in the source. For the equivalent divide by \(g^{d-1}\); the integrand is nonnegative where y≥a, tends to \(e^{-y}\) at fixed y>0, and is dominated for g≥1 by \(e^{-y}(1+|\log y|)^{d-1}\). Thus ordinary dominated convergence applies. Moreover the polynomial upper and lower errors are \(O((1+g)^{d-2})\) for g≥1 if desired, but the equivalent suffices.

To expose the lower-probability reasoning, put \(Z_R=H_R+N_0\). It is an upper bound on K pathwise. Equations (9),(11),(12) and the origin conditional moments show
\[
\begin{aligned}
0&\le\mathbb E_a(Z_R-K)
\le (b^{-1}-1+o(1))\frac{g^{d-1}}{(d-1)!},\\
\operatorname{Var}_a Z_R&=O_{d,R}(g^{d-1})\qquad(g\to+\infty).
\end{aligned}
\tag{13}
\]
For the variance use \(\operatorname{Var}(X+Y)\le 2\operatorname{Var}X+2\operatorname{Var}Y\), not independence. Keeping any fixed ε>0, choose b as close to 1 as needed. The upper-tail conditional concentration of K follows from \(K\le Z_R\), (11),(9) and Chebyshev; the lower tail follows because \(\mathbb E Z_R\ge\mu(g)\), \(Z_R\) is concentrated, and by Markov the nonnegative discrepancy \(Z_R-K\) exceeds ε times the scale with probability at most \((b^{-1}-1+o(1))/\epsilon\). Let b increase to one *after* g tends to infinity to obtain \(K/(g^{d-1}/(d-1)!)\to1\) in conditional probability. This argument works already for d=2. In the next step we use the stronger (8) for upward deviations and only a positive conditional probability for lower bound, not an exponential lower-tail claim.

## 5. Exact mixture asymptotics

Set
\[
g_k=((d-1)!k)^{1/(d-1)}
\]
and fix \(0<\epsilon<1\).

**Upper bound.** Choose fixed R,δ and b sufficiently close to 1 that \(b^{-1}(1-\epsilon)^{d-1}<1-3\eta\) for some fixed \(\eta>0\). By (11), uniformly in every \(g\le(1-\epsilon)g_k\) and all sufficiently large k,
\[
\mathbb E_a H_R\le (1-2\eta)k.
\]
Indeed the error \(C(1+g_+)^{d-2}\) is \(o(k)\) uniformly on this whole half-line, including arbitrarily negative g. By (8), since \((1+g_+)^{d-1}\le C_d k\), choose a sufficiently small fixed \(t>0\), depending on ε,d,R, to get
\[
\sup_{g\le(1-\epsilon)g_k}P_a\{H_R\ge(1-\eta)k\}
\le \exp(-c_\epsilon k)
\]
with \(c_\epsilon>0\). The origin raw count is controlled after mixing, uniformly by \(P(N_0\ge\eta k)\le C e^{-c\eta k}\); no a-uniform origin assumption is required. Thus (4) gives
\[
P(K\ge k)\le
P(G>(1-\epsilon)g_k)+C e^{-c'_\epsilon k}.
\tag{14}
\]
The Gumbel tail is \(P(G>x)=1-\exp(-e^{-x})\sim e^{-x}\). For d≥3 we have \(k/g_k\to\infty\); therefore the last term in (14) is negligible on the desired mixture scale, implying
\(\liminf[-\log P(K\ge k)]/g_k\ge1-\epsilon\).
This last scale separation is why we do not infer the d≥3 coefficient in d=2.

**Lower bound.** Restrict to \(g\in[(1+\epsilon)g_k,(1+\epsilon)g_k+1]\). On this interval \(g\to\infty\) and the equivalent (12) is uniform (since it holds as g→∞), with \(\mu(g)\ge(1+\eta)k\) eventually for some \(\eta>0\), and \(\mu(g)\le C_\epsilon k\). Choose fixed b sufficiently close to 1 that the first line of (13) gives \(\mathbb E_a(Z_R-K)\le \eta k/8\) uniformly there for large k. Since \(\mathbb E Z_R\ge\mu(g)\) and variance \(O_{d,R}(k)\), Chebyshev gives \(P_a(Z_R<(1+\eta/2)k)=o(1)\) uniformly there, and Markov gives \(P_a(Z_R-K>\eta k/2)\le1/4\). Consequently \(P_a(K\ge k)\ge1/2\) on this entire interval for sufficiently large k. Its Gumbel probability is asymptotic to \((1-e^{-1}) e^{-(1+\epsilon)g_k}\). Hence
\(\limsup[-\log P(K\ge k)]/g_k\le1+\epsilon\).
Since ε was arbitrary, (1) follows. This also shows the asymptotically dominant mechanism is the rare mixing parameter on its large-positive Gumbel scale; fluctuations at a strictly smaller parameter are exponentially less likely. No finer asymptotic prefactor is claimed.

## 6. High-order moments and transformed exponential threshold

For fixed \(\delta>0\) small, (1) gives, up to fixed multiplicative constants/finite lower cutoff,
\[
e^{-(C_d+\delta)x^\beta}\ \lesssim\ P(K_d\ge x)
\ \lesssim\ e^{-(C_d-\delta)x^\beta}.
\]
For noninteger x one rounds upward; since \(\lceil x\rceil^\beta/x^\beta\to1\), the ε-squeezes with arbitrarily close coefficients remain valid. The upper bound extends to all x≥0 with a fixed prefactor. The layer-cake identity gives upper moment bound of this prefactor times
\[
(C_d-\delta)^{-r/\beta}\Gamma(1+r/\beta).
\]
Stirling then yields upper asymptotic \((r/\beta)(\log r-1-\log(\beta(C_d-\delta)))+o(r)\). For the lower bound take \(k_r=\lceil [r/(\beta(C_d+\delta))]^{1/\beta}\rceil\), and use \(E K_d^r\ge k_r^rP(K_d\ge k_r)\). The lower exponent equals \((r/\beta)(\log r-1-\log(\beta(C_d+\delta)))+o(r)\). The integer rounding is negligible at order r. Let δ decrease to zero, proving (2). The same exponential tail comparison for \(K_d^\beta\) gives the exact abscissa of convergence C_d of its exponential moments, excluding the equality case. The analogous d=2 formulas with \(\beta=1,C_2=\log 2\) are already known from exact geometric law and are not novelty claims.

## 7. Prior, program, scope

Direct source Theorems4.4/4.5 and Eq4.8 explicitly leave the coefficient and even power discrepancy; Remark4.7(b) already proves the lower leading high-moment coefficient d−1, credited. Source Lemma3.8, Proposition4.1 and conditional truncated moments supply related prior; our local predecessor suppression, conditional mgf of a finite-range upper count, and mixing scale separation resolve the exact constant beyond the independently developed earlier power-only antichain bound. Ao Sun JHU2025 dissertation *Studies in Multivariate Pareto Records*, §§6.1–6.4, https://jscholarship.library.jhu.edu/server/api/core/bitstreams/7ca48c8a-5406-49b2-979f-adf49c725f4d/content#page=160, is prior for marginal-law and conditional-moment methods; its directly indexed excerpts do not provide this logarithmic tail coefficient. Exact recent author/title/tail searches retrieved those sources and Fill–Naiman–Sun 2026 trailing-frontier localization DOI10.1016/j.tcs.2026.115822, a different statistic, not this rate theorem. Live math repo exact source IDs searched again in the current program; previous independent Weibull-exponent and empirical/fluctuation manuscripts are explicitly known companions, and no unrelated matching coefficient was found. Priority remains provisional; comprehensive specialist fulltext availability is limited. No finite-n tail, exact prefactor, critical exponential integrability, or growing-d asymptotics. Classical Poisson Mecke, exponential Markov and finite coloring are not novel tools.
