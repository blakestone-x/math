# Sparse quenched induced-edge local limit beyond the logarithmic range: a read-L star-neighborhood Fourier argument to average degree n^(1/4−ε)

26 Dec 2026 UTC. Internally independently audited addendum consolidating the bounded average-degree theorem and the induced-matching polynomial-degree addendum; do not count these independently as unrelated conjecture resolutions. Source Balister–Powierski–Scott–Tan arXiv:2503.23164 §1.1 asks for sparse analogues of dense quenched induced-edge LLT. This covers a polynomial sparsity range including graphs with no isolated vertices, not the full sparse range. Prior source and predecessor audits credited. Two independent mathematical audits passed on exact frozen 17,911-byte source SHA4e93a0d0db15fa948a4351b563686c6d87251b0cf9933a69ca6fd206f74f73b7. No formalization, external verification or settled priority.

## Theorem

Fix 0<β<1/4. Let G_n be G(n,M_n), with deterministic M_n→∞ and c_n=2M_n/n≤C n^β for fixed C, or G(n,p_n) with n²p_n→∞ and (n−1)p_n≤C n^β. Let M=e(G_n), integers k_n/n→α∈(0,1), and conditionally given G_n choose uniform k_n-subset of vertices. T counts its induced edges, μ_G=M(k_n)_2/(n)_2, b=α²(1−α²). Then uniformly in z∈Z, in probability over G_n,
  sup_z |√M Pr_G(T=z)−φ_b((z−μ_G)/√M)|→0,
where φ_b is centered Gaussian density of variance b. Conditional variance/M→b and centered scaled conditional distribution tends weakly to N(0,b) in probability. This extends the bounded-degree-mean and n^(1/12−ε) induced-matching predecessor by a different Fourier damping argument. Graph sequences with mean bounded are handled by the previous proof; here prove c=c_n→∞ as needed by subsequences.

## 1. Deterministic centered and sheared variables

For a deterministic simple graph G on n vertices with M edges, c=2M/n, degrees d_v, maximum degree Δ, wedge count w=Σ_v binom(d_v,2), and I isolated vertices, assume along a sequence
  c→∞, c≤C n^β,   w/M−c→0,
  max_v |d_v−c|≤C_1(√(c log n)+log n),   I≤n/2
eventually. Constants fixed. We will prove the theorem deterministically on all such sequences, using random graph estimates later.

Set p=k_n/n, X_v iid Bernoulli(p), ξ_v=X_v−p, U=Σ X_v, V=Σ_{uv∈E}X_uX_v. Given U=k_n, V has exactly law T. Define
  A=(U−pn)/√n,
  B=(V−p²M−pc(U−pn))/√M.
The identity
  √M B=Σ_{uv∈E} ξ_u ξ_v + pΣ_v(d_v−c)ξ_v
is exact by expansion and c=2M/n. In particular residual subtraction removes coherent first-order degree mean. The covariance of A,B is exactly zero from Cov(U,V)=2M p²(1−p), Var(U)=n p(1−p). Var(A)=p(1−p), and
  Var(B)=p²(1−p²)+2(w/M−c)p³(1−p)→b,
using Var(V)=Mp²(1−p²)+2wp³(1−p). Thus covariance matrix tends diagonal positive definite Σ=diag(α(1−α),b). Absolute difference w/M−c→0 is essential when c grows.

Let ψ(s,t)=E exp(i[sU+tV]) for (s,t)∈[-π,π]², and Ψ(u,v)=E exp(i[uA+vB]). Transform
  u=√n(s+pc t), v=√M t,
so characteristic moduli equal. The image D_n of fundamental rectangle under this linear shear has area 4π²√(nM), contains every fixed compact set eventually since c/n→0; inverse s=u/√n−pc v/√M, t=v/√M. Centering affects only unit-modulus phases.

## 2. Analytic central estimate via dependency cumulants

Take real u,v, h=|u|+|v|. Scalar uA+vB is sum of n vertex terms [(u/√n)+v p(d_v−c)/√M]ξ_v and M edge terms (v/√M)ξ_uξ_v. Each is centered (distinct endpoints), with absolute bound a≤C_2 h log n/√n since c≥1 and degree deviation as assumed. There are N=n+M=O(n^{1+β}) terms, dependency graph obtained by intersecting underlying Bernoulli supports has maximum degree D≤2(Δ+1)=O(n^β) since c≤Cn^β and log n=o(n^β).

Crucially the sum of individual second moments S2=Σ_i E Z_i² is O(h²), not O(Na²). Edge terms contribute at most M(v²/M)=v². Vertex terms contribute at most C[u²+(v²/M)Σ_v(d_v−c)²], using (a+b)²≤2(a²+b²). But
 Σ_v(d_v−c)²=2w+2M−nc²=2M(1+w/M−c)=O(M)
exactly. Hence S2≤C h².

Use Janisch–Lehéricy, *Berry–Esseen-Type Estimates for Random Variables with a Sparse Dependency Graph*, J Theor Probab 37 (2024) 3627–3653, DOI 10.1007/s10959-024-01363-z, Lemma 5.1 (published version; preprint numbering may be Lemma 6.1), bound with δ=2, all truncations inactive at L=a. For a sum Z of centered bounded terms |Z_i|≤a and dependency degree D, with S2=Σ E|Z_i|², it yields
  |κ_j(Z)|≤ j^(j−2) (2(D+1))^(j−1) a^(j−2) S2, j≥3.
In case h=0 the estimate is trivial; otherwise use positive a as upper bound. This refines the classical Féray–Méliot–Nikeghbali bound (their Theorem 9.8 corresponds to δ=1) and is essential to the 1/4 exponent with even-cumulant control. Published Lemma 5.1, equation (16), was directly verified at https://link.springer.com/article/10.1007/s10959-024-01363-z . Since j^(j−2)/j!≤e^j, if 2e(D+1)a<1/2,
  Σ_{j≥3}|κ_j(Z)|/j! ≤ C (D+1)^2 a S2.
The cumulant series converges absolutely on a complex disk of radius >1 under this condition. The exponential of that series equals the entire mgf there: equality holds near zero by definition of cumulants and extends by the identity theorem. Thus the logarithmic series evaluates characteristic function at i without any illicit assumption of nonvanishing. For centered Z, Ψ=exp(−Var(Z)/2 + R_Z), |R_Z|≤C (D+1)^2 a S2.

For the modulus, odd cumulants do not contribute to the real part: all κ_j(Z) real and i^j purely imaginary for odd j. Summing the geometric bound starting at j=4, the real remainder obeys |Re R_Z|≤C (D+1)^3 a² S2. Choose exponent r with β/2<r<1/2−3β/2, possible for β<1/4. Set R=n^r. Uniform h≤R, Da=O(n^(β+r−1/2) log n)=o(1), and
  |Re R_Z|≤C n^(−1+3β)(log n)^2 h⁴=o(h²)
uniformly. Covariance gives Var(Z)≥c_2 (u²+v²) eventually. Therefore |Ψ(u,v)|≤exp(−c_3(u²+v²)) uniformly on h≤R. At every fixed u,v the full (complex) third-and-higher cumulant error is O(n^(−1/2+2β)(log n) h³)→0 since β<1/4. This pointwise bound controls the phase as well as modulus, so
  Ψ(u,v)→exp(−(α(1−α)u²+bv²)/2).
No bounded mean-degree assumption in this central estimate.

## 3. Star-neighborhood Fourier damping without isolated components

Greedily choose Q⊆ nonisolated vertices with pairwise graph distance≥3 (distinct components count infinite distance), removing all vertices within distance2 of each chosen vertex. Each removal eliminates at most 1+Δ² vertices. Thus |Q|≥(n−I)/(1+Δ²)≥n/[2(1+Δ²)]. Q is independent and open neighbor sets N(v), v∈Q, pairwise disjoint, entirely outside Q.

Condition on all Bernoulli variables outside Q. There are no edges internal to Q, so contributions of X_v to sU+tV are precisely X_v(s+t Y_v), with Y_v=Σ_{w∈N(v)} X_w. Outside-only phase factor modulus one. Hence, by triangle inequality then independence of the disjoint neighbor Bernoulli families,
  |ψ(s,t)|≤ E∏_{v∈Q}|1−p+p e^{i(s+tY_v)}|
           =∏_{v∈Q} E |1−p+p e^{i(s+tY_v)}|
           ≤ exp[−C_3 Σ_{v∈Q} E(1−cos(s+tY_v))].
Here Y_v~Bin(d_v,p), and sqrt(1−2p(1−p)(1−cos θ))≤1−p(1−p)(1−cos θ) and p bounded strictly inside (0,1). This argument does not assume the outside graph or its phase independent of Y_v: the outside phase was removed in modulus before integration.

Write ℓ(θ)=distance to 2πZ, so ℓ(s)=|s|, ℓ(t)=|t| on fundamental rectangle. Let d_v≥1. Split one neighbor as Y_v=H+X with H independent of Bernoulli X. For every H, the two possible phases differ by t; ℓ(t)≤ℓ(s+tH)+ℓ(s+tH+t). Averaging over X with both probabilities uniformly positive shows E ℓ(s+tY_v)^2≥C_4 |t|². On the other hand |s|≤ℓ(s+tY_v)+d_v |t| by torus triangle inequality. Squaring and using the previous bound yields
  E ℓ(s+tY_v)^2≥C_5 (s²+t²)/(1+Δ²).
Since 1−cos θ≥Cℓ(θ)^2, uniform crude damping
  |ψ(s,t)|≤exp[−C_6 n(s²+t²)/(1+Δ²)^2].
This already handles c≤(log n)^2: Δ=O((log n)^2) and u²+v²≤ C n(1+c²)(s²+t²) by the linear shear. Thus for h>R, |ψ|≤exp(−C R²/(log n)^12) (or any larger fixed polylog denominator). The integral over D_n outside h≤R tends zero, since area polynomial. The constant in the crude bound does not depend on degree.

## 4. Sharper read-L star phase for c>(log n)^2

Our degree bound now ensures d_v=(1+o(1))c uniformly, Δ≤2c and all vertices nonisolated. Instead of requiring disjoint neighbor sets, choose a larger independent set Q with each open neighborhood participating in a bounded number of factors: we show |Q|≥n/(32Δ) and every vertex has at most L=ceil(log n) neighbors in Q for large n. Randomly mark each vertex independently with probability 1/(8Δ). The number marked has mean n/(8Δ) tending to infinity; by Chernoff, at least n/(16Δ) are marked with probability 1−o(1). The number of edges with both endpoints marked has expectation M/(8Δ)^2≤n/(128Δ), so by Markov it is at most n/(32Δ) with probability at least 3/4. At each vertex marked-neighbor count is Bin(d_v,1/(8Δ)), mean≤1/8, hence probability of at least L marked neighbors ≤(e/(8L))^L. Union over n gives o(1). All three events therefore have positive joint probability. Fix one such marking and remove one endpoint for each surviving marked-marked edge (at most the number of original such edges); remaining Q is independent, retains at least n/(32Δ) vertices, and has maximum neighbor count at most L. This is a deterministic existence argument; no random graph independence beyond degree bounds.

Condition all Bernoullis outside Q. As before |ψ(s,t)|≤E∏_{j∈Q} f_j(Y_j), f_j(y)=|1−p+p exp(i(s+t y))|∈[0,1], Y_j=Σ_{w∈N(j)}X_w. Although these Y_j may now be dependent, each independent outside variable occurs in at most L functions f_j. The generalized Hölder (read-L or Finner) inequality gives
 E∏_{j∈Q} f_j(Y_j) ≤ ∏_{j∈Q}(E f_j(Y_j)^L)^(1/L)
                     ≤ ∏_{j∈Q}(E f_j(Y_j))^(1/L).
For completeness, the first inequality follows by integrating underlying independent variables one at a time. At a variable contained in q≤L factors, apply conditional Hölder with exponent L for those factors and additional constant factor 1 of exponent L/(L−q) when q<L (no filler if q=L); all other factors unaffected. Each affected factor is replaced with the Lth root of its conditional Lth moment in that variable, retaining dependence only on its unintegrated original variables. Upon further integrations such factors become (integrated f_j^L)^(1/L), because prior Lth root raised back to L before integrating the next variable. After all variables integrated, result exactly product of unconditional Lth norms. The second inequality uses f_j≤1. This explicitly handles dependencies of overlapping stars.

As before f_j≤1−C(1−cos θ), so
  |ψ(s,t)|≤exp[−C/L·Σ_{j∈Q} E(1−cos(s+tY_j))].
Each marginal Y_j~Bin(d_j,p). Elementary binomial characteristic function gives
  E(1−cos(s+tY_j))≥1−|1−p+p e^{it}|^(d_j)
                     ≥C_7 min(1,c t²)
uniformly |t|≤π, since |1−p+p e^{it}|≤exp(−C t²). Therefore
  |ψ(s,t)|≤exp[−C_8 min(n,v²)/(c L)],
using |Q|≥C n/c and v²=M t²=nc t²/2. This is independent of s.

Outside h≤R, fix a sufficiently large constant K and split into two cases.

Case 1: |v|≥R/(K√log n). Then bound above has exponent at least C R²/(c L log n) (R²<n). As 2r>β and c≤Cn^β, this grows by a positive power of n up to logs.

Case 2: |v|<R/(K√log n), hence |u|≥R/2 eventually. For each j∈Q the event |Y_j−pc|≤C_9√(c log n) has probability ≥1/2 uniformly: mean shift |p(d_j−c)|≤C√(c log n) by the uniform degree hypothesis, binomial variance ≤2c, and Chebyshev. On that event,
  |t(Y_j−pc)|≤ √2 C_9 |v|√log n/√n ≤ 2√2 C_9 |u|/(K√n).
Choose K≥8√2 C_9. Therefore θ=s+tY_j=u/√n+t(Y_j−pc) satisfies
  (3/4)|u|/√n≤|θ|≤(5/4)|u|/√n.
Crucial torus check: because s∈[-π,π],
  |u|/√n=|s+pc t|≤π+|pc t|
       ≤π+C √c R/√n=π+o(1),
since r<1/2−3β/2 implies r+β/2<1/2. Thus for large n, |θ|<3π/2. Its distance to 2πZ is at least a fixed positive multiple of |u|/√n: either θ in [-π,π] and lower bound direct, or distance≥2π−(5/4)|u|/√n≥(1/2)|u|/√n for |u|/√n≤π+o(1). Consequently each E(1−cos θ)≥ C u²/n by the event probability ≥1/2. Product bound with Hölder loss L yields |ψ|≤exp(−C u²/(c L))≤exp(−C R²/(c L)).

Both cases give integral of |Ψ| on D_n∩{h>R}→0, since D_n area O(n^{1+β/2}) and R²/(c L log n)≥C n^{2r−β}/(log n)^2. The read-L argument is the new improvement over induced matching and disjoint-star methods. No isolated components are used in growing regime, and the small-c fallback in §3 uses only nonisolated vertices forming positive proportion.

## 5. Local inversion

On D_n∩{h≤R}, extend Ψ by zero elsewhere. Every fixed compact frequency eventually belongs, and central estimate plus DCT yield L¹ convergence to the diagonal Gaussian characteristic function. Exterior mass tends zero by §§3–4, therefore the whole Ψ 1_{D_n} converges in L¹. Lattice inversion under linear shear, Jacobian √(nM), gives uniformly over integers a,z,
  √(nM) Pr(U=a,V=z)
  − φ_{α(1−α)}((a−pn)/√n)
    φ_b((z−p²M−pc(a−pn))/√M) →0.
Indeed this is torus inversion centered and sheared; uniform error ≤(2π)^−2 times L¹ difference. At a=k_n=pn use √n Pr(U=k_n)→φ_{α(1−α)}(0)>0 from binomial Stirling, divide. μ_G−p² M = −Mp(1−p)/(n−1)=O(c), divided √M=O(√(c/n))→0; uniform continuity of Gaussian permits exact centering. Hence conditional uniform LLT.

Conditional variance independent check as in bounded-mean predecessor: let a_j=(k_n)_j/(n)_j. For fixed j≤4 uniform expansion a_j=p^j−binom(j,2)p^{j−1}(1−p)/n+O(n⁻²). Exact variance divided by M is a_2−a_2² +2(w/M)(a_3−a_2²)+(M−1−2w/M)(a_4−a_2²). Main terms b_n+2(w/M−c)p³(1−p), residual errors O(1/n+c/n+M/n²+w/(Mn))=o(1) since w/M=c+o(1) and c=o(n). Thus Var(T)/M→b; LLT also implies CLT by compact Riemann sums and Gaussian tail exhaustion.

## 6. Random graph prerequisites, including subpolynomial transition

For deterministic M→∞, c=2M/n→∞ and c≤Cn^β, q=M/binom(n,2). Each degree hypergeometric number of successes in n−1 draws from N total edges, M successes, with mean c exactly. Its mgf for either sign of real t is ≤(1−q+q e^t)^(n−1): the without-replacement expected product of n−1 values from N nonnegative values (M copies e^t, rest1) is the normalized elementary symmetric polynomial, bounded by the same power of arithmetic mean by Maclaurin's inequality. Standard binomial Chernoff upper/lower tails thus give |deg−c|≤C(√(c log n)+log n) for all vertices w.h.p. (choose sufficiently large universal C and union over n; lower bound vacuous for deviations >c). For isolation, Pr(v isolated)=((N−M)_{n−1})/(N)_{n−1}≤(1−q)^(n−1)≤e^−c, hence I/n→0 by Markov. This handles all c→∞, including c much smaller than log² n; no claim of zero isolated vertices needed.

Exact wedge expectation divided by M is (n−2)(M−1)/(N−1)=c+O(c/n+1/n), since number of possible unordered wedges=N(n−2). Variance upper bound O(n³ q²+n⁴ q³): diagonal wedge terms O(n³q²), distinct wedges sharing an edge O(n⁴q³), edge-disjoint wedge indicators nonpositively correlated by decreasing ratio (M−j)/(N−j) or zero when forced present count exceeds M. Thus Var(w)/M²=O((1+c)/n)→0, yielding absolute w/M−c→0 in probability. This verifies all deterministic hypotheses on good events. Deterministic-sequence extraction (choose graph in good-stat and alleged bad LLT event) proves convergence in probability for this random sequence.

If c stays bounded along a subsequence, apply predecessor bounded-degree-mean theorem (it permits arbitrarily slowly diverging M). For general deterministic sequence, every subsequence has further subsequence with c bounded or c→∞; so theorem holds by standard subsequence criterion. When E graph is G(n,p_n), condition on its edge count M, binomial concentration M/E M→1 and M→∞ in probability. Its conditional graph law is exactly uniform G(n,M). On events M≤2E M, c≤2C n^β, uniformly same result by deterministic-sequence extraction over allowed M with M→∞ (if failure averaged positive, select a deterministic M in high probability range with failure bounded below). No dependence on p_n beyond assumptions. Both p for subset sampling and q for edge density remain distinct.

## Scope, references

This proves a full quenched uniform LLT throughout n²p_graph→∞ and np_graph=O(n^β) for any fixed β<1/4. The source's complete dense-to-sparse range np_graph→∞ with arbitrary polynomial exponent and its strong quantitative high-probability rate are not claimed. This is a genuine polynomial-range improvement of the earlier isolated-component, induced-matching and disjoint-star arguments; count one evolving research program. Direct exact source priority gate for sparse LLT was clear provisionally; the stronger exponent was not separately cleared against the direct archive. No first-proof/novelty assertion for this extension; priority unresolved, no Lean or external peer review.

Balister, Powierski, Scott, Tan, *A local limit theorem for the edge counts of random induced subgraphs of a random graph*, arXiv:2503.23164, §1.1. Source statement is fixed-size empirical subgraph counts. Féray, Méliot, Nikeghbali, *Mod-φ convergence: Normality Zones and Precise Deviations*, Springer Briefs in Probability and Mathematical Statistics, 2016, Theorem 9.8. Maximilian Janisch and Thomas Lehéricy, *Berry–Esseen-Type Estimates for Random Variables with a Sparse Dependency Graph*, J Theor Probab 37 (2024) 3627–3653, DOI 10.1007/s10959-024-01363-z, arXiv:2212.02590, refined cumulant bound with δ=2. Standard Chernoff, Maclaurin inequalities and Fourier inversion. The previous two sparse-regime manuscripts are prior within this research program.
