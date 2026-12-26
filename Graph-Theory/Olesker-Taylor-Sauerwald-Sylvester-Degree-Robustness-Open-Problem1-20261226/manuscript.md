# Degree dependence in Lipschitz robustness of expander walks: Open Problem 1, sharp-order vertex-expansion repair and degree-free spectral robustness

Independently internally audited mathematical theorem, 26 Dec 2026 UTC. Two independent exact mathematical audits passed on source SHA256 b8442ad7268f0bd24e519fb5fe24d59bf9e437a66397d0d0089533b9adf4a6ea. No first-priority or external refereeing claim.

## 1. Exact primary source and results

Sam Olesker-Taylor, Thomas Sauerwald and John Sylvester, *Time-Biased Random Walks and Robustness of Expanders*, arXiv:2412.13109v1, https://arxiv.org/html/2412.13109v1, submitted 17 December 2024; SODA 2026 proceedings, pp.2928–2941, DOI 10.1137/1.9781611978971.109. We address the explicitly stated §6 Open Problem 1 asking whether Theorem3.1's lower bound can be improved to be independent of d. It is important to distinguish two source formulations. Theorem3.1 assumes *vertex expansion* Ψ_G≥ψ and σ-Lipschitz weights for σ=exp(1/(2K)), K=ceil(2/log(1+ψ)), and claims lower conductance of the 2K-step walk and spectral gap of the weighted one-step walk of orders d^(−2K), d^(−4K) respectively. Theorem1.1 assumes instead the unweighted spectral gap γ, with β≤1+γ/32, and gives weighted gap ≥10^(−8)d^(−16/γ). Vertex expansion does not by itself bound the unweighted gap independently of d when d grows, as source (2.4) itself shows.

**Theorem A (literal Open Problem1 negative).** There is a sequence of simple connected d-regular graphs with Ψ_G=1, d→∞, uniform edge weights β=1 (hence eligible under every source Lipschitz restriction), for which weighted one-step spectral gap is exactly 2/d and the conductance of its 2K-step chain (K=ceil(2/log 2)=3) is O(1/d). Thus no bound positive and independent of degree in terms of ψ alone is possible, even in unweighted nonbipartite graphs. On a separate issue, the even-step conductance assertion as written for nonlazy P also fails on bipartite graphs because even-step trajectories never change bipartition. We do not claim this invalidates the intended one-step robustness conclusion.

**Theorem B (full vertex-expansion regime repair).** For a finite simple connected d-regular graph with vertex expansion Ψ_G≥ψ>0, and β-Lipschitz positive edge weights let γ_w be the top (nonabsolute) weighted random-walk gap. Set h_v=ψ/(1+ψ). Then
 γ_w ≥ [h_v−(1−β^(−2))]_+²/(4β^5 d).                            (1)
Also the one-step weighted conductance satisfies
 Φ_w ≥ [ψ−(β²−1)]_+/(β d).                                       (2)
In particular under the precise source Thm3.1 restriction β≤σ=exp(1/(2K)), with ψ≤2, we have
 γ_w ≥ c ψ²/d,     Φ_w≥ψ/(2β d),                                (3)
for an absolute c>0. Thus the inverse-linear dependence on degree in the spectral gap is best possible in general already at ψ=1 by Theorem A, replacing the much worse d^(−4K) factor. For the *lazy* weighted chain and its even powers, (1) also gives conductance ≥cψ²/d under these same assumptions, with suitable absolute c.

**Theorem C (degree-free robustness under genuine spectral expansion, any degrees).** On any finite simple connected undirected graph, write d(v) for unweighted degree, γ for unweighted simple random walk top gap, Φ for its ordinary conductance. For β-Lipschitz positive weights, define θ=(β²−1)/(β²+1). Then
 Φ_w≥[Φ−θ]_+/β,                                                 (4)
 γ_w≥β^(−1)[sqrt(γ/2)−(β−1)]_+².                                (5)
In particular for β≤1+γ/32, Φ_w≥15γ/(32β) and γ_w≥225γ/544≥γ/3, independent of graph degree, its ratio of maximum to minimum degrees, or n. This strengthens source Theorem1.1 and applies to irregular graphs as well. More generally (5) remains positive for β−1<sqrt(γ/2), beyond that source range. All top spectral gaps are defined as 1−λ_2 (not absolute gap). For mixing bounds one lazifies; no claim on nonlazy mixing in a periodic graph. These results settle the literal Open Problem1 negatively, establish optimal degree dependence at fixed vertex expansion in its stated perturbation range, and give a positive degree-free replacement under spectral or conductance expansion. No claim to settle source OpenProblem2 for arbitrary bounded-degree graphs.

## 2. Notation, coarea and Rayleigh quotients

For unweighted simple graph G with ≥2 vertices, write d_u=degree(u)>0, vol(S)=Σ_{u∈S}d_u. For positive edge weights w_e define w(u)=Σ_{v∼u}w_uv, W=Σ_u w(u)=2Σ_e w_e, average edge weight per vertex m(u)=w(u)/d_u. Weighted stationary probability π_w(u)=w(u)/W, P_w(u,v)=w_uv/w(u) for edges and zero otherwise; agrees with source §2 (2.7),(2.8). The unweighted analogue has π(u)=d_u/vol(V). For each edge uv, all weights incident at u have ratio at most β with w_uv, so
 w_uv/β ≤ m(u) ≤ β w_uv,
 1/β²≤m(u)/m(v)≤β².                                            (6)
This uses no regularity assumption and matches source Lipschitz Definition2.1. Unlike stationary mass itself, m(u) removes the degree factor.

For a nontrivial cut S, weighted conductance normalized as source definition is
 Φ_w=min_S [Σ_{e crossing S}w_e]/min(w(S),w(V∖S)), w(S)=Σ_{u∈S}w(u).
The equality follows because Q(S,S^c)=Σcross w_e/W and by choosing smaller stationary-mass side. Unweighted Φ similarly uses edge count/min(vol S,vol complement). Weighted unnormalized Dirichlet quadratic form E_w(f)=Σ_{uv∈E}w_uv(f(u)−f(v))² over unordered edges. Gap Rayleigh characterization:
 γ_w=inf_{f nonconstant} E_w(f)/inf_{c∈R}Σ_u w(u)(f(u)−c)².
The factor W cancels between normalized Dirichlet form and variance. Unweighted E_0 uses weights1. Source defines γ=1−λ_2, and Cheeger Φ²/2≤γ≤2Φ for reversible chains (source (2.3), standard). These are valid for one-step chains even if bipartite; lazification L=(P+I)/2 gives γ_L=γ/2 and eigenvalues in [0,1].

For any nonnegative vertex function F supported on a set whose unweighted volume≤half total, layer-cake coarea gives
 Σ_{uv∈E}|F(u)−F(v)| =∫_0^∞ e({F>t},{F≤t})dt ≥ Φ Σ_u d_u F(u).
For d-regular with |supp F|≤n/2 and vertex expansion ψ, define the internal boundary ∂in A={u∈A:∃v∉A adjacent}. If |A|≤n/2, put B=A∖∂in A. All external neighbors of B belong to ∂in A. If B nonempty, ψ|B|≤|∂in A|, yielding |∂in A|≥ψ/(1+ψ)|A|; if B empty same immediate. Therefore with F≥0 supported on ≤half vertices,
 Σ_u [F(u)−min_{v∈{u}∪Γ(u)}F(v)] = ∫_0^∞|∂in{F>t}|dt ≥ h_v Σ_u F(u). (7)
The equality holds because u lies in ∂in{F>t} exactly for levels t between the smallest neighboring value and F(u), up to endpoint measure zero; isolated vertices do not occur. Also writing external expansion coarea as
 Σ_u [max_{v∈{u}∪Γ(u)}F(v)−F(u)]≥ψ Σ_u F(u)                     (8)
is valid because those u count outside neighbors of {F>t}, over threshold interval. These elementary discrete coarea identities and Cheeger are classical tools; we do not claim novelty for them.

## 3. Proof of Theorem A and scope

Let G=K_m □ K_2 for m≥3: two copies of K_m with matching edges between corresponding vertices, no loops or parallel edges, n=2m and d=m. For S with 0<|S|≤m, if S contains at least one vertex of each clique, every outside vertex is adjacent within its own clique to a member of S, so |Γ(S)∖S|=2m−|S|≥|S|. If S lies wholly in one clique, |Γ(S)∖S|=(m−|S|)+|S|=m≥|S|. Equality for S whole first clique. Thus Ψ_G=1.

Take w_e=1. Adjacency eigenvalues of Cartesian product are sums of those of K_m (m−1, −1) and K_2 (1,−1): specifically m, m−2, 0, −2 with multiplicities accordingly. Dividing by m gives γ=2/m for m≥3. Alternatively the function ±1 on two cliques already proves γ≤2/m, enough for obstruction. The walk's clique coordinate is a two-state chain which switches with probability 1/m every step, since every vertex has exactly one cross edge. Therefore from first clique the probability of being in the other at 2K steps is [1−(1−2/m)^(2K)]/2. Starting π conditioned on first clique gives this same number; π(first)=1/2. Thus by definition
 Φ_{P^{2K}}≤[1−(1−2/m)^(2K)]/2≤2K/m
using Bernoulli bound. K=ceil(2/log2)=3 fixed. This shows literal Open Problem1 impossible, even assuming nonbipartite graph and β=1. Source calls vertex-expander and spectral-gap definitions equivalent in §2 after (2.5), but their own (2.4) includes factor d; equivalence requires bounded degree or further assumptions. Our example delineates that convention, not a dispute of equivalence in the bounded-degree regime.

Separately source P_w is expressly nonlazy: (2.7) sets diagonal zero, and lazification is introduced separately. In a nontrivial connected bipartite graph, P_w^{2K} never changes sides, with stationary measure of each side exactly 1/2 because both incident weight totals equal Σ_e w_e. Thus Φ_{P_w^{2K}}=0 even for uniform weights on a bipartite expander. The positive conductance inequality for that even-step chain cannot hold literally without aperiodicity/lazification or other modification. Our Theorem B proves a one-step top-gap lower regardless of bipartiteness and a positive even-step conductance bound when the chain is first made lazy. No accepted correction from the authors is claimed.

## 4. Proof of Theorem B: full original β regime, sharp degree order

First one-step conductance. For each cut choose side A with |A|≤n/2, whether or not it has smaller weighted mass. Set F(u)=m(u)1_A(u) in (8). For u∈A, maximum positive increment to neighbor is ≤(β²−1)m(u) by (6) and neighbors outside have F=0. For u∉A, increment=max_{v adjacent in A}m(v) (0 if none). For every such outside u pick one neighbor maximizing m(v); these choices correspond to distinct crossing edges (outside ends distinct), with w_uv≥m(v)/β by (6). Hence
 ψΣ_A m ≤(β²−1)Σ_A m+βΣ_cross w_e.
If RHS would give negative lower just use zero; divide cut weight by min(w(A),w(A^c))≤dΣ_A m. This proves (2).

For top gap take g≥0 supported on ≤half vertices (cardinality) and F(u)=m(u)g(u)². Choose v(u) attaining the minimum of F over {u}∪neighbors, arbitrary with finite tie. If v=u the decrement zero. Otherwise (6) gives
 F(u)−F(v) = m(v)(g(u)²−g(v)²)+(m(u)−m(v))g(u)²
 ≤ β² m(u) [g(u)²−g(v)²]_+ + δ F(u), δ=1−β^(−2).
This inequality handles g(v)>g(u) by discarding a negative term. Whenever the positive part nonzero, g(u)>g(v)≥0 so it is at most 2g(u)(g(u)−g(v))_+. Apply (7), sum and Cauchy–Schwarz:
 (h_v−δ) Σ_u m(u)g(u)²
 ≤2β² Σ_u m(u)g(u)(g(u)−g(v(u)))_+
 ≤2β² [Σ_u m(u)g(u)²]^(1/2)
          [Σ_u m(u)(g(u)−g(v(u)))_+²]^(1/2).
Each nonzero summand in last square sum uses an actual edge oriented from strictly larger g to smaller g. At most one occurrence per unoriented edge because only its two endpoints could select it, and orientation by strict inequality excludes double-selection. By (6), m(u)≤β w_{u,v(u)}. Thus last sum ≤β E_w(g). Rearranging (or replacing negative left coefficient by trivial lower zero) yields
 E_w(g)≥[h_v−δ]_+²/(4β^5) Σ_u m(u)g(u)².                        (9)
For arbitrary real f choose a median M in unweighted counting measure; both g_+=(f−M)_+ and g_-=(M−f)_+ supported on ≤half vertices. For each edge,
 (f(u)−f(v))²≥(g_+(u)−g_+(v))²+(g_-(u)−g_-(v))².
This is equality if endpoint signs agree, and follows from (a+b)²≥a²+b² otherwise. Summing and applying (9) twice gives E_w(f)≥[h_v−δ]_+²/(4β^5) Σ_u m(u)(f(u)−M)². Weighted variance denominator inf_c Σ_u d m(u)(f(u)−c)²≤d times that sum. Thus Rayleigh quotient yields (1), irrespective of which side carries larger weighted mass.

Now source restriction: K=ceil(2/log(1+ψ)), so 1/K≤(1/2)ln(1+ψ), β²≤e^{1/K}≤sqrt(1+ψ). Consequently β²−1≤sqrt(1+ψ)−1≤ψ/2, and δ≤1−1/sqrt(1+ψ). Hence
 h_v−δ ≥ 1/sqrt(1+ψ)−1/(1+ψ)
       = ψ/[(1+ψ)(1+sqrt(1+ψ))].
Source Ψ≤2 so ψ≤2, thus last bound ≥ψ/[3(1+sqrt3)], while β^5≤3^(5/4). Explicit example constant in (3): c=1/[36·3^(5/4)(1+sqrt3)²]; and Φ≥ψ/(2β d). Therefore sharp inverse-linear gap degree order at fixed ψ=1, with no high power d^(−4K). The order cannot be improved to d^0 by Theorem A.

For lazy L_w, γ_L=γ_w/2, eigenvalues in [0,1], so for integer t≥1 γ_{L^t}=1−(1−γ_L)^t≥γ_L, and by Cheeger upper bound γ_{L^t}≤2Φ_{L^t}. Thus Φ_{L_w^{2K}}≥γ_w/4≥cψ²/(4d), giving positive degree-sharp order at fixed ψ in the aperiodic even-step interpretation. We do not assert a lower bound on the even power of a general nonlazy chain, whose smallest eigenvalue may equal −1.

## 5. Proof of Theorem C: degree-free linear spectral robustness

For arbitrary G choose side A of cut with smaller *unweighted degree volume*, not weighted mass. Apply edge coarea to F(u)=m(u)1_A to obtain
 ΦΣ_A d_u m(u)≤Σ_edges|F(u)−F(v)|.
For edges internal to A, by (6) the ratio m(u)/m(v)≤β² and reverse, thus |m(u)−m(v)|≤θ(m(u)+m(v)), θ=(β²−1)/(β²+1). Summing internal edge differences gives ≤θΣ_A d_u m(u). For crossing edge the F difference is the inside m(u)≤β w_uv. Remaining edges differences zero. Hence
 (Φ−θ)Σ_A d_u m(u)≤βΣ_cross w_e.
Since min weighted mass≤Σ_A d_u m(u), this proves (4), positive part included.

To improve dependence on γ, use square-root mass transformation. For g≥0 supported on A with unweighted degree-volume≤vol(V)/2, set h(u)=sqrt(m(u))g(u), M_2=Σ_u d_u m(u)g(u)². Unweighted variance of h in unnormalized form is
 inf_c Σ d_u(h(u)−c)² = Σ d_u h(u)²−(Σ d_u h(u))²/vol(V) ≥ M_2/2
because Cauchy gives squared sum ≤vol(A)M_2≤vol(V)M_2/2. Unweighted spectral Poincare therefore yields E_0(h)≥γ M_2/2. Orient every edge arbitrarily for the next algebra, and decompose
 h(u)−h(v)=sqrt(m(u))(g(u)−g(v))+(sqrt(m(u))−sqrt(m(v)))g(v).
Minkowski in ℓ² over one chosen orientation per edge gives
 sqrt(E_0(h))
 ≤[Σ_oriented m(u)(g(u)−g(v))²]^(1/2)
  +[Σ_oriented (sqrt(m(u))−sqrt(m(v)))²g(v)²]^(1/2)
 ≤sqrt(β E_w(g))+(β−1)sqrt(M_2).                              (10)
For first term m(u)≤β w_uv. For second, sqrt(m(u)/m(v))∈[1/β,β], so absolute difference≤(β−1)sqrt(m(v)), and each terminal vertex v occurs at most d_v times. Combining with spectral lower bound and rearranging yields
 E_w(g)≥β^(−1)[sqrt(γ/2)−(β−1)]_+² M_2.                        (11)
Take arbitrary f and choose median M for unweighted degree measure (weighted median exists, both strict sides mass≤half). Split f−M into positive and negative parts and repeat (9)'s energy inequality. Apply (11) to each, obtaining
 E_w(f)≥β^(−1)[sqrt(γ/2)−(β−1)]_+² Σ d_u m(u)(f(u)−M)².
Weighted variance ≤the RHS's quadratic factor Σd m(f−M)², so (5) follows, with no degree regularity or degree ratio assumption.

In particular source γ≤2, β≤1+γ/32≤17/16. Then θ≤β−1≤γ/32 and Φ≥γ/2, so (4) gives Φ_w≥15γ/(32β). Also β−1≤γ/32≤sqrt(γ/2)/16 since sqrt(2γ)≤2. Thus square in (5) ≥(15/16)²γ/2. Divide by β≤17/16 to get γ_w≥225γ/544>γ/3. This is degree-free and linear in γ, much stronger than the source bound d^(−16/γ).

If desired, for a bounded-degree graph family with γ bounded below, weights with fixed sufficiently small β preserve O(log n) mixing of the lazy weighted walk: BFS growth or standard spectral conductance gives graph diameter O(log n), ratio max/min edge weight≤β^(diam+1) polynomial, and degree ratio bounded, so min stationary probability inverse polynomial. This mixing corollary is not needed for the core gap results; no all bounded-degree cover-time statement claimed. For irregular graphs of unbounded degree the same top-gap theorem holds but a separate π_min bound is needed before logarithmic mixing claims.

## 6. Prior and limitations

Source primary checked direct at §2 (2.1)–(2.9), Theorems1.1 and3.1, §6 OP1. Ordinary searches 2026-12-26 for source title/author/ID, OpenProblem1 degree-independent bound and coarea Lipschitz perturbations returned source and bibliographic copies, not an equivalent correction or bound. SODA DOI and author-hosted accepted version identified; the exact open-problem wording used here is the current single arXiv v1. Root exact current repository source-ID and authors search zero. This is provisional; no denied archive route and no definitive priority. Discrete coarea/layer cake, Rayleigh/Poincare/median truncation, Minkowski, and Cheeger are standard techniques. Source originally posed question and established original robustness phenomenon; proper attribution even if its literal degree-free request is impossible. No external accepted erratum claim. No theorem on arbitrary varying-sign edge weights, directed walks, absolute gap without laziness, sharp β threshold, or full OP2. All proofs purely mathematical and no Lean/expert review yet.

An independently audited signed-centering companion appendix strengthens the degree-free spectral inequality to gamma_w≥β^-1[√gamma−(β−1)]_+², with >4γ/5 in the source spectral perturbation regime. See signed-centering-appendix.md. The original scope and counterexample remain unchanged.
