# Exact stability of the second-bottleneck feedback tandem for eventually periodic arrival rates

26 December 2026. Two independent cold internal mathematical and primary-source audits passed. Frozen exact audit source SHA256: 02e1ced323de6082b8e98fe473358e4d0d77eb302e600c98546b7a1e899cd3f1. Priority remains provisional; no outside peer review or complete Lean proof claimed.

## Source and prior

L. Leskelä, *Stabilization of an overloaded queueing network using measurement-based admission control*, Journal of Applied Probability 43(1), 231–244 (2006), DOI 10.1239/jap/1143936256, https://arxiv.org/pdf/0708.2739v1. The actual model is the continuous-time tandem with state (X1,X2) in the nonnegative integer quadrant, arrival into node 1 at rate λ(X2), transfer from 1 to 2 at rate μ1 when X1>0, and departure from node 2 at rate μ2 when X2>0. The section 5 question concerns stability for an input rate function without a limit when node 2 is the bottleneck. “Diverging” there means lack of convergence, not necessarily tending to infinity. Section 3.3, equations (12)–(13), discusses the μ1→∞ comparison and an alternating rate example leaving a stability gap. The present theorem covers eventual finite periods, not all nonconvergent rate functions.

Credit Toshihisa Ozawa, *Stability condition of a two-dimensional QBD process and its application to estimation of efficiency for two-queue models*, arXiv:1808.06319, Theorem 2.1(iii),(iv), Assumptions 2.1–2.3, and equations (2.6),(2.11), https://arxiv.org/pdf/1808.06319. Its strict drift classifications and standard matrix-geometric boundary-chain formulas apply directly after blocking X2 into periods. Remark 2.2(c) explicitly leaves the zero-induced-drift case outside the strict sign classifications and anticipates null recurrence. Our new argument closes the positive-recurrence question in this equality case for the present model only. It does not establish Ozawa’s general conjectural recurrence type. Ozawa arXiv:1208.3043 is related earlier multidimensional background. Leskelä–Resing (2007), https://alexandria.tue.nl/openaccess/Metis208472.pdf, treats a cutoff threshold and censored process, not the periodic equality problem. Searches on the original source, alternating/periodic tandem feedback and critical two-dimensional QBD drift did not locate an exact answer of the scope below; this is provisional, not an exhaustive priority guarantee.

Internal gate: live default-branch code search in blakestone-x/math for exact 0708.2739 gave zero. Keyword hits for Leskela periodic tandem were archive index excerpts referring to an unrelated nonmonotone temporal ordering theorem, D’Auria tandem and Pinsky periodic subsequences, not this source.

## Theorem

Assume 0<μ2<μ1, λ(0)>0, all rates finite and nonnegative, and for some p≥1 and N0, λ(n)=a_(n mod p) for n≥N0. Assume at least one a_r>0. In particular the theorem covers every strictly positive finite period. Write abar=p^(-1) sum_r a_r.

If abar≥μ1, the tandem is transient. Otherwise define the induced chain Z=(I,R) on N_0 × Z/p by the following labeled transitions:
- (i,r)→(i+1,r) at rate a_r;
- (i,r)→(i−1,r+1) at rate μ1 if i>0;
- (i,r)→(i,r−1) at rate μ2, including i=0.
Phase indices are cyclic. For p=1, transitions not changing state are omitted from its generator but retained as labeled clocks for additive displacements. This chain is irreducible and positive recurrent. Write π for its unique invariant law and
b = μ1 π(I>0) = sum_(i,r) π(i,r) a_r.

Then the original tandem is positive recurrent if and only if b<μ2. For b>μ2 it is transient. For b=μ2 it is not positive recurrent; no null-versus-transient assertion is made here. Consequently the criterion for stability is exact and depends only on the eventual period, independently of the finite initial prefix under the stated irreducibility condition.

Moreover, for fixed μ2 and fixed a_r, as μ1→∞, b tends to the throughput b∞ of the finite periodic birth-death phase chain with upward rates a_r and downward rate μ2. The sign of b∞−μ2 equals the sign of product_r a_r−μ2^p. Thus if geometric mean(a_r)<μ2 the original tandem is stable for every sufficiently large μ1, whereas if it is greater than μ2 it is transient for every sufficiently large μ1. In the exact product-equality case, the finite-μ1 criterion above still decides positive recurrence; the limiting argument does not by itself decide the eventual sign.

## 1. Irreducibility and strict drift cases (prior QBD theorem)

The original chain is nonexplosive because eventual periodicity and a finite prefix bound every rate. From any state one can drain both coordinates through finitely many transfers and departures, each having positive probability to be the next selected jump. From (0,0) one can first make i+j arrivals while X2=0, then j transfers, to reach (i,j). This proves irreducibility even if some λ(n)=0.

Choose N a positive multiple of p at least N0. Set first QBD level L1=X1, second level L2=0 for X2<N and L2=1+floor((X2−N)/p) otherwise. On L2=0 take X2 itself as a finite phase; on other levels take r=(X2−N) mod p. Transitions are skip-free in each level, with a finite interior phase and finite phases on each face. Boundary matrices for crossing level 0↔1 are allowed to differ from their interior counterparts, as in Ozawa's QBD setup. Use uniformization at a rate Λ>max_n λ(n)+μ1+μ2.

In the interior, R has forward service-1 clock μ1 and backward service-2 clock μ2. Its invariant distribution is uniform (for p=1 a single state). Hence per unit physical time the first and second level drifts are abar−μ1 and (μ1−μ2)/p respectively. Dividing both by Λ gives the actual one-step drifts in Ozawa's discrete chain, without affecting signs. The factor 1/p in the second drift can also be obtained by writing X2 as pL2 plus a bounded phase offset and using stationarity of R.

All induced chains are irreducible: the finite phase chain is a cycle; at high L1 the physical X2 chain is a reflected birth-death chain with upward μ1 and downward μ2; at high L2 the induced (I,R) chain is the chain in the theorem. For the latter, service-2 steps freely rotate phases, service-1 steps can reduce I, and at at least one phase arrivals can increase I arbitrarily. Thus all states communicate. All the unique-accessible-class assumptions of Ozawa hold, with countably infinite classes for the one-dimensional induced chains. In particular the high-L2 induced chain is positive recurrent if abar<μ1 (negative level drift for a finite-phase irreducible QBD). A direct exponential Lyapunov proof is also provided below.

If abar≥μ1, Ozawa Theorem 2.1(iv) applies because the interior second drift is strictly positive and the first nonnegative, giving transience. If abar<μ1, the induced high-L2 stationary drift of the physical second coordinate is μ1 π(I>0)−μ2. The induced stationary QBD second-level drift is exactly this divided by pΛ: the bounded phase offset has zero stationary mean change. The first sign case of Theorem 2.1(iii) gives positive recurrence for b<μ2, its opposite strict-sign case gives transience for b>μ2. These are applications of the prior theorem, not a new general QBD stability test.

The equality b=sum π(i,r)a_r follows by balancing I in stationarity; the exponential moment estimates of the next section in particular justify integrability, or one may first use bounded truncations and dominated convergence of the bounded generator increments.

## 2. Regression-time exponential tails

For clarity, continue with the same uniformization rate Λ. Let S+ and S− be phase shift matrices acting on column functions (S+v)_r=v_(r+1) and (S−v)_r=v_(r−1). For real θ near zero define
F(θ)=diag(a_r(e^θ−1)) + μ1(e^(−θ)S+−Id) + μ2(S−−Id).
For i≥1, the generator on W(i,r)=e^(θi)v_r is e^(θi)(F(θ)v)_r. The cyclic Metzler matrix F(0) is irreducible for p>1, with simple largest real eigenvalue 0 and right and normalized left eigenvectors 1 and uniform respectively; the same statements for p=1 reduce to scalar identities. By finite-dimensional perturbation and positivity, for small positive θ there is a strictly positive eigenvector v and real eigenvalue κ(θ) continuing this simple eigenvalue. Differentiation at zero gives κ'(0)=abar−μ1<0. Fix θ>0 so κ<0 and ρ=1+κ/Λ∈(0,1).

Thus the actual uniformized chain satisfies PW=ρW for i≥1. Let τ be its first hit of I=0. The stopped nonnegative process ρ^(−(n∧τ))W(Z_(n∧τ)) has constant expectation equal to the starting W for each finite n. Since W is bounded below by vmin>0, Fatou yields E ρ^(−τ)≤W(start)/vmin (and τ finite almost surely). This gives an exponential moment uniformly over finite sets of starting states.

At any state (0,r), a sequence of at most p−1 service-2 steps reaches (0,0). For p>1 there is thus a uniform probability ε>0 of hitting (0,0) within p uniformized steps. For p=1 it is already hit. Make attempts from I=0: run at most p steps, stopping if successful; on failure I≤p, then wait until I=0 again and retry. The waiting time has an exponential moment uniformly over the finitely many possible failure states, by the preceding estimate. For θ'↓0, the expected exponential factor in one failed attempt converges uniformly over all starting phases to its failure probability, at most 1−ε. For some θ'>0 it is at most 1−ε/2. The expected exponential factor on a successful attempt is bounded by e^(pθ'). Successive conditioning and the geometric series give a finite exponential moment of the total hitting time of (0,0). From any finite start first wait for I=0. In particular the first return to (0,0) after at least one uniformized step has an exponential moment: after that step I≤1 and there are only finitely many possible phases. This provides an independent direct proof of positive recurrence of the induced chain.

## 3. Critical equality: killed regeneration argument

Suppose b=μ2 and abar<μ1. Unreflect the second physical coordinate and write it Y∈Z measured relative to N. The lifted uniformized chain has state (I,Y), arrival intensity a_(Y mod p), service-1 transition (i,y)→(i−1,y+1) when i>0, service-2 transition (i,y)→(i,y−1) everywhere, and dummy steps. Its projection to (I,R=Y mod p) is exactly the induced chain above. For Y>0 it agrees with the original tandem under X2=N+Y, up to and including the first hit of Y≤0.

At returns of (I,R) to (0,0) after at least one step, translation invariance in Y by p and the strong Markov property give iid cycle paths measured relative to their entering height. Denote a cycle length by L≥1 and the endpoint increment by Δ. The preceding section gives E exp(cL)<∞ for some c>0. Each step changes Y by at most one, so |Δ|≤L. Renewal reward for the positive recurrent projected chain gives
E Δ = E L × (μ1 π(I>0)−μ2)/Λ = 0.
Here the per-step reward has the indicated conditional mean, and cycle occupation expectations normalized by E L equal π; this also accounts for the labeled service-2 steps when p=1. There is an atom Δ=−p of positive probability: starting (0,0), take p consecutive service-2 steps, which makes the first return after p steps. This holds for p=1 as well. In particular the cycle increment is nonconstant and the mean zero is not degenerate.

Starting at a positive multiple y of p, reveal one full unrestricted cycle. If its actual path ever reaches height ≤0, kill it at that crossing and assign cemetery value zero. Otherwise its next height is y+Δ. These killed transitions exactly represent the regeneration skeleton until crossing the boundary. Fix 0<a<min(1,c/4) and define a globally convex, strictly increasing, 1-Lipschitz function f by f(x)=x+exp(−ax) for x≥0, extended linearly by its tangent 1+(1−a)x for x<0.

For y≥p, convexity gives f(y+Δ)−f(y)−f'(y)Δ≥0. On the atom Δ=−p this residual is exp(−ay)(exp(ap)−1−ap), strictly positive. Taking expectations and using EΔ=0 gives
E[f(y+Δ)−f(y)] ≥ C exp(−ay)
with fixed C>0. A killed cycle must have L≥y. Since [f(y+Δ)]_+≤1+y+L, its lost positive expected contribution is at most
E[(1+y+L)1_(L≥y)] ≤ C'(1+y) exp(−c y/2).
The last inequality follows from E exp(cL)<∞, including its L-weighted c/2 moment. Assigning cemetery value zero can only increase the result when f(y+Δ)<0. Since a<c/2, for every sufficiently large y the killed transition has nonnegative expected change in f.

Fix a finite B≥p beyond which this inequality always holds. Stop the killed skeleton on a kill, or on a safe endpoint below B. From initial multiple y0>B the terminal f value is at most f(B), or zero. On safe steps the absolute change in f is at most L; on a kill it is at most f(y)≤1+y. Thus conditional expected absolute increment before stop is uniformly bounded by E L+sup_(y≥B)(1+y)P(L≥y)<∞.

If the number J of cycles until stopping had finite expectation, the sum of absolute stopped increments would have finite expectation by iterated conditioning and that uniform bound. Consequently summing the conditional nonnegative drifts up to J∧m and passing by dominated convergence would yield E f(terminal)≥f(y0)>f(B), contradiction. Hence E J=∞. This proof does not substitute an endpoint-only hitting event for the within-cycle crossing; the exponential error controls precisely the path killing.

If the original irreducible uniformized chain were positive recurrent, it would have finite expected hitting time of (0,0) starting from (0,N+y0). In particular its expected time to X2≤N would be finite. Couple to the lift until this first crossing. The stopped cycle count J is no larger than that number of uniformized steps: all completed cycles have length at least one, and the final partially seen killed cycle accounts for at least one further step. A prior safe endpoint below B can only shorten the count. This contradicts E J=∞. Positive recurrence in continuous time and at this constant uniformization rate are equivalent (the invariant laws agree, and the irreducible countable chain has finite expected returns exactly when the invariant probability exists). Thus b=μ2 is not stable. This settles the missing equality for the stated tandem model, without inferring whether it is null recurrent or transient.

## 4. Exact finite-matrix characterization

For abar<μ1, in row convention let A+=diag(a_r), A−=μ1S+, A0=μ2S−−diag(a_r+μ1+μ2), and B0=μ2S−−diag(a_r+μ2). These are continuous-time level blocks. The standard matrix-geometric QBD theorem gives the minimal nonnegative matrix M solving
A+ + M A0 + M² A− = 0,
with spectral radius M<1, stationary row vectors π_i=π_0 M^i, and
π_0(B0+M A−)=0,  π_0(Id−M)^(−1)1=1.
The formula remains applicable to p=1: the phase service-2 term cancels its own diagonal rate. For p=2 the two phase shifts coincide as phase maps but remain different labeled physical transitions.

The criterion b=μ1(1−π_0 1)<μ2 is therefore an exact finite-dimensional matrix characterization. The minimal matrix solution and normalization, not an arbitrary solution of the quadratic, are intended. No numerical decision guarantee for arbitrary exact real rate inputs is asserted.

## 5. Fast first server

For fixed period and μ2, take μ1→∞, so eventually abar<μ1. The stationary flow balance gives π(I>0)=b/μ1≤amax/μ1. Introduce Q=(I+R) mod p. Service 1 leaves Q unchanged; arrivals advance Q by one at rate a_R; service 2 decreases Q by one at rate μ2 even when I=0. For any finite phase test function g, stationarity gives
0 = E[a_R(g(Q+1)−g(Q)) + μ2(g(Q−1)−g(Q))].
Replacing a_R by a_Q incurs error bounded by 4 amax ||g||∞ π(I>0), tending to zero. The Q-law lives in a finite simplex, so all subsequential limits are stationary for the finite cyclic chain with forward rates a_q and backward μ2. It is irreducible even with zero upward rates because the backward rate is positive, and has a unique invariant ν. Therefore Q converges in law to ν. Also E a_R−E a_Q→0, proving b→b∞=sum_q ν_q a_q.

For p≥2, stationarity is conservation of the labeled current j=ν_q a_q−ν_(q+1) μ2, independent of q (including p=2 where there are parallel directed channels). Sum over q gives b∞−μ2=pj. When j>0, multiplying all inequalities ν_q a_q>ν_(q+1) μ2 and canceling strictly positive ν gives product a_q>μ2^p. When j<0, the reverse strict inequalities give product a_q<μ2^p; when j=0 the products are equal. These three exhaustive cases establish sign equivalence. For p=1 the same equivalence is immediate, as b∞=a_0.

The strict sign of b∞−μ2 persists for all sufficiently large μ1 by convergence. This gives exactly the claimed asymptotic geometric-mean test. For p=2, positive alternating a,b, the threshold is sqrt(ab), not an arithmetic average; the finite-μ1 stability criterion handles all crossover values and the critical equality separately.

## Scope

All claims concern the precise countable-state feedback tandem of the original source with strictly slower second server, eventual finite period, and the irreducibility assumptions above. No result for arbitrary aperiodic/nonconvergent feedback, identically zero tail, equal or faster second server, general critical QBD recurrence type, queue-length tail asymptotics or an accepted external solution is asserted. The strict drift theorem and rate-matrix machinery are prior; the explicit killed-cycle argument excluding positive recurrence at zero induced drift and the exact fast-server periodic threshold are the distinct contributions that passed two internal cold mathematical and source audits.
