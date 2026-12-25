# Exact critical-temperature law for minimum-tree agreement

Candidate manuscript, 25 December 2026. Independent mathematical and prior-work audits required. This concerns the tree edge set, not complete Aldous–Broder/Prim order.

## Abstract
For iid uniform edge costs on K_n and the Gibbs spanning tree of inverse temperature beta_n, we determine the full critical-window agreement law with the minimum spanning tree. When beta_n/n²→b∈(0,∞), its conditional Gibbs probability of the minimum tree converges in distribution over the environment to a Poisson product ∏_{x∈Π}(1+exp(−b x))^−1, where Π is a Poisson point process on [0,∞) of intensity 1/2. In particular the unconditional agreement probability tends to 2^(−1/(2b)). The critical product arises from independent rare off-tree excess labels. The proof controls all other path coordinates in the weighted matrix-tree determinant by local rank counting in the random graph process and rules out multiple rare excess edges assigned to the same tree edge. This sharpens the temperature-order result of our separate audited manuscript and Kúsz's original logarithmic-gap Problem2.

## 1. Model, statements and prior
Let m=n(n−1)/2, U_e independent Unif[0,1] for e∈E(K_n), and M their unique minimum spanning tree (MST), almost surely. Gibbs measure at inverse temperature beta≥0 is Q_beta(T)=∏_{e∈T}exp(−beta U_e)/Z_beta, over trees T, and set P_n=Q_{beta_n}(M), a random variable of the environment. The actual weighted random tree W_{beta_n} sampled conditionally has P(W=M)=E P_n. All limiting distribution/probability statements are annealed over environment unless conditional indicated.

Kúsz, The diameter of random spanning trees interpolating between the UST and the MST of the complete graph, arXiv:2410.18269v2, §1 Theorems1.4/1.5 and Problem2, gave the divergent-ratio sufficient result beta≫n² log n and lower beta≪n² for model agreement, together with separate algorithm-order results. Her Lemma3.2 gives the exact conditional off-tree label law essential below. We credit this lemma and classical matrix-tree and random-graph giant theorems. Our separate manuscript, Kúsz Problem2: sharp temperature orders, 25 December 2026, proved beta≫n² sufficient, beta≪n² vanishing, compact critical ratios bounded away from zero and one, and removed the separate algorithm threshold logarithm. Its determinant trace and order-statistic machinery are reviewed and strengthened here. We do not claim first proof of the small-ratio converse or any exact critical law for the algorithm-order event.

**Theorem 1.** If beta_n/n²→b with 0<b<∞, then
P_n ⇒ P_b := ∏_{x∈Π}(1+exp(−b x))^−1,
where Π is a homogeneous Poisson point process with rate 1/2 on [0,∞). This infinite product converges almost surely to a strictly positive random value less than one. For every fixed real q>0,
E P_n^q → E P_b^q
= exp(−(1/2)∫_0^∞[1−(1+exp(−b x))^−q]dx).
In particular P(W_{beta_n}=M)→exp(−log(2)/(2b))=2^(−1/(2b)).

Together with the divergent-ratio laws, if beta_n/n² tends to 0 or ∞ the annealed agreement tends respectively to 0 or 1. Thus this identifies the precise model-agreement critical function. No quenched almost-sure convergence of P_n across environments is claimed, only distribution and bounded positive moments.

## 2. Exact determinant and independent gaps
For any off-tree edge e, P_M(e) is its unique MST path, f_e the largest-labeled edge on that path, t_e=U_{f_e}, d_e=U_e−t_e>0. Conditional on the identity of M and all its tree labels (call this sigma field G_M), the off-tree labels are independent Unif[t_e,1]. This is Kúsz Lemma3.2, also follows from the cycle characterization: fixing tree labels, exactly the inequalities U_e>t_e are necessary and sufficient for M to be MST, a product of intervals. In particular G_M determines the gap distributions, not their values. Put q_e=exp(−beta_n d_e).

On the (n−1)-dimensional subspace orthogonal to the all-one vector, let b_f be signed edge incidence vectors, w_f=exp(−beta_n U_f), L_M=Σ_{f∈M}w_f b_f b_f^T, positive definite. Let L be analogous all-edge Laplacian. By matrix-tree theorem,
P_n = det(I+A)^{-1},   A=L_M^{-1/2}(L−L_M)L_M^{-1/2}.
The square matrix whose f-th column is √w_f L_M^{-1/2} b_f, indexed by M, is an orthogonal identification between R^{n−1} and the subspace: its product with its transpose is I. In that basis, each non-tree edge contributes A_e=u_e u_e^T, where u_e has entries ±exp(−beta_n(U_e−U_f)/2) on f∈P_M(e), zero elsewhere. This follows from b_e=Σ_{f∈P_M(e)}±b_f along the oriented path. Let u_e^0 be its one coordinate on f_e, residual v_e=u_e−u_e^0, and A_0=Σ u_e^0(u_e^0)^T, diagonal with entry Σ_{e:f_e=f} q_e at f∈M. Define
T_0=Σ_{e∉M} q_e,
T_1=Σ_{e∉M} Σ_{f∈P_M(e), f≠f_e} exp(−beta_n(U_e−U_f)).
By Cauchy–Schwarz,
||A−A_0||_1 ≤ 2√(T_0 T_1)+T_1,                         (1)
where ||·||_1 is nuclear/trace norm, because the cross rank-one norms are ||u_e^0|| ||v_e|| and residual trace norms are ||v_e||². All matrix comparisons here are orthogonal-basis invariant. As A and A_0 are positive semidefinite, along the interpolation C_t=(1−t)A_0+tA the inverse (I+C_t)^−1 has norm ≤1. Differentiating log det along this real segment yields
|log det(I+A)−log det(I+A_0)|≤||A−A_0||_1.             (2)
We will prove T_0 tight, T_1→0 in probability, and rare gaps are assigned to distinct max path edges. These statements imply the claimed Poisson limit.

Maximum MST label tends to zero in probability: for any fixed ε>0, G(n,ε) of labels≤ε is connected whp by the usual cut union bound ∑_{k≤n/2} binom(n,k)(1−ε)^{k(n−k)}→0; then Kruskal uses only those labels. In particular G^*= {max_f U_f≤1/2} is G_M-measurable and has probability tending to one. On G^*, by the conditional gap law,
E(q_e|G_M) ≤ 2/beta_n.                                 (3)
Thus E[T_0 1_{G^*}]≤2m/beta_n=O_b(1), giving tightness. Moreover conditional expectation of T_1 on G^* is bounded by 2S_n/beta_n, where
S_n=Σ_{e∉M} Σ_{f∈P_M(e), f≠f_e} exp(−beta_n(t_e−U_f)). (4)
S_n is G_M-measurable. It is enough to show S_n/n²→0 in probability. Indeed conditional Markov bounds P(T_1>δ|G_M) on G^* by min(1,2S_n/(δ beta_n)), whose expectation tends0 if S_n/n²→0 in probability (bounded convergence in probability). This avoids any illicit conditioning on ranks or random-graph events when using (3).

## 3. Rank spacing and truncation
Let V_1<…<V_m be the sorted numerical labels, and π their independent uniform edge permutation. All MST paths, assignments f_e and Kruskal component sizes depend only on π, not numerical values. The uniform spacings including both boundaries have Dirichlet(1,…,1) law, equivalent to independent Exp(1) variables E_0,…,E_m divided by their sum S. For a gap of j rank positions its numerical difference is a sum of j consecutive E's divided by S. On S≤2(m+1) we have exp(−beta_n gap)≤exp(−beta_n sum_j E/[2(m+1)]). The gamma Laplace transform and a Chernoff bound on the complementary event give, for all distinct ranks r−j,r,
E exp[−beta_n(V_r−V_{r−j})] ≤ q_*^j + exp(−c(m+1)),    (5)
where q_*∈(0,1) is a fixed b-dependent constant valid for all large n since beta_n/[2(m+1)]→b. The constant c>0 can be any sufficiently small fixed bound from the Exp-sum Chernoff inequality, e.g. use mgf at 1/2, yielding exp[−(1−log2)(m+1)]. This inequality holds conditioned on any permutation π, because numerical sorted labels independent.

For a fixed e, every f≠f_e path edge has an earlier rank (strictly), and at most one f per rank difference j. Thus taking only j>L in (4), expectation of this part divided by n² is at most
(m/n²) Σ_{j>L} q_*^j + (m²/n²) exp(−c(m+1)),
which tends to a bound O_b(q_*^L) uniformly in n. Markov therefore reduces S_n/n²→0 to showing that for each fixed positive integer L the *number* of pairs (e,f) in (4) with rank(f_e)−rank(f)≤L is o_p(n²). We prove this purely in the rank process; this count does not require the actual numerical gaps.

## 4. Uniform supercritical rank window
Let H_r be the graph of first r edges of π, with r=0,…,m; Kruskal forest after r has precisely its connected components. For every fixed c>1, by the classical Erdős–Rényi giant theorem for G(n,c/n), largest component size/n→ρ(c) in probability, where ρ∈(0,1) solves 1−ρ=exp(−cρ), the second largest size/n→0. The unique positive root is continuous increasing on c>1, tends to 0 as c↓1 and to1 as c↑∞ (by equation/implicit function, strict derivative sign at positive root). This is the classical giant component theorem, see Erdős and Rényi, On the evolution of random graphs, Publ. Math. Inst. Hung. Acad. Sci.5 (1960), 17–61, Theorems 9a/9b, with the author's edge-density convention G(n,~cn/2). Independent-edge version follows by monotone sandwich from edge-count version; largest-size sandwich is immediate, second-largest follows from uniqueness at slightly spaced fixed edge counts and continuity as below.

We need the following elementary uniformization. Fix constants 1<c_-<c_+<∞. With probability tending to one, for every p∈[c_-/n,c_+/n], there is exactly one component of size≥a n (some a>0) and all others have size at most K=C log n for constant C. Here the graph of labels≤p is the ordinary coupled increasing G(n,p) process.

Proof: choose small ε>0 with ε<ρ(c_-)/4 and choose fine finite grid c_-=a_0<…<a_h=c_+. Choose ε and mesh such that for all adjacent a,b,
b exp(1−a+a ε)≤η<1, and ρ(b)−ρ(a)<ε/4.
This is possible by compactness since a exp(1−a)<1 for a>1, and continuity of ρ. At all finite grid endpoints, the largest component size differs from ρ(a)n by at most εn/8 whp, and every other component has size <ε n/2 whp (and in fact o(n)). The earlier grid giant persists inside the next grid giant, since its size is >ε n and all non-giant components at later grid are <ε n/2. At an intermediate p, the component containing the earlier giant remains macroscopic; any other component of size≥ε n would be disjoint from it and would have to lie within the later grid giant. This would force the later giant to be larger than earlier giant by ≥ε n, contradicting the grid bounds (difference <ε n/2). Thus at every intermediate p, all other components have size <ε n; the macroscopic containing component is unique and size at least a n for a=ρ(c_-)/2.

For no intermediate-sized component, if a vertex subset S of size s, 2≤s≤εn, is a component at any p∈[a/n,b/n], it has some spanning tree present by time b/n and no edge to its complement at a/n. Those conditions involve disjoint sets of labels. Using Cayley and union bound, the probability for existence of such S of size s is ≤
binom(n,s) s^{s−2}(b/n)^{s−1}(1−a/n)^{s(n−s)}
≤ (n/b)s^{−2}[b exp(1−a+a ε)]^s
≤ C' n s^{−2} η^s.
The same bound covers all times in the interval at once. Sum over s≥C log n up to εn (choose C so nη^{C log n}→0), and over finite intervals. Together with the macroscopic uniqueness this proves uniform graph bound.

Now fix c_0,c_1 with 1<c_0<c_1 finite and define r_0=floor(c_0 n/2), r_1=floor(c_1 n/2). Choose c_-,c_+ with 1<c_-<c_0<c_1<c_+. The numbers of labels ≤c_-/n and ≤c_+/n concentrate around c_-n/2 and c_+n/2 with variance O(n), so for fixed L the rank graphs from r_0−L−1 to r_1 are among the p interval of the preceding proof whp. Therefore event E_{core} that every rank graph in that index range has unique giant ≥a n and others ≤K occurs with probability→1. Importantly, E_{core} is determined by π alone. By same fixed-rank giant theorem (or monotone sandwich) H_{r_i} largest size/n→ρ(c_i). Assign every unordered vertex pair to the Kruskal edge at which its endpoints first become connected. If at rank r a tree edge g merges components A,B of sizes A_s,B_s, exactly A_s B_s unordered pairs are assigned there; one is g itself and all others are off-tree edges e with f_e=g. Indeed no such cross edge was previously processed, and Kruskal has joined these endpoints by path with max exactly g after this merge. Subsequent forest edges never alter this path. In particular the total number assigned to rank r<r_0 is ≤n times largest size of H_{r_0} divided by2, since connected pairs count Σ binom(size,2). The total assigned to rank r>r_1 is ≤m−binom(largest size H_{r_1},2). Consequently with high probability the number of off-tree e outside the core divided by n² is bounded above by
(ρ(c_0)+1−ρ(c_1)^2)/2+o(1).                            (6)
This can be made arbitrarily small by taking c_0 close to 1 and c_1 large, after fixing L.

## 5. Recent path-pair count
Fix L, c_0,c_1, K=C log n as above. At each rank r in [r_0,r_1], if selected edge g is accepted by Kruskal, it merges two components A,B of prefix forest H_{r−1}. Condition on the entire prefix permutation through r−1. The next edge is uniformly distributed among m−r+1 remaining edges. Conditional on merging a specified pair of components, its endpoints are independent uniform in A,B, because every cross edge is unseen. Do not condition on future good events in this argument.

For each f of earlier rank r−j, 1≤j≤L, that is a previously accepted tree edge, count off-tree e assigned to g with f in P_M(e). Such path within the newly joined tree uses paths from the endpoints of e to those of g, in A and B. If f belongs to neither A nor B then count zero. At most A_s B_s assigned e total (including g only overcounts). We examine cases on E_{core}. The estimates below hold in expectation restricted to E_{core} by replacing its indicator by prefix-local conditions that imply the corresponding bounds; in particular endpoint uniformity is not invoked conditioned on the full E_{core}.

(a) If both components small (size≤K), at most K² assigned pairs, independent of endpoints; contribution from all L earlier f≤LK². One can use the same bound for all outcomes where prefix graph has all non-giant components ≤K and the chosen merging pair both small.

(b) If f lies in the giant side, say A, and B small, consider the two parts produced by deleting f in its current A tree. The smaller part size s_f is at most (L+1)K. To see this, at acceptance of f (within previous L ranks) its components have smaller side≤K on the core good event. In ≤L subsequent merge operations the smaller cut side increases by at most K per merge: if new attached component size≤K, obvious; otherwise the current component containing f must have size≤K (since every such merge has smaller side≤K), and the untouched f cut part remains size≤K. Other merges do not change it. This bound is a property of already seen prefix edges, so even on E_{core} one may impose the corresponding prefix condition and retain uniform endpoints at current g. Given prefix and chosen pair A,B, the expected number of all A×B vertex pairs e whose path through g contains f is
B_s · [s_f/A_s · (A_s−s_f) + (A_s−s_f)/A_s · s_f]
= 2B_s s_f(A_s−s_f)/A_s ≤2K(L+1)K.
The expression counts exactly the choices of e's A endpoint lying opposite g's endpoint in the f cut, and all choices of e's B endpoint. This upper bounds the off-tree e count. Even though E_{core} could depend on future, its restricted expectation is bounded by the unrestricted prefix-local conditional expectation after enforcing these size conditions. Summing at most L earlier f yields O(L²K²) at this rank in expectation (and no need for a conditional assertion about future good event).

(c) If f is in a small side when g merges it with giant, its prefix component has size≤K. For each earlier f, condition on prefix: if its component is size≤K, probability the next edge joins that component to any other is at most K n/(m−r+1)≤4K/n for all sufficiently large n in this O(n)-rank window. In the case being counted, A_s B_s≤nK. Thus its expected contribution restricted to this case ≤4K². Sum at most L choices, gives O(LK²) per rank. This estimate does not require any conditional independence of later components; we only condition immediately before current g, with f component already determined.

Altogether expected near-pair count for rank r restricted to E_{core} is O(L²K²), with constants fixed by c_0,c_1. At most O(n) rank values are involved, so expected total near-pair count on E_{core} is O(n L² K²)=o(n²). Markov plus P(E_{core}^c)→0 proves core count=o_p(n²). Outside core, each assigned e has at most L earlier f eligible by rank, so outside pair count divided by n² is bounded by L times (6). For fixed L, choose c_0↓1,c_1↑∞ to make that arbitrarily small, and then n→∞. This proves the full near-pair count/n²→0 in probability for each L. Together with rank spacing truncation in §3 (take L sufficiently large first for a given tolerance) we obtain S_n/n²→0 in probability as claimed.

Consequently by (3)–(4), T_1→0 in probability, and T_0 tight. Equations (1)–(2) prove
log det(I+A)−log det(I+A_0)→0 in probability.           (7)

## 6. Rare gaps use distinct maximal edges
Let B_f = #{e∉M:f_e=f}. As above B_f=A_s B_s−1 at its Kruskal merge. Within rank core on E_{core}, max B_f≤nK because one side small (or both). Outside the core total B_f divided by n² obeys (6). Taking c_0↓1,c_1↑∞ and then n→∞ shows
Max_f B_f / n² →0 in probability.                      (8)
This statement, as well as B_f, is G_M-measurable: the assignments depend only on MST and its edge label order/paths, not off-tree ranks. The proof used the full permutation, but the concluded quantity depends only on tree data.

For fixed D>0, mark an edge rare if n²d_e≤D. Conditional G_M and on G^*, rare probability ≤2D/n², independently for non-tree edges. The expected number of distinct rare pairs sharing a max f is bounded by
(2D/n²)^2 Σ_f binom(B_f,2) ≤ 2D² (max_f B_f/n²) (Σ_f B_f/n²).
Since Σ B_f=m−n+1 and (8), conditional probability of any collision tends to zero in probability and hence unconditionally (bound by 1 and G^* whp). Thus for every fixed D, with probability tending to one, all rare gaps use distinct f.

For the far gaps, using conditional gap law on G^* and b_n=beta_n/n²→b>0,
E[Σ_{e:n² d_e>D} q_e|G_M] ≤ 2(m−n+1) e^{-b_n D}/beta_n ≤ C_b e^{-bD/2}
for n large. Markov gives a tail negligible as D→∞. Since A_0 diagonal entries Σ_{e:f_e=f}q_e, and on the no-collision event for rare edges each f receives at most one rare q_e, the logarithm of its determinant after removing far edges equals Σ_rare log(1+q_e). Adding the far terms changes log determinant and also full Σ_e log(1+q_e) by at most Σ_far q_e each, from derivative of log(1+x)≤1. Thus for fixed D and then D→∞, 
log det(I+A_0)−Σ_{e∉M} log(1+q_e)→0 in probability.     (9)
Combined with (7), since all log determinants and sums nonnegative, exponential on their negatives is 1-Lipschitz and yields
P_n − Y_n→0 in probability,  Y_n=∏_{e∉M}(1+exp(−beta_n d_e))^−1. (10)

## 7. Poisson limit and exact critical function
The scaled gap point process Σ_{e∉M} δ_{n² d_e} converges in distribution on bounded windows to homogeneous Poisson rate1/2. Here is the proof via conditional Laplace functionals. For any continuous nonnegative function F supported on [0,D], since max t_e→0 in probability, on that high-probability event n²(1−t_e)≥D for all e, and
E[exp(−Σ_e F(n²d_e))|G_M]
=∏_{e∉M}(1−α/[n²(1−t_e)]),
α=∫_0^D[1−exp(−F(x))]dx.
Uniform 1/(1−t_e)→1 in probability. There are m−n+1 terms; linear sum→α/2, square sum→0. Thus product→exp(−α/2) in probability, and expectation as well by boundedness. This characterizes the PPP. For the infinite product we may either truncate and apply the exponential tail bound of §6, or compute all positive moments exactly as follows.

For fixed q>0, conditional G_M,
E[Y_n^q|G_M]
=∏_{e∉M} (1−α_{n,e}/[n²(1−t_e)]),
α_{n,e}=∫_0^{n²(1−t_e)} [1−(1+exp(−b_n x))^{-q}] dx.
On G^* the upper limits ≥n²/2. The integrands converge pointwise to the b expression and are dominated by C_q exp(−b x/2), e.g. by integrating the derivative of 1−(1+y)^−q over y∈[0,exp(−b_n x)]. Thus α_{n,e} converges uniformly on G^* to α_q=∫_0^∞[1−(1+exp(−b x))^-q]dx<∞. Again uniform 1/(1−t_e)→1 in probability; logarithmic product tends to −α_q/2 in probability and expectation of product→exp(−α_q/2). The sum of log(1+exp(−b x)) over the rate1/2 PPP is finite almost surely by its finite mean, and strictly positive almost surely since there is at least one point (indeed infinitely many). Its exponential negative is P_b∈(0,1); the standard Poisson Laplace formula gives matching moments exp(−α_q/2). Compact support [0,1] implies probability law determined by integer moments (polynomial approximation), so Y_n⇒P_b. Equation (10) and boundedness prove the same for P_n and all positive real moments. For q=1,
α_1=∫_0^∞ exp(−b x)/(1+exp(−b x)) dx=(log2)/b,
giving Theorem1.

## 8. Literature scope
Primary Kúsz arXiv:2410.18269v2 (Nov26 2024) §1.2 Problem2 and Thm1.5 verified; no critical function in that theorem. Prior Lemma3.2 exact conditional uniform off-tree law credited; Kúsz's proof uses abundance of close exchange edges for low-ratio converse. Our rank-spacing det trace upper threshold preceding manuscript and standard electrical/matrix-tree theorem are credited. Classical giant-size result Erdős–Rényi 1960 above is the only graph process asymptotic input; uniform non-giant logarithmic size across compact supercritical interval was proved directly by finite-grid and spanning-tree enumeration rather than asserted. Prior search on Dec25 2026: direct WRS catalogue 12,447 works/12,635 searchable PDF versions, source ID 2410.18269 earlier zero, title/summary 'minimum spanning tree Gibbs critical Poisson product' and 'Kusz critical tree Gibbs agreement Poisson' zero; fulltext 'minimum spanning tree Gibbs critical Poisson agreement' and 'Kusz tree Gibbs critical Poisson' zero. Indexed critical threshold searches found source, surrounding random graph/MST literature and the earlier threshold order, no exact product/function match. Provisional priority screen, not settled originality. No human expert review, Lean formalization, actual material claim, or full algorithm-order critical law is asserted.
