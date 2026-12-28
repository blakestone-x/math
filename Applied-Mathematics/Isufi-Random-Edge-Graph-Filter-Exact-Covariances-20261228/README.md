# Exact moments of randomly sampled graph filters: covariance formulas, edge-local normalized Laplacian oracle, and sharp scalar-bias classification

Two independent mathematical/source audits passed; external review and historical priority remain provisional. Source: Elvin Isufi, Andreas Loukas, Andrea Simonetto, Geert Leus, *Filtering Random Graph Processes Over Random Time-Varying Graphs*, IEEE Trans. Signal Process. 65 (2017), DOI 10.1109/TSP.2017.2706186, arXiv:1705.00442, https://arxiv.org/pdf/1705.00442. Direct PDF p5 physical (zero P4), Section IV lines617–624 identifies closed-form output variance for FIR/ARMA on RES graphs as open. Physical p9 (P8) Section V lines1192–1204 Remark7 asks for explicit mean normalized Laplacian and observes scalar rescaling is difficult. Section II lines165–194 permits symmetric local graph shift, including standard combinatorial and normalized Laplacian and deterministic translations. It does not prescribe the isolate convention in the inspected definition; both common conventions below are treated explicitly. RES lines308–351: independent Bernoulli edge activation, independent time graph realizations, independent graph and signal realizations, signal snapshots independent with arbitrary within-snapshot covariance; extensions include deterministic time-varying means/covariances. Equations (5), (7) specify the actual FIR and parallel ARMA, and (8) already gives ARMA mean. Proposition4 Eq18–19 already gives an exact ARMA recursive covariance in terms of entry covariances (credit prominently); our closed nonrecursive formulas and polynomial graph-specific moment oracle complete this task for the stated standard shifts. No claim the generic tensor covariance recursion or mean-square stability criterion is novel.

Prior: classical iid jump linear systems moment lift, e.g. G. Kotsalis, A. Megretski, M. A. Dahleh, *Balanced truncation for a class of stochastic jump linear systems*, IEEE TAC53 (2008) 2543ff, https://www.mit.edu/~dahleh/pubs/Kotsalis.IEEE_Dec09.Balanced.Truncatin.pdf; M. Ogura and C. F. Martin, *Generalized joint spectral radius and stability of switching systems*, LAA439 (2013) 2222–2239 DOI10.1016/j.laa.2013.06.028, spectral-radius mean stability, and arXiv:1409.6032. Chung–Radcliffe *On the spectra of general random graphs* https://www.math.cmu.edu/~mradclif/papers/spectrarandomgraphs.pdf and Lu–Peng *Spectra of edge-independent random graphs*, EJC20(4) P27 (2013), are prior normalized-Laplacian spectral concentration, not exact expected random normalization. New candidate: exact graph-local normalized moment formulas and scalar-bias complete classification, plus explicit source FIR all cross terms and stationary ARMA covariance resolvent. The source's open question for completely arbitrary globally defined local shifts can be answered by a finite graph-state sum and tensor formula, but polynomial extraction is only asserted for standard unweighted Laplacians, plus weighted combinatorial. No general system-theory first claim.

Priority gate current internal repo exact ID1705.00442 returned zero. Live WRS catalog 13,749 titles/13,943 versions exact ID zero, normalized Laplacian search zero at checked response, graph filters broad 55 unrelated/fuzzy titles (no matching source title among inspected first results). Live Diderot 330 search graph filter zero. Conventional indexed exact source, covariance, graph sampled normalized expectation, related keywords found original paper/thesis and above general priors, no exact matching four-vertex oracle found; priority provisional. No practical runtime benchmark or deployment claim.

## 1. Model and two graph moment objects

Let finite undirected simple base graph G=(V,E), n=|V|. Each edge e independently active with probability p_e∈[0,1], sampled identically and independently at each integer time. Source uses positive p_e on E, allowing zero just removes edge. A_t adjacency, D_t diagonal degree. Write L for a generic sampled graph shift: real symmetric and any function of current sampled graph, bounded automatically for finite graph-state support. Standard shifts:

- Combinatorial L_c=D−A, or with deterministic nonnegative edge weights w_e, D weighted degrees and A weighted adjacency.
- Normalized adjacency J=D^(−1/2) A D^(−1/2), with zero inverse at degree zero; normalized Laplacian L_n=I−J (unit diagonal at isolated vertices) or L_n^0=diag(1_{D_i>0})−J (zero diagonal at isolates); deterministic shifts and scaling of either. Both standard conventions agree on nonisolates but differ on isolates; source does not explicitly fix in inspected model. The exact formulas below apply to both and their translations, not silently identify them.

Define H=E L and linear transfer T(X)=E[L X L] for complex n×n X, and T0(X)=T(X)−H X H. In column vectorization T has real symmetric n²×n² matrix K=E[L⊗L]. Entry T_{(i,j),(u,v)}=E[L_{iu}L_{vj}] using standard consistent ordering. These two deterministic objects suffice for exact second moments of source filters. For any arbitrary graph-shift rule, finite sum over graph states weighted ∏ p_e^b(1−p_e)^(1−b) defines H,T, but may be exponential; below standard shift oracle avoids it.

## 2. Exact normalized mean and all second moments with at most four marked vertices

First unweighted. Let X_e independent Bernoulli p_e. For distinct i,j with e=ij∈E, J_ij=X_e/√(D_iD_j), setting zero when X_e=0 (no 0/0). Let B_i^{−j}=Σ_{k≠j:ik∈E} X_ik. Condition X_e=1. Then B_i^{−j}, B_j^{−i} independent since disjoint edge sets, even if common neighbor exists. Thus

E J_ij = p_ij E[(1+B_i^{−j})^−1/2] E[(1+B_j^{−i})^−1/2].       (A)

Each scalar factor computed from coefficients of probability generating polynomial ∏_{k≠j:ik∈E}(1−p_ik+p_ik z). If ij nonedge, entry zero. Diagonal expectation of L_n is one, of L_n^0 is 1−∏_{e incident i}(1−p_e). Thus exact mean of all normalized shifts.

For any product of at most two entries of J and/or isolation matrices (and deterministic identity), collect all distinct endpoint vertices into S, |S|≤4. For a J_ij factor require e=ij active; if any required nonedge or inactive, product zero. Condition on the entire induced-edge configuration on S, at most 2^6=64 possibilities. Distinct required edge factors counted once in probability because Bernoulli X_e^q=X_e for positive integer q. Under this configuration b, each D_i=h_i(b)+B_i^out, where h_i counts active internal edges, B_i^out sums incident edge indicators to V\S. Across i∈S the latter collections use disjoint edges (common outside neighbors still different edges!), hence independent. For each i, the product of involved normalized denominators gives D_i^(−q_i/2), where q_i is number of appearances as endpoint of a J factor, so q_i∈{0,1,2}; any nonisolate diagonal factors give 1_{D_i>0}, multiplicity irrelevant. Define f_i(d)=d^(−q_i/2) 1_{d>0}^{epsilon_i} for d>0; if d=0, choose value0 for any negative exponent (irrelevant since required active edges ensure positive degree), 0 if only nonisolate indicator, otherwise 1. For shifted Laplacian use linear expansion into diagonal and −J; no new random factors.

Conditional expected product equals product over i∈S of G_i(h_i;q_i,epsilon_i), where

G_i(h;q,epsilon)=Σ_{m=0}^{n−|S|} [z^m] ∏_{j∈V\S:ij∈E}(1−p_ij+p_ij z) · f_i(h+m).

Multiply by internal-config probability and sum over allowed b; this computes every entry of K and H exactly. Repeated indices, equal/reversed edges, shared endpoints, adjacent disjoint edges, and isolate diagonals automatically handled. No assumptions of independence of normalized matrix entries.

Complexity: for each at-most-four marked vertices, the external Poisson-binomial distribution computes by ordinary successive degree convolution in O(n²) arithmetic steps and O(n) storage per vertex. At most 64 internal patterns, evaluation O(n) each. Hence O(n²) operations per entry pair, O(n^6) to form all n^4 entries of K, and O(n^4) persistent storage. Counting arithmetic over reals with square roots (or radicals symbolic); no polynomial bit complexity claim for exact algebraic numbers with unrestricted probabilities. Sparse improvements possible but not needed. Compare explicit sum over 2^|E| graph configurations, which is avoided entirely here.

Weighted extension: fixed w_e>0 (zero remove), J_ij=w_ij X_e/√(D_iD_j), D_i=Σ w_e X_e. Same factorization and internal 64 configurations applies, include deterministic weight product for required J factors. Weighted external sums no longer have polynomial-length degree arrays in general; nevertheless exact one-dimensional integral for q>0 and h>0 (required active internal edge):

E[(h+B_i^out)^−q/2] = 1/Γ(q/2) ∫_0^∞ t^{q/2−1} e^(−ht) ∏_{j outside}(1−p_ij+p_ij e^(−w_ij t)) dt.

This follows Gamma integral and independent indicators; finitely convergent because h>0, epsilon nonisolate automatic. For q=0, only possible factor nonisolate probability is 1 if h>0 and 1−∏(1−p) otherwise (or factor1 if no indicator). Thus weighted normalized moments have exact products of 1D integrals and at most 64-term sums, not exponential configuration enumeration. No exact polynomial arithmetic bound for arbitrary weighted normalized integrals. Weighted combinatorial moments are directly polynomial: write L=Σ_e w_e X_e b_e b_e^T−cI with b_e=e_i−e_j (and permitted deterministic affine scale). Then H from means and

T(X)=H X H+Σ_e w_e² p_e(1−p_e) (b_e b_e^T) X (b_e b_e^T)

(scale edge weights by shift scaling if applicable). This is simply independent edge covariance, included for completeness.

## 3. Exactly when uniform thinning permits scalar debiasing of normalized adjacency

Let base connected nontrivial (at least one edge), unweighted, p_e=p∈(0,1) common. d_i original degrees, J_G deterministic normalized adjacency. Then (A) gives

E J_ij/J_G,ij = p f_{d_i} f_{d_j},  f_d=√d E[(1+Bin(d−1,p))^−1/2] = p^−1 E√(Bin(d,p)/d).

Last identity is binomial size-bias: E√D=E[D/√D]=dp E[(1+Bin(d−1,p))^−1/2] with zero contribution at D=0. The function f_d strictly increases for d≥1: for d+1 Bernoulli variables, their full sample mean equals average of all d-element leave-one-out means; strict Jensen for sqrt on [0,1] gives E√(mean_{d+1})>E√(mean_d), because positive probability of both 0 and 1 among d+1 creates unequal leave-one-out means. This applies to every fixed p∈(0,1).

Therefore E J=q J_G for some scalar q iff f_{d_i} f_{d_j} takes same value on every edge. Along each length-two path endpoints have identical f and hence degree. Connectedness implies either graph has odd cycle, all degrees equal, or graph bipartite and each shore has constant degree. Conversely those regular or bipartite biregular graphs indeed satisfy common scalar q=p f_d² or p f_{d_A}f_{d_B}. Proof of degree inference: any two vertices joined by even walk share f; in bipartite graph this is exactly the shores; odd cycle in connected graph allows parity change in any walk by detour, all same. Isolated vertices outside nontrivial components contribute zero adjacency; on disconnected graph global scalar iff each nontrivial component of those types and same q across components. This gives exact classification of source scalar normalization issue for L_n−I under unit-diagonal isolate convention (it equals −J). In particular c-dependent sampling cannot be corrected by one scalar in an arbitrary irregular graph. For p=1 no bias, trivial separate case.

For L_n=I−J with unit isolate diagonal, E L_n=q L_{n,G} forces q=1 by diagonals. But E√(D/d)<√p by strict concavity for p∈(0,1), so f_d<1/√p and each normalized edge ratio p f_{d_i}f_{d_j}<1. Thus no scalar proportionality on any base graph with edge. For zero-diagonal isolate convention L_n^0, a graph with at least one nontrivial component has proportionality only if all nonisolated degrees are one (disjoint edges). Indeed q must equal P(Bin(d_i,p)>0)=1−(1−p)^d_i for every nonisolated vertex, strictly increasing in d_i, so a global q forces common d. Cauchy–Schwarz yields p f_d²=[E√(D/d)]²/p ≤P(D>0), equality iff positive D is almost surely constant, equivalently d=1 for 0<p<1. That proves necessity and sufficiency q=p on a matching plus isolates. The same per-component argument. For deterministic shift L_n^0−I, offdiag condition unchanged but diagonals in base are 0 for nonisolates while random expected shift diagonal −(1−p)^d<0: no scalar proportionality for any graph with an edge. This explicitly distinguishes isolate conventions, rather than claiming scalar statement on ambiguous normalized shifts. Scalar debiasing classification concerns exact equality of graph shift means, not accidental equivalence for a particular constant filter.

Simple finite check example path of length two has degrees1,2,1, biregular; q=p f1 f2=p[√2(1−p)+p]. Path of length three has central edge degree2–2 and end edges degree1–2, unequal ratios for 0<p<1. Complete graph and even cycles regular; stars biregular. Exact examples not required.

## 4. Full closed FIR output covariance: all shared suffixes

Use exactly source Eq(5). At output time t+1, let P_k=L_t L_{t−1}⋯L_{t−k+1}, and P_0=I. Input times s_k=t−k+1. Then z_{t+1}=Σ_{k=0}^K φ_k P_k x_{s_k}. Assume signal snapshots independent in time, means μ_s and covariance C_s (Hermitian), all independent of all graph draws, as source. Then mean m=Σ φ_k H^k μ_{s_k}. Define R_{kl}=E[(P_k x_{s_k})(P_l x_{s_l})^*]. Exact all k,l:

R_{kk}=T^k(C_{s_k}+μ_{s_k} μ_{s_k}^*),

R_{kl}=T^l(H^(k−l) μ_{s_k} μ_{s_l}^*)  for k>l,

R_{kl}=R_{lk}^* for k<l.

Proof: for k>l split P_k=P_l Q where Q independent older sampled matrices, independent of P_l, EQ=H^(k−l). Distinct input snapshots independent and independent all graph matrices. Hence inner pre-shared-suffix moment is H^(k−l)μ_{s_k}μ_{s_l}^*, then integrate common P_l by l successive transfers. For k=l same input second moment. This is exact, including k=0 empty product; no false independence of paths because shared suffix kept. Thus

Cov(z_{t+1})=Σ_{k,l} φ_k conjugate(φ_l) R_{kl}−m m^*.

Trace/n is source Eq12 variance averaged nodes; diagonal gives every node. No stationarity required. Optional identical-time mean μ, C yields direct substitution. Standard matrix multiplication or K-vectorization computes powers in finitely many operations, polynomial n,K for moment oracle shifts. This formula is nonrecursive in graph realization time, uses fixed deterministic moments, and includes all cross-filter terms. Not a generic statistical claim beyond source temporal independence.

## 5. Exact ARMA steady covariance and finite-time nonrecursive expansion

Source (7): y_{t+1}^{(i)}=ψ_i L_t y_t^{(i)}+φ_i x_t, z_{t+1}=Σ_{i=1}^K y_{t+1}^{(i)}. Coefficients complex allowed, use Hermitian covariance not plain transpose. Let initial memories independent of graph/signal future with finite second moments. Write m_{i,t}=E y_t^{(i)}, P_{ij,t}=E[(y_t^{(i)}−m_{i,t})(y_t^{(j)}−m_{j,t})^*]. Then

m_{i,t+1}=ψ_i H m_{i,t}+φ_i μ_t,
P_{ij,t+1}=ψ_i conjugate(ψ_j) T(P_{ij,t})+Q_{ij,t},

Q_{ij,t}=φ_i conjugate(φ_j) C_t + ψ_i conjugate(ψ_j) T0(m_{i,t} m_{j,t}^*).

This is the block form of source Proposition4 (credit); derive by centering, expanding (L−H)m and centered state term ψ_i L(y−m), innovation φ_i(x−μ); independence and zero means remove cross terms. T0 exact covariance contribution, must keep nonzero mean. Complex conjugate necessary per source background notation Hermitian even if their printed Prop4 uses transpose. With a_{ij}=ψ_i conjugate(ψ_j), exact finite time

m_{i,t}=(ψ_i H)^t m_{i,0}+φ_i Σ_{s=0}^{t−1} (ψ_i H)^(t−1−s) μ_s,
P_{ij,t}=(a_{ij} T)^t P_{ij,0}+Σ_{s=0}^{t−1}(a_{ij} T)^(t−1−s) Q_{ij,s}.

This gives time-varying covariance closed in finite sums. Under constant signal mean μ and covariance C, stability condition of source max|ψ_i| sup||L||<1 suffices, but the exact larger mean-square stable region is below. For it, m_i=φ_i(I−ψ_i H)^−1 μ, and unique limiting block covariance

P_{ij}=(I−ψ_i conjugate(ψ_j) T)^−1 [φ_i conjugate(φ_j) C + ψ_i conjugate(ψ_j) T0(m_i m_j^*)].

Output Cov(z)=Σ_{i,j}P_{ij}. Every inverse is linear on n² complex-dimensional vectorized space. This is exact nonrecursive steady law, including shared random graph correlations between different parallel branches. It is not stationary distribution claim if higher input law varies despite fixed first two moments; only limiting first/second moments. Arithmetic O(K² n^6) via dense elimination for K² systems (and O(K n³) mean inverses) plus graph moment computation; no speed superiority claim for practical dimensions. FIR naive polynomial powers similarly e.g. O(K^3 n^6) is conservative, and can use applications instead of storing all powers.

## 6. Sharp mean-square memory stability, and exact improvement over worst-case graph norm

Let R=ρ(T), spectral radius of K. For symmetric L, T is self-adjoint in Hilbert–Schmidt inner product and positivity preserving on positive semidefinite matrices (matrix order, not necessarily positive semidefinite as a superoperator). We show

max_i |ψ_i|² R < 1 iff every deterministic (or independent finite-second-moment random) initial filter memory in the homogeneous zero-input recursion tends to zero in mean-square norm; convergence exponentially in this case.

This is classical moment-lift criterion specialized to our exact graph moment oracle; no first general stability claim. Proof without irreducibility assumptions: For m-th product P=L_{m−1}⋯L_0, T^m(X)=E[P X P^*]. For any complex X of operator norm≤1, and unit vectors u,v,

|u^* T^m(X) v| ≤ E||P^*u||||P^*v|| ≤ [u^*T^m(I)u · v^*T^m(I)v]^1/2 ≤ ||T^m(I)||.

Thus norm of T^m as operator from op-norm to op-norm equals ||T^m(I)||, via X=I. This proves spectral radius R controls the growth of the homogeneous second-moment recursion. If |ψ|² R<1, all moments decay. Conversely if every deterministic initial memory in one branch has mean-square tending zero, summing over basis-vector initializations implies |ψ|^(2m) tr T^m(I)→0 and hence ||(|ψ|² T)^m||→0 (positive T^m(I), trace dominates norm). Finite dimension implies spectral radius strictly <1 (otherwise an eigenvector has modulus≥1 and cannot decay). This proof covers equality, R=0 and all reducible cases. A single unstable branch makes full memory vector unstable regardless possible output cancellation; no claim of output instability under arbitrary coefficient cancellation.

Under condition, |ψ_i|² R<1 implies |ψ_i| ||H||<1: ||H^m||²=||E P||²≤||E[P^*P]||=||T^m(I)|| since symmetric iid reversed product law, then take mth roots and use spectral formula. For every pair i,j, |a_{ij}|R<1, so resolvent exists; finite recursion with constant asymptotic means and C converges to displayed inverse by geometric convolution. Source sufficient bound uses R≤sup||L||², which may be strict. Example single graph edge active Bernoulli p, L_c=X_e b b^T, ||L_c|| max2, T rank-one with R=4p; |ψ|<1/(2√p) is exact stable range, strictly larger than source 1/2 for p<1. Shifted or normalized cases compute same oracle. This examples shows improvement mathematically, not numerical performance.

## 7. Scope and practical interpretation

The two direct source questions are addressed as follows: exact finite-time FIR and stationary/time-varying ARMA powered covariance for the source independent snapshots, plus exact H,T computation without graph-state enumeration for standard normalized and combinatorial shifts, and precise common-probability scalar-bias classification. Generic covariance recursion was already in their Proposition4; generic finite dimensional resolvents and mean-square stability are classical. Novelty provisional specifically for graph-local solution and classification/closed source formulas. If arbitrary user-defined L depends globally on sampled edges, only formal finite state moment sum is promised; no polynomial extraction without structural restrictions. Weighted normalized integral formulas exact, not polynomial bit-time. Edge-dependent temporal correlations, dependent graph/input, nonsymmetric directed shifts, learning unknown p_e and inference guarantees excluded. No external human review, Lean, empirical deployment or practical engineering savings claim. Independent reviewers required.


[Energy audit](Audit-Energy.md) · [Prior audit](Audit-Prior.md). Numerical independent enumeration sanity checks support the algebra; not a performance claim.
