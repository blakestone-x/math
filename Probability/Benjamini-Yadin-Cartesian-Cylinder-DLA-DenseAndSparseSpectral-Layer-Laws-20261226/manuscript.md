# Diffusion-limited aggregation on dense Cartesian cylinders: exact complete-base renewal, dense spectral-universality layer increments, and sharp density

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [dense-geometry-audit.md](dense-geometry-audit.md), [probability-audit.md](probability-audit.md). Frozen pre-status SHA-256 b2e698e82e7e6d664465cc42e26b43da31ab6cca93605076673857c91a41b244. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private candidate dated 26 December 2026, subject to independent mathematical and priority audits.

## Source, precise model, and priority

Itai Benjamini and Ariel Yadin, *Diffusion Limited Aggregation on a Cylinder*, Communications in Mathematical Physics 279 (2008), 187–223, DOI 10.1007/s00220-008-0424-6, arXiv:math/0701201v2 (21 June 2007), https://arxiv.org/pdf/math/0701201. §1.1 defines actual Cartesian product G×N: horizontal edges inside each layer are those of G, and vertical edges join the same base vertex at consecutive heights. §2.1 pp5–6: initial cluster A_0 consists of full layer G_0, each particle starts at a uniformly chosen base vertex in the lowest empty layer, and walks until first reaching the external vertex boundary of the cluster, including possible immediate time-zero hit. This is equivalent to the source's launch from infinity for regular bases. All walks independent between particles. T_m is the particle-index time of first occupancy of layer m, not the accumulated microscopic duration of the random walks. Theorem 4.2 p30 identifies the almost sure deterministic density at infinity with lim_{m→∞} E T_m/(mn), for each fixed finite regular base of size n. Conjecture 2.2 p8 is explicitly about a family of fixed-d regular graphs and polynomial bound on arrival count; it is NOT solved here. Our degree grows linearly with base size, and the main contribution is the exact finite complete graph law, its universal dense spectral extension and sharp density constant, not an answer to fixed-degree conjecture.

Conventional current source/title/author searches and exact phrases "complete graph cylinder DLA density", "cylinder DLA complete graph layer load" found original source and different models (e.g. *On Diffusion Limited Deposition*, EJP 21 (2016) no.19 DOI10.1214/16-EJP4310 uses all-to-all adjacent layers, not these Cartesian vertical matchings; *Diffusion limited aggregation in the layers model* is likewise complete bipartite cross-layer edges). No exact overlap found in ordinary results, priority provisional. Live repository searches math/0701201, Benjamini Yadin DLA cylinder, DLA near-complete density factorial all returned zero (main 7f70efcbfa2e905e6eed864e8ec5ead34ae29756). Prior direct aiXiv endpoint was unavailable in earlier gate, no bypass. All classical Markov traces, resolvent order, hitting-time Laplace transform, mixing and martingale CLT tools credited as such, not novelty alone.

## 1. Results

Let G be any connected finite simple regular graph of order n≥2. Write L_G for its combinatorial Laplacian (not normalized), J for orthogonal projection onto constants, and λ_2 for the smallest positive eigenvalue of L_G.

### Exact complete-base theorem

For G=K_n, let L_h denote the terminal number of particles in layer h≥1 (cluster at infinity). The L_h are independent and identically distributed finite random variables, and are exactly the particle-count increments T_{h+1}−T_h.

Define
\[
z_n=\frac{n+2-\sqrt{n^2+4n}}2,\qquad c_n=n+1-z_n.
\]
Then for all 1≤a≤n,
\[
\boxed{\Pr(L_h\ge a)=\prod_{j=1}^{a-1}
\frac{1-j/n}{1+(c_n/n)j},}
\tag{1}
\]
with empty product1 and zero tail for a>n. Consequently the exact density of the infinite cylinder for each fixed n is
\[
D(K_n)=\frac1n\sum_{a=1}^n\prod_{j=1}^{a-1}
\frac{1-j/n}{1+(c_n/n)j}.
\tag{2}
\]
As n→∞, L_h converges in law and all moments to L_* with \(\Pr(L_*\ge a)=1/a!\) for integer a≥1. In particular \(nD(K_n)\to e-1\), mean of L_* is e−1 and variance is \(3e-e^2\). For fixed n≥2, standard renewal strong law and CLT hold for T_m, and for the terminal population in the first m positive layers. The exact formula yields all finite-n moments and characteristic function.

### Dense spectral universality theorem

Let G_n be connected regular simple base graphs, with order n→∞, degree d_n, and suppose there is real p∈(0,1] such that
\[
d_n/n\to p,\qquad
\max_{\lambda\in\operatorname{spec}(L_{G_n}|_{\mathbf1^\perp})}
|\lambda/n-p|\to0 .
\tag{3}
\]
This includes all near-complete regular graphs d_n=n−1−o(n), since the complement Laplacian has norm ≤2(n−1−d_n). It also includes dense regular graphs whose nontrivial adjacency eigenvalues have size o(n) and degree proportion p (the standard spectral quasirandom class).

Let
\[
X_h=T_{h+1}-T_h,\qquad {\cal H}_h=\text{full DLA history through }T_h,
\]
where h≥1. Define the probability distribution L_p on positive integers by
\[
\Pr(L_p\ge a)=\prod_{j=1}^{a-1}(1+p j)^{-1},\quad a\ge1,
\quad \mu_p=E L_p,\quad \sigma_p^2=\operatorname{Var}(L_p).
\tag{4}
\]
The tail tends to zero at least geometrically; all moments finite and variance strictly positive. Under (3), put
\[
\eta_n=\max_{\lambda\in\operatorname{spec}(L_{G_n}|_{\mathbf1^\perp})}
|\lambda/n-p|+\frac{\log(n+1)}{n}.
\]
Uniformly in h and the realized history through T_h, for n sufficiently large,
\[
\boxed{
d_{\rm TV}(\mathcal L(X_h\mid{\cal H}_h),\mathcal L(L_p))
=O_p(\eta_n),\qquad
|E[X_h^r\mid{\cal H}_h]-E L_p^r|=O_{p,r}(\eta_n)
}
\tag{5}
\]
for each fixed positive integer r. Here constants may depend on p,r but not on h or history; conditionally attainable histories need not be typical. In particular any fixed number of successive layer increments, even starting at a deterministic layer h_n varying with n, converges in total variation to independent L_p variables, with all fixed joint moments. Also
\[
\sup_{m\ge2}\left|
\frac{E T_m-1}{m-1}-\mu_p\right|=O_p(\eta_n),
\qquad \boxed{nD(G_n)\longrightarrow\mu_p=\sum_{a\ge1}\prod_{j=1}^{a-1}(1+p j)^{-1}.}
\tag{6}
\]
The density statement takes the cylinder height m→∞ first for each fixed n (as in source Theorem 4.2), then n→∞. The near-complete value is e−1. For the near-complete/general dense bases X_h is a first-arrival increment which may include particles filling deeper layers; we do NOT identify it with the eventual individual layer load.

For every m_n→∞, as n→∞,
\[
\frac{T_{m_n}-1-\sum_{h=1}^{m_n-1}E[X_h\mid{\cal H}_h]}
{\sqrt{m_n-1}}\ \Rightarrow\ N(0,\sigma_p^2).
\tag{7}
\]
If \(\sqrt{m_n}\eta_n\to0\), the conditional-mean sum in (7) may be replaced by deterministic \((m_n-1)\mu_p\). No general fixed-n dense-base CLT with deterministic centering is asserted.

An additional universal finite-base spectral bound, valid without (3), is
\[
E T_m\le1+(m-1)\frac{n+\lambda_2}{1+\lambda_2},
\qquad 
D(G)\le\frac{n+\lambda_2}{n(1+\lambda_2)}.
\tag{8}
\]
This is useful for growing-degree bases with polynomial combinatorial gap; it does not solve the fixed-degree conjecture.

## 2. Exact top-layer trace for any base

Suppose current highest occupied layer is h≥0, and let A⊂V(G) be its occupied coordinate set, size a≥1. The new particle launches uniformly in layer h+1. Because the cluster is connected to the full zero layer, occupied heights have no gaps. The only cluster boundary in layer h+1 is precisely the coordinates in A (vertical adjacency), and no higher layer contains a boundary point.

Replace the discrete-time simple random walk by its continuous-time version with rate1 along every available edge; the jump chain is identical. Until first descent from h+1 into h, the base walk \(Y_t\) has symmetric generator −L_G, independent of vertical walk Z with upward/downward rates1 (always above h≥0). This representation determines the first boundary hit independently of holding times. Horizontal walk starts in uniform stationary measure, independent of vertical walk.

Erase the positive vertical excursions above h+1, retaining local time spent in h+1. At this trace level the horizontal generator is −L_G. A downward vertical jump kills the trace at independent rate1; an upward jump at rate1 makes a full excursion in otherwise empty higher layers, then returns with horizontal transition kernel
\[
K=E e^{-\tau L_G},
\]
where τ is the hitting time of level zero from level one for CT nearest-neighbor walk on nonnegative integers killed at zero, rates1 each direction. Every such excursion returns almost surely. Independence of horizontal/vertical processes and strong Markov property at the start and end of excursions show that this jump kernel is the same on each excursion, conditionally on its initial coordinate. Exponential races in trace local time imply the effective horizontal trace generator is \(-M=-(L_G+I-K)\), with independent rate1 downward killing. This can equivalently be derived by conditioning the first exponential vertical event. The trace creates no extra boundary point above h+1, so its first hit of A before kill is exactly the event of DLA advance before first descent.

For completeness, τ Laplace transform is
\[
q(s)=\frac{s+2-\sqrt{s^2+4s}}2,\ s\ge0.
\tag{9}
\]
At s=0 it is1 by recurrence. For s>0, bounded solution f_j=E_j e^{-sτ} of (s+2)f_j=f_{j-1}+f_{j+1} with f_0=1 is f_j=q(s)^j; the other characteristic root >1 is ruled out by boundedness. This derives q directly. Thus K=q(L_G), a symmetric stochastic matrix with eigenvalue1 on constants; M has zero on constants and eigenvalues \(\lambda+1-q(\lambda)\) on corresponding nonconstant Laplacian eigenvectors. No positivity assumption on normalized discrete adjacency eigenvalues is needed.

Let B=V\A, write \(M_{BB}\) for the principal matrix with absorbing restriction to B, and let \(\mathbf1_B\) be all ones of dimension |B|. Starting uniformly, the probability of first downward descent before hitting A is exactly
\[
u_G(A)=\frac1n\mathbf1_B^T(I+M_{BB})^{-1}\mathbf1_B .
\tag{10}
\]
Indeed on B let f(x) be probability of independent rate1 kill before reaching A. Competing exponential or killed resolvent equation gives (I+M_{BB})f=1_B, and f is zero on A. Positive definiteness of I+M_{BB} gives unique solution. If B is empty set u=0. Equivalently \(f(x)=\int_0^\infty e^{-t}\Pr_x(\tau_A>t)\,dt\) for the trace. The first-stage advance probability is \(1-u_G(A)\).

If the nonconstant eigenvalues of M belong to [s_-,s_+] then \(s_-(I-J)\preceq M\preceq s_+(I-J)\). Restriction to principal matrices preserves order and inverse reverses positive definite order. For reference matrix \(I+s(I-J)_{BB}\), the constant vector is an eigenvector with eigenvalue \(1+s a/n\). Therefore
\[
\frac{1-a/n}{1+s_+ a/n}
\le u_G(A)\le
\frac{1-a/n}{1+s_- a/n}.
\tag{11}
\]
This holds for every A, not merely random or typical top configurations. It is the central geometry-free estimate.

The actual advance probability may exceed first-stage advance: after a first descent into a site not yet adjacent to the cluster, the particle could return upward and eventually advance. In all cases it is at least \(1-u_G(A)\). Since \(s_-\ge\lambda_2\), (11) shows any new particle advances with probability at least
\[
1-\frac{1-1/n}{1+\lambda_2/n}=\frac{1+\lambda_2}{n+\lambda_2}.
\]
This lower bound holds given the full history and with arbitrary current top load ≥1. Thus each layer inter-arrival time is stochastically bounded by a geometric law of that success parameter, from multiplication of conditional failure probabilities. T_1=1 (whole G_0 initially), and summing expectations gives (8) for E T_m. Apply **credited source** Theorem4.2 for D, taking fixed n long height first. This proves (8).

## 3. Exact K_n renewal

When G=K_n, some base coordinate in current top is occupied. Every other site in current top is adjacent horizontally to it. Hence if a particle does not advance before its first downward entry into the current top, it stops immediately in that layer and increases a by one. It cannot descend into an occupied top coordinate, since the site above that coordinate in h+1 was a boundary where it would already have stopped. If current top is full, advance is immediate. No future particle gets below the current top, so once height h+1 is reached, layer h is terminal.

For complete graph \(L_G=n(I-J)\); hence by (9) the trace \(M=c_n(I-J)\), with \(c_n=n+1-q(n)\). Thus (10) or equality in both sides of (11) gives
\[
u_{K_n}(A)=\frac{1-a/n}{1+(c_n/n)a}.
\tag{12}
\]
This is failure to advance and is exactly the probability to add another particle in the current top. A layer starts with load1, grows by one at each failure, and terminates on advance. The conditional transition law depends only on load a, not top labels or other history. Multiplying these conditional failures gives (1). The inter-arrival increment counts failures plus final advancing particle, hence if terminal load is a=1+#failures, inter-arrival increment equals a. Strong Markov property on particle-index filtration (fresh independent launches) and history-independent conditional distribution of the increment show true independence and identical distribution over successive layers h≥1. No independence approximation involved.

Since \(c_n/n≥1\), \(\Pr(L_h\ge a)\le\prod_{j=1}^{a-1}(1+j)^{-1}=1/a!\) for all a, including a>n. For fixed a the tail converges to 1/a! as c_n/n→1 and each 1−j/n→1. Factorial domination gives convergence of every fixed moment via the discrete tail formula \(E L^r=\sum_{a≥1}(a^r-(a-1)^r)\Pr(L≥a)\). In particular \(E L_*=e-1\) and \(E L_*^2=\sum_{a≥1}(2a-1)/a!=2e-(e-1)=e+1\), so Var \(=3e-e^2>0\). Density exact by strong law on iid terminal loads, or source Theorem4.2. T_m=1+Σ_{h=1}^{m-1}L_h. For fixed n≥2 each L_h has nonzero chances of 1 and ≥2; ordinary iid CLT gives centered normalized fluctuations of T_m and terminal load sum with exact finite mean and variance from (1). The source nD asymptotic follows independently of any joint limit in m,n. This proves complete theorem.

## 4. Uniform leakage control for dense graphs

We show why dense spectral regularity suffices even when the current top is not a clique and even when p<1. Under (3), for sufficiently large n, the graph degree ≥(p/2)n and combinatorial gap ≥(p/2)n. Let \(C=A\cup N_G(A)\) be occupied top coordinates together with all their horizontal neighbors; since A nonempty, \(|C|\ge d_n+1\ge (p/2)n\). All sites in C\A in layer h belong to the cluster's external boundary. If after first downward move into layer h the particle has not stopped, its coordinate lies outside C (and outside any additional boundary due to occupied lower neighbors). We have already observed it cannot enter A at first descent because would have stopped above.

For an arbitrary initial coordinate outside C, consider a free horizontal CT walk with generator −L_G within that layer. For t>0 its total-variation distance from uniform is bounded by \( \frac12\sqrt n\,e^{-\lambda_2 t}\) using L2 semigroup contraction and Cauchy–Schwarz (the initial point-density L2 deviation ≤sqrt n in normalized uniform inner product). Choose \(t_0=C_p\log(n+1)/n\) large enough to make this bound ≤p/4. From every vertex, the chance of hitting C by time t_0 is at least its chance of being in C at t_0, hence ≥p/4. By Markov restart at multiples of t_0, the hitting time \(\tau_C\) has expectation \(\le4t_0/p=O_p(\log n/n)\) uniformly over A and starting coordinate. At first hit from outside C, the horizontal walk lands in C\A: no vertex outside C has an edge directly into A. This point is a boundary in current top. It may meet other boundary earlier, which only helps equal-layer sticking. The first vertical jump from h≥1 has independent Exp(2) time; the probability that it occurs before hitting C is at most
\[
E[1-e^{-2\tau_C}]\le 2E\tau_C=O_p(\log n/n).
\tag{13}
\]
For h=0 the initial layer is full and no such descent without stopping can occur. Thus conditional on reaching current top without advancing (including the possible immediate stopping), the chance of not stopping in this layer before any further vertical move is at most the same uniform error. The actual subsequent outcome on this error event may be arbitrary: no assumption about lower cluster geometry or eventual returns is needed. In particular, any discrepancy between the ideal "first-stage advance, else add to top" update and actual update has conditional probability at most \(O_p(\log n/n)\). This argument bounds the chance of an extra excursion even when A is one vertex and many sites are not horizontal neighbors.

The trace eigenvalues \(\lambda+1-q(\lambda)\) differ from original nonconstant Laplacian eigenvalues λ by at most1, so \(s_\pm/n=p+O(\eta_n)\). Uniformly in a∈[1,n], using (11),
\[
\left|u_G(A)-\frac1{1+p a}\right|\le C_p\eta_n.
\tag{14}
\]
Indeed compare to \((1-a/n)/(1+(s_\pm/n)a)\): the numerator omission contributes ≤(a/n)/(1+p a)≤1/(pn), denominator parameter shift bounded by \(|s_\pm/n-p| a/[(1+(p/2)a)(1+p a)]\le C_p|s_\pm/n-p|\). The comparison law after any given history is therefore, up to total variation error \(C_p\eta_n\), the two-outcome law with probability \(1/(1+p a)\) of a top addition and complementary advance, zero probability of a deeper filling. This statement is for the three categories, not the labels of new vertices.

Uniformly in all histories and top loads, true advance chance is ≥constant \(b_p>0\) for n large, by (11) with \(s_-/n≥p/2\), or by (8). The ideal chance ≥p/(1+p)>0 as well.

## 5. Conditional coupling, moments, density, and CLT

At the first arrival to each positive layer h, top load equals1. Consider the ideal count process starting at1, at load a increasing to a+1 with probability \(1/(1+p a)\), otherwise stopping. Its duration (number of trials including final success) has the law (4). We can couple the actual three-category evolution with this ideal two-category evolution by conditional maximal couplings on a fresh uniform seed at every trial while their categories have agreed so far. Existence of such coupling is elementary on finite category space; actual future configuration labels are sampled conditionally on its category according to its correct transition distribution. Until first discrepancy or simultaneous advance, both loads coincide. Conditional on all preceding matched trials without advance, discrepancy probability on the next trial ≤C_pη_n by (13),(14), uniformly in the actual cluster. Also the probability of reaching trial j with no discrepancy and without advance is ≤(1−b_p)^{j−1}; one can use just the true process's uniform conditional advance probability. Summation gives overall mismatch probability ≤C_pη_n/b_p. Upon mismatch continue both processes with their correct laws. In particular conditional on the history through T_h, the ideal marginal has its stated law independent of this history, and actual duration X_h agrees with ideal duration with probability ≥1−C_pη_n. This proves the first estimate (5), without requiring actual increments independent.

For r-th moments, on no discrepancy durations equal. If first discrepancy occurs on trial j, remaining durations of both (with zero if already stopped) satisfy uniform geometric tails conditional on the enlarged histories up to that discrepancy. This can be ensured by running independent correct transition seeds afterwards, so conditional future advancement lower bound still holds for actual configuration and ideal load. Thus the conditional expectation of the sum of r-th powers of the two durations is ≤C_{p,r}(1+j^r) on such a discrepancy at trial j (conditioning on pre-future data). Multiply by conditional probability ≤C_pη_n(1−b_p)^{j−1} and sum over j. This yields the second bound in (5). It also provides uniform geometric tails, hence all moments bounded independently of n,h and initial configuration. Coupling successive increments at their layer stopping times to fresh independent ideal increments, with each conditional mismatch bound uniform, gives fixed-window joint TV error O_{p,k}(η_n) for k fixed. Joint moment convergence follows using uniformly bounded higher moments and uniform integrability (e.g. Hölder over fixed k). This works for any deterministic starting layer h_n because the bounds never depend on layer index.

Summing conditional expectations (5) over h, and T_1=1, gives the uniform expectation estimate (6). For each fixed finite regular base the source Theorem4.2 identifies \(nD(G_n)=\lim_{m\to\infty} E T_m/m\). Taking m→∞ in the uniform estimate yields \(|nD(G_n)-\mu_p|\le C_p\eta_n\). Then n→∞ proves exact limit in (6); no interchanging uncontrolled limits and no equality of increments with terminal loads needed.

Finally for m_n→∞, differences \(X_h-E[X_h\mid{\cal H}_h]\) are martingale differences measurable in \({\cal H}_{h+1}\), with conditional variances \(\sigma_p^2+O_p(\eta_n)\) uniformly by r=1,2 of (5), and uniformly bounded conditional third moments by geometric tails. Hence the normalized sum satisfies the standard martingale triangular-array CLT (conditional quadratic variation average→constant; conditional Lindeberg by third moment, bounded by C/(ε sqrt(m_n−1))). This gives (7). Deterministic centering replacement error ≤C_p(m_n−1)η_n/√(m_n−1), negligible exactly under the stated sufficient scale. Again no fixed-n noncomplete independence or exact deterministic-centering CLT claimed. This completes dense theorem.

## 6. Scope

The proofs analyze the actual Benjamini–Yadin boundary-hitting DLA on Cartesian cylinders, not all-to-all cross-layer deposition, IDLA or continuous-time particle growth. The complete graph has no backfilling, but for other bases the theorem consistently uses first-arrival increments and the original density identity. Degree growing proportionally to n is essential to the dense universal result. General fixed-degree Conjecture2.2, monotonicity under adding edges, and sharp general sparse-base shape remain unresolved by these statements. Priority remains provisional; all source and classical tools credited.
