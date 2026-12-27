# Exact range and displacement laws for the one-dimensional longitudinal true reinforced walk

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional.

## 1. Source, scope and prior

E. Agliari, R. Burioni and G. Uguzzoni, The true reinforced random walk with bias, New J. Phys. 14 (2012), 063027, DOI 10.1088/1367-2630/14/6/063027; direct full primary arXiv:1206.1550v1 https://arxiv.org/pdf/1206.1550, printed pp4, 10–12. Source Eq(4) is the longitudinal walk, valid before any finite target is reached. We study precisely that homogeneous-in-direction law on the whole line, equivalently target at infinity. No assertion of ballistic growth indefinitely toward a fixed finite target; the central-field phase is a different model. Eq(6)–(8) give its interior and frontier transition probabilities. Eq(25),(29),(30) already predict the exact positive-bias speed proved below, using a one-frontier approximation; it is fully credited. Immediately after Eq(26) p11, the source suggests a Poissonian range distribution from its leading first and second moment equivalents, and Fig3 p10 uses a Poisson fit. We rigorously identify the actual fluctuations and show this qualitative Poisson suggestion fails in general (not a formal named conjecture).

Important prior: Burgess Davis, Weak limits of perturbed random walks and the equation Y=B+αsupY+βinfY, Ann. Probab. 24 (1996), 2007–2023, and Brownian motion and random walk perturbed at extrema, PTRF 113 (1999), 501–518, together with Davis's direct survey https://nyjm.albany.edu/j/1998/3A-6p.pdf §1 treat the exact unbiased once-reinforced walk and its perturbed Brownian scaling. Carmona–Petit–Yor and related prior on perturbed extrema equations is credited; see Pemantle's survey https://www2.math.upenn.edu/~pemantle/papers/reinforce.pdf §6. Pfaffelhuber–Stiefel, The range of once-reinforced random walk in one dimension, arXiv:1903.05234, DOI 10.1002/rsa.20948, prove all-order range moments for the unbiased model. Neither unbiased perturbed-Brownian theorem nor its moments nor the speed is claimed novel. Our results give the fixed-positive-bias variance and rigorous all-bias transitions, including vanishing and diverging field, with simple uniform error controls on the actual two-frontier walk. Standard martingale invariance principle, renewal moments and gambler's ruin are not new methods. Conventional exact title/authors/DOI, weak bias/perturbed-Brownian and biased once-reinforced range CLT searches identify the above related prior but no exact all-bias fluctuation theorem; indexed source-ID specialist searches found no result. Live default branch GitHub source ID and three-author queries zero before calculation; priority provisional. 

## 2. Model and results

Fix reinforcement u≥0 and write c=e^u−1. Let s≥0, p=e^{s}/(2cosh s), q=1−p, δ=p−q=tanh s. Initially X_0=0, take first step right with probability p. Let M_j=max_{i≤j} X_i, L_j=−min_{i≤j} X_i, S_j=1+M_j+L_j (range), D_j=M_j−X_j. At times j≥1 the range spans at least two sites. The visited sites are exactly the integer interval [−L_j,M_j]. The transition probability to the right is p at a strictly interior site, β=p/(1+cq) at M_j, and γ=(1+c)p/(1+cp) at −L_j. These equal the source's Eq(6)–(8). Put a_R=2cq, a_L=2cp and A=1+a_R.

Let v=δ/A=δ/[1+c(1−δ)]. This is the source speed Eq(25), written (e^{2s}−1)/(e^{2s}−1+2e^u). Define for δ>0 and p<1

π= v/β,   V=(1−δ²)(1+cπ)/A².                                        (1)

For fixed s∈(0,∞), each of X_n,M_n,S_n divided by n tends to v a.s. and in all finite positive moments. For all fixed T, their simultaneous centered processes (X_floor(nt)−v nt, M_floor(nt)−v nt, S_floor(nt)−v nt)/√n on [0,T] converge jointly in uniform weak law after interpolation to (√V B_t,√V B_t,√V B_t), with all mixed moments of any finite set of times and all positive moments of the sup norm. In particular E S_n=vn+o(√n), Var S_n∼Vn, and analogous conclusions for displacement. The right-frontier occupation fraction tends a.s. to π and left-frontier occupation fraction to zero.

The following covers varying s=s_n≥0, with u fixed. All statements use actual discrete steps, not independent-observation approximations. Brownian motion B is standard.

(i) If δ_n√n→θ∈[0,∞), then (X_floor(nt),M_floor(nt),L_floor(nt), S_floor(nt))/√n converges to (Y_t,sup_{r≤t}Y_r,−inf_{r≤t}Y_r,sup Y−inf Y), where uniquely
Y_t=B_t+θ t−c sup_{r≤t}Y_r−c inf_{r≤t}Y_r.                           (2)
Time zero is included in extrema. The zero-field case and θ=0 limit are classical and credited. All finite moments of the sup norm and finite-dimensional mixed moments converge.

(ii) If δ_n→0 and δ_n√n→∞, center by exact v_n, not merely its leading small-δ approximation. Then the simultaneous centered X,M,S divided by √n converge to (e^{-u} B,e^{-u} B,e^{-u} B) with all finite moments as above. Thus the crossover from (2) to Gaussian occurs beyond the drift scale n^{-1/2}, and the limiting positive weak-drift variance is e^{-2u}.

(iii) If δ_n→δ∈(0,1), the fixed regime FCLT and moments hold with centering v_n and limiting variance V(δ). This permits arbitrary rates of convergence.

(iv) If q_n→0 and nq_n→∞, center by v_n and divide by √(nq_n). Then the simultaneous X,M,S limit is (2e^{u/2} B,2e^{u/2} B,2e^{u/2} B), with the same finite-moment convergence.

(v) If q_n→0 and nq_n→λ∈[0,∞), then at any finite collection of times t≥0, the deficits floor(nt)−X_floor(nt), floor(nt)−M_floor(nt), floor(nt)+1−S_floor(nt) converge jointly to (2P_t,2P_t,2P_t), where P is a Poisson process of rate e^u λ. All finite-dimensional moments converge. This is finite-dimensional convergence only; in particular no J1 claim is made for the range deficit's adjacent two unit increments. In this regime the nonnegative deficit is twice a Poisson, not an ordinary Poisson law. Reflection gives the corresponding negative longitudinal field laws.

The fixed-bias Poisson suggestion is contradicted: with μ=1/v, formula (1) equals σ²/μ³ where
σ²=b(1−δ²)/δ³+b(1+b)(1+1/δ)²,    b=e^u q/p.
Consequently sign(V−v) = sign( e^u (1−δ)²(1+δ)/δ³ −1 ). This is positive for small field and negative for large field, with equality at one unique δ∈(0,1). Except at this one parameter value, asymptotic Poisson with mean vn or actual E S_n is impossible even in the centered normal scaling or total variation. We do not assert or deny an asymptotic TV Poisson approximation at that isolated variance-matching value. In particular no argument from leading second moment equivalence proves a Poisson law.

## 3. Exact martingale identity and pathwise extrema

Use the natural filtration. For j≥1, let R_j and F_j count steps with departing positions at right and left frontiers respectively, summing indices i=1,...,j−1 (the initial step excluded). Let J^+_j=(M_j−M_1)−βR_j and J^-_j=(L_j−L_1)−(1−γ)F_j, martingales beginning at j=1 because a range expansion occurs precisely by an outward frontier step. Let W_j=∑_{i=1}^{j−1}(X_{i+1}−X_i−E[X_{i+1}−X_i|past]). These martingales have uniformly bounded jumps depending only on u. The drift sum is exactly
X_j=X_1+δ(j−1)+W_j+(2β−1−δ)R_j+(2γ−1−δ)F_j.
The coefficients satisfy (δ−(2β−1))/β=2cq=a_R, ((2γ−1)−δ)/(1−γ)=2cp=a_L. Thus writing
Z_j=W_j+a_R J^+_j−a_L J^-_j,
C=X_1−δ+a_R M_1−a_L L_1,
we have
X_j=δ j+Z_j+C−a_R M_j+a_L L_j.                                    (3)
Set Z_0=0, C_0=0 instead of C at time zero, so (3) also holds at zero. |C|≤2+2c. In particular the exact centered maximum identity is
A(M_j−v j)=Z_j+C+a_L L_j+D_j.                                    (4)
All terms are defined pathwise, with the single bounded initial correction independent of the horizon.

A useful exact simplification concerns predictable variance of Z. For a step from right frontier, let I indicate stepping right. Then ΔW=2(I−β), ΔJ^+=I−β, ΔJ^-=0; so ΔZ=(2+a_R)(I−β). Its conditional variance is (2+a_R)² β(1−β)=4 e^u pq. At left frontier, use I=outward left, ΔZ=−(2+a_L)(I−(1−γ)), with the same variance 4e^u pq. In the interior ΔZ=X increment minus δ, variance 4pq. Therefore
⟨Z⟩_j=(1−δ²)[(j−1)+c(R_j+F_j)].                                 (5)
For every choice of the field, this is ≤ e^u(1−δ²)j, deterministically. We may treat the martingale at time zero/one as initially zero.

We also need uniform bounds on the extrema, without assuming ballisticity. Let G_j=δj+Z_j+C_j (C_j=C for j≥1, C_0=0). Equation (3) implies the exact discrete running-extrema identities
(1+a_R) M_j=max_{i≤j}(G_i+a_L L_i),
(1+a_L) L_j=max_{i≤j}(−G_i+a_R M_i).                               (6)
Indeed each upper bound follows from X_i≤M_i≤M_j or −X_i≤L_i≤L_j, and equality is attained at a corresponding extremum time. The map taking (M,L) to the two right sides divided by the denominators is the coupled running maximum map. Its product of off-diagonal Lipschitz factors is a_R a_L/[(1+a_R)(1+a_L)] uniformly bounded strictly below one for fixed u; individual factors need not be less than one. Composing one equation into the other gives a contraction in sup norm and then determines both; the argument applies equally to right-continuous grid functions and continuous functions. It also gives uniform Lipschitz dependence on G, since a_R,a_L∈[0,2c] and product is uniformly <1. In particular
max_{j≤K}(M_j+L_j) ≤ C_u max_{j≤K}|G_j|.                           (7)
The same two inequalities prove this directly by eliminating one variable, since the determinant (1+a_R)(1+a_L)−a_R a_L=1+a_R+a_L>0. For varying parameters, if G_n converge uniformly and a_R,a_L converge, then (6) and this uniform stability imply convergence of the extrema maps; the old pair's boundedness controls parameter perturbation. With G continuous and G_0=0 the fixed point gives a continuous X=G−a_R M+a_L L. Conversely M,L are its actual extrema: for upper maximum, (6) implies X_t≤M_t, and whenever M_t>0 choose r≤t realizing the max for M_t; since M_r≤M_t the equality at r gives M_r=M_t and X_r=M_t. If M_t=0 equality at zero. Similarly for L. This proves existence and uniqueness of the drifted perturbed path (2) in this parameter scope without invoking a general stochastic equation theorem.

Bounded martingale differences and Azuma maximal inequality give for all finite real r>0,
||max_{j≤K}|Z_j|||_r ≤C_{u,r}√K,
and likewise for W,J^±, using r≥1 first if needed. Thus (7) gives E M_K+E L_K≤C_u(δK+√K+1), uniformly in δ. We shall also use the sharper maximal Bernstein estimate from (5): for q→0, ||max_{j≤K}|Z_j|||_r≤C_{u,r}(√(Kq)+1). To justify it directly, for bounded centered jumps Y, conditional E exp(tY)≤exp(C_u t² E[Y²|past]) for |t|≤c_u>0 by Taylor, and the corresponding exponential supermartingale stopped at the first crossing gives two-sided maximal exp(−c min(x²/(Kq),x)) tails. Integrate for the bound. No unbounded increments occur.

## 4. Uniform exact control of the second frontier and drawdown

Suppose δ>0, write ρ=q/p<1. Define T_m=inf{j:X_j=m}, m=0,1,..., T_0=0. At time T_m the right frontier is m. For each m take a fresh independent array of uniforms, and use it to run the process until the next record m+1, as well as an artificial process on (−∞,m+1] starting at m that steps right with probability β at m and p below m, stopped on reaching m+1. At equal coordinates before stopping, the actual right-step probability is at least the artificial one: at m they agree except possible initial singleton (probability p≥β), below m the actual leftmost-site probability γ≥p and all others equal p. Since both nearest-neighbor positions start at the same integer and move every step, their difference is even at equally numbered steps. If actual is already larger by at least two a pair of opposite steps cannot invert it. Thus synchronous uniform coupling keeps the actual coordinate ≥ the artificial one up to the actual next record; the artificial cannot reach m+1 first without the actual reaching it. The artificial hitting time is finite a.s.: repeated independent geometric outward trials at m, with finite a.s. rightward return excursions of homogeneous p>q walk from m−1. Hence all T_m finite; each artificial full array may be retained independently after the actual cycle stops. Its maximal depth E_m=m−min artificial position up to hitting m+1 dominates the actual drawdown on that cycle. Critically, T_m depends only on previous arrays, whereas E_m is independent of them.

The artificial number of failed outward trials at m is geometric on {0,1,...} with mean b=(1−β)/β=e^uρ, and excursions below m are independent homogeneous walks until return. Their probability of reaching depth ℓ from depth one, before return to zero, is the gambler's ruin expression
h_ℓ=(1−ρ)ρ^{ℓ−1}/(1−ρ^ℓ),   ℓ≥1.
This follows solving the two-point boundary recurrence, and includes h_1=1. Union bound over the geometric number of independent excursions therefore gives
P(E_m≥ℓ)≤ b h_ℓ=e^u(1−ρ)ρ^ℓ/(1−ρ^ℓ).                            (8)
For any integer ℓ≥1, if L_∞≥ℓ, some record cycle m≥0 reaches coordinate ≤−ℓ, hence E_m≥m+ℓ. Summing (8) exactly gives
P(L_∞≥ℓ)≤e^u ρ^ℓ/(1−ρ^ℓ).                                       (9)
In particular L_∞ finite almost surely. Similarly, if a drawdown ≥ℓ occurs by K, it occurs in a cycle whose starting T_m≤K. Independence of E_m from T_m gives
P(max_{j≤K} D_j≥ℓ) ≤ (E M_K+1)e^u(1−ρ)ρ^ℓ/(1−ρ^ℓ).               (10)
These bounds refer to the full two-frontier walk, not a one-frontier approximation. For q=0 the walk is deterministic; bounds by limits if desired.

For fixed positive δ away from one, (9) gives all moments of L_∞, and (10) yields ||max D|||_r=O(log(K+2)). One also has D_K/K→0 a.s. by summability of the bound at ℓ=εK. For δ→0 with A_n:=δ√n→∞ and K≤nT, ρ≤exp(−2δ), (1−ρ)≤2δ, E M_K≤C(δ n+√n+1). For ℓ≥δ^{-1}, (9) has exponential tail Ce^{-2δℓ}, and (10) is ≤ C_T(1+A_n)^2 e^{-2δℓ}. Integrating the minimum with one yields
||L_∞|||_r≤C_r/δ, 
||max_{j≤nT}D_j|||_r≤C_{r,T}[1+log(1+A_n)]/δ.                     (11)
These are o(√n). For q→0 (ρ≤1/2 eventually), (9) is ≤Cρ^ℓ and (10), using M_K≤K, is ≤C_T(nq+q)2^{−(ℓ−1)}. Consequently L_∞ has bounded moments, tends to zero in probability, and ||max D|||_r≤C_{r,T}[1+log(1+nq)] =o(√(nq)) when nq→∞. These estimates remain true at all fixed real r>0; use standard tail integration and integer rounding.

## 5. Fixed and moderate drift, exact variance and Poisson correction

Fixed δ∈(0,1). Martingale strong laws (bounded jumps so maximal Azuma and Borel–Cantelli) give Z_j/j,J^±_j/j→0 a.s. By (4),(9),(10), M_j/j→v a.s., the same for X_j and S_j because L_j,D_j=o(j). Right frontier count relation gives R_j/j=(M_j−M_1−J^+_j)/(βj)→v/β=π, left F_j/j→0. This establishes the asserted LLN, including all finite moments by bounded normalized ranges and displacement. At varying δ_n→δ∈(0,1) the same statements hold in probability uniformly over scaled compact times: sup errors in (4) are O_{L^r}(√n) via (9),(10) uniformly in parameter neighborhood. Then R_floor(nt)/n→πt and F_floor(nt)/n→0 uniformly, using the martingale maxima and exact count relations. Thus (5), divided by n, converges uniformly to (1−δ²)(1+cπ)t. Bounded jumps give the Lindeberg condition for the standard martingale FCLT for triangular arrays. By (4) and the sup-small remainder, the rescaled centered joint (X,M,S) process is Z/(A√n) plus o_P(1) uniformly. This proves fixed and moderate varying Gaussian law (1). All finite moments, including sup norms and finite-dimensional products, converge because Azuma and uniform log error bounds give L^r boundedness for arbitrarily large r, hence uniform integrability. Interpolation errors O(1/√n) vanish.

For cross-check and Poisson comparison, the artificial waiting time τ has representation 1+sum_{l=1}^K(1+H_l), where K is geometric failures mean b=e^uρ and var b(1+b), H_l independent homogeneous return-to-record times starting one below, independent of K. Standard first-step recursion for the pgf f(z)=z[p+q f(z)^2], f(1)=1 and differentiating yields E H=1/δ and Var H=(1−δ²)/δ³; derivatives are finite because for p>q the nearest-neighbor hitting time has an exponential moment (e.g. from Chernoff for positive drift walk at time n being ≤0). Hence μ=1+b(1+1/δ)=A/δ=1/v, and σ² is exactly specified above. Substitution using β=p/(1+cq), b=e^u q/p shows σ²/μ³=(1−δ²)(1+c v/β)/A²; this equality also follows by the same martingale variance for the artificial one-frontier chain. Algebra:
σ²−μ²=b[(1−δ²)/δ³+(1+1/δ)²−2(1+1/δ)]−1
=b(1−δ²)(1+δ)/δ³−1
=e^u (1−δ)²(1+δ)/δ³−1.
Expression inside minus one is strictly decreasing from ∞ to 0 as δ goes from 0 to1, because derivative of its log is −2/(1−δ)+1/(1+δ)−3/δ<0. Since V−v=(σ²−μ²)/μ³, sign and unique match follow. If Poisson parameter is vn, the centered normal variance would be v; same if parameter equals E S_n=vn+o(√n). For V≠v the actual centered normal law differs, so total variation approximation to either such Poisson impossible (bounded continuous test of scaled counts gives distinct limiting expectations). This rigorously refutes the general asymptotic Poisson suggestion at its intended fluctuation scale without claiming a conclusion at the isolated variance-matching point.

## 6. Weak drift and entire critical crossover

Under δ_n√n→θ<∞, (7) and the Azuma moment bounds imply M_K+L_K=O_{L^r}(√n) for K=floor(nT). The frontier probabilities β,1−γ are bounded below as δ_n→0 and u fixed. Count relations and zero-mean martingales give E(R_K+F_K)≤C(E M_K+E L_K+1)=O(√n). Thus (5) divided by n converges in probability uniformly to t. The martingale FCLT gives Z_floor(nt)/√n⇒B_t. Since C/√n negligible, G scaled converges to B_t+θt uniformly weakly after interpolation (or in J1 with continuous limit). In (6), a_R,a_L→c; uniform Lipschitz stability and continuous mapping give equation (2) and its true extrema, as proved in §3. All sup moment and mixed finite-dimensional convergence follows from (7) and uniform L^r bounds at all orders. This covers δ_n=0 as well, requiring no positive-drift comparison. The θ=0 limiting process is prior, not a novelty claim.

Under δ_n→0 but δ_n√n→∞, the count relation and uniform bound E M_K+E L_K≤C(δ_n n+√n+1) show (R_K+F_K)/n→0 in probability. Equation (5) again gives scaled bracket t; hence Z/√n⇒B. Now (4) and (11), with uniform moment bounds, give rescaled centered M⇒B/e^u; X and S have same limit because D,L negligible uniformly. All moments follow exactly as fixed drift. This explains why no approximation of v_n by e^{-u}δ_n is permitted at this precision.

## 7. Strong field and rare defects

Let q_n→0, so δ_n→1. At every step the conditional probability of stepping left is at most C_u q_n (the maximum is right-frontier 1−β=e^u q_n/(1+cq_n)). Via the independent driving uniforms the number N^-_K of negative steps is bounded by Bin(K,C_u q_n) for large n. Every positive step away from the right frontier decreases D by one, whereas a negative step raises D by one, hence the number of positive steps away from the right frontier is at most the number of negative steps. Including negatives away from the frontier, at most 2N^-_K steps depart away from right frontier, plus the initial singleton convention. Therefore R_floor(nt)/n→t in probability uniformly for t bounded; F/n→0.

When nq_n→∞, (5) divided by nq_n converges uniformly in probability to 4e^u t (since (1−δ_n²)/q_n=4p_n→4). Martingale jumps bounded, so scaled Lindeberg condition holds. The martingale FCLT gives Z/√(nq_n)⇒2e^{u/2}B. Equation (4), A→1 and the strong-field sup bounds following (11) yield simultaneous X,M,S Gaussian law. The maximal exponential-martingale bound from §3 and those drawdown bounds give uniform higher moments and hence all asserted moments.

Finally nq_n→λ<∞. Define independent Bernoulli flags I_i from the driving uniform at step i, with probability 1−β_n. At a right-frontier departure, the actual negative-step indicator exactly equals I_i. For each other departure, a discrepancy has conditional probability ≤C_u q_n. Expected off-right departure count through nT is at most 1+2E N^- ≤C_{u,T}(1+nq_n). Hence the probability of any discrepancy during nT tends to zero. The flag process counts converge in finite-dimensional law to a rate-e^u λ Poisson process by independent binomial counts on disjoint blocks, as n(1−β_n)→e^u λ. Furthermore P(any two consecutive negative steps before nT)≤nT(C_u q_n)^2→0, and P(a negative step immediately ending a specified deterministic observation time)≤C_u q_n→0. On the no-consecutive-negative event, each negative step is immediately compensated by a positive step unless final; therefore D at every specified time vanishes with probability tending to one. By (9), P(L_∞>0)≤e^uρ/(1−ρ)→0. Since X_j=j−2N^-_j, M_j=X_j+D_j and S_j=1+M_j+L_j, the asserted joint deficit finite-dimensional law follows. Their nonnegative deficits are ≤2N^-_K (including X with equality), which has uniformly bounded moments of every finite order by binomial domination with bounded mean. This proves all finite-dimensional moment claims.

## 8. Scope and audit instructions

This gives a unified longitudinal fluctuation theorem across every asymptotic positive field regime (subsequences if parameters oscillate). Fixed positive speed and unbiased laws are prior; the source's approximate Poisson statement is addressed only on explicitly justified scales. No claims about finite-target central-field phase, negative reinforcement, higher dimension, fixed-bias TV at the single variance-matching value, or a new general martingale or PBM theorem. The all-bias argument is a coupling of entire actual right-record cycles with independent auxiliary trials, not an assumption of independence in the original process.

Cold checks: exact signs a_R,a_L; bracket boundary variance both sides; deterministic path map contraction and converse; independence of auxiliary E_m from T_m and gambler-ruin prefactor (1−ρ) essential for weak-bias uniformity; negative-step rare coupling includes initial singleton; centered scaling and uniform all-moment bounds; source Eq4/25/26/30 exact scope; direct related prior attribution and publication version distinction. No public edits.
