# All interior tilts and positive Dirichlet parameters: exact second-moment transition and the factorized weak-disorder endpoint law

Internally audited theorem: two independent cold mathematical reviews passed, current priority gate clear with explicit prior attribution; historical priority provisional. Primary source Guillaume Barraquand, Alexander K. Hartmann and Pierre Le Doussal, “Random walks in Dirichlet random environment in dimension d+1,” arXiv:2607.20279v1 (22 July 2026), https://arxiv.org/html/2607.20279v1. Current author publications site lists this preprint, https://www.phys.ens.fr/~barraquand/publications.html. Model source §I.2 Eqs. (1)–(3), symmetric Dirichlet specialization §II. Their §IV.1 Eqs. (39)–(40) and Appendix B.4 explicitly predict a limiting normalized point probability in the weak-noise phase and a power-law tail, and Appendix B.2–B.3 derive the second-moment threshold for an axial tilt. Their Eq. (118) and Eq. (132)–(133) are exactly the axial symmetric threshold and second-moment formula recovered below. Remark B.2 already gives the rank-one resolvent viewpoint. We credit all of these; this is not a first computation of their threshold or a new rank-one method. What is proved here is the actual L² point-to-point approximation and resulting distributional limit throughout the explicit L² region, a positive space-time renewal justification of the source's two-endpoint second-moment asymptotic, its exact arbitrary positive parameter/all interior tilt extension, exact divergence outside that region, and critical plus supercritical point-to-line moment growth. No assertion that the L² threshold is the actual weak/strong threshold, no tail exponent or KPZ growth law.

Mandatory recent general local-factorization prior: [Junk–Lacoin arXiv:2611.02998v1](https://arxiv.org/pdf/2611.02998), Theorem 1, gives weak-disorder endpoint factorization for scalar iid site-weight directed polymers. We make no first general factorization claim; this theorem instead treats dependent outgoing Dirichlet vectors and their exact tilt-specific L² region. Methodological priors: Sinai (1995), Vargas (2006), Comets's 2016 Saint-Flour directed polymer lectures §3.4; local-limit forward/backward partition factorization is known for iid scalar-potential directed polymer models. “On a Factorization Formula for the Partition Function of Directed Polymers,” J. Stat. Phys. 2023, https://doi.org/10.1007/s10955-023-03172-w extends the classical phenomenon there. Yilmaz, “Large deviations for random walk in a space-time product environment,” Ann. Probab. 37 (2009), https://doi.org/10.1214/08-AOP400, establishes equality of annealed and quenched rates near typical direction and uses martingale methods under stated ellipticity. We make no first general weak-disorder, martingale, local-factorization, or large-deviation equality claim. Here noise is vector-valued with dependent outgoing edges; the joint two-copy weight at a shared site depends on the two exit directions. Source Appendix B notes this exactly. Internal repo direct code source ID search zero; live WRS 2607.20279 returned zero, broader “Dirichlet random environment” one unrelated title (“The exact fixed-time survival cost of a long stochastic heat string”). Broad indexed WRS/Diderot, title, authors and local factorization searches retrieved source/known polymer prior but no exact all-tilt statement. External priority remains provisional, particularly exact author thesis and specialty archives not fully checked.

## 1. Setting and results

Let d≥3, spatial coordinate Z^d obtained by retaining the first d coordinates of the original nonnegative (d+1)-dimensional increment counts at deterministic time n; last coordinate equals n−sum of the first d. Allowed increments u_0=0,u_i=e_i for i=1,...,d. This linear bijection on each time slice is the source's simplex walk, eliminates all artificial parity/lattice-volume factors, and is not adding a holding option to the original space-time graph. Use the standard Dirichlet law with density exponents α_i−1, as implied by the source normalizing constant and moment formulas (its displayed exponent in Eq19 appears to omit −1). At every space-time site let ω=(ω_0,...,ω_d) iid Dirichlet(α_0,...,α_d) with all α_i>0. Set A=Σα_i, p_i=α_i/A. For an interior vector q_i>0 with Σq_i=1, define tilt weight
w_i(ω)=q_i ω_i/p_i.
Then E w_i=q_i and the weighted transition is not a quenched Markov probability in general. Define partition kernel Z_{m,n}(x,y) by summing products of these weights over all allowed paths from (m,x) to (n,y), and let p_n^q(y)=P_q(S_n=y) for iid increments u_i with probabilities q_i. We use p for annealed original probabilities and p_n^q for tilted independent walk, distinguishing both.

At a fixed endpoint x after n steps, every admissible path has the same count of each direction; thus
Z_{0,n}(0,x)/p_n^q(x) = P_ω(X_n=x)/P_p(S_n=x)                 (1)
exactly whenever the endpoint is attainable. This applies to q chosen as the target barycentric velocity, but the normalized point-to-point law itself is independent of choice of tilt for each endpoint.

Let c=A/(A+1), δ=1−c, β=c Σ_i q_i²/α_i, h=β−δ=(A Σ_i q_i²/α_i−1)/(A+1)≥0. Equality h=0 iff q=p by Cauchy–Schwarz. Define D_n=S_n−S'_n difference of independent q-walks, its homogeneous transition T, a_n=P(D_n=0), and
g(z)=Σ_{n≥0} a_n z^n, G=g(1)<∞.
Write Σ_q for covariance of one increment (in Z^d coordinates), positive definite by all q_i>0. Then
a_n~b n^{-d/2}, b=(4π)^{-d/2}(det Σ_q)^{-1/2},                (2)
and G has Fourier integral
G=(2π)^{-d}∫_{[-π,π]^d} (1−|q_0+Σ_{i=1}^d q_i e^{iθ_i}|²)^{-1}dθ.
The inverse denominator at θ=0 is integrable for d≥3. The iid step law has 0 and each unit vector in support, so both walk and difference are aperiodic on the full lattice. Every attainable central endpoint admits the usual lattice local CLT with no extra period multiplier.

Denote the forward point-to-line partition function W_n=Σ_y Z_{0,n}(0,y), and backward point-to-line partition function V_n=Σ_x Z_{-n,0}(x,0), from a fixed endpoint backwards in a two-sided iid environment. Both are mean-one nonnegative martingales for their successively revealed future/past slabs. Define
r=β+c(1−1/G), so 1−r=c/G−h.                              (3)
The exact L² region is r<1, equivalently hG<c.

**Theorem A (point-to-point).** For every sequence of attainable endpoints x_n with |x_n−n μ_q|≤C√n for fixed C, μ_q=Σ_i q_i u_i, let R_n be the normalized endpoint ratio in (1).
If r<1, W_n→W_∞ and V_n→V_∞ in L² and almost surely, with strictly positive limits of mean one, and
E W_∞²=c/(c−hG),     E V_∞²=1/(c−hG).
Furthermore,
lim_{L→∞} limsup_{n→∞} sup_{|x−n μ_q|≤C√n}
 E|R_n(x)−W_L V_L^{(n,x)}|²=0,                               (4)
where V_L^{(n,x)}=Σ_z Z_{n−L,n}(z,x), and forward/backward factors are independent for n>2L. Equivalently in distribution, R_n tends to the product of independent copies of W_∞ and V_∞, and the second moments converge exactly:
lim E R_n² = c/(c−hG)²= c/[G²(1−r)²].                        (5)
All positive moments of orders ≤2 converge, and the limiting random variable is positive. No higher or negative moment assertion.

If r≥1, E R_n²→∞ uniformly on any such central window. Thus (3) is the precise endpoint L² threshold, not proof of the actual disorder boundary. The same conclusions with limit parameters q hold for any sequence x_n/n→μ_q in the interior: choose q^(n) equal to endpoint empirical direction counts, so the endpoint is exactly central under its tilt; bounded slab approximations and estimates below are uniform in a small compact neighborhood of q. The limit law in general depends on both q and α. We assert distribution and L² finite-slab approximation, not an almost sure limiting point probability along moving endpoints in a single environment.

**Theorem B (point-to-line moments on both sides).** When r<1 the limits above hold. If r=1 (h>0), then
E W_n² ~ 
  G/(π b) √n,                         d=3;
  (G/b) n/log n,                      d=4;
  hG/(h g'(1)+β G) n,                 d≥5.                   (6)
In each case E V_n²~c^{-1} E W_n².
If r>1, let K(z)=Σ_{j≥1}k_j z^j be the total-time mass of the positive first-return pair kernel defined below. There is a unique z_*∈(0,1) with K(z_*)=1, and
E W_n² ~ h/[(1−z_*) K'(z_*)] z_*^{-n},
E V_n² ~ (1/c + (1−1/c)(1−z_*)/(h z_*)) E W_n².             (7)
The latter expression is written using the ratio of diagonal coefficient to total, and is checked explicitly in §4 below. There is no quenched free-energy or almost-sure strong disorder claim in these two regimes.

## 2. Exactly weighted pair walk and positive renewal

For shared site, Dirichlet moments give
E(w_i w_j)=c q_i q_j (1+1_{i=j}/α_i).
For distinct sites the weights are independent, with expectation q_i q_j. Consequently the annealed weighted two-copy walk is a positive kernel on pair positions: away from the diagonal it agrees with two independent q-walks, at a diagonal departure each pair of steps has factor c, with additional identical-direction mass for i=j. On the difference coordinate, the kernel M satisfies M(y,z)=T(y,z) if y≠0, and
M(0,z)=c T(0,z)+β 1_{z=0}.                                   (8)
Its row sums are 1 off 0 and 1+h at 0. The difference walk T is symmetric. Since β may be small, M−T is signed, and we do not expand in signed disorder perturbations.

Let K(n,x) denote the annealed weighted two-copy measure of first positive meeting at time n and common spatial position x, when both start at (0,0). This is a positive kernel, with K(1,u_i)=c q_i²(1+1/α_i). If n>1, no intermediate meeting is allowed, and first pair of steps must differ. Therefore its exact measure is c times the pair of independent q-walks meeting first at (n,x). In particular k_n=Σ_x K(n,x) has generating function
K(z)=c F(z)+β z,  F(z)=E[z^{τ_0};τ_0<∞]=1−1/g(z),           (9)
where τ_0 first positive return of the independent difference walk. This uses the ordinary identity g=1+Fg. Thus total mass K(1)=r in (3); note β z is the extra identical-direction mass. By the exact Markov property of the deterministic annealed weighted pair kernel, any weighted pair path which has common endpoint decomposes at each meeting time, and the product of excursion weights factors. Convolution is over positive integer times and additive spatial coordinates. The identity
E[ Z_{0,n}(0,x)^2 ]=Σ_{j≥1} K^{*j}(n,x)                      (10)
holds for n>0. Diagonal difference weight m_n=M^n(0,0)=Σ_x (E Z_{0,n}(0,x)^2), so generating function
H(z)=Σ_{n≥0}m_n z^n=1/(1−K(z))
    =g(z)/[c+(δ−β z)g(z)]                                    (11)
on the convergence radius. This is the source's rank-one expression recovered constructively by positive renewal. All identities valid as formal coefficients, not requiring r<1.

## 3. Local renewal asymptotic: proof of Theorem A

For fixed compact central range, LLT gives p_n^q(x) between positive constants times n^{-d/2}. More generally sup_x p_n^q(x)≤C_0 (n+1)^{-d/2}, obtained by Fourier inversion using a unique modulus-one Fourier point and a quadratic bound near it. For fixed integer s and z with bounded magnitude, p_{n−s}^q(x−z)/p_n^q(x)→1 uniformly in that central range by the LLT (central displacement changes by bounded amount, scaled covariance changes by o(1)). All these estimates are uniform on compact subsets of the interior simplex. Standard LLT also gives (2), either direct on D increments with covariance 2Σ_q or by Fourier integral. Source's centered hyperplane has a different metric, but return probability and normalized ratio are invariant under the fixed coordinate representation used here.

For n>1, conditional on S_n=S'_n=x the two independent bridges have meeting probability at s∈{1,...,n−1} given by
Σ_z (p_s^q(z))²(p_{n−s}^q(x−z))² / (p_n^q(x))².
For s≤n/2, bound p_{n−s}^q by C n^{-d/2} and Σ_z(p_s^q(z))²=a_s≤C(s+1)^{-d/2}; division gives ≤C(s+1)^{-d/2}. For s≥n/2 use the same argument with reversed increments. Thus probability of any meeting in L≤s≤n−L is O(Σ_{j≥L}j^{-d/2})→0 uniformly n≥2L (with central window). For each fixed L, joint law of first and last L increments of an ordinary bridge tends to independent iid q increments, uniformly in central x: for each allowed fixed two increment lists the probability under conditioning is their iid weight times p_{n−2L}^q(x−z)/p_n^q(x), and ratio→1; lists finite. Two bridges independent, and reverse of final increments yields difference law T. Hence the event of no meeting among first L positive steps and last L steps before the endpoint converges to probability (P(τ_0>L))². The middle union bound gives the exact first-return bridge probability limit
K(n,x)/p_n^q(x)^2 → c P(τ_0=∞)^2 = c/G²,                   (12)
uniformly on each compact central window. The same proof is uniform in q within compact neighborhoods; the escape probability 1/G varies continuously by dominated a_n summability, and finite-horizon tail P(L<τ_0<∞)≤Σ_{s>L}a_s uniformly.

Also K(n,x)≤C(n+1)^{-d}, and Σ_{n>L,x} K(n,x)→0 uniformly for q in a compact interior neighborhood, since for n>1 this sum at time n is bounded by c a_n. We need the following exact local renewal fact.

For fixed j≥1 and fixed L, retain configurations of j excursion durations summing to n in which precisely one duration may exceed L, all others≤L (this is unique for n>jL). For every such choice of short excursions, their total spatial displacement is bounded by (j−1)L, since each path step has norm≤1. Formula (12) and LLT ratio for a bounded time-and-space change imply uniform limit of its large-excursion K divided by p_n^q(x)^2 equal to c/G². Summing over the finitely many short duration/displacement choices, then over the j positions of the long duration, gives normalized limit j(c/G²) r_L^{j−1}, where r_L=Σ_{n≤L,x}K(n,x).

For fixed j≥2 the omitted configurations have at least two durations exceeding L. Designate one largest duration (tie-break deterministic) and one other long duration; the largest is ≥n/j. Its time and location are fixed by all other excursions, so its kernel weight is at most C (n/j)^{-d}. After dropping the constraints on the remaining choices, their mass is at most r^{j−2}(r−r_L), and there are at most j(j−1) designations. Hence the omitted normalized mass is ≤C j^{d+2} r^{j−2}(r−r_L) uniformly n,x central. Let L→∞. This proves for each j, including j=1 by (12),
K^{*j}(n,x)/p_n^q(x)^2 → j(c/G²) r^{j−1}.                   (13)
No assumption r<1 is needed for the fixed-j result.

For all j≤n the same largest-duration designating bound without requiring a second long excursion gives
K^{*j}(n,x)/p_n^q(x)^2 ≤ C j^{d+1} r^{j−1}.                 (14)
For j>n kernel zero. Constants are uniform central-window/nearby q. If r<1, sum by dominated convergence in (10): Σ_j j r^{j−1}=(1−r)^{-2}; (5) follows. If r≥1, retaining any finite number j in (10) gives a liminf bounded below by an arbitrarily large partial sum in (13), proving divergence. If q varies with n to a limit q, the same bounds are uniform with r replaced by a fixed upper bound<1 in the subcritical case, or fixed partial-sum limits at arbitrary r; all conclusions transfer.

We now upgrade the second moment to the distributional law. Forward W_n is a martingale as fresh final-time layer independent of all previously used layers and row mean one. Backward V_n is also a martingale in decreasing time: writing V_{n+1} as sums of each old initial vertex's weighted incoming predecessors at the new layer gives conditional mean V_n, since expected incoming sum is Σq_i=1. Both have mean one. On difference coordinates the backward two-copy propagation is M^T: reverse pair transitions have the exact weights of the corresponding previous forward pair transition, and summing absolute positions preserves translation invariance. Detailed balance for M on differences holds with π(0)=1/c and π(y)=1 otherwise, since M(0,y)=cT(0,y) and M(y,0)=T(y,0), T symmetric. Thus
E W_n²=Σ_y M^n(0,y)=:u_n,
E V_n²=Σ_y M^n(y,0)=u_n/c+(1−1/c)m_n.                        (15)
Every identity finite for finite n; no assumption of normalizable reversible measure. Row sums of M imply u_{n+1}−u_n=h m_n, u_0=1. If r<1, Σm_n=1/(1−r), so u_∞=1+h/(1−r)=c/(c−hG), and m_n→0. This proves exact L² bounds and convergence by martingale convergence. Almost sure positivity: for each fixed site/time the nonnegative martingale limit satisfies the exact recursive equality to positive finite outgoing weights times subsequent corresponding limits, by taking limits in finite path expansions. Its zero event is then equal a.s. to the event all reachable descendant vertices at any fixed future time have zero limits, depending only on layers from that time onward. For all integer times these identities hold on a common full-measure event. By Kolmogorov tail zero-one (or independence from every finite initial collection), the zero event has probability 0 or 1. Mean one excludes 1. Reverse uses the positive incoming weights and the remote past exactly analogously. This argument does not assume lower bounded Dirichlet probabilities.

For n>2L let F_{n,L} be environment of first L and last L time layers. Independence of the middle layers gives
E[R_n(x)|F_{n,L}]
=Σ_{z,w} Z_{0,L}(0,z) [p_{n−2L}^q(x−z−w)/p_n^q(x)] Z_{n−L,n}(x−w,x).
The finite sums are over all allowed endpoint displacements z,w of L steps. For fixed L their coefficient ratios converge uniformly to 1, and each sample weight is uniformly bounded by a deterministic constant depending on L,q,α (since ω_i≤1 and p_i>0). Thus the conditional expectation differs in L² from W_L V_L^{(n,x)} by o(1), uniformly on compact central windows. Orthogonal projection identity gives
E|R_n−E[R_n|F_{n,L}]|²
= E R_n²−E(E[R_n|F_{n,L}])².
As n→∞ with L fixed, first term tends to c/(c−hG)^2, and second to E W_L² E V_L² by independence. Let L→∞; by (15) the difference tends to zero. This proves (4). For varying q^(n), all finite-L partition weights are continuous in q, bounded uniformly on compact neighborhoods, and the just-established moment limit (5) is uniform. Therefore the same projection argument with q^(n) yields the same law and approximation to finite-L limits at q. Independent forward/backward limit variables have square-integrable product with mean one. The conclusion on all positive moments p≤2 follows from convergence in distribution plus uniform integrability of squares, since the square expectations converge to the square expectation of the distributional limit. No assumption of common probability-space convergence of the actual moving endpoint variables is used.

## 4. Exact point-to-line critical and supercritical asymptotics

From u_{n+1}−u_n=h m_n and (11),
U(z):=Σ_{n≥0}u_n z^n=[1+h z H(z)]/(1−z)                      (16)
as formal series. u_n is nondecreasing. By (2), at z↑1:
g(1)−g(z) ~ 2√π b (1−z)^{1/2} for d=3;
g(1)−g(z) ~ b(1−z) log(1/(1−z)) for d=4;
g(1)−g(z) ~ g'(1)(1−z) for d≥5.
These are standard Abelian estimates for sequences regularly varying with powers: for d=3 approximate sum b Σ n^{-3/2}(1−z^n) by integral after scaling n(-log z), integral ∫_0∞ t^{-3/2}(1−e^{-t}) dt=2√π. For d=4 split at n=(1−z)^{-1}, truncated first moment b log(1/(1−z)) dominant and tails O(1−z); using a smaller cutoff ε/(1−z) and ε↓0 proves coefficient. For d≥5 use dominated (1−z^n)/(1−z)≤n. At r=1, hG=c, denominator of H in (11) rewrites exactly
h(G−g(z))+β(1−z)g(z).
Thus for d=3, H(z)∼G/[2√π b h (1−z)^{1/2}], U∼G/(2√π b)(1−z)^{-3/2}; for d=4, U∼G/b (1−z)^{-2}/log(1/(1−z)); d≥5, U∼hG/(h g'(1)+β G)(1−z)^{-2}. Karamata Tauberian for nonnegative coefficients and monotone density theorem for nondecreasing u_n give (6), including Γ(3/2)=√π/2. Because u_n regularly varying with strictly positive index, u_{n+1}/u_n→1, so m_n/u_n=(u_{n+1}/u_n−1)/h→0. Hence reverse factor c^{-1} by (15).

For r>1 the positive renewal kernel K(z) is analytic in |z|<1, strictly increasing on [0,1], K(0)=0 and K(1)=r>1. The unique real zero of 1−K(z) in (0,1) is z_*. It is simple since K'(z_*)>0; no other zero on |z|=z_* by strict triangle inequality unless each z^j has same phase with sum positive real, and k_1>0 forces z=z_* (indeed time-one support alone rules out any other with sum equality and phase 1). Analyticity and isolation permit a slightly larger circle radius R∈(z_*,1) with no other zero inside and no boundary zeros. Cauchy coefficient bounds after subtracting single simple pole:
m_n = [1/(z_* K'(z_*))] z_*^{-n} + O(R^{-n}).
From (16),
u_n = [h/((1−z_*)K'(z_*))] z_*^{-n} + O(R^{-n})
(after possibly decreasing R to stay below 1). Their ratio m_n/u_n→(1−z_*)/(h z_*), giving (7) via (15). Positivity of reverse coefficient is also evident directly from (15), since u_n≥m_n implies E V_n²≥u_n; the factor in (7) cannot be less than one. This is growth of second moment, not free energy.

## 5. Comparison with source normalizations

For α_i=α and q along positive first axial tilt a, q_1=e^a/(e^a+d), others 1/(e^a+d). Define source v=(e^a−1)/(e^a+d), then q_1=(1+dv)/(d+1), others=(1−v)/(d+1). Elementary computation Σ_i q_i²=(1+d v²)/(d+1). Hence h/c=d v²/[(d+1)α], and G is exactly L(a) in source Eq. (119)–(120), after picking distinguished first-coordinate projection for d=3 (permutation of directions does not affect return law). Condition hG<c is exactly source Eq. (118). Equation (5) becomes
(1+1/[(d+1)α])/[1−d v² L(a)/((d+1)α)]²,
exactly Eq. (132), and for d=3 Eq. (133). Their numerical threshold v_2≈0.639415 for α=1 is not a new numerical claim here. At q=p, h=0, W_n≡1 (true original transition weights), so the limiting law is V_∞, with second moment 1/c. Source explicitly gives stationary Gamma law in typical direction by Dirichlet–Gamma factorization, credited, no new claim of that law. Their power-tail prediction Eq. (40), precise tail exponent and disorder critical velocity v_c beyond the L² region are unresolved by this proof. The result establishes the actual normalized point-probability convergence in distribution, with the limit characterized by the two independent partition limits, and supplies a rigorous positive bridge-renewal computation in place of the heuristic two-endpoint local-time step.

End of candidate.