# Heterogeneous join-the-shortest-queue: exact geometric prefactors, periodic conditional shape, and exponential error

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `772f9dede45990849b57bbfc75f7ee6172eff30b94aa493b62e7c727f6126877`. 


Independently internally mathematically audited, December 26 2026. Source M. Kobayashi, Y. Sakuma and M. Miyazawa, *Join the shortest queue among k parallel queues: tail asymptotics of its stationary distribution*, Queueing Systems 74 (2013), 303–332, arXiv:1212.0397, https://arxiv.org/pdf/1212.0397. Direct primary §2 specifies arbitrary heterogeneous exponential service rates, uniform tie breaking, Poisson arrivals. Their Theorem 2.1, Eq (2.10), gives pointwise normalized probabilities c_h for fixed difference vector h and Corollary 2.1 gives only the logarithmic rate of the marginal minimum. §5 explicitly leaves determination of c_h, through the left invariant vector x for k≥3, open. Their Lemmas 3.1–3.2 already identify a positively recurrent tilted phase chain with stationary distribution ν, and §3.3 identifies x_h=ρ^{|h|_1}ν_h; we credit this exact characterization. Their Lemma 3.5 is essential prior for a strong boundary moment. The result here evaluates the absolute normalization as a single boundary exponential moment, gives a new regenerative series for the entire phase profile, and proves exponentially accurate full ℓ1 joint/marginal tail convergence, including the previously unproved exact marginal prefactor. We do NOT claim an elementary closed form for ν or solve the entire moment-generating domain problem in §5. Earlier two-queue computations cited by source and general QBD/Markov-additive theory are prior. Direct repository exact ID 1212.0397 returned no files; conventional exact source/title + total/minimum tails and background profile searches surfaced source, classical two-queue Foley–McDonald and QBD literature, but no exact all-k exponential TV theorem. Specialist/archive priority remains provisional, no external submission.

## 1. Model and result

Fix k≥2 and positive λ, μ_1,...,μ_k with μ=Σ μ_i>λ. Put ρ=λ/μ∈(0,1), r=λ+μ, v=(μ−λ)/r. At each uniformized step the queue length vector L∈Z_+^k increases by one at a uniformly random currently shortest queue with probability λ/r; with probability μ_i/r it decreases coordinate i if positive, otherwise remains unchanged. Let π be the unique stationary probability, whose existence is known under this source stability assumption. Set S=Σ_i L_i, M=min_i L_i, H=L−M1, |h|=Σ h_i, phase space Hset={h∈Z_+^k:min h_i=0}.

Define an auxiliary *unreflected tilted chain* K on all integer vectors l∈Z^k: increase a uniformly random shortest coordinate with probability μ/r, decrease coordinate i with probability ρ μ_i/r, regardless of its sign. Its difference H is a translation-invariant autonomous chain on Hset; let ν denote its stationary law. This is exactly the source's Doob tilted phase chain from Lemmas 3.1–3.2 (explained below). Write H_j={h∈Hset:|h|≡j mod k}. Then ν(H_j)=1/k.

Define the strictly positive finite scalar
  C = (1/μ) Eπ[ ρ^(−S) Σ_i μ_i 1{L_i=0} ].                  (1)
For each integer N≥0 define q_N(h)=ρ^(−N) Pπ(S=N,H=h), extended zero off H_{N mod k}. There exist model-dependent finite constants A,c>0 such that
  Σ_{h∈Hset} |q_N(h)− k C ν_h 1{h∈H_{N mod k}}| ≤ A e^(−cN).      (2)
Consequently
  Pπ(S=N)=ρ^N(C+O(e^(−cN))),
  Pπ(S≥N)=ρ^N(C/(1−ρ)+O(e^(−cN))),                     (3)
and the conditional shape H given S=N converges in total variation at exponential rate to the k-periodic law kν conditioned by residue: precisely kν_h 1_{|h|≡N mod k}. For the minimum,
  Σ_h |ρ^(−kn) Pπ(M=n,H=h) − k C ρ^|h| ν_h| ≤ A' e^(−c'n),       (4)
  Pπ(M=n) = ρ^(kn)(k C Eν ρ^|H| + O(e^(−c'n))),
  Pπ(M≥n) = ρ^(kn)(k C Eν ρ^|H|/(1−ρ^k)+O(e^(−c'n))).          (5)
In particular source c_h=k C ρ^|h|ν_h, and conditional H given M=n converges exponentially in total variation to ρ^|h|ν_h/Eνρ^|H|. Both C and ν have exact exponentially convergent finite-path regenerative series (§6), giving an explicit all-k formula by finite sums and controlled convergence, not a simple closed algebraic expression. Rates implicit here, not dimension-uniform.

## 2. Total-level identity and exact signed Green representation

Set p_N=Pπ(S=N) and
  d_N=Eπ[ Σ_i μ_i 1{L_i=0}; S=N ]/μ.
For N≥1, stationary level crossing of {S≤N−1} gives λ p_(N−1)=μ p_N−μ d_N: arrivals always increase total and services decrease total only at occupied queues. Therefore
  p_N/ρ^N=p_0+Σ_{j=1}^N d_j/ρ^j.                         (6)
The direct source Lemma 3.5 asserts E exp(η_0 M+η_1|H|)<∞ for η_0<k log ρ^(−1), η_1< k/(k−1) log ρ^(−1). On the idle boundary min L=0, S=|H|. Choose η_1>log ρ^(−1) strictly below this bound and η_0=0. Thus weighted idle term in (1) is finite with an additional small exponential moment of S, so (6) converges exponentially to C (include j=0 with d_0=p_0). Positive recurrence and accessibility of zero ensure p_0>0. In particular for all N≥0, p_N/ρ^N≤C. This proves the first marginal exact prefactor directly. Our subsequent argument identifies the entire conditional phase profile and its error.

Take q(l)=ρ^(−Σ l_i) π(l) for nonnegative l, zero otherwise, as a nonnegative locally finite measure on Z^k (not necessarily finite globally). Multiplying the original stationary equations by ρ^(−Σ l_i) conjugates every actual arrival rate λ/r to μ/r and every actual service μ_i/r to ρ μ_i/r. At an empty coordinate service was a self-loop, which retains coefficient μ_i/r under this conjugation. The auxiliary chain K instead includes that service into a negative coordinate. Consequently, as signed measures with finite mass at every fixed state,
  q=qK+f,
  f=Σ_{l∈Z_+^k} Σ_{i:l_i=0} q(l)(μ_i/r) [δ_l−ρ δ_(l−e_i)].     (7)
Here e_i is the i-th coordinate unit vector. This identity includes outside states: negative-coordinate incoming terms from nonnegative l are exactly canceled by the second term, and both actual stationary mass and all other source terms vanish. f is absolutely summable and even satisfies Σ_l |f(l)|e^(ε Σ_i |l_i|)<∞ for some ε>0, by the boundary moment just verified. Its signed total mass is
  f(Z^k)=(1−ρ)/r Eπ[ρ^(−S) Σ_i μ_i 1{L_i=0}]=v C.              (8)

Under K, the successive total increments S_{t+1}−S_t are iid ±1 with probabilities μ/r and λ/r. Their mean is v>0; this follows because at any state the total probability of arrival or service is the same and no service is suppressed. Let G(l,l')=Σ_{t≥0}K^t(l,l') be the Green function. For any starting l and target total N, the sum over target states of total N of G is the expected number of visits of the biased nearest-neighbor total random walk to N. This is at most 1/v, since once N is hit its expected number of visits including the first equals 1/v (return probability 2λ/r; derive by the standard gambler's ruin formula, or solve the nearest-neighbor hitting recursion). Thus Σ_{l'}:Σ l'_i=N G(l,l')≤1/v uniformly.

Iterate (7) n times. At any target state l' of total N, the remainder (qK^n)(l') is nonnegative and is at most the total-level mass at N, bounded by
  C Σ_{s≥0} P(ΔS_n=N−s)=C P(ΔS_n≤N)→0
by the iid positive-drift law of large numbers. All sums make sense because q mass on each starting level is bounded by C; for fixed t only finitely many levels can reach N. Absolute summation of f terms against G follows from the uniform level Green bound. Taking n→∞ yields
  q(l')=Σ_l f(l)G(l,l').                                      (9)
This is exact, not a probabilistic approximation or an unproved analytic continuation for the original stationary law.

## 3. Exponential regeneration of the tilted phase

Work with centered coordinates z=l−(Σ l_i/k)1 and R(l)=||z||_2; both depend only on H. R=0 iff H=0. Let P be the orthogonal projection onto the zero-sum hyperplane. Each increment of z is ±P e_i of norm √(1−1/k)≤1. Conditional on l, using z·P e_i=z_i and arrival only to minima,
  E_K[Δ(R²)|l] = (2/r)[ μ min_i z_i − ρ Σ_i μ_i z_i ] + (1−1/k)
                ≤ 2(μ−λ) min_i z_i/r +1
                ≤ −c_0 R+1.                                (10)
The last bound uses Σ z_i=0, so writing m=−min z_i≥0 gives each z_i≤(k−1)m and R≤√k(k−1)m. The service term inequality uses z_i≥min z_i, heterogeneity arbitrary. If R>0, concavity of square root gives E ΔR≤ E Δ(R²)/(2R), hence a negative constant bounded away from zero outside a finite phase ball F. Since |ΔR|≤1, for every sufficiently small η>0, Taylor's inequality e^(ηΔR)≤1+ηΔR+e^ηη²/2 yields
  E_K[e^(η R_next)|H=h]≤a e^(ηR(h)), h∉F, a<1.               (11)
On F next R bounded. This is a geometric Foster drift. The phase chain is irreducible: from any h, repeated services at coordinates above the minimum reach the all-equal vector, and from all equal one can achieve any prescribed h by decrementing coordinates until their resulting relative gaps agree. All service probabilities are positive. Therefore it has unique stationary ν (also known from source Lemma3.2). More quantitatively, if σ_F first hitting time of F, the nonnegative stopped process a^{−(t∧σ_F)}e^(η R_{t∧σ_F}) is a supermartingale, so E_h a^{−σ_F}≤e^(ηR(h)), with σ_F finite a.s. by the same bound.

From F there is a uniformly positive probability b to hit H=0 in at most m fixed steps, by the finite service-only routes. Explicitly take the maximum length over finite F and the minimum over their path probabilities. If an m-step attempt fails, R at its endpoint is uniformly bounded; return to F with exponential moment by the preceding bound and repeat. For a sufficiently small β>1, the expected factor β^(m+σ_F) times the failure indicator is strictly below 1, uniformly over initial h∈F: at β=1 it is at most 1−b, and continuity as β↓1 follows dominated by the uniform exponential moment for all finitely many reachable endpoint states after m steps. The success factor is at most β^m. Strong Markov iteration sums a geometric series. Thus for first hitting τ0 of H=0 (time0 allowed),
  E_h β^τ0 ≤ A_η e^(ηR(h)).                                 (12)
After one step from H=0 the phase is in a fixed finite set; first *positive* return τ has an exponential moment as well. Because η may be chosen arbitrarily small in (11), we will later fit the exponent to the boundary moment. These proofs also provide quantitative path-based constants if desired.

The phase residue |H| mod k equals S mod k and changes by ±1 with probabilities μ/r, λ/r. Its projected finite chain on Z/kZ is irreducible (possibly periodic), doubly stochastic, and has uniform invariant law, so ν(H_j)=1/k. In original source notation, the Doob transform ∆_y^(−1) A_*(ρ^(−k))∆_y with y_h=ρ^(−|h|) multiplies interior transitions by ρ^(−k ΔM−Δ|H|)=ρ^(−ΔS). Its phase kernel is exactly our K-phase kernel. This agrees with, and is not a new claim over, source Lemmas 3.1–3.2 and §3.3.

## 4. Exponentially accurate Green function by cycle Laurent series

Start from an all-equal vector, its total s divisible by k. At each positive return of H to 0 record the accumulated total displacement. Successive return cycles have independent, identically distributed lengths τ and integer displacements kY, since K is spatially invariant under addition of the same integer to every coordinate, and return occurs at an all-equal vector. The integer Y has exponential absolute moment by |kY|≤τ. Wald's equality gives m_Y=E Y=v Eτ/k>0: apply the martingale S_t−S_0−vt stopped at τ∧n, then dominated convergence since absolute increment sum≤τ, Eτ finite. The event of k consecutive arrivals has positive probability and is a first positive return of H=0 with Y=+1; for k≥2 no earlier equality on that event. In particular gcd of support of Y is one and E z^Y=1 on |z|=1 only at z=1. Indeed equality of convex average of unit complex numbers to 1 forces each of them 1, including z^1. No assumption that Y is nonnegative is made.

For iid Y_i define u_j=Σ_{n≥0}P(Σ_{i≤n}Y_i=j), j∈Z. A direct analytic proof gives
  u_j=1/m_Y+O(e^(−c_1 j)), j→+∞,    sup_j u_j<∞.             (13)
Let ψ(z)=E z^Y, analytic in an annulus around the unit circle by exponential absolute moment. For real a<1 sufficiently close to 1, ψ(a)<1 because ψ(1)=1, ψ'(1)=m_Y>0. On |z|=a, |ψ(z)|≤ψ(a)<1, so absolute summation of all powers yields Laurent series Σ_j u_j z^j=1/(1−ψ(z)) there and in a neighboring annulus. The only zero of 1−ψ on the unit circle is the simple zero at 1. By analyticity, compactness, and simple isolated root, there is a smaller closed annulus with inner radius below and outer radius above 1 in which no other zero occurs. Subtract 1/[m_Y(1−z)] to cancel this simple pole; the resulting function is analytic throughout that annulus. Its Laurent coefficient of z^j for j≥0 is u_j−1/m_Y, by expansion on inner radius <1; Cauchy's formula on any larger circle of radius>1 gives exp decay. For negative j, coefficient is u_j, bounded exponentially by Cauchy on a smaller circle within annulus (radius<1). This proves the uniform bound in (13) and supplies the needed two-sided renewal theorem directly.

Let P_h(j) = E_0 Σ_{t=0}^{τ−1} 1{S_t−S_0=j,H_t=h} be the cycle occupation measure. It is supported on j≡|h| mod k. Exponential τ gives
  Σ_{h,j} e^(b|j|) P_h(j) ≤ E τ e^(bτ)<∞                    (14)
for some b>0. By the standard renewal reward identity for positive recurrent phases,
  Σ_j P_h(j) = ν_h Eτ.                                      (15)
Alternatively the normalized cycle measure is invariant by a one-step telescoping sum, and uniqueness gives the same formula.

Splitting all visits under K at return cycles gives, starting all-equal with total s,
  G((s,0),(N,h))
    = Σ_{j: N−s−j divisible by k} u_((N−s−j)/k) P_h(j).      (16)
For N≡|h| mod k the divisibility is automatic on the support; otherwise both sides zero. Tonelli applies to nonnegative sums. As D=N−s→+∞, split into j≤D/2 and j>D/2. In first range (13) has uniform exponential error in D, multiplied by finite total cycle mass. In second range the boundedness of u_j and (14) give exponentially small total mass even when summed over every h. Substituting 1/m_Y and using (15) gives the ℓ1 estimate
  Σ_h |G((s,0),(N,h))− (k/v)ν_h 1_{|h|≡N mod k}|
      ≤ C_1 e^(−c_2 (N−s)), N≥s.                            (17)
For N<s, the corresponding ℓ1 error is uniformly bounded by 2/v, because the total-level Green mass ≤1/v and the limiting profile sums to 1/v.

For arbitrary initial (s,g), let τ0 first hit of phase0. Before τ0, expected visits to a target total N are bounded by E_g[τ0 1_{τ0≥N−s}] for N≥s, since each step changes total by exactly1. By (12) this is ≤C_η e^(ηR(g)) e^(−c_3(N−s)) (use a smaller exponential rate). After τ0 condition on its total s'=s+Δ, with |Δ|≤τ0 and s' divisible by k. The event τ0≤(N−s)/2 allows (17) with displacement≥(N−s)/2. On complement use the uniform 2/v error bound, and (12). Thus for arbitrary initial state,
  Σ_h |G((s,g),(N,h))− (k/v)ν_h 1_{|h|≡N mod k}|
    ≤ C_η e^(ηR(g)) e^(−c_4 (N−s)), N≥s,                    (18)
with arbitrary sufficiently small fixed η>0 and some c_4>0 depending on it. For N<s retain uniform 2/v bound. This is a full countable-state phase estimate, not solely convergence for finitely many h. State (N,h) denotes the unique integer coordinate vector l with total N and difference h, if residue compatible; otherwise Green entries defined zero.

## 5. Complete stationary asymptotics

Insert (18) into exact signed representation (9). For f support, total s≥−1 and R(g)≤Σ_i|l_i|≤s+2: the negative states in f have precisely one coordinate −1 and all others nonnegative, all positive source states nonnegative. Choose η smaller than ε/2 for the exponential weighted f moment after (7). For source terms s≤N/2, multiply (18) by |f(l)| and sum, obtaining C e^(−c_4 N/2) since Σ |f(l)|e^(ηR(g))<∞. For s>N/2 use uniform 2/v bound and the same exponential f moment, yielding C' e^(−εN/2). Interchange the absolute sums using these bounds (or the uniform 2/v bound alone). Hence
  Σ_h |q_N(h)−[f(Z^k)k/v]ν_h 1_{|h|≡N mod k}|=O(e^(−cN)).
Using (8) gives (2) exactly. Summing yields (3). Since each normalizing denominator tends to a positive limit and ν(H_j)=1/k, conditional TV error is exponential.

For each h, M=n,H=h corresponds to S=kn+|h|. Multiplying by ρ^(−kn) gives
  ρ^(−kn) Pπ(M=n,H=h)=ρ^|h| q_(kn+|h|)(h).
Group h by integer s=|h|; applying (2) to each total kn+s and bounding by its full ℓ1 error gives
  Σ_h ρ^|h| |q_(kn+|h|)(h)−kCν_h|
     ≤ A Σ_{s≥0} ρ^s e^(−c(kn+s)) = O(e^(−ckn)).
This proves (4) including all h simultaneously. Equations (5) follow by summation and a geometric series; conditional M profile has positive denominator kC Eνρ^|H|. Thus entire source c_h vector has known normalization and rigorous exponentially convergent summation, a strict strengthening of source pointwise and logarithmic marginal results. No general maximum-tail claim: its analog would require a stronger weighted moment of ν, not established here.

## 6. Exact finite-path series for all coefficients

The tilted phase cycle formula (15) is
  ν_h = E_0[Σ_{0≤t<τ}1{H_t=h}]/E_0 τ.
Both numerator vector and denominator admit finite truncations at time T. Since E_0 β^τ<∞, omitted occupation sum over all h is E_0(τ−T)_+=O(e^(−cT)), and denominator similarly. For each fixed T, all paths use a finite set of coordinates/difference states; their probabilities are explicit products of μ/r, ρμ_i/r and uniform tie factors. Thus the entire normalized shape is calculable to arbitrary accuracy by finite path enumeration with a model-dependent exponential truncation bound. This is an existence/convergence result, not a polynomial-time complexity guarantee.

The scalar C also has a regenerative finite-path expression using the *original* uniformized stable chain L, start all zero and return τ_orig>0. Its cycle is exponentially integrable: with R_orig=||l||_2, nonnegative coordinates, conditional squared drift is
  E Δ R_orig² ≤ (2/r)(λ min l−Σ_i μ_i l_i)+1
              ≤−c_5 R_orig+1,
because λ<μ and every μ_i>0 (write Σ μ_i l_i=μ min l+Σ μ_i(l_i−min l)). In fact (μ−λ)min l+μ_min Σ(l_i−min l)≥c Σ l_i for c=min((μ−λ)/k, μ_min)>0. Step norm difference ≤1 even with blocked services. The same concavity, exponential Lyapunov, and compact finite service-path attempt proof as §3 yields exponential first return τ_orig. Its cycle occupation formula gives
  C = E_0[Σ_{0≤t<τ_orig} ρ^(−S_t) Σ_i μ_i 1{L_i(t)=0}]
      /(μ E_0 τ_orig).                                    (19)
The numerator is finite by boundary moment Lemma3.5 and regenerative occupation. To show exponential truncation at T without claiming a new strong stationary moment, choose θ1>θ0=log ρ^(−1) as in §2. Let occupation measure on (time t,state l) be P_0(t<τ_orig,L_t=l), with total finite mass Eτ_orig. On idle boundary, its integral of exp(θ1 S) finite by stationary moment and cycle formula. Hölder with powers θ1/θ0 and its conjugate on the restriction to t≥T and idle states gives
  E_0 Σ_{T≤t<τ_orig} exp(θ0 S_t) 1{min L_t=0}
   ≤ [E_0 Σ_{0≤t<τ_orig} exp(θ1 S_t)1{min L_t=0}]^(θ0/θ1)
      [E_0(τ_orig−T)_+]^(1−θ0/θ1),
which is O(e^(−cT)). The idle rate factor bounded by μ. The denominator also converges exponentially; all finite path sums explicit, so (19) evaluates C by convergent finite computations. Constants in these asymptotic errors are model-dependent, and we do not claim a numerically certified universal rate independent of the input or a closed form for the source left invariant vector.

## Scope

The exact minimum and total tails, periodic shape, absolute c_h normalization and exponential TV rates hold for every fixed k≥2 with positive service rates and uniform shortest-queue tie choice under λ<Σ μ_i. Finite k=1 is ordinary M/M/1 and independently trivial; source Lemma3.5 denominator k−1 does not apply there. No different routing, dedicated arrival streams, simultaneous heavy-traffic limit, maximum or all mgf boundary classification is claimed. Prior mathematical dependence clearly source Lemma3.5 and classical regenerative arguments, source Doob phase identification already known. The proof here derives exponential accuracy by a signed Green identity, exact biased total drift, exponential return estimates, and a two-sided analytic renewal calculation. Independent cold reviews pending.
