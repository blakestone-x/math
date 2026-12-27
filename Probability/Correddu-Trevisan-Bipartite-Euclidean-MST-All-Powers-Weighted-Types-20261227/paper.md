# All power exponents, inhomogeneous colors, and finite type graphs in Euclidean minimum spanning trees
AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## 1. Source and scope

Correddu–Trevisan, *On minimum spanning trees for random Euclidean bipartite graphs*, arXiv:2107.08452v1 (2021), https://arxiv.org/pdf/2107.08452, published CPC 33 (2024), 319–350, https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/on-minimum-spanning-trees-for-random-euclidean-bipartite-graphs/C5D4764B31864B8B8489F31015FB27F1. Its preprint Theorem 1.2 pp3–4 establishes a positive finite normalized limit in expectation for uniform two-color samples, only for 0<p<d, with almost-sure convergence restricted to p<d/2 in d=1,2 and p<d in d≥3. The actual final paragraph on p4 explicitly asks for extensions to all p≥d (including a series), to distinct positive bounded densities, and to general k-partite/weighted blocks. The non-bipartite version of the series question is also stated there. We solve these extensions simultaneously under a finite connected allowed type graph and uniformly positive bounded densities, in every d≥1 and every p>0, including a.s. and all finite moments. No concentration-scale CLT is asserted; the last source question asks about CLTs and is not resolved here.

The classical Kruskal component integration and component-size expansions are prior: source Remark 2.3, Eq(2.2), Eq(4.1) and Thm4.2; Avram–Bertsimas, *The minimum spanning tree constant in geometrical probability and under the independent model: A unified approach*, Ann. Appl. Probab. 2 (1992), 113–130, direct https://www.mit.edu/~dbertsim/papers/AppliedProbability/The%20minimum%20spanning%20tree%20constant%20in%20geometrical%20probability%20and%20under%20the%20independent%20model%3B%20a%20unified%20approach.pdf . Their unit-power torus series is credited; ordinary uncolored all-power cost convergence itself is also classical (Aldous–Steele and Yukich, credited on source p2). Source §4 uses grid connectivity events for cost upper bounds; no novelty for this underlying geometric construction. New mechanism is the exponential integrable expected component-density bound at every scaled radius, obtained by counting bad cells and their vertices rather than requiring global grid perfection; combining it with local reciprocal cluster size makes the p≥d obstruction disappear. The strong law uses component deletion on a simultaneous bounded-occupancy good set, not bounded MST degree or an unproved additivity theorem.

Goldman–Trevisan arXiv:2209.14615 https://arxiv.org/abs/2209.14615 is later prior for bipartite geometric combinatorial functionals via transport, including bounded-degree MST variant (not unrestricted), in d≥3, 1≤p<d under their hypotheses, also with common density in stated extensions. It does not establish the present all-power/all-type/distinct-density unrestricted MST result. Conventional exact authors/title, inhomogeneous densities, all p, multitype connected weighted blocks and indexed specialist archive searches did not return an exact matching result. Actual final Cambridge abstract still describes p<d; full final article was not confirmed accessible, so the printed-formula correction in Section 6 is specifically to accessible arXiv v1, not an accepted journal erratum. Exact repository source-ID and author searches on live main returned zero files; broader query returned unrelated index fragments. Priority provisional pending independent direct specialist review.

## 2. Model and result

Let Q=[0,1]^d, d≥1 and m≥1 fixed types. Let n_i=n_i(n) deterministic, ∑n_i=n, n_i/n→a_i>0; hence ∑a_i=1. For each n independently sampled points of each type i have measurable probability density f_i on Q, with common constants 0<c≤ f_i(x)≤C<∞ a.e. All n point positions independent within each n. Across n arbitrary coupling is allowed. No equality or continuity of densities required.

A fixed undirected graph of allowed type pairs includes arbitrary loops, and its distinct-type edges form a connected graph if m≥2; if m=1 the self-pair is allowed. For every allowed pair i,j choose symmetric constants b_ij>0 (the model may regard b_ij as cost prefactor to power 1/p). For distinct sampled vertices x of type i and y of type j, the allowed edge costs are (b_ij |x−y|)^p, nonallowed edges absent. For all large n every type present, so this complete block graph is connected: within-type vertices can connect through any allowed neighboring type, and all types linked via type paths. Let M_{n,p} be its minimum spanning-tree cost. Ties pose no problem. Set B=min allowed b_ij>0, D=max allowed b_ij, and R*=D√d.

For intensity vector λ=(λ_1,...,λ_m)>0 on R^d, write independent homogeneous PPPs of respective intensities λ_i, and form graph G(t) with edge i,j allowed iff type pair allowed and b_ij|x−y|≤t. Under added root at 0 of type i, let C_i(t;λ) denote its connected component. Set 1/|infinite component|=0. Define
\[
 h(t;\lambda)=\sum_i\lambda_i\,\mathbb E[1/|C_i(t;\lambda)|],\qquad
 \beta_{d,p,\mathbf b}(\lambda)=\int_0^\infty p t^{p-1}h(t;\lambda)\,dt.
\]
Then
\[
 n^{p/d-1}M_{n,p}\longrightarrow
 \int_Q\beta_{d,p,\mathbf b}(a_1f_1(x),\ldots,a_m f_m(x))\,dx
 \quad\text{almost surely and in }L^q\text{ for every }0<q<\infty.
 \tag{1}
\]
The limit is strictly positive and finite. This uses neither uniqueness of an infinite cluster nor percolation threshold information. The function β has an absolutely convergent nonnegative finite-component series given in Section 5, including singleton terms. It satisfies exact simultaneous intensity scaling
\[
 \beta(s\lambda)=s^{1-p/d}\beta(\lambda)\quad(s>0).
 \tag{2}
\]
In particular common density f gives β(a)∫f^{1-p/d}; when p=d this is β(a), whereas distinct densities have full local type-ratio dependence. For balanced bipartite model λ_R=f_R/2, λ_B=f_B/2; arbitrary positive proportions are allowed. No balanced counts at fine scale required. For one type Eq(1) reproduces ordinary MST known all-power convergence, with all-power series.

## 3. Kruskal, component domination and local limit

Let N_n(r) be the number of components in finite graph of all allowed edges of transformed length ≤r. Kruskal means the number of edges in any MST of transformed lengths >r is N_n(r)−1, except immaterial endpoint convention. Therefore exactly
\[
 Y_n:=n^{p/d-1}M_{n,p}=\int_0^\infty p t^{p-1}\frac{N_n(t n^{-1/d})-1}{n}\,dt .
 \tag{3}
\]
For r≥R* the graph is connected. For all 0<r≤R* partition Q into L^d equal axis cubes of side l=1/L, where L=max(1,ceil(3D√d/r)). Then l≤r/(3D√d), and l≥r/(4D√d) since r≤D√d; every pair in same or face-adjacent cells is at Euclidean distance ≤2√d l, hence its allowed edge transformed length ≤r. Declare a cell good iff it contains at least one vertex of every type. Within any good cell all vertices connected at threshold r, and any two face-adjacent good cells connected, using any allowed pair crossing between cells; if m=1 use self-pair. All vertices in bad cells can pessimistically be counted as separate singleton components.

Let U be the number of bad cells and V the number of vertices lying in bad cells. The connected finite grid of cells has degree ≤2d, so deleting U cells leaves at most 1+2d U connected components (true also if no good cells remain; sequential deletion increases count by at most 2d). It follows deterministically that
\[
 N_n(r)-1\le 2d U+V.
 \tag{4}
\]
There may be extra edges through bad cells; these can only reduce components. This bound does not require even one giant good cluster.

Write v=l^d, comparable to r^d uniformly here. Each type count in a cell is independent of all other type counts, binomial with success probability between cv and Cv, and n_i≥c' n for all sufficiently large n. Thus P(cell bad)≤m e^{−c'' n v}. Moreover the expected vertex count in that cell on the bad event is ≤ C_1 n v e^{−c'' n v}: expand by type i and missing type j. For i=j that product is zero; for i≠j counts independent, expected type i count ≤Cn_i v and P(type j absent)≤e^{-c''nv}. The one-type case has V=0. Summing over 1/v cells, (4) yields for all sufficiently large n,
\[
 \mathbb E[(N_n(r)-1)/n]\le C_2(1+(nr^d)^{-1})e^{-c_2nr^d}.
 \tag{5}
\]
For small r use trivial bound ≤1, and for r>R* the expression is zero. Hence at r=t n^{-1/d} we have an integrable deterministic dominating function of t for the entire p-weighted integral for every p>0: ≤1 for t≤1 and ≤C_3 e^{-c_2 t^d} for t>1. Uniform constants depend on fixed parameters, not on n,r. This is the critical new tail estimate; the crude maximum-edge bound alone would leave a logarithmic factor.

For each fixed t, identify the pointwise limit as follows. In an arbitrary finite graph,
\[
 N_n(r)/n=\frac1n\sum_{v\ \mathrm{vertex}}1/|C(v;r)|.
 \tag{6}
\]
Conditional on a fixed sample point of type i being x, scale all other locations by n^{1/d}(y−x). For interior x simultaneously Lebesgue points of all f_j (a.e.), their restrictions to any fixed ball in scaled space converge jointly in law, indeed in total variation as finite point configurations, to independent homogeneous PPPs of intensities λ_j(x)=a_j f_j(x). To see this: for type j, the number of points in fixed ball W is binomial with count n_j−1_{j=i} and probability n^{-1}∫_W f_j(x+n^{-1/d}z)dz. Its mean tends to λ_j(x)|W| by Lebesgue differentiation, and its total variation distance from the corresponding Poisson count tends to zero by the elementary binomial-to-Poisson estimate n_j O(n^{-2}). Given the count, locations have conditional scaled density proportional to f_j(x+n^{-1/d}z) on W, tending to uniform in L^1 by same differentiation (W a fixed centered ball). For fixed count product-law TV then tends to zero, and Poisson count tails control large counts uniformly. Type restrictions independent. Positive lower density avoids degenerate normalization. Domain boundary irrelevant a.e.; no whole-space coupling or uniqueness theorem needed.

For integer k≥1 replace 1/|C| by 1/|C| times 1_{|C|≤k}. This is determined by threshold graph inside ball of radius (k+1)t/B about root: explore root graph up to finding k+1 vertices. Each threshold edge Euclidean length ≤t/B. If actual component has ≤k vertices, every vertex and possible neighbor lies in this ball; if larger, there is a connected rooted k+1 vertex subtree discovered within k hops. Thus truncated reciprocal is an exact bounded local function, with deterministic uniform error ≤1/(k+1), including infinite clusters. The local TV result gives convergence of its conditional expectation; let k→∞. Integrate over root density and sum deterministic type fractions in (6), using bounded dominated convergence:
\[
 \mathbb E[(N_n(t n^{-1/d})-1)/n]\longrightarrow
 \int_Q h(t;\lambda(x))\,dx. \tag{7}
\]
One can directly see h is measurable using finite-local truncations. Applying (5) to uniform densities with fractions λ_i/s, and rescaling t by s^{1/d} where s=∑λ_i, shows h(t;λ) exponentially integrable at infinity uniformly for positive bounded compact intensity vectors. Positivity from singleton probability exp(−t^d ∑_j λ_j ω_d b_ij^{-d} for allowed pairs), and finiteness from (5)–(7). Equations (3),(5),(7) and Tonelli yield expectation convergence in (1), with strictly positive finite coefficient. PPP spatial scaling gives h(t;sλ)=s h(s^{1/d}t;λ), proving (2).

## 4. Strong law and all moments without subadditivity

Fix any large M>0, and choose A=A(M) large. For n≥3 put r_n=(A log n/n)^{1/d}, and take the grid from Section 3 at this radius (eventually r_n≤R*). Its cell count is O(n/log n), volumes comparable r_n^d, and any ball of radius r_n/B intersects at most C(d,D/B) cells. With probability ≥1−n^{-M}, all cells good: union bound and P(bad cell)≤m e^{-c n r_n^d}; choose A large. Also with probability ≥1−n^{-M}, all cells contain at most K log n points for suitable K(M,A), by ordinary independent-Bernoulli Chernoff (each occupancy mean ≤C_4A log n). These statements hold uniformly for the given independent nonidentical type sample positions.

We give the small technical measurable-extension version of concentration. Let good set G_n of configurations require every *closed* grid cell contain every type, and every *relatively open enlargement* of each closed cell by Euclidean distance l contain at most ceil(K log n) points. These conditions define a compact set in Q^n: count in closed set is upper semicontinuous, count in open set lower semicontinuous, finite intersections closed. Enlargements have volume O(v), so the same occupancy Chernoff and union bound work (choose K larger); zero-probability sampled grid boundaries do not affect the probability estimates. Any good configuration, including unusual boundary positions, has graph connected by threshold r_n: within closed good cells and between face neighbors all needed edges exist; overlapping vertex membership causes no obstruction. Every radius r_n/B ball contains ≤C_5 log n vertices by counting grid cells. In particular every vertex degree of every graph threshold r≤r_n is ≤C_5 log n. Hence on G_n the integral (3) is confined to t≤n^{1/d}r_n and Y_n≤(A log n)^{p/d}. Good set is nonempty for large n by its probability.

Compare two configurations x,y in G_n with Hamming distance q (number of individual sample coordinates changed). For any r≤r_n delete the q changed vertices in both graphs; the remaining graphs are exactly the same. Removing a vertex of degree k changes component count by between −1 and k−1; even removing last vertex (empty graph count 0) is allowed. Sequential deletions can only decrease the maximum degree bound. Thus absolute component-count difference at threshold r≤r_n is at most 2q(1+C_5 log n). At larger r both graphs are connected. Therefore
\[
 |Y_n(x)-Y_n(y)|\le q L_n,\qquad L_n=C_6\frac{(\log n)^{1+p/d}}n. \tag{8}
\]
This proves Lipschitz on all pairs of good configurations, not just paths that remain good. It avoids using an unknown degree bound on the MST after modifying a vertex.

The function Y_n is continuous on Q^n as minimum over finitely many spanning trees of the fixed connected complete block graph, each continuous. Define the Hamming McShane extension
\[
 \widetilde Y_n(x)=\min_{y\in G_n}\{Y_n(y)+L_n d_H(x,y)\}.
\]
The min exists and is measurable: Hamming distance counts unequal coordinates, so is lower semicontinuous jointly, and G_n compact; the minimum over it of a jointly lower semicontinuous function is lower semicontinuous. It agrees exactly with Y_n on G_n by (8), and is L_n-Lipschitz in Hamming on all Q^n by the triangle inequality. Furthermore 0≤\widetilde Y_n≤(A\log n)^{p/d}+nL_n, whereas original random Y_n always ≤(R*)^p n^{p/d} by any feasible tree. Hence |E \widetilde Y_n−E Y_n|≤C n^{p/d-M} up to polylog terms, tending to zero for large M. Bounded-difference concentration for independent point coordinates gives for every fixed ε>0
\[
 \Pr(|\widetilde Y_n-E\widetilde Y_n|>\epsilon)
 \le 2\exp[-2\epsilon^2/(n L_n^2)].
\]
The bound is summable in n, and so is P(G_n^c) if M>1. Consequently by Borel–Cantelli and mean convergence, Y_n tends almost surely to the coefficient in (1) under any cross-n coupling. Finally for any fixed q>0 choose M>1+pq/d and >1+p/d. On G_n^c expectation of Y_n^q bounded O(n^{pq/d-M}) and goes to zero. Extension grows at most polylog, and its deviation moments about its mean tend to zero by integrating the displayed concentration bound (equivalently E|tilde−Etilde|^q≤C_q(nL_n²)^{q/2}); the extension's bad-event moments vanish as well. This yields L^q convergence (meaning qth absolute error tends to zero also if q<1). No rates for CLT or true variance constant inferred.

## 5. Explicit absolutely convergent component series

For nonzero multi-index \(\mathbf k=(k_1,\ldots,k_m)\) with total \(k=\sum_i k_i\ge1\), use labeled points \(z_{i,a}\), \(a=1,\ldots,k_i\); one fixed label (e.g. first of smallest type present) is anchored at 0. Let \(\Theta_{\mathbf k}\) be configurations of other \(k-1\) vectors in \((\mathbb R^d)^{k-1}\) for which the unit-threshold allowed type graph is connected. For k=1 this is the zero-dimensional singleton domain with measure 1. Define forbidden regions for outside type j
\[
 V_j(z)=\left|\bigcup_{i:\,(i,j)\ \mathrm{allowed}}\ \bigcup_{a=1}^{k_i}
     B(z_{i,a},\,b_{ij}^{-1})\right|,\qquad
 A_\lambda(z)=\sum_j \lambda_j V_j(z).
\]
Empty union has volume 0. A≥constant>0 on every such configuration because at least one point has an allowed neighboring type of positive intensity, including the one-type loop case. Each connected configuration lies in a bounded domain of radius (k−1)/B, so individually these integrals finite. Set \(q_k=k-1+p/d>0\). Then exactly
\[
 \boxed{\quad \beta_{d,p,\mathbf b}(\lambda)=\frac pd
 \sum_{\mathbf k\ne0}
 \frac{\prod_i\lambda_i^{k_i}}{\prod_i k_i!}
 \Gamma(q_k)
 \int_{\Theta_{\mathbf k}} A_\lambda(z)^{-q_k} \prod_{\text{unanchored labels}}dz_{i,a}.
 \quad} \tag{9}
\]
This is a series of nonnegative terms, absolutely convergent because its sum equals the finite integral already proved.

Proof by direct multitype Poisson enumeration: for each finite component of composition k, count once by its k rooted copies weighted 1/k. Given added root at type i, integrate over k_j further specified points of each type (k_i−1 for root type), times product intensities and reciprocal factorials from unordered selection. Connectedness of inside cluster and no outside adjacent vertex of type j are exactly the unit-threshold condition (after dilation by t) and the independent Poisson exclusion event in union above. Thus contribution to h(t;λ) is
\[
 \frac1k\,\sum_{i:k_i>0} k_i\,\frac{\prod_j\lambda_j^{k_j}}{\prod_j k_j!}
 \,t^{d(k-1)}
 \int_{\Theta_{\mathbf k}^{(i)}}e^{-t^d A_\lambda(z)}dz ,
\]
where \(\Theta^{(i)}\) anchors first label of type i. This follows equally from factorial moment (Mecke) identity, using root's external intensity λ_i in h, not omitting it. Different anchor choices give exactly the same integral, by translating all vectors by minus new anchor, absolute Jacobian one on the difference-coordinate space, and relabeling within type; exclusion union volumes and connectivity are invariant. Since ∑k_i=k, the prefactor is just product intensities/factorials. Every bounded component has finite composition; infinite components contribute zero by definition. In the connected graph all configurations with absent required type pairs that cannot connect simply yield empty Θ. No global conditioning on percolation. At threshold t, transformed distances scale with t, and exclusion volume is t^d times its unit value. Now integrate in t:
\[
 \int_0^\infty p t^{p-1+d(k-1)}e^{-t^d A}dt
 = (p/d)\Gamma(k-1+p/d)A^{-(k-1+p/d)}.
\]
Tonelli justifies all exchanges even before convergence known. This proves (9). It provides a controlled truncation: truncate total k at K, using pointwise reciprocal error ≤1/(K+1) times sum intensities; truncate t at T and bound omitted large t uniformly by (5),(7) and scaling. For fixed positive λ,
\[
 0\le\beta-\sum_{1\le k\le K}\mathrm{term}(k)
 \le \frac{(\sum_i\lambda_i) T^p}{K+1} + C\int_T^\infty p t^{p-1}e^{-c t^d}dt .
\]
With \(T=(A_1\log(K+2))^{1/d}\) and sufficiently large A_1 this is \(O((\log(K+2))^{p/d}/(K+1))\), uniformly on compact intensity vectors bounded away from zero. The sum notation includes all multi-indices of total at most K. No numerical approximations needed to establish convergence.

## 6. Bipartite formula and accessible source normalization

In the bipartite source b_RB=1, off-diagonal only. For λ_R=a>0, λ_B=b>0, singleton contributions in (9) are
\[
 \Gamma(1+p/d)\,[a(b\omega_d)^{-p/d}+b(a\omega_d)^{-p/d}],
 \tag{10}
\]
and the remaining sum runs over k_R,k_B≥1:
\[
 \frac pd \sum_{k_R,k_B\ge1}
 \frac{a^{k_R} b^{k_B}}{k_R!k_B!}
 \Gamma(k_R+k_B-1+p/d)
 \int_{\Theta_{k_R,k_B},r_1=0}
 [a|D(\{b_j\})|+b|D(\{r_i\})|]^{-(k_R+k_B-1+p/d)}\,dz.
 \tag{11}
\]
Here \(D(A)=\{x:\operatorname{dist}(x,A)\le1\}\), as source, and \(dz\) over all but root. The singleton term strictly positive. At distinct densities integrate this exact sum pointwise with a=a_R f_R(x), b=a_B f_B(x); this is the source p4 proposed local-intensity structure with correct combinatorial coefficients and power.

The accessible arXiv v1 displayed (1.6) and (1.7) begin the double sum at k_R,k_B=1, omitting singletons, and display \(\Gamma((k_R+k_B)/d)\) with corresponding exponent in E. Direct calculation above shows the correct exponent for p-cost and dimension d is \(k_R+k_B-1+p/d\), not \((k_R+k_B)/d\), since cluster coordinate volume is \(t^{d(k-1)}\) and cost integration is \(p t^{p-1}dt\). Indeed arXiv v1 Eq(4.5) p19 gives the correct probability factor y^{(k−1)/d} only as printed (a second apparent mismatch after using y=n r^d), whereas §4.1 Eq(4.1) and Thm4.2 explicitly include k=1. The preprint E integral also includes multiplicities divided by α_i; in (9) the external Palm-root intensity cancels the corresponding factor from selecting the other k_i−1 points, leaving no extra inverse intensity after anchoring. We state the replacement directly from Poisson enumeration, not a claim of exact equality to the printed expressions. To avoid any dependence on typographical interpretation, Sections 2–5 give the exact general theorem and its positive convergent series ab initio. In particular omission of singleton terms would contradict the exact finite component identity, regardless of the typo's origin. We do not claim journal formula unchanged, or an accepted erratum. Independent reviewer should inspect actual PDF equation typography and, if accessible, final journal.

For one uncolored type, pool reduces to ordinary Euclidean PPP, Θ_k all connected unit-edge configurations, A=λ times union of unit balls. Eq(9) reproduces Avram–Bertsimas unit-power formula (and known basic intensity scaling) and provides all p≥d series with elementary domination. For d=1 plain uncolored uniform, ordinary gaps give direct check β=Γ(1+p); the component integral agrees since Poisson root's finite cluster size distribution has h(t;1)=e^{-t} (per unit length cluster left endpoint iff preceding gap>t). At p=1,d=1 the series thus sums to1, and normalizations pass exact sanity. No claim of novel ordinary uncolored all-power convergence.

## 7. Scope

Answers source all-power and distinct-density extensions, plus proposed fixed finite-type connected block models with arbitrary positive pair prefactors. Fractions may be unequal and density measurable as above. Does not cover densities vanishing on separate supports, diverging type count, disconnected allowed type graph, unbounded spatial domain, nor fluctuations beyond (1). Prior Kruskal component formula, finite-component series method, source grid connectivity and standard occupancy concentration are openly credited; novelty candidate is the simple domination and broad theorem. Priority and proof require independent review, no external claim.


**Source-reference clarification:** source Eq.(4.5) itself states the correct binomial probability limit. The apparent (y^{(k-1)/d}) exponent mismatch occurs in the display immediately following Eq.(4.5), not in Eq.(4.5). The earlier displayed (z^{(k-1)/p}) factor likewise differs from the direct dimension-scaled Jacobian. Source Proposition4.7 already gives centered complete convergence in d≥3 for all powers; our distinction is the full mean/limit series and extension to the stated densities/types. We make no assertion about an accepted journal erratum.
