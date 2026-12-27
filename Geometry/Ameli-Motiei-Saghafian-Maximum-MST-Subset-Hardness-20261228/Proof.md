# Both unrestricted maximum-MST subset problems are NP-hard: exact scattering transfer and Euclidean center-simplex gadgets

Candidate 2026-12-28; no public edits. Independent audits required.

## 1. Exact source and prior

Afrouz Jabal Ameli, Faezeh Motiei, Morteza Saghafian, On the MST-ratio: Theoretical Bounds and Complexity of Finding the Maximum, current arXiv:2409.11079v3 (22 Feb 2025), https://arxiv.org/abs/2409.11079, https://arxiv.org/html/2409.11079v3 §5 Question E lines249–255 asks whether MAX-MST-subset and MAX-EMST-subset are NP-hard. For an arbitrary weighted graph (our theorem restricts to complete metric graphs) and a finite Euclidean point set respectively, choose arbitrary subset Q maximizing the weight of a minimum spanning tree of the induced complete graph or Euclidean subset. There is NO prescribed cardinality. This is distinct from remote-MST of size k and distinct from two-color partition approximation; source Conjecture1 concerns fixed-dimensional maximum MST-ratio, unrelated to this result. Our Euclidean hardness allows dimension as part of input, as Question E does; not planar/fixed-dimension claim. Their earlier Theorem3.1 proves hardness of the two-color ratio in variable dimension by near-equilateral distances, not of unrestricted subset: adding a large constant to all edges changes cardinality incentive, so that proof does not give this result.

Classical NP-hard Independent Set and Kruskal MST algorithm are prior. For abstract metric part, explicit close prior: Dinis Arsénio Nunes Vitorino, Computing and Bounding the Scattering Number of Graphs, University of Waterloo thesis, May21 2026, https://hdl.handle.net/10012/23377; full PDF https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/dd30b741-670e-4b44-b805-8f6552aa2559/content, §3.1.1 Lemma3.1, physical pp47–48, proves precisely pendant-leaf graph's scattering parameter equals α(G) in threshold sense. Our abstract result is a short prior-derived transfer of this mechanism; not claim novelty of pendant-leaf reduction. Scattering computation NP-hard older literature, Zhang–Li–Han etc. (thesis documents correction of earlier positive-threshold proof), no dependence on flawed proof. The old cardinality-constrained maximum-minimum metric k-spanning-tree problem has known hardness, but differing scope (cannot assume cardinality upper bound here).

Current exact source author/title and MAX-EMST-subset queries, indexed specialist (WRS, Hexagon, certXiv, AIProofWatch, LeftToSolve) surfaced source and remote-k results, no matching unrestricted Euclidean hardness. Current repo search Ameli Motiei Saghafian MST ratio zero. Priority provisional, not exhaustive registry guarantee. New geometric center/three-leaf gadget avoids cardinality shift by balancing adding a center's local length against its global connectivity cost, with explicit robust rational bit complexity. We prove NP-hardness, not NP-completeness of Euclidean exact-real length comparison (sum-of-square-roots issue). No external acceptance.

## 2. Theorem: two positive answers

(i) MAX-MST-subset decision problem is NP-complete already on complete metric graphs with all edge lengths in {1,2}. Its optimum has an explicit graph-scattering interpretation.

(ii) MAX-EMST-subset is NP-hard when ambient Euclidean dimension is part of input, with distinct rational-coordinate points of dimension O(n²) and polynomial encoding. In fact hardness holds under a promise that the optimum differs from a rational threshold by inverse-polynomial additive gap in the source n=|V(G)|. Thus no exact radical-comparison difficulty needed for the reduction. The subset cardinality is unrestricted in both results. No gap to factor approximation or fixed dimension claimed.

In either setting empty/singleton MST weight zero; whether they are admitted has no effect on these nontrivial hard instances.

## 3. Abstract metric reduction (prior-derived)

Given n-vertex simple graph G, form H by attaching a private pendant leaf v' to each v∈V(G). Let N=2n. Complete graph on V(H) has distance1 on H edges and 2 on nonedges (strict positive metric: triangle inequality because every edge≤2 and other nonzero edges≥1). For nonempty selected set Q,
 MST(Q)= (|Q|−c(H[Q])) + 2(c(H[Q])−1) = |Q|+c(H[Q])−2.
Indeed Kruskal first connects each 1-edge component, then joins the components with edges2. Equivalently optimum N−2 + max_S [c(H−S)−|S|], maximizing over proper S (nonempty Q).

Adding any omitted private leaf increases |Q| by1 and changes c by 0 (its center selected) or +1 (unselected center), so every optimum contains all n leaves. With selected original centers U⊆V(G), |Q|=n+|U| and c(H[Q])=n−|U|+c(G[U]), c(empty)=0. Thus MST(Q)=2n+c(G[U])−2. The largest c(G[U]) is exactly α(G): choose one vertex from each component for independent set in G, conversely an independent U attains |U|. Therefore optimum exactly 2n+α(G)−2, reducing Independent Set threshold k to MST threshold 2n+k−2. Membership NP follows verify selected Q and compute MST by Kruskal with integer weights. This is explicit transfer of Vitorino pendant-scattering identity to source Question E, not a new scattering reduction.

## 4. Euclidean reduction mechanism

Let G have n≥2 vertices, target independent set size k∈[1,n] (other cases trivial). We construct 4n ideal points, one center x_i and three private leaves y_i,1,y_i,2,y_i,3 per original vertex i. All ideal coordinates are explicit rational constants and square roots plus a tuned scalar; Section6 replaces by rational coordinates with certified gap.

Let e_i for i∈[n] and e_0 be orthogonal coordinate unit vectors. For each unordered pair {i,j}, introduce two new private coordinate unit vectors f_ij,g_ij, all mutually orthogonal to each other and all remaining spaces. Define ε²=1/[10000(n−1)], and vector v_i by giving it one ε coordinate for each pair {i,j} incident to i: if ij is an edge, both v_i and v_j use f_ij; if nonedge, smaller endpoint uses f_ij, larger uses g_ij. Distinct pairs have disjoint coordinates. Then
 ||v_i||²=(n−1)ε²=10^-4,
 v_i·v_j=ε² if ij edge, and0 otherwise.
This explicit incidence embedding requires O(n²) coordinates and avoids any matrix factorization.

Set l=99/100, z=√(1−l²)=√199/100. For each i take three unit vectors q_i,1,q_i,2,q_i,3 spanning a private orthogonal 3-coordinate block, with q_i,j·q_i,j'=-1/2 for j≠j'. Explicit q_i,j=√(3/2)[g_i,j−(g_i,1+g_i,2+g_i,3)/3], where these g_i,j denote three new coordinate unit vectors (different from earlier pair coordinates). Define
 y_i,j = l e_i + z q_i,j.
For scalar c∈[99/100,999/1000], put h=√(1−c²−10^-4)>0 and
 x_i=c e_i+h e_0+v_i.
All vertices have norm1, and every coordinate is bounded in absolute value by1. Dimension d=1+n+2binom(n,2)+3n=O(n²). Distinctness follows nonzero private coordinates, also the length table below.

Let
 B=√2,
 t=√(2−2cl),
 u=√3 z,
 a=√[2(c²+10^-4−ε²)],
 b=√[2(c²+10^-4)].
All pair distances:
- same cluster center–leaf t; same cluster distinct leaves u,
- centers from different clusters a if graph edge, b otherwise,
- all other cross-cluster pairs B.
Verify by equal norms and inner products: own center leaf dot cl, own leaf pair dot l²−z²/2, cross pairs with a leaf dot0, center pair dot h²+v_i·v_j. We always have
 0<t<u<a<b<B.
Indeed t²≤2(1−l²)=2z²<3z²=u², u<.245 while a≥√2·.99>1.4−.001, a<b because ε>0, and b<B since c≤.999 and h>0. This separation of scales is key.

## 5. Exact subset MST length and optimization

### 5.1 All leaves can be assumed selected (no cardinality constraint)

For any nonempty subset of points, its occupied clusters each internally connect before any intercluster edge in Kruskal, since t,u<a. If a center is selected along with m leaves, local MST uses exactly m star edges t (including m=0). If no center and m≥1 leaves, internal MST (m−1)u. For an occupied cluster, adding any omitted leaf increases local MST by t or u respectively, and does not change intercluster edge possibilities or their minimum weights: all edges incident to leaves in other clusters are B; if centers selected in both clusters the lower center-center a/b remains available. Thus MST length strictly increases by t/u. For an empty cluster, adding first leaf yields zero local cost but attaches to other occupied clusters at B, so increases intercluster MST by B when other clusters present. This follows since existing intercluster all edges≤B: Kruskal connects existing cluster graph optimally then one final B edge, or ties B irrelevant. With first ever point MST0; adding further leaves gives positive. Thus completing all leaves never decreases value and any global optimum can be taken with all leaves, regardless of chosen centers.

### 5.2 Compute with all leaves

Let S subset of selected centers, s=|S|. All n clusters occupied. Internal MST total n·2u+s(3t−2u), since no center three leaves use two length-u edges, center plus leaves three length-t edges. If S=empty, all intercluster lengths B, so
 L_empty = n·2u+(n−1)B.

If s≥1, Kruskal over clusters first connects the selected centers using a edges inside each component of G[S], then b edges between those components, before connecting unselected clusters by B edges. Write k_S=c(G[S]) (ordinary number of components). Intercluster MST length (s−k_S)a+(k_S−1)b+(n−s)B. Therefore
 L(S)= n(2u+B)−a +(b−a)(k_S−1)+s f(c),
 f(c)=3t−2u−B+a.                                  (1)
Notice 2u+B independent of c and graph. If f=0 exactly, maximizing among S nonempty equivalent to maximizing k_S=α(G). Empty center set lower than single-selected by B−a>0. Thus with exact-tuned f=0 the optimum is exactly n(2u+B)−a+(b−a)(α(G)−1).

### 5.3 Existence and effect of tuning scalar

At c=l=.99, t=√(2z²)>.199, u<.245, B−a≤√2(1−l)<.015; thus f> .597−.490−.015=.092>0. At c=.999, t²=2(1−.98901)=.02198, t<.149, u>.244; then 3t−2u<.447−.488<0 and a−B<0, so f<0. Continuity gives root interior.

We can compute an approximate rational c with |f(c)|≤1/(10^7 n²) in deterministic polynomial time. On interval, t>.148, |t'|=l/t<7, a>1.39, a'=2c/a<2, so |f'|≤23. Take a rational grid of mesh ≤1/(10^10 n³) covering interval with endpoints (e.g. uniform subdivision into ceil[(.999−.99)10^10 n³] intervals). There is grid point within mesh of some root; min|f| over grid ≤23/(10^10 n³). At each point approximate each of t,u,B,a by rational intervals of width at most 1/(10^11 n³), by squaring/bisection on their positive rational squares; approximate f with error ≤7/(10^11 n³). Choose grid point minimizing absolute approximate value. True residual ≤23/(10^10 n³)+14/(10^11 n³)<1/(10^7 n²). Grid size polynomial (constant ≤9·10^7 n³); bit lengths O(log n). This intentionally simple deterministic existence suffices; monotone root search could improve runtime but not needed. Finitely many small n handled by same bounds.

Define Δ=b−a=2ε²/(a+b)>ε²/√2≥1/(20000 n), since a,b<√2. Write T_0=n(2u+B)−a. For S nonempty, (1) and |s f|≤n|f| give
 |max_{S≠∅} L(S)−[T_0+Δ(α(G)−1)]|≤1/(10^7 n).
This follows selecting any independent set of size α attaining k_S=α, and all k_S≤α. The empty-center value T_0−(B−a)≤T_0. Thus maximizing over all center sets still within same interval: if empty wins, only makes max closer to T_0 and α≥1, lower via selected centers remains. All leaves included as proved, so ideal optimum has this bound. In particular for Independent Set threshold k, compare to real midpoint
 T_*=T_0+Δ(k−3/2).
If α≥k, ideal optimum ≥T_*+Δ/2−1/(10^7n). If α≤k−1, ideal optimum ≤T_*−Δ/2+1/(10^7n). Cases k=1 are always yes (or above formula handles), and α≥1 means no case for k1. Thus ideal gap >1/(50000n) (Δ/2≥1/(40000n), subtract1/(10^7n)). The residual does not require exact algebraic root. This is a robust strict decision gap.

## 6. Rational-coordinate and threshold encoding

Chosen c rational with O(log n) bits. All ideal coordinates express using explicitly finitely many rational constants and square roots of positive rationals (e.g. h and ε, z√(3/2)); products also can be approximated by rational intervals in polynomial time. For each ideal coordinate choose rational approximation with absolute error≤δ_coord=1/(10^10 n^5), via integer square-root interval bisection or direct product interval refinement. This is a deterministic polynomial-time output of O(n³) coordinates of O(log n) bits. Dimension d=n²+3n+1 ≤4n² for n≥2, so Euclidean displacement of each point ≤2n δ_coord≤1/(10^9 n^4). All points remain distinct since ideal min distance t>.148 and displacements negligible.

For any fixed subset of m≤4n points, each edge length changes by ≤2ε_point and every tree m−1 edges, so MST length (minimum over all such trees) changes ≤2(m−1)ε_point<8n/(10^9 n^4)<1/(10^7 n). Uniform bound also for maximum over all subsets. It is irrelevant whether perturbed Kruskal order changes or leaves monotonicity fails; comparison passes through exact ideal geometry.

Compute rational threshold T by approximating T_* within 1/(10^7 n), using rational intervals for u,B,a,b of width ≤1/(10^10 n²) and exact integer coefficients and half-integer k−3/2; error from O(n) coefficients fits bound. All numbers polynomial bit length. Then overall ideal residual, point perturbation, and threshold error each ≤1/(10^7n), whereas Δ/2≥1/(40000n). Thus YES/NO gap certified:
 α(G)≥k ⇒ max MST(perturbed subsets) > T + 1/(50000n),
 α(G)≤k−1 ⇒ max MST(perturbed subsets) < T − 1/(50000n).
Hence deterministic polynomial many-one reduction to rational-coordinate unrestricted MAX-EMST-subset, even promise-gap threshold. No sum-of-square-roots NP-membership assumption. The exact geometric optimization oracle would decide this promise problem, proving intended hardness.

## 7. Scope and conclusion

Both Question E alternatives answered positively. Abstract case NP-complete with metric {1,2}, explicitly prior scattering reduction credited. Euclidean case NP-hard with 4n points, O(n²) dimension, polynomial rational coordinates and additive promise gap Ω(1/n), unrestricted subsets. New geometric compensation mechanism uses three leaves not two; no large-weight near-equilateral shift and no requirement select exactly k. No fixed ambient dimension, two-color ratio, multiplicative approximation, or Euclidean NP-completeness claim. Independent audits and further current direct priority gate required. No public edits.
