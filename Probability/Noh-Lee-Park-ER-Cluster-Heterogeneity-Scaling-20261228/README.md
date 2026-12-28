# Distinct component sizes in Erdős–Rényi graphs: rigorous mean-field cluster-heterogeneity crossover and both outer phases

Two independent internal mathematical/source audits passed; historical priority and external peer review remain provisional. Source Jae Dong Noh, Hyun Keun Lee, Hyunggyu Park, *Scaling of cluster heterogeneity in percolation transitions*, Phys. Rev. E 84, 010101(R) (2011), arXiv:1106.0354, https://arxiv.org/pdf/1106.0354. Direct source §III Eqs(8)–(16), lines250–335: introduces dense-versus-sparse component-size heuristic and predicts heterogeneity finite-size scaling with n^{1/τ} and temperature window n^{-σ/τ} (n=L^d); Table I and Eq(1) scaling relations imply mean-field τ=5/2, σ=1/2 and give n^{2/5} and n^{-1/5}. Their simulations and analysis are lattice percolation, not a literal solved named Erdős–Rényi conjecture; ours is a rigorous mean-field realization with exact scaling function, constants, concentration and logarithmic outside windows. Credit their mechanism and predicted exponents, no first discovery of these exponents. In particular their lattice peak generally below critical is not asserted here. Standard ER component enumeration, Cayley trees, Dwass total progeny, and giant/duality classical: Ding–Kim–Lubetzky–Peres arXiv:0906.1839 barely-supercritical giant theorem, Ding–Lubetzky–Peres arXiv:1202.6112 strictly supercritical, Janson–Riordan arXiv:0905.0434 duality. Related Mutafchiev JCTA79 (1997) 1–35 DOI10.1006/JCTA.1997.2766 distinct component sizes in relational structures; full article not verified, no exclusion of all overlaps, credit general distinct-size statistic. Arratia–DeSalvo et al. 2018 simulation of component counts and independent process conditioning related not same sparse random graph regime. Conventional source/phrase and mean-field distinct-component size searches no exact ER moving-window theorem located. Repo exact ID and 'cluster heterogeneity' zero. Live WRS exact ID1106.0354 zero, cluster heterogeneity zero observed, Diderot330 cluster heterogeneity zero. Priority remains provisional; no external review.

## 1. Statements

For G(n,p_n), p_n=c_n/n, assume 0<c_-≤c_n≤c_+<∞. Let H_n be number of distinct sizes of ALL connected components; omitting one largest component changes H_n by at most one. Write a_n=n^{2/5}, I(c)=c−1−log c, A=(2π)^−1/2.

(a) For every sequence (c_n−1)n^{1/5}→λ∈R,

H_n/a_n → F(λ) = ∫_0^∞ [1−exp{−A u^−5/2 exp(−λ²u/2)}] du

in probability and L¹. In particular F(0)=A^{2/5}Γ(3/5), exactly (2π)^−1/5Γ(3/5). F is continuous, even, strictly decreases in |λ|>0, and tends zero at infinity. This is the actual distinct-size occupancy scaling function, not replacing occupancy by a deterministic sharp rank cutoff.

(b) For every sequence |c_n−1| n^{1/5}→∞ within prescribed compact positive range, put I_n=I(c_n). Then in probability

H_n ~ I_n^−1 log(n I_n^{5/2}).                 (B)

Argument log positive and divergent in this regime. In particular if fixed c≠1, H_n~log n/I(c); if c_n→1 with |ε_n|≫n^−1/5, H_n~2 ε_n^−2 log(n |ε_n|^5). Both sides of critical point identical leading rate (the supercritical giant contributes at most one). These formulas refine the source heuristic logarithmic law at all moving outside-window sequences, where log(n |ε|^5), not always log n, is the necessary factor.

(c) The scaling function matches outer phases: F(λ)~10 log|λ|/λ² as |λ|→∞. Combined with (a),(b), all sequences in compact positive c have subsequential phase classification. The maximum of the limiting scaling function is at λ=0; we do NOT claim random process maximum, location of finite-mean maximum, or full finite-size peak rate. No graph lattice proof, no CLT, no convergence of H in L¹ in outer supercritical regime asserted.

## 2. Exact tree component factorial moments

Let C_k count tree components of size k (including isolated vertices k=1; use Cayley k^{k−2}=1 for k=1). Exact expectation

μ_{n,k}= binom(n,k) k^{k−2}(c_n/n)^{k−1}
(1−p_n)^{k(n−k)+binom(k,2)−(k−1)}.

By Stirling and Taylor expansions, uniformly for k→∞ with k≤M a_n and c in the indicated compact,

μ_{n,k} = (n/(c_n√(2π))) k^−5/2 exp(−I(c_n)k)(1+o(1)).             (2)

Indeed exponent of (1−p) is nk−k²/2−3k/2+1; compare falling factorial (n)_k=n^k exp(−k(k−1)/(2n)+O(k³/n²)). The combined correction in log is (c−1)k²/(2n)+O(k/n+k³/n²+1/k), uniformly o(1), since a_n²/n=n^−1/5. This yields (2).

For a fixed number r of components with prescribed sizes k_1,...,k_r, repeats interpreted with falling factorials, their joint factorial moment divided by ∏ μ_{n,k_i} is exactly

R(k_1,...,k_r)= [(n)_{Σ k_i}/∏(n)_{k_i}] (1−p_n)^−Σ_{i<j} k_i k_j,            (3)

provided total ≤n. To see this, compare disjoint choice of labeled vertex sets against independent choices, and note absent edges between two chosen components were counted twice by product of single-component probabilities, once in the joint. Internal tree choices independent. For fixed r and all k_i≤M a_n, log ratio is (c−1)Σ_{i<j} k_i k_j/n+O((Σ k_i)^3/n²+(Σ k_i)^2/n²), hence R=1+o(1) uniformly. In fact c bounded suffices. For repeated size r=2 this gives variance bound Var C_k/μ²≤1/μ+o(1), uniformly whenever k≤Ma_n and μ>0.

Now in window (a), k/a_n=u∈[η,M], λ_n=(c−1)n^{1/5}→λ, I(c)=(c−1)^2/2+O(|c−1|³), so (2) yields μ→g_λ(u)=A u^−5/2 e^(−λ²u/2), uniformly on compact positive u.

For any sequence k/a_n→u in that band, factorial moments (3) give C_k⇒Poisson(g_λ(u)), and for distinct k,l with k/a_n→u, l/a_n→v, joint independent Poisson laws, including u=v if labels distinct. Standard method of moments is justified since all fixed moments converge to Poisson (or product Poisson), moment-determinate by entire mgf, tight via first moments and uniform integrability of each moment via next moment. Thus vacancy probabilities and joint vacancy converge, because discrete probabilities obtained by continuity intervals between integers. Uniformity on band follows by subsequence compactness and continuity of g; in particular supremum of covariance of indicators 1_{C_k>0},1_{C_l>0} over distinct band sizes tends zero. The number H^{tree}_{η,M} of distinct tree sizes in [ηa_n,Ma_n], divided by a_n, converges in L² to ∫_η^M [1−e^−gλ(u)]du: expectation Riemann sum, variance/a_n² bounded by O(1/a_n)+uniform offdiagonal covariance→0.

## 3. Non-tree and tail control for actual distinct-size statistic

For k/a_n∈[η,M], any non-tree connected component contains a tree plus at least one extra edge. Union bound over tree and extra pair gives

E [number non-tree k-components] ≤ binom(n,k) k^{k−2} binom(k,2) p_n^k (1−p_n)^{k(n−k)}

≤ μ_{n,k} · binom(k,2) p_n (1−p_n)^−(binom(k,2)−(k−1)).

Extra factor O(k²/n)=O(n^−1/5) uniformly on band by k²/n→0. μ bounded on band. Summing O(a_n) sizes gives o(a_n) expected non-tree components. This suffices to replace tree size indicators by actual indicators in L¹ on fixed band; no need classify complex components near the giant.

Small sizes k<ηa_n contribute at most ηa_n+1 deterministically. Large sizes controlled uniformly under λ bounded by BFS branching domination. Exploration of cluster C(v) by revealing edges from one active vertex to unseen vertices has conditional Bin(m,p_n) new-neighbor count with m≤n; couple each step to independent Bin(n,p_n) offspring by adding independent Bernoulli variables for missing candidate vertices. Therefore |C(v)|≤st total progeny Z of BGW with Bin(n,p_n), possibly infinite if supercritical.

Dwass identity for finite k, P(Z=k)=k^−1 P(Bin(nk,p_n)=k−1). Standard binomial maximal point mass ≤C/√(nk p_n(1−p_n))≤C/√k (for all k≥1, use Stirling or local maximal binomial bound; uniform compact c>0). Thus finite tail ≤C k^−1/2. Survival probability is at most C(c_n−1)_+ uniformly near c=1: if s is survival, s=1−(1−p_n s)^n. The Taylor second derivative of right side =−n(n−1)p_n²(1−p_n s)^(n−2)≤−c0<0 uniformly on 0≤s≤1 for large n and c near1; hence s≤c_n s−(c0/2)s², so s=0 subcritical or s≤2(c_n−1)/c0. Consequently

P(|C(v)|≥k)≤ C(k^−1/2+(c_n−1)_+).                           (4)

Actual number components of size >Ma_n bounded by (Ma_n)^−1 number vertices in such components. Therefore

E H_{>Ma_n}/a_n≤ n/(M a_n²) C[(M a_n)^−1/2+(c_n−1)_+]
≤ C(M^−3/2+(sup λ_n^+)/M).

Use a_n^{5/2}=n; λ_n=(c−1)n^{1/5}. First let n→∞, then η→0, M→∞. Integrable limiting profile (near0 bounded1 and near∞ ≤A u^−5/2), and the above controls actual difference in expected absolute value. This proves full L¹ and probability law (a), including mildly supercritical giant. At λ=0, substitution v=A u^−5/2, integration by parts yields F(0)=(2/5)A^{2/5}∫_0∞(1−e^−v)v^−7/5 dv=A^{2/5}Γ(3/5). Strict monotonicity, evenness and continuity by positive integrand strict order and dominated convergence. Tend zero as |λ|→∞ by same bound.

## 4. Outer subcritical regime: complete moving logarithmic normalization

Suppose c_n<1 and |c_n−1|n^{1/5}→∞. Let I=I(c_n), B=n I^{5/2}→∞ (I∼ε²/2 near1, or bounded below away). Set b=I^−1 log B→∞. Then b=o(a_n) because I a_n=B^{2/5}, so b/a_n=log B/B^{2/5}→0. Fix η∈(0,1/3).

For all integer k∈[ηb,(1−η)b], formula (2) uniform; μ≥ const n b^−5/2 exp(−(1−η)I b)= const B^η/(log B)^{5/2}→∞. Since r=2 ratio in (3) tends1 uniformly for k≤b, Chebyshev gives sup P(C_k=0)→0 throughout those sizes. Thus in expectation o(b) missing there, and with probability tending one at least (1−2η+o(1))b distinct sizes actual. No claim every integer size present (not needed).

Upper tail use sharper finite total progeny bound, still from Dwass:
P(Z=k) ≤ (1/k) (c k)^{k−1}/(k−1)! exp(−c k + p_n(k−1))
≤ C k^−3/2 exp{−(I−C/n)k}.

First inequality uses binom(nk,k−1)≤(nk)^{k−1}/(k−1)!, (1−p)^{nk−k+1}≤exp(−p(nk−k+1)); second by Stirling uniformly c in compact positive range. Since I n→∞, I−C/n≥I/2. With cutoff m=⌈(1+η)b⌉, geometric summation gives P(Z≥m)≤C I^−1 m^−3/2 exp{−(I−C/n)m}, using 1−e^−(I−C/n)≥ c' I for bounded I. There is no survival in subcritical case. Hence expected number components ≥m at most n/m times tail, and

E H_{≥m}/b ≤ C n I^−1 b^−7/2 exp(−(1+η)I b+O(b/n))
≤ C B^−η/(log B)^{7/2} (1+o(1)) →0.

Sizes below m contribute ≤m. Markov plus lower, then η→0, gives H_n/b→1 in probability (indeed in L¹ subcritical: H≤m+tail, lower probability and expectation suffice). This proves all fixed/barely subcritical outer sequences without largest-component approximation, including arbitrarily slow divergence of B.

## 5. Outer supercritical, conditional remainder rigor

Suppose c_n>1 and (c_n−1)n^{1/5}→∞. By compactness use arbitrary subsequences with c_n→c≥1. If c=1, ε=c_n−1, ε³ n→∞ and classical emerging giant theorem yields unique giant g=(2+o_P(1)) ε n, with second component o_P(g). If c>1, unique giant size g/n→ρ(c) where ρ(c)>0 solves 1−ρ=e^−cρ, second component o_P(n). These are standard ER results credited above; no novelty. Remove giant, let m=n−g, and c'=m p_n. With probability→1, m≍n; if c=1, m/n→1 and c'=1−(1+o(1))ε; if c>1, m/n→1−ρ(c)>0 and c'→c(1−ρ(c))∈(0,1). In both cases c' bounded positive, (1−c') m^{1/5}→∞, and I(c')/I(c_n)→1: near1 from ε²/2, fixed c from I(c(1−ρ))=I(c) because log(1−ρ)=−cρ. Then log(m I(c')^{5/2}) / log(n I(c_n)^{5/2})→1.

Precisely, condition on the unique giant having a specified vertex set S of size g. Its internal graph must be connected, cross edges absent, all remainder components strictly smaller than g. Independence of disjoint edge families shows conditional remainder law is G(m,p_n) conditioned on max component size<g. For good g as just described, this event has probability→1 uniformly: subcritical progeny tail from §4 applies to G(m,p_n) with exponent I(c')∼ε²/2 near1 and threshold g∼2ε n; m/g * I(c')^−1 g^−3/2 exp(−I(c')g+O(g/m)) tends zero (ε³ n≫ n^{2/5}; for c>1 exponential in n). If c approaches1 uniformly along moving g-good sets, choose deterministic tolerances ↓0 slow enough for giant concentration; checked block inequality uniform as ratios fixed within them. Thus conditional remainder TV distance to unconditioned G(m,p_n)→0 uniformly over good g and sets. The subcritical law §4 applies uniformly over these good m by the sequential characterization (otherwise a deterministic bad subsequence violates proven theorem). The remainder H therefore has asymptotic b'=I(c')^−1 log(m I(c')^{5/2})∼b. Restoring giant changes distinct count by at most one; b→∞. Bad-g probability and nonunique largest vanish. This proves (B) in supercritical case. Varying sign can split subsequences; all compact positive c handled.

## 6. Exact crossover tail and interpretation

Let L=|λ|→∞, put y=L² u/2. Then

F(λ)=(2/L²) ∫_0∞ [1−exp{−B_L y^−5/2 e^−y}]dy,
B_L=A (L²/2)^{5/2}.

The integral ~log B_L. For y≤(1−η)log B_L, the inner mean decreases with y and at the upper endpoint is B_L^η/[(1−η)log B_L]^{5/2}→∞, so integral at least (1−η)(1+o(1)) log B_L. For y≥(1+η)log B_L use 1−e^−x≤x and integrate ≤B_L^−η[(1+η)log B_L]^−5/2, negligible. Middle bounded by length. Let η→0; log B_L~5 log L. Thus F(λ)~10 log L/L². Since nI^{5/2}~|λ_n|^5/2^{5/2} near critical, this matches outer asymptotic exactly.

The heterogeneity window n^−1/5 is wider than usual largest component critical window n^−1/3, but its limiting mean-field profile maximum is at zero. This is an exact distinct-size law, not claim that ordinary lattice critical exponents proven by it or that finite-n graph heterogeneity peak has assigned location. No assumptions about independent component sizes were made: factorial moment argument establishes exactly the finite group occupancy independence needed for LLN. Crossover proof covers all compact positive mean degree sequences; excludes c_n→0 or ∞ outside compact, other random graph models, process-uniform behavior and Gaussian fluctuations. Independent math/source audit required before release.


[Hypercube audit](Audit-Hypercube.md) · [Formal lane audit](Audit-Formal.md). The original lattice scaling exponents and logarithmic tail shape are prior, not asserted new; rigorous ER exact scaling function and constants distinguish this packet.

[Actual finite Bernoulli ER component proof in Lean](ERFiniteOverlap-Lean/README.md): 101 checked declarations, root independent module+importer 202 standard-only or fewer axiom reports, no warnings/admissions. Includes normalized finite edge-set probability, connected component cylinders, ordered disjoint vertex choices, overlap correction and exact first/second factorial moments using the explicit tree-catalog count premise. Cayley enumeration and moving asymptotics remain audited prose.
