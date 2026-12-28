# Exact point-to-point second-moment exponential rate for every positive Dirichlet environment and every interior direction

Internally audited companion to the exact 22,175-byte parent `Barraquand-Hartmann-LeDoussal-DirichletRWRE-AllInteriorTilts-Exact-SecondMomentPhase-EndpointFactorization-DefectiveSpaceTimeRenewal-20261229.md`. Two independent cold mathematical reviews passed, historical priority provisional. Source Barraquand–Hartmann–Le Doussal, arXiv:2607.20279v1 (2026), https://arxiv.org/html/2607.20279v1, especially §III–IV and Appendix B. Source studies second moment divergence and predicted KPZ growth; Eqs. (118), (132), (133) compute symmetric axial second-moment threshold and bounded-region moment formula; Remark B.2 already gives the rank-one transfer resolvent. Parent credits Sinai–Vargas–Comets and Yilmaz weak-disorder/space-time martingale priors. The distinction here is full exponential asymptotic of the actual normalized point probability second moment, including endpoint directions, all d≥1, not merely the growth of the point-to-line moment. Finite-dimensional convex duality and superadditivity are classical. Source and subsequent work should be checked before novelty claims; parent exact source ID and live WRS broad gates clear, broad indexed searches no matching theorem yet. No assertion on quenched free energies, typical fluctuations, actual strong-disorder boundary, or power law tails.

## 1. Model and theorem

Use all definitions from parent, but allow every integer d≥1. The original source directed simplex walk is represented in Z^d on each time slice by increments u_0=0, u_i=e_i, i≥1; the missing coordinate is time minus sum of the spatial coordinates. Thus no artificial lattice period is introduced, and endpoints x with nonnegative coordinates and sum≤n correspond exactly to integer direction counts a_i, Σa_i=n. Let ω_i at each site be iid Dirichlet vector with positive parameters α_i, A=Σα_i, p_i=α_i/A, c=A/(A+1), δ=1−c. For any fixed interior target direction v=(v_0,...,v_d) with v_i>0 and sum1, set q_i=v_i, and use weighted partition increments w_i=q_iω_i/p_i. Write Z_q(n,x) for point-to-point partition function from (0,0) to (n,x). It is not generally a transition probability, but E Z_q(n,x)=p_n^q(x) (ordinary q walk). For all attainable endpoints,
Z_q(n,x)/p_n^q(x)=P_ω(X_n=x)/E P_ω(X_n=x)
exactly by fixed direction counts. Let M_n(x)=E Z_q(n,x)^2.

For any positive probability vector a=(a_0,...,a_d), put
β(a)=c Σ_i a_i²/α_i, h(a)=β(a)−δ≥0.
Let G_a=Σ_{n≥0} P(D_n^a=0) for the difference of two iid a-increment walks, finite for d≥3 and infinite for d≤2. Its resolvent g_a(z)=Σ_{n≥0}P(D_n^a=0) z^n, |z|<1, equals
g_a(z)=(2π)^{-d}∫ [1−z |a_0+Σ_{i=1}^d a_i e^{iθ_i}|²]^{-1} dθ.
Then define the continuous nonnegative scalar pressure shift φ(a) as follows:
if h(a)≤c/G_a (using 1/∞=0), set φ(a)=0;
otherwise there is a unique ζ(a)∈(0,1) satisfying
c[1−1/g_a(ζ)]+β(a) ζ=1,                                    (1)
and set φ(a)=−log ζ(a).

For t∈R^d write t_0=0, t_i=t·u_i=t_i (i≥1), C_q(t)=Σ_i q_i e^{t_i/2}, and q_i(t)=q_i e^{t_i/2}/C_q(t). Let x_n be any attainable endpoints with x_n/n→(q_1,...,q_d)=μ_q. Then
lim_{n→∞} (1/n) log E[(P_ω(X_n=x_n)/E P_ω(X_n=x_n))²]
= J(q):= inf_{t∈R^d}{ 2log C_q(t)−t·μ_q+φ(q(t)) }.          (2)
The infimum is attained at a finite t. In particular,
J(q)>0  iff  h(q)>c/G_q.                                     (3)
Hence for every d≥3 the exact onset of positive exponential growth of the second moment equals the previously identified L² threshold, with zero exponential rate at equality (parent shows divergence of point-to-point second moment at equality in d≥3). For d≤2, G_q=∞, h(q)>0 iff q≠p, so every atypical interior direction has positive exponential second-moment growth; the typical direction has zero exponential rate. The theorem is for normalized annealed moments of quenched endpoint probabilities, not the quenched exponential rate.

Moreover (2) is an actually computable reduction to d-dimensional finite convex minimization of the explicitly known point-to-line return pressure, with the scalar equation (1). The objective is convex as shown below, not assumed from direct inspection of φ. No differentiability or unique saddle claim.

## 2. Pressure at tilted space-time meetings (all d)

Consider the annealed two-copy weighted kernel at a fixed interior a. At distinct sites pair increment probabilities are a_i a_j; at a shared site, Dirichlet expectation multiplies those by c(1+1_{i=j}/α_i). On differences, kernel M^a agrees with ordinary difference transition T^a off zero and at zero equals c T^a(0,y)+β(a) 1_{y=0}. Let K_a(n,x) be the positive first-return meeting kernel as in the parent: starting shared, meeting first at common (n,x), with annealed pair weights. For n>1 the first departure must split paths and carries exactly c, all later departures off diagonal until return carry 1. At n=1 include extra β(a). Consequently its scalar-time generating function
k_a(z):=Σ_{n≥1,x}K_a(n,x)z^n=c(1−1/g_a(z))+β(a)z.
It is analytic on |z|<1 (power series of finite positive kernel masses bounded by a constant), and total mass r_a= c(1−1/G_a)+β(a)=1+h(a)−c/G_a. Also k_1>0. The annealed positive pair endpoint diagonal decomposes over all successive meetings, so
m_n(a):=Σ_x E Z_a(n,x)^2
= Σ_{j≥1,x}K_a^{*j}(n,x), (n>0), m_0=1,
Σ_{n≥0}m_n(a) z^n=1/(1−k_a(z)).
All these are exact formal coefficient identities and do not require transience; they cover recurrent d=1,2 with G=∞. Difference recurrence for d≤2 and transience in d≥3 follow from Fourier LLT a_n~ const n^{-d/2}: support includes 0 and ±unit vectors, no periodic factor; Σ_cov positive definite because a_i>0.

If r_a≤1, K_a has total mass≤1, so its renewal coefficient m_n(a)≤1: realize each step of the positive scalar renewal law with missing mass as killing, and at most one cumulative renewal time can equal n. Jensen gives m_n(a)≥Σ_x p_n^a(x)^2=P(D_n^a=0)≥C_a n^{-d/2}, so n^{-1} log m_n(a)→0 for all d. If r_a>1, k_a(z) increases strictly from 0 to r_a on [0,1]; unique ζ∈(0,1), derivative positive and finite. On |z|=ζ, equality in triangle inequality with positive real k_a(z)=1 forces z=ζ because k_1>0; and |z|<ζ impossible. Choose a slightly larger radius R∈(ζ,1) on which no other zero of 1−k exists in disk. Subtracting the simple-pole term yields by analytic coefficient bound
m_n(a)=[ζ k_a'(ζ)]^{-1} ζ^{-n}+O(R^{-n}).
Thus n^{-1}log m_n(a)→φ(a) for every d≥1.

Continuity: for a in compact subset of simplex interior, g_a(z) continuous jointly for |z|<1, and G_a continuous if d≥3 by uniform return LLT bound. In d≤2, G=∞ uniformly in meaning of value. Therefore r_a continuous (with 1/G=0 there). Where r>1 equation (1) and strictly positive derivative give continuous ζ. At boundary r→1, ζ→1: any limiting ζ≤1−ε would solve k_a(ζ)=1 by continuity, impossible for r_a≤1 (strict increase up to 1). At r<1 shift locally zero. This proves φ continuous everywhere interior.

For fixed q, t and any endpoint x at time n, the path's increments give deterministic weight change:
Z_q(n,x)e^{t·x/2}= C_q(t)^n Z_{q(t)}(n,x).
Therefore
Σ_x M_n(x)e^{t·x}= C_q(t)^{2n} m_n(q(t)).
The limiting log-Laplace pressure is
Λ_q(t)=lim_n n^{-1}log Σ_x M_n(x)e^{t·x}
       =2log C_q(t)+φ(q(t)).                                  (4)
Since each finite log-Laplace function is convex in t, Λ is finite convex.

## 3. Exact local convex duality (no Gärtner–Ellis differentiability assumption)

We prove the local asymptotic independently of pressure regularity. Let λ=(λ_0,...,λ_d) integer nonnegative vector with |λ|>0, x(λ)=(λ_1,...,λ_d) and n=|λ|. Set F(λ)=log M_n(x(λ)); F(0)=0. Each coefficient is positive since every prescribed sequence of increments has positive expected squared path probability. For two nonnegative count vectors λ,η, restricting both weighted paths to meet at spatial point x(λ) at intermediate time |λ| gives in each environment
Z_q(|λ|+|η|,x(λ)+x(η))≥Z_q(|λ|,x(λ)) Z_{|λ|,|λ|+|η|}(x(λ),x(λ)+x(η)).
All path weights positive; after squaring and taking expectations, the two blocks use disjoint independent environment time layers and translation invariance gives
F(λ+η)≥F(λ)+F(η).                                            (5)
Choose constants b_-≤0≤b_+ with b_-|λ|≤F(λ)≤b_+|λ| uniformly all vectors: lower by superadditive repeated single-step counts, b_-≤min_i log E w_i²; upper by deterministic bound Z≤(d+1)^n max_i(q_i/p_i)^n, so F≤2n log((d+1) max q_i/p_i). Increase bounds if desired.

On compact simplex Δ_d (in all d+1 barycentric coordinates) define H to be the closed convex hull of the union of vertical finite intervals
{(λ/|λ|,s): b_-≤s≤F(λ)/|λ|}, λ≠0.
This is a compact convex subset of Δ_d×[b_-,b_+]; the lower-bound interval is nonempty, every vertex of simplex represented, and the projection onto Δ_d is entire simplex because convex mixtures of unit-count vectors represent all points. Define f(v)=max{s:(v,s)∈H}. It is finite concave and upper semicontinuous by compactness and convexity, hence continuous on relative interior of Δ_d. All coefficients obey F(λ)/|λ|≤f(λ/|λ|).

Claim: for **every** sequence λ_n of count vectors with |λ_n|=n and λ_n/n→v interior,
F(λ_n)/n→f(v).                                              (6)
Upper from continuity. For lower fix ε>0 small and v_min=min_i v_i>0. By definition of closed convex hull, choose finitely many nonzero fixed count vectors λ^j and real weights θ_j≥0 sum1, such that v' =Σ θ_j λ^j/|λ^j| satisfies |v'−v|_∞≤ε v_min/4, and Σ θ_j F(λ^j)/|λ^j|≥f(v)−ε. This follows by approximating (v,f(v)) by actual finite convex mixtures of allowed intervals and replacing vertical coordinates by corresponding top F/|λ| values. Define multiplicities N_j(n)=floor((1−ε)n θ_j/|λ^j|). Sum of block vectors L_n=Σ N_j λ^j obeys coordinatewise
L_n/n ≤(1−ε)v'_i ≤ v_i−(3/4)ε v_min
for ε∈(0,1), so L_n≤λ_n coordinatewise eventually. Its size differs from (1−ε)n by O_ε(1); leftover nonnegative integer counts R_n=λ_n−L_n sum ε n+O_ε(1), realizable using single increments. By (5) and linear lower bound,
liminf F(λ_n)/n≥ (1−ε) Σ θ_j F(λ^j)/|λ^j|+ ε b_- ≥(1−ε)(f(v)−ε)+ε b_-.
Let ε↓0. This proves (6), including arbitrary approaches to v interior at arbitrary rates. The use of actual integer blocks and nonnegative leftover counts avoids any unproved periodic or rational-direction approximation assertion.

Pressure (4) is the support functional of f:
Λ_q(t)= max_{v∈Δ_d} (f(v)+t·v_{1:d}).                        (7)
Upper: each coefficient term ≤exp n times maximum; number attainable endpoint counts is binom(n+d,d)=exp(o(n)). Lower: choose a sequence of endpoints tending to any fixed interior v, and use (6) on one term. Boundary values cannot increase the supremum beyond interior supremum by concavity of f: approach a boundary point from any interior point along a segment, f liminf at least its boundary value; hence (7). Since f is finite upper semicontinuous concave on compact simplex, it has a supergradient at every interior v (standard supporting hyperplane to concave graph, equivalently convex subgradient theorem on open full-dimensional domain after removing v_0). This gives
f(v)= inf_t [Λ_q(t)−t·v_{1:d}]                               (8)
at all interior v, with a finite minimizing t (negative of supergradient). This proves exact local duality without relying on a differentiable pressure or asymptotic exposed points. It remains valid at nondifferentiable critical regimes.

Finally for x_n/n→μ_q, ordinary multinomial probabilities p_n^q(x_n) have n^{-1} log→0. For example Stirling yields −Σ_i v_i^(n) log(v_i^(n)/q_i)+o(1), where v^(n) are empirical counts per n and eventually positive; KL→0. Thus the normalized moment log-rate equals f(q), (8) is precisely (2).

## 4. Exact sign of rate

By Jensen M_n(x)≥(p_n^q(x))², so J≥0. Equivalently every term in (2) is nonnegative: B(t):=2log C_q(t)−t·μ_q≥0 by Jensen, with equality only if all t_i including t_0=0 equal, hence only t=0. Also φ≥0. If r_q≤1, φ(q)=0 and at t=0 the objective is zero. If r_q>1, objective at t=0 strictly positive (φ(q)>0). As infimum is attained finite by (8), no zero can exist elsewhere because B(t)>0 for t≠0. Hence inf positive. Alternative direct compactness: for |t|→∞, max_i t_i−Σq_i t_i≥(min q_i)(max_i t_i−min_i t_i)≥c_q |t|, and 2log C_q(t)≥max_i t_i+2log min q; thus B coercive and continuous. Continuity of φ established above. This confirms (3) even without the supporting-plane attainment argument.

No false relation with quenched strong disorder follows. The result is purely about annealed squared endpoint densities. A divergence of their second moment can coexist with nondegenerate weak-disorder limiting laws of infinite variance, and the actual threshold for that phase may differ from (3). At hG=c in d≥3 the exact exponential rate is zero; the parent proves moment divergence and point-to-line polynomial orders, but no sharp critical *point-to-point* polynomial order is asserted here.

End.