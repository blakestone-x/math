# Intermediate scaling of regenerative network traffic: marked tail-pulse limit for bounded rewards, with functional convergence

Candidate manuscript, 27 December 2026. Independent audits required. No first-priority or accepted-result claim.

Primary source R. Leipus, V. Pilipauskaitė, D. Surgailis (LPS), *Aggregation of network traffic and anisotropic scaling of random fields*, Theory Probab. Math. Statist. 108 (2023),77–126, DOI10.1090/tpms/1188, arXiv:2112.01893v2 https://arxiv.org/pdf/2112.01893. Direct arXiv §5 Theorem6 (5.50)–(5.51), Corollary1(iii) and following text p37 explicitly leave intermediate limit for regenerative renewal-reward with independent bounded reward and length, suggesting a law different from scalar Telecom; §7 leaves the class-II intermediate regime without (5.50), regularly varying tails and functional convergence as directions. We give an actual regenerative theorem for arbitrary uniformly bounded pulse profiles with a limiting tail-profile law in L¹. In particular it settles the source independent bounded scalar reward case, including nonconstant sign-changing centered marks, and extends to dependent and nonconstant pulse profiles. This is a sufficient tail-profile hypothesis, not a theorem that all bounded regenerative inputs automatically have a unique critical limit.

Prior essential: Gaigalas–Kaj (2003), *Convergence of scaled renewal processes and a packet arrival model*, Bernoulli 9,671–703, https://projecteuclid.org/journals/bernoulli/volume-9/issue-4/Convergence-of-scaled-renewal-processes-and-a-packet-arrival-model/10.3150/bj/1066223274.pdf already identify ordinary intermediate renewal/Telecom; Dombry–Kaj (2011), *The on-off network traffic model under intermediate scaling*, Queueing Syst. 69,29–44, https://cdombry.perso.math.cnrs.fr/%5BD13%5D.pdf proves intermediate ON/OFF. Kaj–Taqqu (2008), *Convergence to fractional Brownian motion and to the Telecom process: the integral representation approach*, in *In and Out of Equilibrium 2*, Progress in Probability 60,383–427, Theorem1(i), Eq35 (indexed author manuscript https://math.bu.edu/people/murad/pub/birk_kajtaqqu-version-posted.pdf#page=18), already has marked intermediate Telecom for Poisson continuous-flow sessions. That Poisson limit law and the constant-mark ordinary Telecom are prior; the present argument transfers to the actual renewal-constrained regenerative process, with general bounded profile marks and a functional theorem. Current survey *Limit theorems: some recent results* (2025) https://www.sciengine.com/cfs/files/pdfs/view/2267-3059/FAB3DFB251E240E389A23262726FB219.pdf describes the regenerative critical regime under the original lighter-reward hypotheses. The new result does not purport to solve all other source classes.

## 1. Model, assumption, result

Let the cycle length Z be strictly positive, finite mean \(\mu=EZ\), with
\[
\overline F(t)=P(Z>t)=t^{-\alpha}L(t),\qquad 1<\alpha<2,
\tag{1}
\]
where L is slowly varying at infinity. No nonarithmetic assumption is needed (the stationary construction uses a uniform age inside the length-biased initial cycle). Each cycle has a random measurable real pulse \(W:[0,Z)\to\mathbb R\), with \(|W|\le K\) a.e. for deterministic finite K, no independence from Z required. Regard the normalized profile \(V(u)=W(Zu)\), \(0<u<1\), as a random element of separable Banach space \(L^1(0,1)\) with its Borel sigma field. Require the weak tail-profile limit
\[
\mathcal L(V\mid Z>t)\Rightarrow H,\quad t\to\infty.
\tag{2}
\]
Here H is a probability on L¹ and is supported on functions bounded by K a.e. because that subset is norm closed. This assumption is implied by a weak limit of conditional profile laws given Z=z as z→∞, but (2) is enough; examples include independent random constant reward, or bounded rescaled shape depending on Z converging in law on long cycles.

Build the two-sided stationary marked renewal process: the interval containing zero has length-biased joint cycle law \(\mu^{-1}z P((Z,V)\in d(z,v))\), uniform age conditional on its length and profile; all previous and subsequent complete cycles are independent original iid pairs. At t, the input is profile V evaluated at its normalized position in the containing interval (only time integrals matter; choose jointly measurable representatives). Its stationary mean is
\[
m=\mu^{-1} E\left[ Z\int_0^1 V(u)\,du\right].
\]
Let \(X_j(t)\) be independent stationary copies of this input. Write \(b_\lambda>0\) for a row scale satisfying
\[
b_\lambda\lambda\overline F(\lambda)\to c_0\in(0,\infty).
\tag{3}
\]
In particular \(b_\lambda\to\infty\), and when \(\overline F(\lambda)\sim c_Z\lambda^{-\alpha}\), the source exactly uses \(b_\lambda=\lambda^{\alpha-1}\) and \(c_0=c_Z\). Define
\[
A_\lambda(x,y)=\lambda^{-1}\sum_{j=1}^{\lfloor b_\lambda y\rfloor}\int_0^{\lambda x}(X_j(t)-m)dt,\qquad x,y\ge0.
\]

On \(\mathbb R\times(0,\infty)\times L^1(0,1)\times\mathbb R_+\), let \(\mathcal N\) be a Poisson random measure of intensity
\[
\nu(ds,dr,dv,dz)=(\alpha c_0/\mu)\,ds\,r^{-1-\alpha}dr\,H(dv)\,dz.
\]
Extend each profile by zero outside (0,1) when integrating; subtract m *inside* the pulse only. Set
\[
K_x(s,r,v)=\int_0^x {\bf1}_{\{s<t<s+r\}}\,[v((t-s)/r)-m]\,dt .
\tag{4}
\]
The following compensated Poisson integral is defined initially in L²:
\[
\mathcal A(x,y)=\int {\bf1}_{0<z\le y}\,K_x(s,r,v)\,(\mathcal N-\nu)(ds,dr,dv,dz).
\tag{5}
\]

**Theorem.** For every fixed X,Y>0, \(A_\lambda\Rightarrow\mathcal A\) as random elements in \(D([0,Y],C([0,X]))\) with \(J_1\) in the row coordinate and the uniform norm in the time coordinate. The limit has a version càdlàg as a C([0,X])-valued function of y and continuous in x. Thus all source finite-dimensional critical laws follow, with extension from pure power tails to (1) via (3). No continuity in y is asserted in general.

For independent bounded scalar cycle mark W (constant throughout cycle), \(H=\mathcal L(u\mapsto W)\), m=EW, and the limit kernel is \((W-EW)|[0,x]\cap[s,s+r]|\). If W is nonconstant, its centered mark has positive probability of both signs, and the fixed-positive-(x,y) limit is not any nonzero scalar multiple of ordinary unmarked Telecom, even allowing its Poisson intensity constant to vary. This resolves the specific source suggestion. When the limiting profile is identically zero, (5) is exactly \(-m\) times ordinary Telecom, as in the earlier source Theorem6 regime when its additional assumptions imply the profile-limit condition. We make no assertion that every original (5.50) pulse satisfies this profile convergence. More generally a deterministic constant limit profile gives a scalar Telecom multiple.

## 2. Tail estimates and uniform one-row variance

For a stationary marked renewal row let N(T) count starts in (0,T]. Elementary stationary/Palm intensity gives \(EN(T)=T/\mu\) and the Campbell identity
\[
E\sum_i f(S_i,Z_i,V_i)=\mu^{-1}\int_{\mathbb R} E f(s,Z,V)\,ds
\tag{6}
\]
for nonnegative measurable f, where S_i denotes interval start. Indeed typical Palm start carries the original cycle law, and starts have rate 1/μ; stationarity and length bias ensure this intensity even for lattice gaps. At any deterministic time the containing cycle length \(Z_*\) has length-biased law. Endpoints have probability zero since the stationary age is continuous. We henceforth ignore endpoints harmless to time integrals.

From regular variation and Karamata, for T large:
\[
E[Z^k{\bf1}_{Z\le T}]\le C_k T^k\overline F(T)\ (k>\alpha),\qquad
E[Z{\bf1}_{Z>T}]\le C T\overline F(T).
\tag{7}
\]
Consequently \(E(Z_*\wedge T)^2=\mu^{-1}E[Z(Z\wedge T)^2]\le C T^3\overline F(T)\). These bounds permit constants uniform for T above a fixed lower threshold. The same bound applies to the squared truncated delay \(D\wedge T\) before the first start since D≤Z_*. All moment exponents below use (7), not a finite variance of Z.

We first prove the stationary renewal count estimate
\[
E(N(T)-T/\mu)^2\le C T^3\overline F(T)\quad (T\text{ large}).
\tag{8}
\]
Write \(\mu_T=E(Z\wedge T)\) and let \(Z_i\) be the lengths of the successive cycles starting strictly after zero. The indicator that the ith such cycle starts before T depends only on the initial residual and earlier lengths, not on \(Z_i,V_i\). Thus the sum of \(Z_i\wedge T-\mu_T\) over these starts is a square-integrable stopped martingale sum, with mean zero and variance
\[
EN(T)\operatorname{Var}(Z\wedge T)\le C T^3\overline F(T)
\]
by (7) and the tail term \(T^2P(Z>T)\). For rigor, truncate the number of terms deterministically, apply orthogonality of martingale differences including predictable indicators, then pass in L² because EN(T)<∞.

The sum of uncentered truncated lengths over starts in (0,T] differs from T in absolute value by at most \(D\wedge T + (Z_*(T)\wedge T)\): if no start it is zero and D∧T=T; otherwise all completed intervals after D have length at most T, and the last truncated interval covers the remaining time to T (its actual length is at least that remainder); its excess is bounded by its truncated length. Thus \(\|\mu_T N(T)-T\|_2\le C [T^3\overline F(T)]^{1/2}\). Since \(\mu_T\to\mu>0\) and \(|\mu-\mu_T|\le C T\overline F(T)\), the shift \(T|1/\mu_T-1/\mu|\le C T^2\overline F(T)\) has square bounded by \(C T^3\overline F(T)\) (finite mean, \(T\overline F(T)\to0\)), proving (8).

For cutoff B>0 define the centered integrated short contribution of a single row over [0,T]
\[
I_B(T)=\int_0^T (X(t)-m){\bf1}_{\{Z_*(t)\le B\}}dt
       -T\mu^{-1} E R_B,\qquad
R_B=Z{\bf1}_{Z\le B}\int_0^1(v(u)-m)\,du
\tag{9}
\]
where lowercase v denotes the random V in this formula. This is mean zero by (6), or length-biased stationary mean. Formula valid for all B including infinity. For B finite, compare the integrated short contribution with the sum of complete \(R_{B,i}\) over starts in (0,T]. The only errors are the partial initial and last cycles, bounded in absolute value by \(2K[Z_*(0){\bf1}_{Z_*(0)\le B}+Z_*(T){\bf1}_{Z_*(T)\le B}]\) (if the same cycle straddles both endpoints the bound remains valid). Hence the squared L² boundary error is at most \(C E[Z^3{\bf1}_{Z\le B}]\). If we subtract expectations the variance bound at most its second moment remains. The centered complete-cycle sum separates into the martingale differences \(R_{B,i}-ER_B\), plus \(ER_B(N(T)-T/\mu)\). Predictability at cycle starts as above gives
\[
E|I_B(T)|^2 \le C\left[
T E(Z^2{\bf1}_{Z\le B})+(ER_B)^2 T^3\overline F(T)+E(Z^3{\bf1}_{Z\le B})
\right]
\tag{10}
\]
for T large, with universal C depending on gap and pulse law, not B. The centered total cycle reward for B=∞ has expectation zero by definition of m, so
\[
|ER_B|\le 2K E[Z{\bf1}_{Z>B}]\to0\quad(B\to\infty).
\tag{11}
\]
This small coefficient separates finite-cutoff short contributions from the renewal-count fluctuation in the critical limit.

In particular fix x>0, η>0, put T=λx, B=ηλ. From (3),(7),(10),(11),
\[
\limsup_{\lambda\to\infty} b_\lambda\lambda^{-2} E|I_{\eta\lambda}(\lambda x)|^2
\le C_x(\eta^{2-\alpha}+\eta^{3-\alpha}).
\tag{12}
\]
For the first and third terms this follows from
\(\overline F(\eta\lambda)/\overline F(\lambda)\to\eta^{-\alpha}\); the count term tends to zero for fixed η because ER_B→0 and \(b_\lambda \lambda^{-2} T^3\overline F(T)\) bounded for fixed x. At x=0 both sides vanish. No assumption of reward-length independence in (10).

A second estimate is uniform over all B including infinity:
\[
E|I_B(T)|^2 \le C T^3\overline F(T),\quad T\text{ large};\qquad
E|I_B(T)|^2\le C T^2,\quad T\text{ bounded}.
\tag{13}
\]
If B≤T, (10) and bounded ER_B plus (7) give the result. If B>T, split into lengths ≤T and lengths in (T,B]. The extra integrated contribution is bounded by \(2KT\) and vanishes unless at least one cycle of length >T intersects [0,T]. By (6), expected number of such cycles is \(\mu^{-1}E[(T+Z){\bf1}_{Z>T}]\le C T\overline F(T)\). Its variance is therefore ≤CT³\overline F(T); the centered sum obeys (13). This also works when B=∞ (including all pulses), since renewal intervals within a row are disjoint. For bounded T use the deterministic integrand bound. By stationarity, the same bound applies to any translated interval of length T.

## 3. Marked rare-cycle Poissonization

For fixed 0<η<M<∞ and X,Y, examine cycles of scaled length r∈(η,M] whose scaled starts are in [-M,X], across rows j≤floor(bλY). The point configuration consists of atoms
\[
(S_{j,i}/\lambda,\ Z_{j,i}/\lambda,\ V_{j,i},\ j/b_\lambda).
\tag{14}
\]
The mark intensity convergence on any r∈[η,M] is
\[
\frac{P((Z/\lambda,V)\in d(r,v))}{\overline F(\lambda)}
\ \Longrightarrow\ \alpha r^{-1-\alpha}dr\,H(dv).
\tag{15}
\]
Indeed at sets \((r,\infty)\times B\) with H-continuity B, the tail measure ratio is \(\overline F(r\lambda)/\overline F(\lambda)\) times \(P(V\in B\mid Z>r\lambda)\), which tends to \(r^{-\alpha}H(B)\). Differences give intervals, the limiting mark laws are tight by (2) on each r lower truncation, and the r coordinate is tight on compact intervals. This proves finite-measure weak convergence on the truncated region with endpoints of zero limiting mass. No conditional exact-value asymptotic or independence is needed.

For one row, expected number of eligible cycles is \(O(\lambda\overline F(\eta\lambda))=O(b_\lambda^{-1})\) by (6). Its second factorial moment is \(O(b_\lambda^{-2})\). To see this, condition via (6) and Palm on an eligible first start and its cycle. The next start occurs after its given length, thereafter iid cycles with original pairs. The expected number of subsequent eligible starts within the original window of length \(T_0=(M+X)\lambda\) is at most \(P(Z>\eta\lambda)[1+U(T_0)]\le C\lambda \overline F(\eta\lambda)\), where U(T) is ordinary renewal expected number of subsequent starts up to T. The bound U(T)≤C(1+T) follows from elementary renewal theorem or from stopping at partial sums of the gaps truncated at 1: the associated crossing sum at time T is ≤T+1, and Wald with finite expected count gives at most \((T+1)/E(Z\wedge1)\); expected crossing count finite by Chernoff lower-tail bound for sums of positive iid truncated gaps. Eligibility depends on the cycle length at each start but its occurrence up to time horizon depends only on earlier gaps, so each later mark has original probability. Integrating over first starts proves the pair bound, with factor2 for ordered pairs.

Across independent rows the aggregate point process on this truncated region converges to the finite Poisson process of intensity ν restricted there. For a direct proof, let f≥0 bounded continuous on the region. One row's Laplace transform of its sum f is \(1+E\sum_i(e^{-f_i}-1)+O(E[N(N-1)])\): it is exact when N≤1 and the error on N≥2 bounded by \(2N(N-1)\). The first-order term is evaluated by (6),(15); the error sum over \(O(b_\lambda)\) rows is \(O(b_\lambda^{-1})\). Taking logarithms adds only \(O(b_\lambda^{-1})\) by uniform one-row intensity bound. The row label j/bλ gives the Riemann sum in z, with tight compact mark restriction if needed to justify uniform continuity in z (uniform boundedness handles the remaining arbitrarily small mark mass by (15)). Condition (3) yields exponent \(\int(e^{-f}-1)d\nu\). Equivalently use triangular independent rare-point arrays. This proves the finite-intensity Poisson convergence, including tightness of total atom counts and marks. The point process space is the usual finite-measure weak topology on the truncated Polish region; no local compactness of L¹ is required.

The kernel map (s,r,v)↦\(K_\cdot(s,r,v)\in C([0,X])\) is continuous on the truncated region for v in the bounded-profile set. In fact for each x it is r times the integral of v−m over \([(0-s)/r,(x-s)/r]\cap[0,1]\), zero when empty. Changing v changes the uniform norm by ≤M||v-v'||₁; changing endpoints and r controls the difference uniformly in x using the common bound 2K. Thus the sum of kernels of the finitely many atoms with row label ≤y converges in \(D([0,Y],C([0,X]))\): almost surely the limit Poisson labels are distinct and in (0,Y), and no atoms lie on truncation length/location boundaries, so finite matched atoms converge in profiles and labels, and an increasing piecewise-linear time change matches the ordered row-jump locations. Endpoint Y may have prelimit atoms exactly at Y but in the limit none and their probability tends to zero; equivalently point convergence on closed [0,Y] suffices. This applies equally to signed kernels via the continuous sum map. Subtract the expected truncated sum. It converges uniformly over x,y to the deterministic intensity integral of \(K_x{\bf1}_{z\le y}\): one-row expectation from (6),(15), identical across rows, converges after multiplication by bλ pointwise in x, uniformly by common Lipschitz x bounds on the kernels and uniformly bounded total expected count. \(\lfloor b_\lambda y\rfloor/b_\lambda\to y\) uniformly. Therefore the centered truncated process converges to the compensated Poisson integral over r∈(η,M], s∈[-M,X].

Exclude lengths r>M (and all starts before -M that intersect [0,X], which necessarily have r>M). By (6), the expected number of such cycles across rows in [0,Y] that intersect [0,λX] is at most
\[
C b_\lambda E[(\lambda X+Z){\bf1}_{Z>M\lambda}]
\]
with a fixed C including μ and Y. By (3),(7), its limsup as λ→∞ is \(O(X M^{-\alpha}+M^{1-\alpha})\), tending to zero. Each normalized kernel has sup norm ≤2KX, so expected sup over x,y of both removed sum and its compensator tends to zero. Same estimate for the Poisson limit by direct intensity integration. This establishes functional convergence for all r>η as M→∞, by converging together. In a finite time window and fixed η, these cycles have finite total intensity despite unbounded negative start locations.

## 4. Short-cycle removal uniformly in both coordinates

We strengthen (12) from a fixed point to the supremum over [0,X]×[0,Y]. All prelimit row paths are continuous in x. Let
\[
F_{\lambda,B}(x,y)=\lambda^{-1}\sum_{j\le\lfloor b_\lambda y\rfloor} I_{B,j}(\lambda x).
\]
For any time interval in x of length h∈(0,1], (13) and Potter bounds imply, with any fixed small \(\rho>0\) such that \(\alpha+\rho<2\),
\[
b_\lambda\lambda^{-2}E|I_B(\lambda(x+h))-I_B(\lambda x)|^2
\le C h^{3-\alpha-\rho}
\tag{16}
\]
uniformly B and large λ. For λh sufficiently large this is \(C h^3\overline F(\lambda h)/\overline F(\lambda)\) by (3), bounded by the RHS through Potter; for λh bounded, use (13)'s \(C b_\lambda h^2\le C h^{3-\alpha-\rho}\) since \(b_\lambda\lambda^{-(\alpha+\rho-1)}=O(1)\) by slow variation. For x increments up to X the constants can depend on X or split into finitely many bounded lengths.

Use dyadic partitions of [0,X] at mesh \(h_l=X2^{-l}\). Let D_l be the maximum over all adjacent time-grid increments at level l and all row prefixes y≤Y of the absolute corresponding F increment. At each fixed time-grid increment, the row-centered sum is a square-integrable martingale in row index. Doob L² and (16) imply
\[
E D_l^2\le \sum_{i=1}^{2^l} E\max_{k\le\lfloor b_\lambda Y\rfloor}
\left|\lambda^{-1}\sum_{j\le k}
(I_{B,j}(\lambda i h_l)-I_{B,j}(\lambda(i-1)h_l))\right|^2
\le C_{X,Y} 2^{-l(2-\alpha-\rho)}.
\tag{17}
\]
Finitely many coarse levels where h_l>1 are harmless via (13). At the origin time x=0 all F vanish. For every x, approximate from below on nested dyadic grids, and use continuity of the finitely many row paths; the maximum difference to the preceding coarse grid value is bounded by \(\sum_{l>L} D_l\). The L² norm of this tail is at most \(C\sum_{l>L}2^{-l(2-\alpha-\rho)/2}\), tending to zero uniformly B,λ. The endpoint X itself is already a grid point. For B=ηλ, at each fixed coarse grid time, Doob's row-max inequality and (12) imply that the squared norm of the maximum over y has limsup ≤C(\(\eta^{2-\alpha}+\eta^{3-\alpha}\)); a finite sum over coarse grid yields the same order with constant depending on L. Taking first λ→∞, η↓0 for fixed coarse level L, then L→∞, proves
\[
\lim_{\eta\downarrow0}\limsup_{\lambda\to\infty}
E\sup_{0\le x\le X,0\le y\le Y}|F_{\lambda,\eta\lambda}(x,y)|^2=0 .
\tag{18}
\]
This is the actual centered short-cycle contribution, not a comparison of unrelated independent Poisson cycles. Crucially, the compensation term is its exact stationary mean. Therefore it can be added to the long-cycle centered process to recover Aλ exactly. Since uniform difference controls the \(J_1\) distance in D_y(C_x), this is a functional approximation.

## 5. Existence of limit field and functional convergence

For any v of bound K, (4) satisfies \(|K_x(s,r,v)|\le 2K|[0,x]\cap[s,s+r]|\). For length h and interval [a,a+h], write L_h(s,r) for the overlap length. Then
\[
\int_{\mathbb R}L_h(s,r)^2ds
\le h r\min(h,r),
\tag{19}
\]
since ∫L_h ds=hr and L_h≤min(h,r). Integrating against r^{-1−α}dr gives \(C h^{3-\alpha}\): split r at h and integrate \(h r^2 r^{-1-\alpha}\) over r≤h and \(h^2 r r^{-1-\alpha}\) over r≥h. This proves well-defined L² compensation over all sizes. For r≤η and fixed x the corresponding bound is \(C_x\eta^{2-\alpha}\) by (19).

Let \(\mathcal A^{>\eta}\) be the finite atom compensated process of §3. For 0<η'<η, its difference \(\mathcal A^{>\eta'}-\mathcal A^{>\eta}\) consists of sizes r∈(η',η], and as a function of y at any fixed x (or time increment) is a mean-zero independent-increment L² martingale. Use the same dyadic argument as §4, now with variance bound \(C h^{3-\alpha}\) from (19), and at each fixed grid time Doob bound \(C_x\eta^{2-\alpha}\). It follows that these processes are Cauchy in L² of the supremum over x,y as η→0. More explicitly, choose a decreasing sequence η_n with successive uniform differences summable in L², giving a uniform almost sure subsequence limit by Borel–Cantelli/Minkowski (e.g. control norms of successive differences by 2^{-2n}). A uniform limit of càdlàg C([0,X])-valued paths is càdlàg, and uniform limits in C([0,X]) preserve continuity. Each point agrees with the compensated L² integral (5) by isometry. The uniform L² Cauchy estimates also imply convergence in uniform probability for all η↓0 to that version. Consistency across fixed increasing X,Y follows from the same pointwise integral and path regularity. No y-continuity is needed and in nonzero cases there are generally jumps.

By §3 the long-cutoff prelimit process converges in \(D_y(C_x)\) for fixed η; by (18) removal of short cutoff costs uniformly vanishing probability in the iterated limit; by the preceding paragraph truncated target converges uniformly in probability to (5). The standard converging-together theorem for metric-space weak convergence proves the asserted functional limit. All spaces C([0,X]) and D([0,Y],C([0,X])) are Polish in their stated norm/J1 topologies (or complete equivalent J1 metric). No two-coordinate uniform topology is claimed because the jump locations in y move in the prelimit.

## 6. Identification, ordinary prior, and genuinely non-Telecom scalar case

For finite-dimensional arrays (x_k,y_k), θ_k∈R, the log characteristic function is
\[
\int \left[e^{i \sum_k \theta_k {\bf1}_{z\le y_k} K_{x_k}}
-1-i\sum_k \theta_k {\bf1}_{z\le y_k}K_{x_k}\right]\,d\nu
\tag{20}
\]
(with z>0). Finiteness follows by (19) and \(|e^{iu}-1-iu|\le u^2/2\). This makes the exact limiting law, including arbitrary dependent profile tail marks, explicit. The ordinary Telecom formula (source §2) is precisely constant profile difference m0−m times the overlap, with intensity \(\alpha c_0/\mu\). The earlier (5.50) setting is not claimed new. For independent bounded reward nonconstant W, both signs of W−EW occur with positive probability. At fixed x,y>0 the Lévy measure of (20) is the pushforward of ν by the scalar kernel, excluding zero. For lengths and starts in any finite subregion of positive intensity with positive overlap (such as r∈[x,2x], s∈[0,x/2]), it has positive measure on positive and negative values because the mark law gives each sign positive probability. This Lévy measure uniquely determines the jump part of the infinitely divisible distribution; every scalar multiple of unmarked Telecom has its jump measure concentrated in one half-line (or zero). Thus no intensity or scalar can identify the law with ordinary unmarked Telecom. It is a marked Intermediate Telecom law of the kind already identified in a *Poisson-session* setting by Kaj–Taqqu 2008, but here rigorously generated by the stationary renewable cycles, with the correct centering by the original time-stationary mean. Our general profile kernel need not factor into mark times overlap and is the corresponding profile-marked extension.

## 7. Priority and limitations

Direct source arXiv v2 §5 Theorem6, Corollary1 and its post-proof note expressly distinguishes the independent bounded reward example as not covered. Published bibliographic record https://vbn.aau.dk/en/publications/aggregation-of-network-traffic-and-anisotropic-scaling-of-random-/ confirms 2023 journal version; exact publisher typesetting not checked, so arXiv pinpoint given. Focused LPS author, renewal-reward, intermediate scaling and marked Poisson searches located the older Poisson model integral and known renewal counting/ON-OFF limits, plus 2025 review still giving restricted regenerative class. Those prior laws are credited, no assertion of novelty for their settings. Existing repo exact source ID 2112.01893 query yielded no hits before work. Specialist-wide priority not certified. The theorem uses bounded pulses and actual tail-profile weak convergence; no unbounded reward case or arbitrary bounded pulse without such tail information is claimed. The new slowly varying extension uses the precise balance bλ λP(Z>λ)→c0, not source pure-power normalization without adjustment.
