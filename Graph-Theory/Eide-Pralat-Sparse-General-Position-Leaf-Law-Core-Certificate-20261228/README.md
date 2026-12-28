# General position in sparse random graphs: exact bounded-mean law, full subpolynomial vanishing-density regime, and the nonbacktracking-core certificate

Internally audited theorem, 28 December 2026; not externally certified. Two independent mathematical reviews plus director reconstruction passed. Exact bounded-mean answer for both ordinary and fractional general position; all unbounded subpolynomial mean degrees have vanishing normalized general position number. The method is a deterministic weighted geodesic certificate on the 2-core with a separate exact leafy-fringe contribution. We do not determine the sharp sublinear order when mean degree diverges, nor the source's excluded polynomial critical windows.

## 1. Source and prior

Austin Eide and Paweł Prałat, “Sets in General Position in Binomial Random Graphs”, arXiv:2612.00421v1, single current version, https://arxiv.org/abs/2612.00421 and https://arxiv.org/html/2612.00421v1. Direct §6 lines461–466 proposes extension to sparse d=(n−1)p=n^{o(1)} (outside their polynomial-density Theorem2.1), and other models notably random regular graphs. Their §1 defines GP by no three distinct vertices on a common shortest path. Their random graphs under studied hypotheses are connected w.h.p. We explicitly specify the natural disconnected extension (componentwise sum) for the bounded-mean regime and give a separate connected giant interpretation. This is an exact answer to the bounded-degree-density regime of the proposed sparse extension, and an all-density-fraction answer in the rest; not the full sharp-order sparse problem.

Prior tree GP = leaf number and isometric path cover bounds are classical; P. Manuel and S. Klavžar, “A general position problem in graph theory”, Bull. Austral. Math. Soc. 98 (2018), 177–187, https://arxiv.org/abs/1708.09130; survey S.V. Ullas Chandran, S. Klavžar, J. Tuite, “The general position problem: a survey”, Ars Math. Contemp. (2026), DOI 10.26493/1855-3974.3625.8ef, direct final PDF https://users.fmf.uni-lj.si/klavzar/preprints/amc_3625.pdf, §5.4 Def5.30 and Lemma5.31 define fractional nonnegative labels and geodesic constraint weight≤2, noting prior dual fractional isometric path number, and tree fractional equality with leaves. These are fully credited; our new probabilistic mechanism supplies a near-uniform weighted geodesic test via nonbacktracking core paths and a deterministic fringe transfer, not a claim of invention of LP dual path cover. Classical ER giant component theorem and sparse cycle counts are credited; standard random pairing configuration model and Janson's positive simplicity criterion arXiv:1307.6344 are imported for fixed regular graphs.

Current prior checks: exact 2612.00421 GitHub blakestone-x/math live code search zero; direct recent primary above. Exact source + sparse leaves/core searches, “general position number” + “non-backtracking” / “locally tree-like”, and source ID indexed trureturing/WRS/AIProofWatch/Diderot/LTS showed source and survey, no directly verified same theorem. It is not an exhaustive priority search; direct registry interfaces not claimed as fully checked. The source itself states new random graph direction in December 2026 and credits the earlier tree and path-cover work. No external contact or public edit.

**Mandatory prior attribution:** Zixuan He, [WRS-P004180-v1](https://worldresearchstate.com/research/papers/WRS-P004180/v/1/) (7 December 2026), Theorem 1 already proves the exact ordinary logarithmic size exponent throughout the entire subpolynomial regime. This is prior, including its crossover. Our contribution is the exact bounded-mean density and giant-component fraction, weighted/deterministic and fractional geodesic certificate, and density-level upper bound in the divergent regime; the ordinary upper bound here is weaker than He whenever his exponent is below one. No first claim for the sparse exponent. See [scope comparison](PRIORITY.md).

## 2. Statement, conventions

All graphs finite simple, graph distance in each connected component. A general position set S has no three distinct elements on any shortest path. Let gp(G) be its largest size, additive across components by this literal geodesic definition. In particular isolated vertices contribute 1.

For fractional gp_f(G), assign nonnegative weights f(v) subject to Σ_{v∈P} f(v)≤2 for every geodesic P, including singleton paths. Maximize Σ_v f(v). This follows the survey on connected graphs with at least two vertices. We adopt the uncapped literal singleton LP on isolated vertices, which contributes 2, not 1. If instead isolated fractional value is defined to be 1, only the isolated-vertex term below changes. One may also impose f(v)≤1 everywhere to obtain a capped fractional relaxation with the same ordinary leading law.

Write L(G)=number of vertices of degree 1, I(G)=number of isolated vertices. Let G_j have N_j→∞ vertices, O(N_j) edges, and suppose for every fixed t≥2 the total degree of vertices within distance t from some cycle of length≤2t is o(N_j). Then
```
 gp(G_j)=I(G_j)+L(G_j)+o(N_j),
 gp_f(G_j)=2I(G_j)+L(G_j)+o(N_j).        (A)
```
The conclusion also holds in probability for random graph sequences satisfying the conditions in probability. In particular this applies to locally weakly tree-like graph sequences with uniform integrability of degree at a uniform vertex and bounded mean degrees: the relevant degree-weighted bad-neighborhood mass tends to zero by clipping and local tree-likeness. No bounded-degree or expansion assumption is required in (A).

For ER G(N,p) use d=(N−1)p.
* All bounded d sequences: uniformly for 0≤d≤D fixed,
```
 gp(G)=N(1+d)e^{−d}+O_D(N/log N)   w.h.p.,
 gp_f(G)=N(2+d)e^{−d}+O_D(N/log N) w.h.p.       (B)
```
In particular if d→c≥0, normalized limits (1+c)e^{−c} and (2+c)e^{−c}. Capped fractional or alternative singleton convention has ordinary limit and error. This covers subcritical, critical and supercritical bounded mean.
* For d→c>1, let C_1 be the largest connected component and s_c=1−q_c, q_c∈(0,1) solving q=e^{−c(1−q)}. Then
```
 gp(C_1)/N, gp_f(C_1)/N → c e^{−c} s_c,
 gp(C_1)/|C_1|, gp_f(C_1)/|C_1| → c e^{−c}       (C)
```
in probability. If c≤1, largest component is o(N) and both unnormalized counts divided by N tend to zero; no critical-component relative law asserted.
* All divergent subpolynomial mean degrees d→∞, log(d+2)=o(log N):
```
 gp_f(G)/N→0 in probability, and so gp(G)/N→0.    (D)
```
More quantitatively both are O(N log(d+2)/log N+N e^{−d/16}) w.h.p. for d→∞ in this regime, with absolute constants. This is an upper bound, **not a sharp order claim**.
* For uniform simple r-regular G(N,r), any fixed integer r≥2 along admissible rN even orders,
```
 gp(G(N,r))≤gp_f(G(N,r))=O_r(N/log N) w.h.p.     (E)
```
Again no matching lower for ordinary GP claimed.

## 3. Deterministic fringe and 2-core certificate

Let C be 2-core of G, obtained by repeatedly deleting vertices of degree below 2, equivalently maximal induced subgraph of minimum degree at least 2. Let K(G) count connected components having a cycle. Let B_t be vertices at distance ≤t from some simple cycle of length≤2t; W_t=Σ_{v∈B_t}deg_G(v). Let M=2e(C) (number of directed core edges). We prove for every t≥2:
```
 I+L ≤ gp(G) ≤ gp_f(G)−I,
 gp_f(G) ≤ 2I+L+K(G)+M/(t+1)+W_t,             (1)
 K(G) ≤ W_t+N/(2t+1).                         (2)
```
In particular gp(G)≤I+L+K+M/(t+1)+W_t by removing the extra isolated mass; if desired simply apply the fractional upper to nonisolated components. The stronger weighted intermediate inequality for any feasible labels in core is
```
 Σ_{v∈C} deg_C(v) f(v) ≤2M/(t+1)+2W_t.       (3)
```
The first comparison gp≤gp_f−I follows since on nonisolated vertices indicator of any GP set is feasible, and each isolate may independently receive fractional weight 2 rather than 1. All leaves plus isolates form a GP set because a degree≤1 vertex cannot be interior to a simple shortest path. Weight 1 on leaves and 2 on isolates is fractionally feasible, giving the lower bounds.

### 3.1. Fringe contribution, including fractional labels
Each connected component without core is a tree or singleton. Tree GP_f equals its number of degree-one vertices: one proof by geodesic covering below. The induced graph outside a nonempty core is a forest because any cycle is itself minimum degree two. In a connected component with nonempty core, each connected offcore tree meets the core in exactly one attachment edge: at least one by connectivity; if two, the unique tree path joining its two endpoints plus those attachment edges and the entire core gives a subgraph of minimum degree ≥2. This contradicts maximality of the core. This works also if the two core endpoints coincide (then a cycle is formed).

For a component with nonempty core, construct an auxiliary finite tree by identifying the core attachment ends to one virtual root and using all the distinct offcore rooted trees, attached by their unique edges. The nonroot leaves are exactly the component's degree-one vertices. If there are no offcore vertices, there is nothing to bound. Otherwise include virtual root as an extra auxiliary leaf when it has degree 1; then auxiliary leaf count is ≤ original L_component+1 and ≥2 (a nontrivial finite tree has ≥2 leaves).

Every finite nontrivial tree with ℓ leaves admits a family of ℓ leaf-to-leaf paths (counting repeats) covering each edge exactly twice: place leaves in plane-contour cyclic order and join each consecutive pair, including last-first. For each edge the leaves on its two sides form two nonempty consecutive cyclic intervals, hence exactly two successive pairs straddle the edge. This follows from rooted depth-first order, since descendant leaves beyond any edge form a contiguous interval. This argument includes ℓ=2, where the same unique path is counted twice. Each nonisolated vertex lies on some edge, thus is covered at least twice. This proves tree gp_f≤ℓ by summing path inequalities with weight 1/2; tree lower bound is leaves.

Apply this path family to the auxiliary tree. If a path joins leaves within one hanging tree, it is the unique path between them in the original graph and hence a geodesic (no outside path can exit and re-enter via one attachment without backtracking). If it joins different hanging trees, replace the virtual-root segment by any shortest path between their actual core attachment vertices, or zero segment if same attachment vertex. All paths between the endpoint leaves must use both attachment edges; thus the resulting path is a geodesic, preserving all traversed noncore edges. If one endpoint is the virtual root itself (which can occur only when it has degree 1), map it to that unique actual core attachment vertex; the path is again shortest. So the resulting actual geodesic family covers each offcore edge, hence every offcore vertex, at least twice. Nonnegativity of f and summed geodesic constraints give total offcore f-mass at most ℓ≤L_component+1. This extra +1 is per core-bearing component, not per tree or attachment. Summing tree components and cyclic components gives total offcore mass ≤L+K+2I. No independence, random labels or asymptotics needed.

### 3.2. Nonbacktracking geodesic mass
If C empty, M=0 and core contribution zero. Otherwise take a uniform directed edge of C as the first edge of random path X_0,...,X_t. Then choose each next directed edge uniformly among the deg_C(X_i)−1 edges not immediately reversing incoming edge. Since every core degree ≥2, this is always defined. The chain on directed edges has uniform stationary distribution even for disconnected C and degree-two cycles: incoming probability to (v,w) from each allowed (u,v), u≠w, equals (1/M)/(deg_C(v)−1), and sums to 1/M. Hence every vertex position X_i, including endpoints, has distribution deg_C(v)/M.

If this nonbacktracking walk is not a geodesic between its endpoints in G, its start is in B_t. In fact if a vertex repeats, the subwalk between a shortest repetition yields a simple cycle of length≤t (length 1 impossible simple graph, length 2 impossible nonbacktracking). If no repetition yet some shorter alternative path connects endpoints, the union of the two different simple paths contains a cycle of length≤2t; all vertices in their union are within distance t from start because each path is length≤t. Thus a nongeodesic probability is at most Σ_{v∈B_t}deg_C(v)/M≤W_t/M. Testing any feasible fractional labels f, expected sum of weights along the walk equals
```
 (t+1)/M Σ_{v∈C} deg_C(v)f(v).
```
On geodesic event this sum ≤2; on other event ≤2(t+1), since f(v)≤2 for every vertex, including repeated occurrences. Therefore expected sum ≤2+2(t+1)W_t/M. Rearrange to obtain (3). Since min degree C≥2, total core f-mass≤M/(t+1)+W_t. Add fringe to give (1). This is a probabilistic fractional dual certificate; exact same argument for indicators has slightly better constant but no need.

Each cyclic connected component either contains cycle length≤2t (charge one distinct vertex in B_t; number at most W_t since such vertices positive degree), or has at least 2t+1 vertices. Gives (2). Equations (1)–(2), bounded average degree and W_t=o(N) for each fixed t imply (A) by first taking N→∞ then t→∞. Random version follows by same deterministic inequality and two-limit probability argument.

## 4. Uniform sparse ER bound, exact bounded mean

Let λ=Np, asymptotically d=(N−1)p up to factor N/(N−1). For d=n^{o(1)} (including bounded and vanishing mean), choose
```
 t=floor(log N/[8 log(λ+2)]).
```
For large N it is at least 2, tends to infinity, and ≤O(log N). We show W_t≤N^{1/2} w.h.p.

A vertex in B_t is represented by a simple ordered q-cycle (3≤q≤2t), an oriented simple path of length j≤t starting at some cycle vertex and ending at the vertex, whose other vertices are disjoint from the cycle. Indeed take any shortest path from vertex to a witnessing cycle; reverse it, and it has this property. Order the cycle starting with chosen attachment point, including both orientations if necessary. For j=0 the endpoint is the attachment. This connected witness has exactly q+j vertices and q+j distinct edges. Number of labeled placements at most N^{q+j}, event probability p^{q+j}, so expected count ≤λ^{q+j}. To weight by endpoint degree, conditional on witness edges existing, the at most q+j−1 neighbors inside its vertex set contribute at most q+j; outside-vertex incident edges are unexposed independent Bernoulli and expectation at most λ. Thus
```
 E W_t ≤ Σ_{q=3}^{2t} Σ_{j=0}^t (q+j+λ) λ^{q+j}
        ≤ C t²(t+λ+1)(λ+2)^{3t}
        = N^{3/8+o(1)}.
```
We may overcount vertices/witnesses, which is appropriate for upper bound. This proof remains valid at λ=0 and for noninteger d, and uses no maximum-degree assumption. Markov gives desired N^{1/2} w.h.p. uniformly for bounded d and along all prescribed subpolynomial sequences.

If d≤D bounded, total edges O_D(N) w.h.p. by binomial variance, and t≥c_D log N. Then (1)–(2) give
```
 gp=I+L+O_D(N/log N),   gp_f=2I+L+O_D(N/log N) w.h.p.
```
For any vertex expected indicators degree0 and degree1 sum to (1−p)^{N−1}+(N−1)p(1−p)^{N−2}. When d≤D this is (1+d)e^{−d}+O_D(1/N); degree0 similarly e^{−d}+O_D(1/N), including p=0 direct. For two distinct vertices their degrees share only the one connecting edge, and remaining incident edge sets independent. Thus covariance between any two bounded degree-test indicators is at most p in magnitude by conditional covariance decomposition (conditional means difference absolute≤1). Consequently I, L and I+L have variance O_D(N). Chebyshev at scale N/log N gives simultaneous concentration with that error w.h.p. This proves (B). Limit d→c includes c=0 and c=1, no connectedness assumed.

## 5. Connected giant interpretation

Import classical ER theorem: for d→c>1 the largest component has size/N→s_c=1−q_c>0 and second largest is o_P(N), with q_c extinction probability of Poisson(c) branching process. For c≤1 largest component o_P(N). Since gp and gp_f are additive across components and the nonnegative difference from leaf/isolated lower bound sums to O_P(N/log N) by (1), in the giant (no isolates) both gp−L_giant and gp_f−L_giant are o_P(N).

For a fixed vertex i, conditional on degree exactly1, its unique neighbor is uniform among other N−1 vertices; all remaining edges G−i form independent ER at mean→c. Adding one pendant vertex joins neighbor's component without otherwise changing connectivity. Classical giant theorem and linear gap to all other components imply i lies in giant of full graph exactly when its neighbor lies in giant of G−i, outside event o(1). Thus P(i degree1 and in giant)→c e^{−c}s_c.

For two distinct vertices i,j, the chance of ij edge is p=o(1); conditional on its absence, their incident remaining edge choices independent, and conditional on both degree1 the two unique neighbors are independent uniform among N−2 remaining vertices (allow equality; harmless). Rest G−{i,j} independent ER. Adding these two pendant vertices changes only selected component sizes by at most 2. Largest component robust to this by the same linear gap; conditional probabilities that the two neighbors both lie in its giant equal (size_giant/(N−2))². Hence pair indicator probability →(c e^{−c}s_c)². Second moment yields L_giant/N→c e^{−c}s_c. Divide by N or by giant size to obtain (C). For c≤1 largest component size/N→0 and f(v)≤2 gives claimed zero normalized mass. No statement about largest critical tree-component-relative sizes.

## 6. Divergent subpolynomial degrees

Take d→∞ with log(d+2)=o(log N). Same t and W_t bound. Total edge count O(Nd) w.h.p. Let H_low={v:deg_G(v)<d/2}. Chernoff for Bin(N−1,p) gives E|H_low|≤N e^{−d/8}; hence |H_low|≤N e^{−d/16} w.h.p. by Markov (if threshold<1 this still implies empty w.h.p.). In particular all leaves and isolates are in this set for sufficiently large d.

Let R=V(G)\C. Each offcore forest component either entire tree with at most |R_i|−1 internal edges, or tree with one core attachment and |R_i|−1 internal edges plus one to core. Thus number of removed edges ≤|R|, and sum of original degrees of offcore vertices ≤2|R|. Every v∈R\H_low contributes ≥d/2; hence (d/2)(|R|−|H_low|)≤2|R|, so for d≥8, |R|≤2|H_low|. Number of v∈C with deg_G(v)≥d/2 but deg_C(v)<d/4 is at most 4|R|/d, since such vertex lost ≥d/4 incident edges, and total lost core incidents ≤|R|. Thus at most O(|H_low|) core vertices have core degree below d/4, all their f-mass ≤O(|H_low|) as f≤2.

For remaining vertices, (3) gives total f-mass ≤(4/d)[2M/(t+1)+2W_t]=O(N/t+N^{1/2}/d). All offcore mass ≤2|R|≤4|H_low| (no need more delicate fringe bound here). Therefore gp_f=O(N/t+N e^{−d/16}+N^{1/2}/d) w.h.p. The last term absorbed by N/t; t∼log N/[8 log(λ+2)], proving (D) and quantitative upper. No matching lower bound for all divergent sparse d or critical windows.

## 7. Fixed-degree random regular graphs

For fixed r≥2, work in standard configuration pairing model of r stubs per vertex. For the simple q-cycle plus attached disjoint j-path witness of §4, with e=q+j=v distinct vertices, choose ordered vertex placement ≤N^e, each prescribed edge choose stubs at both endpoints in at most r^{2e} ways, and probability of specified e disjoint pairs equals ∏_{a=0}^{e−1}(rN−2a−1)^−1≤(2/(rN))^e when e=O(log N). Invalid repeated stubs count zero. Thus expected witness count ≤(2r)^e. Weight by endpoint degree ≤r. For t=floor(log N/[8 log(2r+2)]), sum bound E W_t≤C_r t²(2r+2)^{3t}=N^{3/8+o(1)} for simple witnesses in pairing graph. To transfer, condition on simplicity; Janson arXiv:1307.6344 (or Bollobás/Bender–Canfield fixed-degree enumeration) gives probability bounded below strictly positive for fixed r, and counting all pairing realizations of any fixed simple regular graph (r!)^N shows conditional law uniform. Thus in simple regular graph W_t≤N^{1/2} w.h.p. Here all vertices are core, I=L=0, so direct (3) dividing by r gives gp_f≤2N/(t+1)+2W_t/r=O_r(N/log N), independent of number of components. This includes degree two cyclic components; r=0,1 intentionally excluded. For r≥3 graph connected w.h.p. classically. The source's suggested other random models is partially addressed by (E); sharp order of ordinary GP in random regular graphs remains open.

## 8. Scope and limitations
This establishes full normalized-density law over every bounded-mean ER rate and every divergent subpolynomial rate, exact leading linear constants where nonzero, plus deterministic universality across locally tree-like graph sequences and parallel fractional results. It does not provide exact vanishing-density order, source polynomial threshold-window results, or a random geometric graph theorem. Fractional definition on isolated vertices explicit; if one caps labels by1, the same proof gives ordinary leaf+isolate coefficient since integer and capped upper squeeze. For arbitrary sequences d=n^{o(1)} without a limit, combine bounded subsequences with divergent subsequences: gp/N−(1+d)e^{−d}→0 in probability, gp_f/N−(2+d)e^{−d}→0. This is a normalized statement only, not relative asymptotics to a vanishing expression. No external peer review or Lean formalization claimed.
