# Planar voter occupation-time functional CLT via mesoscopic coalescent decoupling

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `1dfe5c9a43070db630ac7d20a3577ea3cbdac37501a932a4f288eaa68373a5e9`. No human peer review or settled priority.

## Status, source, and prior scope

Independently internally audited proof, 26 December 2026. X. Xue, *Sample path central limit theorem for the occupation time of the voter model on a lattice*, Stochastic Processes and their Applications 196 (2026) 104920, DOI10.1016/j.spa.2026.104920, arXiv:2412.05064. Conjecture 2.2 (PDF index3, lines291–308) asks for the d=2 functional CLT with normalization N/sqrt(log N) and the explicit continuous Gaussian covariance below. Conjecture 7.2 (PDF index24, lines3634–3657) is the specific Gaussian white noise limit and convergence of second moments needed for the martingale proof; the missing ingredient is concentration of the predictable bracket, because the prior higher-dimensional argument uses transience. In the final 2026 journal version the section numbering has shifted, but the article's abstract and comments explicitly retain the planar conjecture. Both conjectures are proved below by a mesoscopic four-path coupling. We independently handle tightness and the singular heat kernel test.

Cox–Griffeath, *Occupation time limit theorems for the voter model*, Ann. Probab. 11 (1983), 876–893, already prove the single-time CLT and supply the neighboring-walk survival asymptotic. The planar normalization and proposed covariance are Xue's, not new. Xue's subsequent arXiv:2603.07219, *Inhomogeneous central limit theorems for the voter model occupation times*, statements Theorems 2.1–2.2, extend d≥3 not d=2. Exact repo ID search and conventional author/title/conjecture/number queries found the original paper and these related works but no later planar functional proof; specialist archive priority remains provisional. No claim for d=1, inhomogeneous initial law, long-range models, or strong coupling. No repository edit.

## 1. Model and statement

In the source normalization every ordered nearest-neighbor pair (x,y) in Z² has an independent rate-one Poisson clock N^{x,y}; on ringing, the spin η(x) is replaced by η(y). Initial spins are iid Bernoulli(p), 0<p<1 (endpoints p=0,1 trivial). The walk dual has generator Lf(x)=Σ_{y∼x}(f(y)−f(x)); transition function p_t(x,y). Thus p_t(0,0)∼(4πt)^−1 and sup_x p_t(0,x)≤C/(1+t) by the standard continuous-time local CLT/heat kernel bound. Independent dual walkers coalesce upon meeting. Two walkers' difference has generator 2L. For neighboring starting sites,
\[
 Q(t):=\Pr(\tau>t)\sim\pi/\log t,\qquad Q(t)\le C/\log(2+t), \tag{1}
\]
the standard planar recurrence estimate stated by Xue §7 from Cox–Griffeath (1983) Eq(1.5).

For fixed T>0 let
\[
 Z_N(t)=\frac{\sqrt{\log N}}N\int_0^{Nt}(\eta_s(0)-p)\,ds,\quad 0\le t\le T.
\]
Then in C([0,T]) with uniform norm,
\[
 Z_N\Longrightarrow \sqrt{2p(1-p)}\,\vartheta,
\]
where ϑ is centered Gaussian continuous and for 0≤s≤t,
\[
 \operatorname{Cov}(\vartheta_s,\vartheta_t)
 =\frac{(t+s)^2}4\log(t+s)+\frac{(t-s)^2}4\log(t-s)
   -\frac{s^2}2\log s-\frac{t^2}2\log t. \tag{2}
\]
The convention x² log x=0 at x=0 is used. This is precisely Conjecture 2.2. We also prove the Conjecture 7.2 noise statement and a uniform mesoscopic four-path decoupling estimate.

## 2. Key new estimate: edge disagreements at separated times

Write D_u(x,y)=(η_u(x)−η_u(y))² for a nearest-neighbor ordered edge. Duality gives its exact expectation
\[
 \mathbf E D_u(x,y)=2p(1-p)Q(u).
\]
We prove uniformly in all nearest-neighbor edges, all sites, and deterministic times
\[
 \min(u,v)\ge N/(\log N)^4,\quad |u-v|\ge N/(\log N)^4,\quad u,v\le TN:
 \qquad |\operatorname{Cov}(D_u(x,y),D_v(z,w))|
 =o((\log N)^{-2}). \tag{3}
\]
Fix u>v, write g=u−v, set m=N/(\log N)^{14} and R=\sqrt m(\log N)^2. All times may be real; m<g and m<v for large N. Use backward time with the first pair of raw walks A1,A2 born at time 0 from x,y, the second pair B1,B2 born at time g from z,w. All four raw walks are independent continuous-time L-walks. Within each pair, coalesce at first meeting, always keeping the lower-index raw path thereafter. Thus each pair separately has the correct coalescing distribution, and these two pair systems are independent. Their time-zero ancestor colors in the original calendar are independent Bernoulli across distinct ancestors within each pair, and independent across the two systems.

Couple the true four-walk ancestral system to these independent raw walks by using collisions within and across pairs, always retaining a fixed smallest-label path. Up to first cross-pair collision the actual and two independent pair genealogies agree. The colors can be coupled as well: condition on all raw trajectories and assign independent Bernoulli colors to the distinct final ancestors of the actual system, matching the independent system colors whenever the corresponding labels are distinct actual ancestors in the no-cross event. Equivalently, on no cross choose identical iid colors for these disjoint groups; when any cross occurred use a conditional coupling arbitrarily, since the conditional color law still only depends on the relevant final partition. This ensures correct marginals.

Let E_early be the event any two raw paths from different pairs meet during [g,g+m]. Its unconditional probability is o(log^-2 N), uniformly. Indeed for a fixed Ai,Bj pair, if both displacements from their positions at g stay ≤R up to g+m, a collision requires initial distance ≤2R. Ai(g) is independent of Bj(g), with maximal atom C/(1+g), so this probability is ≤C(1+R)^2/(1+g)=O(log^-6 N). Each raw path has
\[
 \Pr(\sup_{0\le h\le m}|X_{a+h}-X_a|>R)\le C e^{-c(\log N)^4},
\]
by coordinate exponential martingale for continuous-time simple walk: a coordinate's exponential exponent is 2(cosh θ−1)h, choose θ proportional R/m=o(1), and apply the maximal inequality in both signs; loss of fixed constants for Euclidean radius harmless. Four raw pairs union bound proves the claim. This estimate is deliberately unconditional; we do not divide it by the rare survival probabilities.

On no E_early, if either genealogy gives product D_u(x,y)D_v(z,w) nonzero, both within-pair raw systems must survive their own first m time units without coalescence (for A its [0,m], B its [g,g+m]). Write these independent events as S_A,S_B. If either pair merged during its own early period, its two original labels can never differ later; before g no cross is possible, and during B's early interval no cross has occurred. Therefore any discrepancy of the two disagreement products is confined to E_early or to S_A∩S_B and a raw cross-pair collision after g+m and before terminal ancestral time u. Since S_A,S_B are independent, their probability is Q(m)^2=O(log^-2 N).

We now show that conditional on S_A,S_B the latter raw collision probability is o(1). Fix one Ai and Bj. At backward time g+m, the conditional distribution of Ai has maximal atom ≤C/(1+g): after its own survival conditioning through m, its raw increments over the next g units are independent fresh walks. Bj position may be biased by its own survival through g+m, but it is independent of Ai under this conditioning. Thus the initial difference W at g+m has law bounded by C/(1+g) in sup norm. The subsequent difference is a fresh rate-2L walk, and for l≥0,
\[
 \Pr(W_l=0\mid S_A,S_B)\le C\min((1+g)^{-1},(1+l)^{-1}).
\]
The first bound is preserved by convolution, the second is the heat-kernel bound. If σ is the first time W hits zero, strong Markov gives for U=TN (or any fixed larger multiple of N)
\[
 \Pr(\sigma\le U\mid S_A,S_B)\int_0^U p_{2l}(0,0)dl
 \le \int_0^{2U}\Pr(W_l=0\mid S_A,S_B)dl.
\]
The denominator is ≥c log N, while the numerator is O_T(1+log(1+N/g))=O_T(log log N). Thus conditional cross probability ≤C_T loglog N/log N→0, uniformly. A union bound over four cross pairs suffices; even if raw paths within their pair later meet they continue independently as raw paths, and actual active paths are always among them.

Since disagreement products lie in [0,1], the coupling bounds the absolute difference between true joint expectation and the product of independent expectations by
\[
 \Pr(E_{\rm early})+\Pr(S_A)\Pr(S_B)
 O_T(\log\log N/\log N)=o(\log^{-2}N).
\]
The independent marginals agree exactly with the true marginals by voter duality, proving (3). This resolves the transience obstacle using finite-horizon planar hitting instead of infinite-time meeting probabilities.

## 3. Gaussian noise martingale and bracket concentration

Let \(\widehat N^{x,y}_t=N^{x,y}_t-t\). For H∈C_c([0,T]×R²) define the lattice cell average H_N(s,x)=N∫_{x/\sqrt N+(-1/(2\sqrt N),1/(2\sqrt N)]²} H(s,a) da (cells tile up to boundaries). Then Xue's noise is exactly
\[
 Y_N(H)=\frac{\sqrt{\log N}}N
 \sum_{x\in\mathbb Z^2}\sum_{y\sim x}\int_0^{NT}
 H_N(l/N,x)(\eta_{l-}(y)-\eta_{l-}(x))\,d\widehat N_l^{x,y}. \tag{4}
\]
The process stopped at intermediate times is a square-integrable martingale (finite number O_H(N) of participating x). Its jump sizes are bounded by ||H||∞ sqrt(log N)/N→0 since the independent Poisson clocks almost surely have no simultaneous jumps on these finite sets. Its terminal predictable bracket is
\[
 B_N(H)=\frac{\log N}{N}\int_0^T\sum_x\sum_{y\sim x}
 H_N(s,x)^2 D_{Ns}(x,y)\,ds. \tag{5}
\]
Using (1), the expectation tends to
\[
 \sigma^2(H)=8\pi p(1-p)\int_0^T\int_{\mathbb R^2} H(s,a)^2\,da\,ds. \tag{6}
\]
Indeed for each s>0, log N Q(Ns)→π, and for s≥N^-1/2 it is uniformly bounded by a constant; the interval below N^-1/2 has total contribution O(log N/√N) because (1/N)Σ H_N²≤C_H. The Riemann cell sums converge to the spatial integral for each s and are bounded; dominated convergence on the truncated s interval, extending the integrand by zero, proves the assertion. The factor 4 neighbors and 2p(1-p) is explicit.

For the variance, expand the double integral and sums of covariance from (5). Ignoring signs and using bounded H and O(N) sites, the prefactor after spatial sums is O(log² N). The subset of (s,t) with min(s,t)<log^-4 N or |s−t|<log^-4 N has area O_T(log^-4 N), so its contribution vanishes using trivial |Cov|≤1. On its complement the uniform estimate (3) bounds the entire remainder by o(1). Thus B_N(H)→σ²(H) in L².

The standard martingale central limit theorem (vanishing jumps and predictable terminal bracket converging in probability to deterministic σ²) yields Y_N(H)⇒N(0,σ²(H)). The L² isometry gives E Y_N(H)²=E B_N(H)→σ²(H), exactly Conjecture 7.2. For a finite family use Cramér–Wold on the linear combination H, obtaining the centered jointly Gaussian white noise limit Y with control measure 8πp(1-p) ds da. This proves noise convergence for all compact continuous tests and second moments.

## 4. Singular heat kernel and martingale representation

Set v(a,x)=∫_0^a p_l(0,x)dl. The voter evolution is the linear heat drift plus compensated local noise:
\[
 d(\eta_l(x)-p)=L(\eta_l-p)(x)dl+
 \sum_{y\sim x}(\eta_{l-}(y)-\eta_{l-}(x))\,d\widehat N_l^{x,y}.
\]
By variation of constants and time integration, equivalently source Eq(7.1), the occupation variable decomposes as
\[
 Z_N(t)= I_N(t)+Y_N(b^N_t),\qquad
 I_N(t)=\frac{\sqrt{\log N}}N\sum_x v(Nt,x)(\eta_0(x)-p), \tag{7}
\]
where \(b^N_t(s,a)=v(N(t-s),x)\) on the x-cell for s≤t and zero otherwise. The notation Y_N extends (4) to deterministic cellwise functions with square-integrable bracket expectation, by L² limits over finite spatial support. The representation follows from the source's integrated generator identity or directly stochastic Fubini; the finite horizon integrated kernels have finite L² lattice sum as shown next, which justifies the limits and integrated martingale. Initial sums absolutely converge since Σ_x v(Nt,x)=Nt.

The exact convolution identity and heat bound give
\[
 \frac1N\sum_x v(Nh,x)^2
 =N\int_0^h\int_0^h p_{N(a+b)}(0,0)\,da\,db
 \le C\int_0^h\int_0^h (a+b)^{-1}da\,db
 \le C' h. \tag{8}
\]
Consequently I_N(t)→0 in L² (variance ≤C_T log N/N), since initial spins are iid with variance p(1-p).

Define continuum kernel
\[
 b_t(s,a)=\mathbf1_{s<t}\int_0^{t-s}
 \frac{e^{-|a|^2/(4h)}}{4\pi h}\,dh .
\]
Its value at a=0 is infinite for s<t, a spatial null set; this is an L² function, not a uniformly bounded function. We prove b^N_t→b_t in L²([0,T]×R²) without claiming uniform convergence at this logarithmic singularity.

For any bounded compactly supported continuous test φ(s,a), the spatial pairing at each s<t is
\[
 \int_{\mathbb R^2} b^N_t(s,a)\phi(s,a)\,da
 =\int_0^{t-s} \mathbf E[\phi_N(s,X_{Nh})]\,dh,
\]
where φ_N is the analogous cell average. The diffusive CLT X_{Nh}/sqrt N⇒ Gaussian covariance 2h I₂ for h>0 and uniform continuity of φ on its bounded compact support give convergence to the corresponding pairing with b_t, dominated by t||φ||∞ uniformly in s. Integrating over s establishes weak L² convergence by density and uniform L² bound (8). Norms converge by (8)'s exact identity, local CLT N p_{N(a+b)}(0,0)→1/(4π(a+b)), dominated integrable near a=b=0. The limit equals ||b_t||² by Gaussian convolution. Weak convergence plus norm convergence in Hilbert space proves strong L².

To pass Y_N from compact continuous tests to the singular kernel, for deterministic test F(s,a) define its cellwise average F_N; if F already cellwise constant it is unchanged. The noise isometry and expected disagreement yield
\[
 \mathbf E|Y_N(F)|^2
 =8p(1-p)\int_0^T \log N\,Q(Ns)\left(\frac1N\sum_x |F_N(s,x)|^2\right)ds
 \le8p(1-p)\int_0^T \log N\,Q(Ns)\|F(s,\cdot)\|_{L^2}^2 ds. \tag{9}
\]
The last is Jensen on each cell. Let H∈C_c be an L² approximation to b_t. For s≥N^-1/2 the multiplier is bounded uniformly, so the expectation for F=b^N_t−H is at most C||b^N_t−H||². On s<N^-1/2, use log N times the spatial bound (8) and C_H, giving O_{H,T}(log N/√N). Therefore
\[
 \limsup_N\mathbf E|Y_N(b^N_t)-Y_N(H)|^2\le C\|b_t-H\|^2.
\]
The white noise isometry gives the analogous bound for Y(b_t)−Y(H); density of compact continuous functions and the noise CLT extend to b^N_t. For every finite family of t use linearity, the same bounds per term, and Cramér–Wold. Equations (7)–(9) give finite-dimensional convergence Z_N(t)⇒Y(b_t).

For t≥s, the covariance of Y(b_t),Y(b_s) is
\[
 2p(1-p)\,I(t,s),
 \qquad I(t,s)=\int_0^s\int_0^{t-v}\int_0^{s-v}\frac{da\,db\,dv}{a+b},
\]
by Gaussian convolution and the white noise normalization. Differentiating once in each variable for t>s gives ∂t∂s I=(1/2)log((t+s)/(t-s)); the primitive with I(t,0)=I(0,s)=0 is exactly (2), as checked by differentiating x² log x/4 twice. Continuity on diagonal extends the identity there (integrable logarithmic singularity).

## 5. Tightness in C([0,T])

We independently provide the simple integrated two-point bound, not requiring an additional four-point fourth-moment estimate. For 0≤u≤v≤NT, let g=v−u. The covariance of η_u(0),η_v(0) is p(1-p) times the probability that two dual walks coalesce by calendar time zero. The earlier backward walk spreads during the gap g, and at the later backward birth their difference has transition density p_g(0,·). The subsequent difference is a fresh 2L walk. The same strong-Markov occupation argument as in §2, extending the observation horizon to U=(T+1)N if necessary, gives uniformly
\[
 \Pr(\text{coalesce by time }0)
 \le C_T\frac{1+\log(1+N/(g+1))}{\log N}.
\]
Indeed the difference density at later duration l is p_{g+2l}(0,0)≤C/(1+g+2l); its integrated expected occupation up to 2U is at most C_T log(1+N/(g+1)), and the post-hit Green integral is ≥c_T log N. This bound also holds at g=0 (where exact probability can be one).

Thus for h=t−s>0 and 0≤s≤t≤T,
\[
 \mathbf E|Z_N(t)-Z_N(s)|^2
 \le \frac{C_T}{N^2}\int_{Ns}^{Nt}\!\int_{Ns}^{Nt}
   [1+\log(1+N/(|u-v|+1))]du\,dv
 \le C_T\int_0^h (h-z)[1+\log(1+1/z)]\,dz
 \le C'_T h^{3/2}.
\]
For z>0 the scaled log is bounded by the displayed integrable log; diagonal is negligible. The final inequality follows from log(1+1/z)≤C_T z^-1/2 on 0<z≤T. Uniform Kolmogorov tightness with exponent 3/2>1 and continuous paths Z_N(0)=0 gives tightness in the uniform topology. The limiting Gaussian process has continuous modification also by the same second-moment bound passed to its explicit covariance (or by Gaussian moments). Combined with the finite-dimensional convergence it proves the functional convergence in (2). The two source conjectures are now established subject to independent proof and priority review.

## References

- X. Xue, arXiv:2412.05064, Conjectures 2.2 and 7.2, Proposition 3.1 and Eq(7.1), https://arxiv.org/pdf/2412.05064 .
- X. Xue, SPA 196 (2026) 104920, DOI10.1016/j.spa.2026.104920.
- J. T. Cox and D. Griffeath, Ann. Probab. 11 (1983), 876–893, single-time CLT, Eq(1.5) neighboring-walk survival.
- X. Xue, arXiv:2603.07219, later analogous d≥3 inhomogeneous results, not asserted here.
- Standard continuous-time local CLT, exponential martingale, martingale CLT (e.g. Ethier–Kurtz) and voter/coalescent graphical duality credited.
