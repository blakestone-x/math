# Exact small-evaporation phase curve and stationary compound-Poisson scaling for the transient-dimensional in-out model

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical and source audits passed; priority remains provisional.

## 1. Source, prior and theorem

Colm Connaughton, R. Rajesh, Roger Tribe and Oleg Zaboronski, *Non-equilibrium phase diagram for a model with coalescence, evaporation and deposition*, J. Stat. Phys.152 (2013)1115–1144, DOI10.1007/s10955-013-0800-2; arXiv:1211.3576v2 (2016) https://arxiv.org/pdf/1211.3576. Equation numbering here refers to accessible v2, not unverified final journal numbering. Section1.1 Eq3 physical p2 conjectures exact small-p critical constant in d≥3; Section3.3 pp18–20 proposes heuristic local pair factorization Eq24–25, limiting stationary transform, and final explicit conjecture of compound-Poisson mass-measure convergence. Source directly proves stationary existence and attraction (Prop3), monotonicity (Lemma4), negative association (Lemma5, not merely pairwise), first and second moments Eq9,11, and nontrivial phase. Its Theorem2 gives orders of large-p regime all d and small-p d1, not small-p d≥3 exact constant. Source credits Arratia's dilute coalescing walk Poisson limit and van den Berg–Kesten low-density approximation, substantially related mechanisms. Direct prior source and conventional exact title/author searches retrieved the original, related purely coalescent work, and no exact later proof of the in-out stationary conjecture. Live repo source-ID query zero before work. Current specialist registries priority remains provisional. No novelty asserted for NA, coalescent graphical representation, generic Poisson limit or heat kernel tools. New claim is the exact original two conjectures for this model and the explicit stationary phase law, derived from quantitative two-color ancestral estimates.

Source physical p20 contains apparent algebra/phase-order errors in accessible v2's heuristic prose after the correct preceding limiting transform balance (see §6 below): the discriminant coefficient should have 4 p_d ŝ, not 4 p_d α ŝ, and subcritical/supercritical inequalities in sentences describing exponential vs power behavior are interchanged. We derive from exact preprint balance, not silently reproduce its typo. No claim that final journal version has the same errors or accepted erratum.

Let d≥3, p>0 evaporation rate, q>0 deposition rate. On Z^d, each positive mass is a particle that jumps at rate one along a uniform nearest-neighbor edge carrying its entire integer mass; if destination occupied, masses add. At every site, deposit unit mass at rate q; at evaporation mark rate p remove one if mass positive. Denote unique translation invariant stationary field \(M_p(x)\) at q=αp², fixed α>0, and \(M_t(x)\) the same model started from zero. Let \(c=p_d=P_e(\tau_0=\infty)\in(0,1)\) for nearest-neighbor e, equal to escape probability of simple random walk starting at 0 after first step. Define \(q_c(p)\) as source threshold separating finite from infinite stationary expected mass.

**Theorem.**
\[
\boxed{\lim_{p\downarrow0} q_c(p)/p^2=\alpha_c=1/(4c).}
\]
For each fixed α>0, as p↓0 the finite measures on positive integer masses
\[
\mu_p(m)=p^{-1}P(M_p(0)=m),\quad m\ge1
\]
converge in total variation (finite-measure convention or l1 equivalently) to finite \(\mu_\alpha\). Denote its mass \(\widehat s_\alpha\) and \(U_\alpha(z)=\sum_{m\ge1}\mu_\alpha(m)(1-z^m)\) for 0≤z<1. Then
\[
\widehat s_\alpha=\begin{cases}
\alpha,& \alpha\le\alpha_c,\\
\sqrt{\alpha/c}-1/(4c),&\alpha>\alpha_c ,
\end{cases}
\]
and for 0<z<1,
\[
U_\alpha(z)=
\begin{cases}
\dfrac{(1-z)(1-\sqrt{1-4c\alpha z})}{2cz}, &\alpha\le\alpha_c,\\[6pt]
\dfrac{1-z-(1-2\sqrt{c\alpha}\,z)\sqrt{1-z}}{2cz},&\alpha>\alpha_c.
\end{cases}
\]
All are continuously extended at z=0 by U(0)=ŝ. In particular conditional stationary positive masses converge to law \(\mu_\alpha/\widehat s_\alpha\), with pgf \(1-U_\alpha(z)/\widehat s_\alpha\). The source empirical mass measure
\[
\boxed{\sum_{x\in\mathbb Z^d}M_p(x)\delta_{p^{1/d}x}
\ \Rightarrow\ \sum_i W_i\delta_{Z_i}}
\]
in distribution for vague topology on locally finite positive measures, where \(Z_i\) form the Poisson process of rate \(\widehat s_\alpha\) and \(W_i\) iid positive integer marks of this limiting law, independent of positions. All α, including critical, are covered. For α<α_c the normalized mean also converges:
\[
\lim p^{-1} E M_p(0)=\frac{1-\sqrt{1-4c\alpha}}{2c}.
\]
For α>α_c and sufficiently small p the field has infinite mean and asymptotic mass growth rate \(g_p=\lim_{t\to\infty}d E M_t(0)/dt=q-pP(M_p(0)>0)\), with \(g_p/p²\to\alpha-\widehat s_\alpha>0\).

No assertion of critical finite-p mean or critical-window limit. In d1,2 the mesoscopic time window below is unavailable and no result asserted there. No all-p phase classification or exact large-p conjecture claim.

## 2. Source ingredients and backward two-color voter estimates

Use source graphical representation (Eq6 and §2.3): arrows x→y on each ordered nearest-neighbor edge, rate 1/(2d), independent; every point of spacetime follows the arrow trajectory forward, even if currently empty. Separate site Poisson birth/death marks rates q,p. From Prop3 and Lemmas4–5:
* stationary law is weak limit from zero; all finite-time moments from zero finite; \(m_1(t)=E M_t(0),m_2(t)=E M_t²(0),s(t)=P(M_t(0)>0)\) are nondecreasing;
* every such finite-time field and stationary limit negatively associated: increasing nonnegative functions of disjoint sets have product expectation ≤product of expectations (bounded continuous or monotone approximation for unbounded). In particular products of any fixed number of distinct one-site positive indicators have expectation ≤s^k.
* exact moment equations
\[
 m'_1=q-ps,\qquad
 m'_2=2(q-p)m_1+q+ps+2E M_t(0)M_t(e).
\]
Thus \(s(t)\le q/p\), stationary \(s_p\le q/p=\alpha p\), and \(m_2'\ge0\). Stationary weak convergence preserves NA via bounded finite-coordinate functions; unbounded one-sided via truncation. Occupancy convergence follows discrete topology. We need no assumption of finite stationary mass moments until proved.

Fix distinct target sites a,b and time horizon L. Let \(\mathcal A_u,\mathcal B_u\) be the disjoint sets of sites at time L−u whose arrow paths end respectively at (a,L),(b,L); write A_u,B_u their cardinalities. Backward through an arrow x→y, the color of x before arrow equals color of y after arrow, while all other colors unchanged. Thus in increasing backward time this is exactly two-color voter process with colors A,B and background, initially one A at a and one B at b, on independent reversed-time arrow clocks. This is distinct from the backward motion of a single path: ancestor cloud can branch. All counts well defined and moments finite on finite horizons by domination of union cardinality births by linear Yule rate at most its size. Total birth and death rates of either color equal by symmetric nearest-neighbor kernel, each at most its size. Hence A_u,B_u are true martingales (finite horizon dominated moments) with mean1. Whenever both increments nonzero they have opposite signs. Generator yields
\[
 E A_uB_u\le1,\qquad E A_uB_v\le1\quad(u,v\ge0),
\]
the cross-time by conditional martingale expectation. In particular these estimates hold when roots are adjacent or any fixed distinct pair. For higher mixed moments, write \(L\) for voter generator, \(\Delta A,\Delta B\) for one update increments. Then
\[
L(A^2B)=B L(A²)+2A \sum \mathrm{rate}\,\Delta A\Delta B
+\sum \mathrm{rate}\,(\Delta A)^2\Delta B,
\]
since LA=LB=0. Here LA²≤2A, second term nonpositive, third positive contribution only if A turns to B, with total rate ≤A. Consequently \(L(A²B)≤2AB+A\) and \(E A_u²B_u≤1+3u\). Analogous \(E A_uB_u²≤1+3u\). Thus
\[
E[A_u(A_u-1)B_u]+E[A_uB_u(B_u-1)]\le 2+6u.
\]
This last bound follows from previous inequalities without needing to subtract EAB; O(1+u) suffices. No claim about all-voter correlation. Define integrated ancestor volumes \(I_A=\int_0^L A_u du\) and I_B likewise. Then \(E I_A=E I_B=L\), \(E I_A B_L\le L\), \(E A_L I_B\le L\), \(E I_A I_B\le L²\). Ancestor sets disjoint in spacetime because forward arrows have unique destination; independent deposition and evaporation clocks are independent conditional on arrows.

## 3. Killed two-walk heat kernel asymptotic

Let \(K_L((a,b),(x,y))\), x≠y, be transition subprobability of two independent rate-one simple walks killed upon first meeting. Arrow trajectories starting distinct are independent until meeting and then coalesce. For distinct endpoints a,b, event initial sites x,y flow to a,b necessarily avoids meeting. Therefore by symmetry of killed generator on offdiagonal,
\[
P(x\to a,y\to b)=K_L((x,y),(a,b))=K_L((a,b),(x,y)).
\]
Let h_L(a,x) be single heat kernel. For fixed a≠b, put \(c_{ab}=P_{a-b}(\tau_0=\infty)\), because difference walk is rate two simple walk sharing same hitting probabilities. Then
\[
\sum_{x,y}|K_L((a,b),(x,y))-c_{ab}h_L(a,x)h_L(b,y)|\to0,
\]
where killed kernel zero on diagonal. Proof: truncate conditioning on survival to a fixed R. The error in total mass from discarding survival restriction after R is ≤P(R<τ<∞), which→0 as R→∞ (transience). For fixed R, unrestricted subsequent increments yield mixture of product heat kernels h_{L−R}(W_R^1,·)h_{L−R}(W_R^2,·) weighted by survival to R, and this product converges in l1 to h_L(a,·)h_L(b,·) for every fixed intermediate pair as L→∞. Standard lattice heat kernel local CLT and tight diffusive scaling imply l1 translation/time-shift continuity for fixed shifts/time; continuous-time walk has no bipartite parity obstruction. Dominated convergence over the two positions, then R→∞, proves the claim. We use also h_L(a,x)≤C L^{-d/2} and l1 fixed spatial shift continuity for all fixed a,b, both classical from continuous-time simple random walk Fourier or local CLT.

Fix now mesoscopic \(L=p^{-\beta}\) with \(2/d<\beta<1\). Then \(pL\to0\), \(L\to∞\), \(p^{-1}L^{-d/2}\to0\). All estimates below at fixed α and d, a,b fixed or explicitly noted. This window is the source heuristic scale but we supply all error controls.

## 4. Pair-factorization proof for bounded marks

First let stationary M have NA, intensity s≤αp, and let \(F:\mathbb N_0\to[0,1]\) increasing with F(0)=0. Denote \(\overline F=E F(M_p(0))\le s\). Run fresh independent arrows and marks over L. For targets a,b define pure transport masses \(U_a=\sum_{x\in\mathcal A_L}M_p(x)\), \(U_b\) similarly. Actual masses \(M'_a,M'_b\) at final time L have stationary joint law. Let \(D_a,D_b\) denote total deposition marks in respective ancestral spacetime domains; conditional on arrows independent Poisson with means qI_A,qI_B. Let \(B_a,B_b\) denote process with no new depositions but retaining evaporations. Monotonic coupling gives \(B_a\le M'_a\le U_a+D_a\), \(B_a\le U_a\), and adding deposits cannot change final mass unless some deposit ancestor occurred. In comparing products of bounded nonnegative F, using support on positive masses:
\[
0\le F(M'_a)F(M'_b)-F(B_a)F(B_b)
\le 1_{\{D_a>0\}}1_{\{U_b+D_b>0\}} +1_{\{D_b>0\}}1_{\{U_a+D_a>0\}}.
\]
Conditional on arrows, initial field independent of deposition clocks; \(P(U_b>0|\mathrm{arrows})\le s B_L\). Thus expected difference at most \(2(s qL+q²L²)\) from cross-time ancestral bounds. This handles birth marks even into occupied mass, not just appearance of particles.

For evap-only comparison, if \(U_a\ne B_a\), some evaporation mark must have fallen along forward arrow path of an initially occupied site that reaches a. This follows by tracing all mass contributions: without any such mark, no initially positive mass can be removed before the endpoint. The union of these trajectories has total time-length ≤ L times number \(C_a\) of occupied initial ancestors of a. Conditional on arrows and initial field, evaporation clocks independent, probability of such mark ≤pL C_a. Therefore expected product difference \(F(U_a)F(U_b)-F(B_a)F(B_b)\) ≤ \(pL E[C_a1_{\{C_b>0\}}+C_b1_{\{C_a>0\}}]\le 2pL s²\), by disjoint ancestors, NA and E A_L B_L≤1. As q=αp², s=O(p) and pL→0, both corrections are o(p²).

Next replace F(U_a) by \(\sum_{x\in\mathcal A_L}F(M_p(x))\) in the product, and similarly b. It coincides when both domains each have at most one occupied ancestor. If either has ≥2 occupied, absolute difference of products bounded by \(2C_a C_b(1_{\{C_a\ge2\}}+1_{\{C_b\ge2\}})\le2[C_a(C_a-1)C_b+C_a C_b(C_b-1)]\), since F bounded and both vanish when either count zero. Conditional on arrows, NA bounds triple occupied indicators by s³. The mixed voter moment estimates give expected error O(s³(1+L))=o(p²). No unbounded mass moments needed. Combining,
\[
E F(M_p(a))F(M_p(b))
=\sum_{x\ne y}K_L((a,b),(x,y))\,E F(M_p(x))F(M_p(y))+o(p²).
\]
Uniformity over increasing F∈[0,1] holds since error uses only s. The killed-kernel l1 approximation multiplies distinct-site expectations ≤\(\overline F²\le s²\) (NA). Ignore diagonal killed entries exactly. Replace \(h_L(b,y)\) by \(h_L(a,y)\) on x≠y at an error ≤\(s²\|h_L(b,\cdot)-h_L(a,\cdot)\|_1=o(p²)\). Finally put \(Z=\sum_x h_L(a,x)F(M_p(x))\), mean \(\overline F\). Offdiagonal double weighted expectation ≤\(\overline F²\), and by Jensen ≥\(\overline F²-\sum_x h_L(a,x)^2 E F^2(M_p(x))\). The error ≤ \(C s L^{-d/2}=o(p²)\). Therefore for fixed a≠b
\[
\boxed{E F(M_p(a))F(M_p(b))=c_{ab}(\overline F)^2+o(p²).}
\]
For a,b neighbors c_{ab}=c, proving the required version of source Eq25. This suffices for the generator PGF and includes occupancy indicators.

For two possibly distinct increasing bounded marks F,G vanishing at zero, the same ancestry and replacement estimates hold with sup norms ≤1. After replacing heat weights by common h, covariance of sums of F,G bounded absolute by C s L^{-d/2} via NA variances and Cauchy–Schwarz; diagonal same bound. Hence factorization \(E F(M_a)G(M_b)=c_{ab}EF\,EG+o(p²)\) holds. Finite linear combinations extend to arbitrary finite-support marks (express in threshold indicators). Following §5's mass tightness, extend to any bounded F,G vanishing at zero by truncating masses at K: stationary cross error ≤C s P(M_p(0)>K) by NA between increasing occupancy and tail indicators, and product means likewise. This is o_K(p²) uniformly in small p by tightness of p^{-1} positive mark measures. Thus the literal bounded-mark source conjectural Eq25 is valid in additive o(p²) form (not necessarily relative if leading means vanish). Negative or nonmonotone marks included by linearity/truncation.

## 5. Exact stationary mass law and no escaping positive-mark mass

For fixed z∈(0,1), set F(m)=1-z^m, \(u_p(z)=p^{-1} E(1-z^{M_p(0)})\), and \(s_p^*=s_p/p\le\alpha\). Stationary generator applied to bounded z^M at one site yields same exact source balance
\[
0=q(z-1)E z^{M_p(0)}
+p(z^{-1}-1) E[z^{M_p(0)}1_{\{M_p(0)>0\}}]
+E[(1-z^{M_p(0)})(1-z^{M_p(e)})].
\]
This requires no moment integrability: bounded single-site function and finite total incident mark rate; take expectation stationarity. Use §4 and divide by p², q=αp²:
\[
0=-\alpha(1-z)+(z^{-1}-1)(s_p^*-u_p(z))
+c\,u_p(z)^2+o(1).
\]

Take any sequence p↓0 and subsequence such that finite measures \(\mu_p\) converge weakly on one-point compactification \(\mathbb N_{≥1}\cup\{\infty\}\) (total mass ≤α; compact). Denote limit total mass s0, and \(U(z)=\int(1-z^m)d\mu\) with \(z^\infty=0\). This is continuous bounded test on compactification for fixed z<1, so limiting quadratic
\[
c z U(z)^2-(1-z)U(z)+(1-z)(s_0-\alpha z)=0.    \tag{*}
\]
As z↑1 the second and third terms tend to zero, since U bounded; hence U(z)→0. But U(z)→\(\mu(\{\infty\})\) by bounded convergence, so no escaping mass. On \(\mathbb N_{≥1}\) this implies weak and l1 convergence along subsequence (each atom converges, finite total mass converges, and tails tight). U(z) analytic in open unit disc as s0 minus finite measure power series, U(0)=s0≥0, nonnegative and U≤s0 for z∈[0,1]. In particular s0>0 if α>0, because otherwise (*) impossible for z>0.

Discriminant of (*) is \((1-z)Q(z)\), \(Q(z)=1-(1+4cs_0)z+4c\alpha z²\). Near zero finite U selects the branch
\[
U(z)=\frac{1-z-\sqrt{(1-z)Q(z)}}{2cz}.
\]
Since s0≤α, consider s0=α first. Then \(Q=(1-z)(1-4c\alpha z)\), valid nonnegative on [0,1] only if α≤1/(4c) (if larger, Q<0 somewhere in (0,1), impossible).

If s0<α, Q(1)>0. The initially chosen negative square-root branch gives U(z)<0 near z=1, impossible. Therefore branch must cross at a zero of Q in (0,1). Because polynomial Q≥0 there (real quadratic solutions exist) this is a double zero, equivalently \((1+4cs_0)^2=16c\alpha\); positive root yields \(s_0=\sqrt{\alpha/c}-1/(4c)\). Double-zero position \(z_0=1/(2\sqrt{c\alpha})\) is inside (0,1) exactly for α>1/(4c). Analyticity of U requires signed square root \( (1-2\sqrt{c\alpha}\,z)\sqrt{1-z}\) continuing from z≈0. This gives the stated supercritical formula. All α now unique (critical must s0=α), every subsequence has same limit; hence full l1 convergence. Positivity and pgf coefficients follow from the probability-limit construction, no need to assume a particular formal branch is a pgf. This also resolves source v2 p20 apparent typo in Q coefficient and reversed α-regime descriptions after correct balance.

For α≤α_c the limiting measure mean is \(\int m\,\mu_\alpha(dm)=-U'_\alpha(1-)= [1-\sqrt{1-4c\alpha}]/(2c)\) finite, including critical. For α>α_c expansion gives \(U_\alpha(z)\sim(2\sqrt{c\alpha}-1)\sqrt{1-z}/(2c)\), so limit mark mean infinite. These facts do not themselves imply finite-p critical threshold convergence; that is proved separately next.

## 6. Exact critical asymptotic using unbounded mass upper and forbidden interval

Fix α<α_c. For finite-time process from zero, let t≥L and use fresh arrow interval [t−L,t], now ignore all evaporations but allow every deposition. Actual masses dominated by \(U_a+D_a,U_b+D_b\), pure transport of M_{t−L} plus deposition ancestry (as in §4). For initial transport product,
\[
E U_a U_b
=\sum_{x\ne y}K_L((a,b),(x,y)) E M_{t-L}(x)M_{t-L}(y)
\le P_{a,b}(\tau>L)\,m_1(t-L)^2.
\]
This uses source NA on distinct sites, and fixed-time finite moments. Cross terms of initial transport and deposition bounded by \(q L m_1(t-L)\) each: conditional on arrows initial first moment constant, independent marks, use E A_L I_B≤L. Deposition product ≤q²L² since domains disjoint conditional on arrows. Monotonicity in t gives uniform in all t≥L
\[
E M_t(0)M_t(e)
\le c_L m_1(t)^2+2qL m_1(t)+q²L²,\quad
c_L=P_{0,e}(\tau>L)\to c .
\]
This estimate is for unbounded mass and does not use stationary mean or bounded-mark approximation. Insert into source m2′≥0 and s(t)≤q/p to obtain
\[
0\le c_L m_1(t)^2-(p-q-2qL)m_1(t)+q+q²L² .
\]
Divide by p² and set y=m_1(t)/p:
\[
0\le c_L y²-(1-\alpha p-2\alpha pL)y+\alpha+\alpha²p²L² .
\]
Coefficients tend to c,−1,α. Since α<1/(4c), there are two strictly positive separated roots for all sufficiently small p; forbidden interval between. Initial y at t=L is ≤qL/p=α pL→0 by m1′≤q, and m1 continuous nondecreasing for all finite time. It cannot cross the first root into the forbidden interval, so sup_t m1(t)/p≤the smaller root, a finite deterministic bound. Monotone/weak convergence and nonnegative first moments give \(E M_p(0)<∞\) and \(\limsup p^{-1}E M_p(0)\le [1-\sqrt{1-4c\alpha}]/(2c)\). Fatou using §5 positive-mark convergence gives the reverse liminf and exact scaled mean. This proves \(\liminf q_c(p)/p²≥\alpha_c\).

For α>α_c, §5 proves \(s_p/p\to\widehat s_\alpha<\alpha\) (strict difference = \((\sqrt\alpha-1/(2\sqrt c))²\)). For sufficiently small p, q−p s_p>0. Source first moment equation and s(t)↑s_p imply m1′≥q−ps_p>0 for all t and m1′→q−ps_p, so stationary expected mass infinite. Here passage to infinite stationary mean uses source monotonicity from zero (weak increasing order and monotone convergence of nonnegative expectations, not bare weak convergence alone). Thus limsup threshold ≤α_c. Together exact Eq3, and scaled growth follows. No inference about the critical point α=α_c at finite p.

## 7. Compound Poisson limit of the full stationary configuration

We prove the actual stationary empirical mass measure tends to the proposed compound Poisson law, not merely its one-site generating function.

### 7a. Remove evaporation and deposition over mesoscopic time in bounded observation window

For stationary initial field and finite B⊂Z^d, couple actual endpoint masses over L to pure coalescent transport of initial masses only, U_y. For each target y, the probability of any deposit ancestor is at most q E I_y=qL (one-color voter mean=1). Probability of any evaporation mark along initially occupied ancestor path is at most pL E C_y=pLs_p, as in §4. If neither occurs, actual mass equals U_y. Hence probability of any discrepancy on B≤|B|(q+p s_p)L. For any fixed bounded macroscopic region, lattice B of sites with p^{1/d}y in region has |B|=O(p^-1); then discrepancy O(pL)→0. This applies including large masses: equality of actual mass on coupling event, no truncation or small expected mass assumption.

### 7b. Couple pure coalescent to free independent motions

Start one independent rate-one walk path from each initially occupied site, with its mass mark retained in free system. A standard coalescent construction from these paths assigns fixed enumeration priorities to initial labels; when active walkers meet keep lower priority's path, sum all associated masses, other paths remain as independent ghosts in free system. Surviving labels follow their own original paths at all times. For infinite lattice one may enumerate all sites and construct recursively in priority order (each finite-index label only interacts with finitely many earlier active labels; later arrivals never change its own path). Any trajectory's mass in a finite endpoint window is finite a.s. by backward one-color voter ancestry for the coalescent law, or monotone approximation from finite initial occupied sets and the usual same generator/graphical construction uniqueness. The pure coalescent with attached masses has the required Markov law since fresh independent increments of active paths at stopping times are simple walks, independently until next meeting. This priority rule is only a coupling, not a new dynamics.

If an endpoint in B differs between the pure coalescent and the superposition of free transported initial mass marks, there exists a free path with endpoint in B that has met at least one other originally occupied free path by time L: either such path became an inactive ghost, or a surviving label at B accumulated some other label in a merger. Every merger between active labels occurs at meeting of their original free paths. If the endpoint's mass includes earlier mergers inherited from another active label, it still experienced a merger itself unless no contribution beyond own original mass. Hence union bound suffices. Conditional on paths, use independent initial mass field and NA bound probability both initial occupied ≤s_p². By translation invariance of free walks and differences,
\[
\begin{split}
P(\text{any discrepancy on }B)
&\le s_p²\sum_{x\ne y}P_{x,y}(\text{meet by }L,\ X_x(L)\in B)\\
&=s_p² |B|\sum_{z\ne0}P_{0,z}(\text{meet by }L)\\
&\le s_p² |B|\,2L.
\end{split}
\]
In the equality sum first over shifts x with y=x+z; given displacement X_x(L)−x, number of x landing in B exactly |B|. Difference walk is rate2, so sum over nonzero starting z of hit probabilities by L equals expected number of distinct nonzero sites visited by that rate2 walk, ≤expected jump number 2L. Ordered pairs cover both orientations. For |B|=O(p^-1) this error is O(pL)→0. This proof does not require that initial site occupation itself is a product field, or preassigned priority translation invariance; pair estimate uses free paths and NA only.

Combining 7a,b, the law of actual stationary mass measure restricted to each fixed bounded macroscopic window is within o(1) TV of freely independently transported initial mass marks in that window. Comparison can be stated as triangle inequality for two couplings, not all models necessarily realized on one shared sample. This is enough for Laplace functionals on compact support.

### 7c. Conditional free Laplace calculation with random NA initial field

For given nonnegative continuous compactly supported \(\varphi:\mathbb R^d\to[0,\infty)\), put \(B_p=\{y:p^{1/d}y\in\mathrm{supp}\varphi\}\), |B_p|≤C p^-1. Given M_p initial field, all free paths independent. The conditional Laplace functional of transported mass measure equals
\[
\prod_{x\in\mathbb Z^d}(1-u_x),\qquad
u_x=\sum_y h_L(x,y)[1-\exp(-M_p(x)\varphi(p^{1/d}y))].
\]
An absent initial particle M=0 gives u=0, so formula may include walks from every initial site harmlessly. Since heat kernel bound, \(0≤u_x≤\epsilon_p=Cp^{-1}L^{-d/2}\to0\) uniformly. \(\sum_x E u_x=\sum_y E[1-e^{-M_p(0)\varphi(p^{1/d}y)}]\) by heat kernel column sum one; this quantity is finite, O(p |B_p|)=O(1). Therefore \(\sum_x u_x\) finite a.s., and variance by NA for increasing single-site functions u_x satisfies
\[
\operatorname{Var}(\sum_x u_x)\le \sum_x E u_x²\le\epsilon_p\sum_x E u_x=o(1).
\]
For infinite sums, first finite domains and use L² convergence from variance inequality plus summable mean; no hidden absolute convergence. Also \(\sum_x u_x²\le\epsilon_p\sum_x u_x=o_P(1)\). Thus logarithm of conditional functional equals \(-\sum_x E u_x+o_P(1)\), and bounded [0,1] convergence in probability controls its unconditional expectation as well.

Finally scaled marginal finite-measure l1 convergence from §5 gives
\[
\sum_y E[1-e^{-M_p(0)\varphi(p^{1/d}y)}]
=p\sum_{y\in B_p}\sum_{m\ge1}\mu_p(m)[1-e^{-m\varphi(p^{1/d}y)}]
\to\int_{\mathbb R^d}\sum_{m\ge1}\mu_\alpha(m)[1-e^{-m\varphi(z)}]\,dz .
\]
To justify, l1 difference of measures times p|B_p| bounded →0, then for each finite mass m the ordinary Riemann sum converges; tail mass uniformly bounded and summable under finite µ. This proves exact Laplace functional of compound-Poisson random measure. By usual Laplace-functional characterization for positive locally finite measures with vague topology, weak convergence follows; limiting measure locally finite since finitely many Poisson points on compact sets and each mark is a finite positive integer (even if mean infinite). Prelimit measures locally finite automatically (finite lattice sites in compact). This is literal source compound Poisson statement for mass measure; no need to claim independent initial field or spatial occupation tightness via moments. Critical α included by previous branch uniqueness. This concludes theorem.

## 8. Limits and adversarial checks

Critical λ transition on upper side follows growth rate, lower via actual finite-time unbounded mixed moments and forbidden interval, not inferred from mere convergence of a stationary finite-mass scaling distribution. The latter alone would not prove finite microscopic mean. Main proof critically uses transient d≥3 heat kernel window p^{-2/d}<<L<<p^{-1}; no d2 claim. Voter ancestor mixed moments and conditional birth/evap independent marks are rigorous because backward graph has unique forward destination. Free transport approximation mass discrepancy bounds compare entire observed mass, not just occupied counts, valid even in infinite-mean regime. Formula Q and phase order independently derived from exact source balance, and earlier Arratia/van den Berg–Kesten/source NA credited. No exact finite-p law, critical finite-p mean, large-p limit constant, or external mathematical acceptance claimed.
