# The polynomial giant-component exponent beyond the critical window of growing random graphs
Internally audited proof; historical priority remains provisional.

## Source, exact statement and result

Joost Jorritsma, Pascal Maillard, Peter Mörters, "The critical percolation window in growing random graphs", arXiv:2512.18937v1, Dec 22 2025, https://arxiv.org/html/2512.18937v1 (Definition 2.1, Eq.2.1–2.2, Conjecture 2.6, Remark 2.11). The graph on [n] has mutually independent unordered edges with probabilities p_{ij}=(β_n i^{-γ}j^{γ−1})∧1 for i<j, fixed 0≤γ<1/2. Put a=1/2−γ>0, β_c=a/2, L=log n, A_n=4β_c(β_n−β_c)L². Assume β_n→β_c. Source Theorem 2.2 gives largest component order √n/log n for A_n tending to A<π², with precise window-dependent scale; Corollary 2.4 gives only ≫√n/log n above π². The source Conjecture 2.6 predicts, for liminf A_n>π², that the largest component divided by n exp(−(π/2)/sqrt{4β_c(β_n−β_c)}) converges to a positive constant. Remark 2.11 explicitly expects susceptibility n^{-1}Σ_C|C|² to diverge in this regime, but leaves this unresolved. The infinite-order limiting giant fraction as β↓β_c after n→∞ is known, Eq.2.4, and is not claimed new.

Theorem. If A_n→A∈(π²,∞], then
 log |L_n| / log n → 1−π/(2√A) in probability,
where π/√∞=0. More generally, for every finite A_0>π² with liminf A_n>A_0, and every δ∈(0,1−π/√A_0), there exists a finite constant C such that
 P(|L_n|≥ n^{(1+δ)/2}/(log n)^C)→1.
In particular, if liminf A_n>π² then n^{-1}Σ_C |C|²→∞ in probability (and expectation), indeed at least n^δ/(log n)^{2C} with probability tending to one for some δ>0. This gives the complete above-window divergence assertion in Remark 2.11 and exact polynomial exponent of Conjecture 2.6; it does NOT prove convergence to its predicted constant, its finer subpolynomial normalization, uniqueness of a giant at this scale, or the equality/boundary regime A_n→π².

Upper and lower proofs use a common age-truncated Toeplitz spectral calculation. The lower proof constructs many disjoint weighted branching trees, keeping type-wise depletion small in exponentially growing age bins even when total sizes are large, and joins them by an independent tiny sprinkle between oldest-bin vertices. The method avoids any approximation by a single branching process up to an unrealistically large unweighted population.

Prior gate before derivation: exact ID 2512.18937 returns no repository result at observed main 41552979; source family author names should be rechecked before public release. Direct live WRS paper search at 13,749 papers / 13,943 versions returned zero for exact ID and 51 unrelated for "growing random graph". Indexed Project Diderot/Hexagon/Luminary/EulerSolve exact source returned none. Current Maillard author research page https://www.math.univ-toulouse.fr/~pmaillar/research.html lists same 2025 preprint, no follow-up found in conventional searches. These checks are incomplete, so priority provisional. Source explicitly credits fixed-β infinite-order fraction, Eq.2.4, which is distinct from simultaneous n,β_n. No first general branching approximation or sprinkling claim; classical methods and minmax calculations used here.

## 1. Discretizing the old-age cutoff and symmetric mean matrix

It suffices in lower proof to consider β_n=β_c+A_0/(4β_c L²) exactly for a fixed A_0>π²: if actual parameter is eventually larger, monotone edge coupling transfers the result. For matching upper with A_n→A<∞ we use actual β_n. Fix δ∈(0,1), put m=ceil(n^δ), h=L^{-4} and K=floor(log(n/m)/h). Partition the labels from m to m exp(Kh) into K bins indexed i=0,…,K−1, with bin i comprising integers in [m exp(ih), m exp((i+1)h)); endpoint rounding conventions are immaterial and can be fixed as half-open intervals including final label only if strictly below endpoint. Denote counts N_i. Uniformly,
 N_i=(1+O(h+m^{-1}h^{-1})) m h exp(ih).
In particular N_0 is comparable to m h, N_{K−1} comparable to n h; K~(1−δ)L/h. For upper bounds include one extra bin, and if its endpoint exceeds n add fictitious vertices until that full endpoint, allowing n'=n(1+O(h)) total. This can only increase sizes of components on young labels or path counts. For lower bounds ignore leftover vertices, which can only decrease the largest component.

For vertices x in bin i and y in bin j with x≠y, their connection factor q(x,y)=(min(x,y))^{-γ}(max(x,y))^{γ−1} is uniformly within multiplicative 1+O(h+m^{-1}h^{-1}) of
  h exp(−ah|i−j|)/sqrt(N_i N_j).
Indeed for x=m e^{ih}, y=m e^{jh}, i≤j, q=m^{-1} exp(−γ ih−(1−γ)jh), whereas expression on the right equals this times 1+O(h+m^{-1}h^{-1}); each actual log-age differs from its left endpoint by at most h. Within a bin exactly the same bound holds, irrespective of order. Set R_{ij}=r^{|i−j|}, r=e^{−ah}. The symmetric block mean approximation is β_n h R. For an upper bound, replace p_{xy} by C_{ij}=b^+ h R_{ij}/sqrt(N_i N_j) including artificial diagonal entries x=y, with b^+=β_n(1+C(h+m^{-1}h^{-1})), C fixed sufficiently large. This nonnegative symmetric matrix on all vertices has nonzero spectral block b^+ h R acting on normalized bin indicators. Entrywise dominance implies norm bound on the true nonnegative symmetric P by Rayleigh applied to |v|. The slight shift b^+−β_n=o(L^{-2}).

For lower proof let N_i'=floor((1−ε)N_i), ε=L^{-4}; these are trial-set sizes, not actual deletion counts. Choose ζ>0 sufficiently small and put b=β_n−ζ/L². Define artificial base graph with independent edges of probability
 p^B_{xy}= b h R_{ij}/sqrt(N_i' N_j'), x≠y.
Its mean when testing exactly N_j' potential new targets of bin j is M_{ij}=N_j' p^B_{xy}=b h R_{ij} sqrt(N_j'/N_i'). Independently sprinkle only amongst vertices of bin 0 with probability p^S=ζ/(C m L²) for a sufficiently large fixed C. Since N_i'/N_i=1−O(ε+1/N_0), uniformly p^B_{xy}≤(β_n−ζ/(2L²)) q(x,y) for large n (all binning, depletion and integer rounding errors o(L^{-2})). In bin 0, q(x,y)≥c/m, hence p^B+p^S≤β_n q for sufficiently large C. Everywhere else p^B≤β_n q. All β_n q≪1 on retained vertices. Thus the union graph is stochastically contained in the source graph, by independent edgewise coupling. This also works if the source probability is replaced by its lower bound 1−exp(−β_n q) in Eq.2.9, since q=O(m^{-1}) everywhere retained and the relative error O(1/m)=o(L^-2) is absorbed in the reserve. For matching upper in such perturbed models the source upper (2.9) similarly changes q by relative O(1/m) on young labels and old-to-young b_v bounds remain valid; main proof uses the exact source (2.1).

## 2. The exact Toeplitz spectral expansion and bounds

Let D=diag(N_0',…,N_{K−1}'); the lower BP matrix M equals D^{-1/2} S D^{1/2}, S=b h R symmetric positive definite. For K≥2, multiplying tridiagonal matrices verifies the precision formula
 v^T R^{-1} v = ((1−r)^2 Σ v_i²+r [Σ_{i=0}^{K−2}(v_{i+1}−v_i)²+(1−r)(v_0²+v_{K−1}²)])/(1−r²).
Indeed R^{-1} has diagonal 1 at endpoints, 1+r² interior and off-diagonal −r, all divided by 1−r². Denote ordered Robin form eigenvalues μ_1≤…≤μ_K for the bracketed form. Then symmetric S eigenvalues λ_j=b h(1−r²)/[(1−r)^2+r μ_j] in decreasing order, all positive.

For each fixed j, compare to discrete Dirichlet eigenvalues. The Robin endpoint coefficient 1−r≤1, so μ_j is no more than the jth Dirichlet Laplacian eigenvalue on K sites and exterior zero at both ends, 4 sin²(jπ/[2(K+1)]). Conversely extend each vector linearly to zero over H=ceil(1/(1−r)) edges beyond each endpoint. The extended vector lives on K+2(H−1) sites with zero exterior; its energy equals internal difference sum plus (v_0²+v_{K−1}²)/H≤the original Robin energy. Its norm is at least the original norm and the extension is injective linear. Minmax applied to extension of the span of first j Robin eigenvectors gives
 μ_j≥4 sin²(jπ/[2(K+2H−1)]).
Since H/K=O(L^{-1}), μ_j=(j²π²+o(1))/K². Thus for j=1,2 and any fixed limit A_b=4β_c(b−β_c)L²,
 λ_j=(2b/a)[1−j² π²/(a²(1−δ)² L²)+o(L^{-2})]
     =1+[A_b−j²π²/(1−δ)²]/(a² L²)+o(L^{-2}).
Here h coth(ah/2)=2/a+O(h²), r μ_j/(1−r)^2=(j²π²+o(1))/(a²(1−δ)²L²), and 2b/a=1+A_b/(a²L²) because β_c=a/2. The same calculation for upper S^+=b^+hR with unprimed counts and possibly one extra bin is unchanged, since K h=(1−δ)L+O(h+1/m).

Consequently choose δ with (1−δ)√A_0>π and ζ small enough that A_b=A_0−4β_cζ still exceeds π²/(1−δ)². For this lower matrix its Perron eigenvalue λ satisfies 1+c/L²≤λ≤1+C/L², λ_2/λ≤1−c'/L². All constants may depend on fixed δ,A_0,a,ζ. Likewise if A_n→A<∞ and (1−δ)√A<π, the upper matrix has norm ≤1−c/L² for large n.

Normalize the positive Perron vector v of S by max v_i=1. It is the positive first eigenvector of the Robin form, and symmetric under reversal by simplicity (or Perron). At interior points v_{i+1}−2v_i+v_{i−1}=−μ_1 v_i≤0, so v is discretely concave. At the endpoint v_1−v_0=(1−r−μ_1)v_0≤(1−r)v_0; thus v_i≤[1+K(1−r)]v_0 for all i. By symmetry and concavity min v_i=v_0=v_{K−1}. We get min v_i≥c/L, and U=Σv_i²∈[1,K], in particular polynomial in L. For u=ceil(C_1 L² log L) with C_1 sufficiently large, the spectral theorem gives
 (S^u)_{ij} = λ^u v_i v_j/U + E_{ij}, |E_{ij}|≤λ_2^u≤(1/2)λ^u v_i v_j/U.
Indeed min_{ij} v_i v_j/U≥c/(L²K) and K=O(L^5). Note λ^u≤L^C. All estimates uniform in bins.

## 3. Independent binomial branching experiments

In the base graph lower matrix, define a multitype branching process in which each particle of type i has, independently for every target type j, Bin(N_j', p^B_{ij}) many children of that type. Different particles have independent vectors. This is not a Poisson approximation: we will realize the experiment exactly by exposing independent Bernoulli edges to unused target subsets. Write Z_{s,i} for generation counts, k_0=N_0', and define φ_i=v_i sqrt(k_0/N_i') and R_j^*=sqrt(N_j'/k_0). Since N_i'≥c k_0 uniformly (indeed nondecreasing up to possible rounding; the relative error shrinks polynomially, so φ_i≤2 suffices), 0<φ_i≤C, Mφ=λφ. At every type,
 φ_i N_i=v_i sqrt(k_0 N_i') (N_i/N_i')≥c k_0/L.
Set W_s=Σ_i φ_i Z_{s,i}. Conditional on generation s,
 E[W_{s+1}|generation s]=λW_s,
 Var(W_{s+1}|generation s)≤Σ_i Z_{s,i}(Mφ²)_i≤C λW_s,
using binomial variance≤mean and max φ_i≤C. The process starts from a single oldest-type particle and W_0=φ_0=v_0≥c/L. For s≥0,
 E W_s=λ^s φ_0,
 Var(W_s)≤ C λ^{2s} φ_0/(λ−1).
This follows by conditional variance recursion, summing a geometric series. Also EΣ_{s≤t} W_s≤C λ^t/(λ−1).

Fix any constant 0<c_0<1/2 (e.g.1/4). Choose integer t=floor(log(k_0^{c_0})/log λ), so λ^t is comparable to k_0^{c_0}, t=O(L^3), and λ−1 comparable to L^-2. Paley-Zygmund gives
 P(W_t≥(1/2)λ^t φ_0) ≥ (1/4)(E W_t)^2/E W_t²≥L^{-C}
for a finite C, independent of n. On this event W_t≥k_0^{c_0}/L^C.

After another u generations as in Section 2, conditional on the entire tree to t, the mean type-j count satisfies
 E[Z_{t+u,j}|F_t] = Σ_i Z_{t,i}(M^u)_{ij}
 ≥ (1/2)λ^u W_t R_j^* v_j/U
 ≥ λ^u W_t R_j^*/L^C.
A variance bound of the correct type scale follows without requiring bounded offspring means for old vertices. For any integer k≥0,
 (M^k)_{ij}=sqrt(N_j'/N_i')(S^k)_{ij}≤λ^k R_j^* φ_i/v_i≤C L λ^k R_j^* φ_i,
since symmetric S norm=λ and min v_i≥c/L. In a process from any fixed initial population of weighted count W, let g_k=M^k e_j. The variance of the terminal type-j count after u generations is the sum, over 0≤s<u, of expected conditional variances of the martingale with current value Σ_i Z_{s,i} g_{u−s}(i). For a parent i at step s, binomial independence bounds the one-step variance by (M(g_{u−s−1}²))_i. The last display, φ²≤Cφ, and Mφ=λφ bound this by C L² λ^{2(u−s−1)+1}(R_j^*)² φ_i. Summing over parents and using E W_s=λ^s W, then over s, yields
 Var(Z_{u,j}|initial population) ≤ C L² λ^{2u}(R_j^*)² W/(λ−1).
Combining with the conditional mean lower bound and Chebyshev gives, uniformly on W_t≥k_0^{c_0}/L^C, relative failure probability ≤L^{C'}/W_t=o(1). Apply to both j=0 and j=K−1. Thus the independent experiment run to generation T=t+u has success probability at least L^{-B} for some B, where success means
 Z_{T,0}≥k_0^{c_0}/L^B,
 Z_{T,K−1}≥k_0^{c_0} sqrt(N_{K−1}'/k_0)/L^B.
Enlarge B to absorb constants. Also its expected cumulative weighted population over generations s≤T is at most k_0^{c_0} L^B (enlarge B again if needed) since λ^u is polylog and λ−1~L^-2. No a.s. bound on the number of children of an old particle was used; its total expectation can be large.

## 4. Embedding many experiments jointly with negligible type-wise depletion

Take J=floor(k_0^{1−c_0}/L^A) independent ideal experiments, for A a fixed number greater than B+10 (increase later if desired). Let H be the sum of all their cumulative weighted populations through T; E H≤ k_0 L^{B−A}. Then
 P(H> k_0/L^6)≤L^{B−A+6}→0.
On the event H≤k_0/L^6, at any time the number of discovered vertices of type i in all experiments together is at most H/φ_i≤N_i · O(L^{-5}), by φ_i N_i≥c k_0/L. For sufficiently large n, this is below ε N_i/2. Hence in each bin i there are always at least N_i' distinct unused vertices, including when one must exclude a currently processed parent. The floor/rounding slack is harmless since ε N_i→∞. The oldest bin always contains unused roots.

Here is the precise sampling/coupling. Maintain a global set of discovered vertices, initially empty. Start each experiment at an unused oldest-bin vertex and add it to this set. Process each experiment generation by generation, and each parent in a fixed deterministic order. For each target bin j select N_j' currently unused vertices by any deterministic rule, and test the base edges from that parent to those vertices. Their successes are precisely the new children, which are then removed from unused sets and marked discovered. Distinct target bins are disjoint. A tested unordered edge has never been tested earlier: earlier tests originated at another already processed parent, now marked discovered, and the current test has the current parent at one endpoint and an unused target at the other. Thus conditional on all revealed data and selected targets, its Bernoulli parameter is exactly p^B_{ij}, with mutual independence. If at any stage not enough unused vertices, stop the embedding and continue ideal future experiments using fresh abstract random coins. This constructs a coupling with independent binomial ideal experiments, agreeing up to the first failure. The global weighted event above rules out failure by deterministic bound on discovered counts. No assumption of true graph components being disjoint is needed: the *tested trees' vertex sets* are disjoint and graph connectivity within each is guaranteed; untested edges can only help later.

Among J ideal experiments success indicators are independent with probabilities at least L^{-B}. Since J grows polynomially, binomial Chernoff or second moment gives at least J/(2L^B) successful experiments whp. Jointly with the weighted budget event, these are actual disjoint connected vertex sets in the base graph, each having the required old and young counts. We may select a deterministic exact number J_*=floor(J/(2L^B)) among these (for sufficiently large n), using their revealed experiment order. Retain exactly s_0=floor(k_0^{c_0}/L^B) oldest vertices per successful experiment for sprinkling; all are distinct across experiments. Each retains at least s_1=floor(k_0^{c_0}sqrt(N_{K−1}'/k_0)/L^B) distinct youngest-bin vertices as well.

## 5. Sprinkling and polynomial lower bound

Condition on all base graph data and the selected experiments. Sprinkling edges between the s_0 chosen oldest-bin vertices in any two experiments are independent of the data and of edges for every other pair of experiments, since those vertex sets are disjoint. They induce an ordinary independent Erdős–Rényi graph on the J_* experiments with edge probability
 p_*=1−(1−p^S)^{s_0²}.
As c_0<1/2 and k_0≈m h, p^S s_0²→0, so p_*≥(p^S s_0²)/2 for large n. Consequently
 J_* p_* ≥ c (k_0^{1−c_0}/L^{A+B}) · (k_0^{2c_0}/L^{2B}) · (1/(m L²))
 ≥ k_0^{c_0}/L^C ≫ log J_*.
A union bound proves connectivity whp: probability of any cut of size k≤J_*/2 having no edges is bounded by binom(J_*,k) exp(−p_* k J_*/2), whose sum tends to zero because p_* J_*≫log J_*. Therefore all selected successful experiments lie in one connected component of the combined graph with probability tending to one. This component contains at least J_* s_1 distinct young vertices, bounded below by
 J_* s_1 ≥ sqrt(k_0 N_{K−1}')/L^C ≥ sqrt(m n)/L^{C'},
because k_0≈m h, N_{K−1}'≈n h, and h=L^-4. This proves the lower bound for every fixed δ with (1−δ)√A_0>π. The construction requires only near-critical base plus a tiny oldest-bin sprinkle; both graph and branching experiments have retained their true independent edge sampling law.

## 6. Matching exponent upper by a path resolvent

Suppose A_n→A finite >π². Fix any δ∈(1−π/√A,1) and use young vertices Y={m,…,n}. Write P for their actual symmetric edge probability matrix, diagonal zero. By the upper bin comparison and the Toeplitz calculation, ||P||≤1−c/L². Therefore R_P=(I−P)^{-1}=Σ_{k≥0}P^k is entrywise nonnegative with operator norm≤C L². 

For two young vertices x,y, the probability they are connected within Y is at most (R_P)_{xy}: sum the probabilities of distinct simple paths (each product of its edge probabilities by independence) and then enlarge the sum to all walks with the same product weights. At x=y the zeroth term 1 is exact. Thus expected sum of squared component sizes in the graph induced on Y is at most 1^T R_P 1≤C n L². By Markov, its largest component is at most √n n^η with probability tending to one for any fixed η>0.

Let O={1,…,m−1}. For each young vertex v let b_v=Σ_{i∈O}p_{iv}. Because γ<1/2 (in fact <1), b_v≤C m^{1−γ} v^{γ−1}; squaring and summing over v≥m gives ||b||²≤C m^{2−2γ} m^{2γ−1}=C m. If a young vertex x is connected to O in the full graph, there is a simple path from x to an old vertex with all earlier vertices young. Union over such paths, use independence, and then enlarge young portion to all walks to obtain probability at most (R_P b)_x. Therefore expected total number of vertices in *all* components touching O is at most
 m+1^T R_P b≤ m+||1||·||R_P||·||b||≤C sqrt(nm) L².
A full component not touching O is contained in a component of the young-induced graph; any full component touching O is bounded by the just-counted union. Markov thus gives
 P(|L_n|> n^{(1+δ)/2+η})→0
for any fixed η>0 (adjust constants/halve η if comparing sum bounds). This is the matching upper polynomial rate, requiring no survival approximation for the actual giant.

## 7. Final implications and limitations

For A_n→A∈(π²,∞), choose fixed A_0<A arbitrarily close, δ_-<1−π/√A_0 arbitrarily close, and δ_+>1−π/√A arbitrarily close. Lower and upper imply convergence in probability of log|L_n|/log n to 1−π/(2√A). For A_n→∞, take arbitrary finite A_0→∞, use lower bound, and upper |L_n|≤n, giving exponent 1. For liminf A_n>π² even without a limit, monotone compare to any fixed A_0 strictly between π² and liminf; δ_- can be chosen strictly positive. Then susceptibility≥|L_n|²/n≥n^{δ_-}/L^{2C} whp and diverges in probability and mean. All statements apply to every fixed 0≤γ<1/2 in the actual independent-edge source.

This answers the strict above-window portion of Remark 2.11, not its boundary A_n→π². The new result reaches the exact exponent predicted by Conjecture 2.6, but does not settle its exact constant or its normalization on the finer scale, and does not claim unique large component. The graph model is not genuine dependent preferential attachment. Other phase statements of the original paper and its fixed-β giant law are prior. The proof relies on independent edges; no uniformity over dependent alternatives. The exact log-age upper/lower and weighted binomial coupling should receive two independent cold audits, including checking cutoff approximations, integer rounding, Perron normalization, conditioning of future edge tests, and prior before external release.
