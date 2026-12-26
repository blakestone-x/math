# Linear two-type preferential attachment: exact endpoint tails and convergent moment representation of the limiting law

Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact pre-audit source SHA256: 49bfbfbe3506a9d989cbe48e83be5f27d3819cbca16032c77dd3cf7eb8304476.

The endpoint theorem is the central result; the moment matrices determine the full limiting distribution without an elementary density formula.

## 1. Source and precise scope

T. Antunović, E. Mossel, M. Z. Rácz, *Coexistence in preferential attachment networks*, Combinatorics, Probability and Computing 25 (2016), 797–822, arXiv:1307.2893v2, https://arxiv.org/pdf/1307.2893v2. Their linear model uses m old neighbors independently sampled with replacement by pre-birth degrees; conditional on k red neighbors, new type is red with probability k/m. Theorem1.1 gives almost-sure convergence of proportions, atomlessness, full support and dependence only on starting red/blue degrees X₀,Y₀ and m. Section4, first bullet "Limiting distribution in the linear model for two types" (arXiv printed p16; journal p24), explicitly asks to identify the law for m>1; m=1 Beta(X₀/2,Y₀/2) is prior. Their discussion of sequentially updating neighbor degrees in an alternative urn is not the model here. Existing internal AMR nonlinear competing-types phase-diagram proofs concern another source question and are not duplicated.

Current ordinary title/authors and linear limiting-law/boundary-tail searches found the original, source references and nonlinear/fitness/community extensions, not an exact boundary law. Direct public aiXiv search "Antunovic Mossel Racz linear preferential attachment limiting distribution" via normal HTTPS returned 30 semantic matches on unrelated preferential attachment and Mossel problems, no exact linear model solution; live repo exact-source results are nonlinear phase papers, specific limiting-distribution search zero. Priority provisional. Classical Markov branching, Laplace martingale, gamma products, moment determinacy credited. Exact model and all assumptions below, no claims about other attachment rules or simultaneous t,N limits.

## 2. Statement and exact constants

Let m≥1, initial red/blue total degrees X₀=x>0 and Y₀=y>0, T₀=x+y, and x_n=X_n/T_n with T_n=T₀+2mn. Degree counts positive integers, as for the source graph; proof also describes the equivalent weighted-batch urn. Write
\[
w_1=m+1,\quad w_2=\cdots=w_m=1,\qquad
A_m(z)=\sum_{i=1}^m(1-z^{w_i})=m-(m-1)z-z^{m+1}.
\]
Let \(Z_\infty=\lim x_n\), also the source limiting red vertex fraction. Define
\[
c_m^2=\exp\left(\int_0^1
 \left[\frac{2m}{z A_m(z)}-\frac1{1-z}-\frac2z\right]dz\right)>0.
\tag{1}
\]
Integral converges as explained below. For κ=x/2,
\[
\boxed{
\Pr(Z_\infty\le\varepsilon)\sim
\frac{(2m c_m^2)^{x/2}}{\Gamma(1+x/2)}
 \left[\frac{\Gamma((x+y)/(2m))}{\Gamma(y/(2m))}\right]^m
\varepsilon^{x/2}\quad(\varepsilon\downarrow0).
}
\tag{2}
\]
The exact upper endpoint law \(\Pr(Z_\infty\ge1-\varepsilon)\) is obtained by swapping x,y. Thus both exponents strictly positive and independent of m, but constants depend on m. For m=1, c_1²=1/2, reducing to the known Beta endpoint constants. In addition Section8 gives exact explicit triangular moment-matrix product with quantitative truncation error that determines the full law, and a simple non-Beta consequence at all m>1 with T₀≥6. No elementary law or density claimed.

## 3. Exact weighted-batch transition

Choose m pre-birth independently sampled old neighbors, and choose one of these m samples uniformly as the color ancestor of the new vertex. Given number of red samples k, this produces red probability k/m, so exact original law. By exchangeability label that ancestor first; all m sample-color indicators B_i are still iid Bernoulli(x_n) conditional on the graph history. The added degree at each old sampled neighbor counts once, and new vertex contributes degree m in the color of the chosen ancestor. Therefore
\[
X_{n+1}-X_n=\sum_{i=1}^m w_i B_{i,n}.
\tag{3}
\]
Thus E[ΔX|history]=2m X_n/T_n and Var[ΔX|history]=q_m x_n(1-x_n), where \(q_m=\sum_iw_i^2=m(m+3)\). In particular x_n bounded martingale and
\[
E[(x_{n+1}-x_n)^2\mid\mathcal F_n]
=\frac{q_m x_n(1-x_n)}{T_{n+1}^2}.
\tag{4}
\]
Credit source martingale and vertex proportion equality. Its count transition (3) depends only on current T and X, so we may restart at arbitrary deterministic n with specified 1≤X<T_n.

## 4. Auxiliary pure-birth branching process

Let Z_t be a continuous-time Markov branching process in which each current individual, at independent clocks of rate 1/(2m) for each i, creates w_i additional individuals. The individual persists, equivalently is replaced by w_i+1 at its birth clock. Start from integer a≥1. Total rate linear in population with bounded offspring increments; nonexplosion follows by localization and mean bound (or Yule domination), and \(E Z_t=a e^t\) since \(\sum_iw_i=2m\). Then \(e^{-t}Z_t\) is a nonnegative martingale with bounded second moments: its expected bracket integrated over time is \((q_m/(2m))\int_0^\infty e^{-2t} E Z_t\,dt<\infty\). Consequently W_a=\(\lim e^{-t}Z_t\) exists a.s. and L², E W_a=a, and W_a is sum of a independent copies of W_1 by branching.

W_1>0 a.s.: at first birth T~Exp(1/2), independent choice i and future family, \(W_1=e^{-T}\sum_{j=1}^{1+w_i}W_1^{(j)}\) in law. Its zero probability is a fixed point of \(q\mapsto m^{-1}\sum_i q^{1+w_i}\), hence q=0 or 1. Mean1 excludes q=1. Each W_a likewise positive and atomless: its first birth time Exp(a/2) independent of index and future positive family sum, so conditional on the latter, multiplying by e^{-T} gives continuous law.

Set \(F_t(z)=E_1 z^{Z_t}\) for 0≤z≤1. Branching backward equation gives
\[
\partial_t F_t(z)=-F_t(z) A_m(F_t(z))/(2m),\qquad F_0(z)=z.
\tag{5}
\]
For \(\phi(u)=E e^{-u W_1}\), branching identity \(\phi(u)=F_h(\phi(ue^{-h}))\) differentiated at h=0 yields
\[
u\phi'(u)=-\phi(u)A_m(\phi(u))/(2m),\quad
\phi(0)=1,\quad \phi'(0)=-1,\quad \phi(u)\downarrow0.
\tag{6}
\]
All derivatives for u>0 justified by Laplace transform, and derivative at zero by finite mean.

Writing inverse u(z) for z∈(0,1), derivative log u is −2m/[zA_m(z)]. Since A_m(z)=2m(1−z)+O((1−z)^2) near1 and u(z)∼1−z, integration gives exactly
\[
\log u(z)=\log(1-z)+\int_z^1
\left[\frac{2m}{r A_m(r)}-\frac1{1-r}\right]dr .
\tag{7}
\]
As z→0, A_m(z)=m+O(z), so subtract 2/r inside integrand giving the finite integral in (1): near zero the singular 2/r cancels, near one the singular 1/(1−r) cancels. Then u(z) z²→c_m². Equivalently \(\phi(u)\sim c_m u^{-1/2}\) as u→∞. For m=1, A_1=1−z², integrand in (1) becomes −1/(1+z), giving c_1²=1/2.

Define for p>0 and integer a>2p the finite negative-moment function
\[
h_p(a)=E W_a^{-p}=\Gamma(p)^{-1}\int_0^\infty u^{p-1}\phi(u)^a\,du .
\tag{8}
\]
Finiteness follows from phi asymptotic and a>2p, nonnegative Laplace integral by Tonelli. Jensen gives \(h_p(a)\ge a^{-p}\). For a fixed start a>2p, branching property gives
\[
E_a h_p(Z_t)=e^{-pt}h_p(a)
\tag{9}
\]
because conditional on Z_t, future independent family martingale sum W_{Z_t} relates to W_a by \(W_a=e^{-t}W_{Z_t}\) in conditional law. No approximation in (9).

## 5. Exact branching lower-PGF comparison and discrete negative moments

At a discrete step with total T and red count a, (3) gives for z∈(0,1)
\[
E[z^{X_{\rm next}}\mid X=a]
=z^a\prod_i\{1-(a/T)(1-z^{w_i})\}
\le z^a\exp[-a A_m(z)/T].
\tag{10}
\]
Compare to the branching transition over time h=\(\log(1+2m/T)\). From (5),
\[
\frac{d}{dt} A_m(F_t)=\frac{A_m(F_t)}{2m}
 \sum_i w_i F_t^{w_i}\le A_m(F_t).
\]
Thus A_m(F_t)≤e^t A_m(z). Integrating \(\frac{d}{dt}\log F_t=-A_m(F_t)/(2m)\) gives
\[
F_h(z)^a
=z^a\exp\left[-\frac{a}{2m}\int_0^h A_m(F_t(z))dt\right]
\ge z^a\exp[-a A_m(z)/T].
\tag{11}
\]
Combining (10),(11), substitute z=φ(u) and integrate with nonnegative weights from (8). Equations (8),(9) yield
\(E[h_p(X_{\rm next})\mid a]\le e^{-ph}h_p(a)\).
Since T_next=T e^h, \(T_n^p h_p(X_n)\) is nonnegative supermartingale from any fixed start n₀,a>2p. Counts never decrease so all h_p arguments valid. Jensen h_p(a)≥a^-p and Fatou at discrete martingale limit then give the uniform conditional bound
\[
E[(T_{n_0} Z_\infty)^{-p}\mid T_{n_0},X_{n_0}=a]
\le h_p(a)\qquad(0<p<a/2).
\tag{12}
\]
This is valid uniformly over all permissible starting totals at fixed count a, including small T as well as late starts. In particular no hidden lower atom despite the known atomlessness. Negative moment bound uses exact transition comparison, not matching approximate birth processes over infinite time.

## 6. Rare-count limit for late starts

For fixed integer a≥1, consider the discrete process restarted at n₀ with X=a and T=T_{n₀}, as n₀→∞. We prove
\[
T_{n_0} Z_\infty\Rightarrow W_a.
\tag{13}
\]

First fix log-time horizon H>0, and let n_H be last step index with \(T_{n_H}\le e^H T_{n_0}\). Each step's branching clock increment h_n=log(T_{n+1}/T_n)=2m/T_n+O(T_n^-2). On discrete counts bounded by M, the transition probability of exactly one selected group i is \(X/T_n+O_M(T_n^{-2})\), and that of at least two selections is O_M(T_n^-2); no selection remaining. For branching at count X≤M over h_n, single birth type i probability \(Xh_n/(2m)+O_M(h_n^2)=X/T_n+O_M(T_n^{-2})\), and two or more births O_M(h_n²) because first and second rates from such a bounded initial count and bounded jump sizes have uniform bounds. Thus TV distance between the single-step count kernels is O_M(T_n^-2), combining duplicate weights w_i=1 if necessary.

Couple at each successive matched count with exact branching skeleton on these clock intervals. Until mismatch or crossing cap M, probability mismatch over [0,H] ≤C_M Σ_{n≥n₀} T_n^-2=O_M(T_{n₀}^-1). Both counts nondecreasing; their means at elapsed log time ≤H equal or at most a e^H by exact drift or martingale, so probability of exceeding M is ≤2a e^H/M. Taking n₀→∞ then M→∞ yields convergence of X_{n_H} in law to Z_H, because cumulative clock tends to H and the branching chain is stochastically continuous there. Hence
\(T_{n₀}x_{n_H}\Rightarrow e^{-H}Z_H\).
No infinite-horizon convergence follows solely from this local coupling; we now bound its tail exactly.

By (4) and martingale orthogonality, conditional on the late start with fraction a/T_{n₀},
\[
E[(T_{n_0}(Z_\infty-x_{n_H}))^2]
\le q_m T_{n_0}a\sum_{n\ge n_H}T_{n+1}^{-2}
\le \frac{q_m a T_{n_0}}{2m T_{n_H}}.
\tag{14}
\]
The sum bound uses decreasing step-integral with spacing 2m. Last term is O(a e^{-H}) uniformly for sufficiently late starts. Similarly branch \(e^{-H}Z_H\to W_a\) in L². Converging-together by H→∞ proves (13). Since W_a atomless, the CDF of T_{n₀} Z∞ converges uniformly (standard monotonicity plus finite mesh and tightness), in particular on every fixed compact threshold interval.

## 7. Exact first-jump mixture and endpoint constant

Return to original start X₀=x,Y₀=y. Let N be the zero-based step whose jump first increases red count, so \(\{N\ge n\}\) means no red births in steps 0,...,n−1. On that event count stays x. Equation (3) implies
\[
Q_n=\Pr(N\ge n)=\prod_{\ell=0}^{n-1}(1-x/T_\ell)^m
=\left[\frac{\Gamma(n+y/(2m))\Gamma((x+y)/(2m))}
{\Gamma(y/(2m))\Gamma(n+(x+y)/(2m))}\right]^m
\sim A n^{-\kappa},
\tag{15}
\]
where \(\kappa=x/2\), \(A=[\Gamma((x+y)/(2m))/\Gamma(y/(2m))]^m\). Gamma ratio asymptotic; no infinite N with positive probability. In particular Q_n≤C(n+1)^−κ. Conditional on N≥n, probability of exactly one selected red group i at step n is \((x/T_n)(1-x/T_n)^{m-1}\); total probability of ≥2 groups is O((n+1)^-2). Thus unconditional mass of first-jump type i at step n is asymptotic \(A x/(2m)n^{-\kappa-1}\). Every possible jump increases x to a≥x+1 (≤x+2m), so pick \(p\in(\kappa,(x+1)/2)\). Uniform finite h_p(a) in this finite set and (12) yield, conditional on first-jump step and increment a−x,
\[
\Pr(Z_\infty\le\varepsilon\mid N=n,\ X_{n+1}=a)
\le C(\varepsilon T_{n+1})^p
\le C'(\varepsilon(n+1))^p .
\tag{16}
\]
The subsequent process is exactly the restart at total T_{n+1}, count a by Markov property; no conditioning on later events.

For ε↓0, split the first-jump mixture into n≤δ/ε, intermediate δ/ε<n<M/ε, and n≥M/ε, fixed 0<δ<M. Small block: unconditional first-jump mass ≤C(n+1)^−κ−1 (Q_n times hazard ≤mx/T_n); combining (16) and summing yields upper C ε^κ(δ+2ε)^{p−κ}. Large block ≤Q_{\lfloor M/\varepsilon\rfloor}=O(ε^κ M^-κ). These estimates are uniform and justify removal of both extremes. On intermediate block, multiple selections contribute at most \(C\sum_{n\ge\delta/\varepsilon}(n+1)^{-\kappa-2}=O_\delta(\varepsilon^{\kappa+1})\). Single group i leads to a=x+w_i. Use (13) uniform CDF convergence, \(T_{n+1}\varepsilon=2m(\varepsilon n)+O(\varepsilon)\), positive continuous W_a CDF, and uniform gamma asymptotic on intermediate n→∞. Riemann sums in t=εn then give
\[
\lim_{\varepsilon\downarrow0}\varepsilon^{-\kappa}\Pr(Z_\infty\le\varepsilon,\ \delta/\varepsilon<N<M/\varepsilon)
=\frac{A x}{2m}\sum_{i=1}^m \int_\delta^M t^{-\kappa-1}\Pr(W_{x+w_i}\le2m t)\,dt.
\]
Send δ↓0,M↑∞ using error bounds. By Tonelli and (8), the integral over (0,∞) equals \((2m)^\kappa E W_{x+w_i}^{-\kappa}/\kappa\), finite since x+w_i>2κ. Therefore the total asymptotic constant is
\[
A(2m)^\kappa\frac1m\sum_{i=1}^m h_\kappa(x+w_i).
\tag{17}
\]
It has a simpler exact form via (6):
\[
\begin{aligned}
\frac1m\sum_i h_\kappa(x+w_i)
&=\frac1{\Gamma(\kappa)}
\int_0^\infty u^{\kappa-1}\phi(u)^x
       (1+2u\phi'(u)/\phi(u))du\\
&=\frac1{\kappa\Gamma(\kappa)}
 [u^\kappa\phi(u)^x]_{0}^{\infty}
=\frac{c_m^x}{\Gamma(1+\kappa)}.
\end{aligned}
\]
The integrand identity uses \(\sum_i\phi^{w_i}=m-A_m(\phi)=m+2mu\phi'/\phi\), and x=2κ. Integral finite positive by (8); boundary zero at 0 and c_m^x at infinity by (7). Substitute (17) to obtain exactly (2), and swapping colors gives upper endpoint. m=1 reproduces source-known Beta asymptotics as consistency check.

## 8. Exact convergent moment matrices; distribution representation

For any integer r≥1 and total T, define a lower triangular stochastic matrix \(P^{(r)}(T)\) indexed rows and columns 0,...,r, by the generating polynomial for row j:
\[
\sum_{c=0}^j P^{(r)}_{jc}(T)z^c
=\sum_{\substack{n_0+\cdots+n_m=j\\n_i\ge0}}
\frac{j!}{n_0!\cdots n_m!}
\left(\frac{T}{T+2m}\right)^{n_0}
\prod_{i=1}^m\left(\frac{w_i}{T+2m}\right)^{n_i}
 z^{\,n_0+\#\{i\ge1:n_i>0\}}.
\tag{18}
\]
For j=0, polynomial1; coefficients nonnegative, sum1. This follows from expanding \(x_{n+1}^j\) using (3): each old-wealth factor contributes x_n, each selected group with multiplicity≥1 contributes exactly one Bernoulli expectation x_n, since powers of a Bernoulli are itself and groups independent. It can equivalently be seen by sampling j degree units after the new batch, grouped by the newly duplicated ancestor slots.

Let \(v^{(r)}_n=(1,E x_n,\ldots,E x_n^r)^T\). Then exact recurrence
\(v^{(r)}_{n+1}=P^{(r)}(T_n)v^{(r)}_n\).
A collision within a new group is the only way exponent c<j in (18). Under its multinomial selection law, union bound over unordered pair of selected positions gives
\[
1-P^{(r)}_{jj}(T)\le \binom{j}{2}\frac{q_m}{(T+2m)^2}.
\]
Hence operator ∞-norm of \(P^{(r)}(T)-I\)≤\(2\binom r2 q_m/(T+2m)^2\). Products of stochastic matrices have ∞-norm 1, so by telescoping the following explicit matrix product converges in operator norm:
\[
P^{(r)}_\infty=\lim_{n\to\infty}
P^{(r)}(T_{n-1})\cdots P^{(r)}(T_0).
\]
Truncating at n gives norm error ≤\(2\binom r2 q_m\sum_{\ell\ge n}T_{\ell+1}^{-2}\le \binom r2 q_m/(m T_n)\). Thus the exact moments of limiting distribution, with uniform explicit error per fixed r, are
\[
(1,E Z_\infty,\ldots,E Z_\infty^r)^T
=P^{(r)}_\infty(1,x_0,\ldots,x_0^r)^T .
\tag{19}
\]
Here \(x_0=x/(x+y)\). Compact [0,1] moment determinacy via polynomial approximation identifies a unique probability law from these explicit products. It also provides exact moment-theoretic CDF construction: at any z∈[0,1],
\(\Pr(Z_\infty\le z)=\lim_{r\to\infty} \sum_{j=0}^{\lfloor rz\rfloor}\binom rj E[Z_\infty^j(1-Z_\infty)^{r-j}]\)
by conditional binomial LLN and source atomlessness (including endpoints separately, both atomless). Each expectation is a finite linear combination of (19). This is an analytic product representation, not an elementary density formula; no assertion about optimal algorithmic complexity or unimodality.

In particular (4) or r=2 gives
\[
E[Z_\infty(1-Z_\infty)]
=x_0(1-x_0)\prod_{n\ge0}\left(1-\frac{m(m+3)}{(T_n+2m)^2}\right)
=x_0(1-x_0)\frac{\Gamma(b+1)^2}{\Gamma(b+1-\theta)\Gamma(b+1+\theta)},
\]
where b=T₀/(2m), \(\theta=\sqrt{(m+3)/(4m)}\). Infinite gamma product follows by factoring each term. A Beta law could only have parameters x/2,y/2 by endpoint exponents (2). Its heterozygosity factor would be T₀/(T₀+2), i.e. the product over n of \(T_n(T_n+2m+2)/((T_n+2)(T_n+2m))\). For m>1 and T₀≥6, each actual factor is ≤ corresponding latter factor, strictly for n≥1: comparing losses reduces exactly to \((m-1)(T_n-6)\ge0\). Therefore actual expectation strictly smaller, so not Beta for all such parameters. No claim in this last comparison for T₀=2 or4; (2),(19) still hold there. No settled external priority or first-discovery claim.
