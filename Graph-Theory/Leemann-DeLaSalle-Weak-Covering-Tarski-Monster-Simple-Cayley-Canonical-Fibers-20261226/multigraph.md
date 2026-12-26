# A counterexample to the weak covering conjecture in the multigraph convention of Leemann (2015)

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `328e8797a0cb530aed81d5801cfaf6e70d32cdf84ddc3cc190d6863e378ca4d6`. No external peer review or settled priority. See the separately audited [simple-graph upgrade](simple.md), which addresses the proper-cover question under the simple-graph convention. The limitations of this original multigraph construction are retained below.
Independent internal mathematical audits passed. No claim for simple graphs or first research priority.

## 1. Exact problem and conventions

Paul-Henry Leemann, *Schreier graphs: transitivity and coverings*, arXiv:1505.03433v1 (2015), §6 Conjecture 6.1 asks whether every infinite Cayley graph not quasi-isometric to the integer line has a nonisomorphic infinite vertex-transitive graph as a covering target. See https://arxiv.org/pdf/1505.03433#page=23. The source §§2 and 3 explicitly use graphs described by oriented edges with inversion, permitting parallel edges, loops and degenerate loops, and allow generating systems to be multisets. Its §5 covering definition requires bijections on local outgoing arcs (darts), not preservation of labels unless expressly imposed. We work in precisely that convention. In particular, the use of finitely many parallel edge multiplicities below is deliberate and admissible in this formulation.

Leemann already proves in Proposition 6.5 that for a Tarski monster G, a proper nontrivial subgroup H, and every finite generating system X, the Schreier graph Sch(G,H,X^±) has finite automorphism orbits, and hence is not vertex-transitive. Consequently the conjecture restricted to label-preserving coverings already has a negative answer. The gap is that arbitrary unlabelled graph coverings need not be induced by subgroups of G. We close that gap for a specially chosen finite generating multiset by recovering consistency of the two original generator orientations from target edge multiplicities and short marker edges.

A structurally related antecedent is Leemann and de la Salle, *Cayley graphs with few automorphisms*, arXiv:1812.02199 (2018, journal 2021), especially Theorem 15 and §3 orientation-rigid triples. Their simple Cayley graph construction identifies appropriate colors/orientations for coverings locally isomorphic on radius-one balls. Their discussion immediately following Theorem 15 explicitly leaves coverings which create new triangles unresolved (https://arxiv.org/pdf/1812.02199#page=12). The present multiplicity technique bypasses this restriction but does not produce a simple source. Their later *Cayley graphs with few automorphisms: the case of infinite groups*, Ann. H. Lebesgue 5 (2022), 73–92, DOI 10.5802/ahl.118, addresses graphical regular representations, and is distinct from the weak covering question. The author's 2016 dissertation, *On subgroups and Schreier graphs of finitely generated groups*, likewise records the label-compatible partial negative answer. Conventional direct source and exact phrase searches, mathematical repository source-ID check, and later same-author literature found no exact multiplicity construction; priority remains provisional. In particular, no claim is made that the original Benjamini–Duminil-Copin question in its simple-graph interpretation has been answered.

## 2. Main theorem

Let G be any infinite Tarski monster of odd prime exponent p. Thus every nonidentity proper subgroup is cyclic of order p; every nonidentity element has order p, and every pair of elements not belonging to the same cyclic subgroup generates G. Such groups exist for sufficiently large primes by Olshanskii, *An infinite group with subgroups of prime orders*, Math. USSR Izvestiya 16 (1981), 279–289.

There exists a finite generating multiset X of G for which the Cayley multigraph Γ=Cay(G,X^±) is infinite, connected, locally finite, vertex-transitive, not quasi-isometric to the integer line, and has the following property:

Every covering from Γ onto an infinite connected vertex-transitive graph Δ is a graph isomorphism. The assertion allows multigraphs and ordinary or degenerate loops in the target, and imposes no compatibility with any edge labels.

Every connected finite vertex-transitive covering target has order either 1 or p. No existence assertion for the p-vertex case is needed.

Proof follows.

## 3. The generating multiset and the decoding lemma

Choose noncommuting x,y in G. Such elements exist because G is not abelian: otherwise two elements from distinct cyclic groups generate a finite abelian group, contrary to generating the infinite G. They generate G by the subgroup hypothesis. Write [s]={s,s^{-1}} for a nonidentity inversion class. Every class has exactly two elements because p is odd.

Let D={x,x^{-1},y,y^{-1}}. Let M={x^a y^b : a,b∈{-1,+1}}, and let A=M∪M^{-1}. Form a finite inversion-closed set S consisting of D, A, and all a^{-1}b for distinct a,b in A, together with all d^{-1}e for distinct d,e in D, and the inverses of those differences. All listed elements are nonidentity; coincidences within S are removed. Enumerate the distinct inversion classes in S with indices i=0,…,m−1 and choose a representative s_i for each class. The multiset X contains 3^i copies of s_i. The unoriented Cayley multigraph has 3^i parallel edges between g and gs_i for every g, and consequently precisely 3^i outgoing darts of each sign at each vertex. It is connected because x,y occur up to inversion; left multiplications act transitively. It has finite degree 2Σ_i 3^i, bounded uniformly in terms of the finite marker list. It is infinite with the same vertex path metric as the ordinary finite-generating-set Cayley graph. A finitely generated group quasi-isometric to the integer line is virtually cyclic (the classical two-ended groups characterization); G is infinite torsion, hence not virtually cyclic.

Suppose φ:Γ→Δ is a covering as in the theorem. The target is connected and every local map on outgoing darts is bijective. This also implies surjectivity on vertices once the target is connected and the source nonempty: lift successive arcs of any target path from an image vertex. Let N(v,w) count target darts with origin v and terminus w, including each outgoing dart for v=w. The reversal map between darts from v to w and w to v gives N(v,w)=N(w,v). For a lift g of v, define c_i(g,w) as the number of signs ε∈{-1,+1} such that φ(gs_i^ε)=w. It is 0,1 or 2. Exact local bijectivity gives

N(v,w)=Σ_i 3^i c_i(g,w).

Uniqueness of base-three digits in this finite expression gives an integer c_i(v,w) independent of the choice of lift. All c_i are symmetric, their rows sum to 2, and they are invariant under every graph automorphism of Δ, since N is. Thus they constitute canonical virtual color incidences on the target; no target edge labels were assumed and no allocation of particular parallel edges to virtual colors is needed. For a color represented by s, denote this incidence by c_s=c_{s^{-1}}.

## 4. Odd prime cycles prevent color collapse

Fix a color s and a lift g. The cyclic vertex sequence v_j=φ(gs^j), j mod p, has the property that the multiset {v_{j-1},v_{j+1}} records exactly the two color incidences in row v_j of c_s. Indeed this is the definition from the lift gs^j. Its finite visited set is the entire support-connected component of v_0 for c_s: every support neighbor of a visited vertex is necessarily the preceding or succeeding vertex of this cyclic sequence. Thus that component has at most p vertices.

We classify these finite symmetric nonnegative integer row-sum-two components with the displayed closed walk of odd period p. A singleton necessarily has diagonal multiplicity 2. If an off-diagonal multiplicity 2 occurs, both incident rows are exhausted and the component is a two-vertex alternating walk, impossible for odd p. In every other nonsingleton component the off-diagonal entries are 0 or 1. Its ordinary simple off-diagonal support graph must be a path or a cycle: each degree is either 1 or 2 and it is connected. On an ordinary support cycle the cyclic sequence must traverse it consistently in one direction, since its preceding and succeeding neighbors are distinct and exhaust degree two. The cycle length divides p and is at least three, so is exactly p. On an ordinary support path of L≥2 vertices, each endpoint has one diagonal incidence and one incidence with its path neighbor. In the interior the motion is monotone along the path until it arrives at an endpoint. Upon arrival it must stay for exactly one step, and then depart to the next vertex; this is forced by the two distinct row neighbors. The sequence then moves monotonically to the other endpoint and repeats the same stay and departure. Its minimal period is precisely 2L (the directed cyclic itinerary, with one extra repeated vertex at each end); no odd-period sequence of the required kind can exist. This classification includes the possibility of degenerate target loops, because the virtual diagonal entries count outgoing darts and a diagonal incidence of one has been explicitly allowed.

The only possibilities are therefore singleton or simple p-cycle. For each fixed color, vertex transitivity and invariance of its incidences imply that all color components have the same type.

Suppose Δ is infinite. No color can consist of singletons. Otherwise φ(gs)=φ(g) for all g for a nonidentity s. Choose h∈{x,y} outside the cyclic subgroup generated by s. Then s,h generate G. Starting from φ(1), the image of any word in s^{±1},h^{±1} stays in one h-color component: s moves fix the image, and h moves follow its h-color neighbors. All vertices of Δ are such images. The component is finite of size at most p, a contradiction. Hence for every color in S and every lift g, the images φ(gs) and φ(gs^{-1}) are distinct and both differ from φ(g).

More generally, if Δ is finite and some color consists of singletons, the same argument gives at most p vertices. The theorem only requires the infinite case; the advertised strengthening to finite targets will be proved separately below.

## 5. Marker separation

For distinct a,b in A the generating list S contains a^{-1}b up to sign. At lift ga its neighbor obtained by that generator is gb. Noncollapse gives

φ(ga)≠φ(gb).

Thus the images indexed by the distinct elements of A are pairwise distinct at every g. The same argument using the D differences gives pairwise distinct images of members of D at each g.

We also need the following elementary group fact: the four words in M are in pairwise distinct inversion classes. For equality x^a y^b=x^c y^d with a,b,c,d∈{-1,+1}, rearrangement gives x^{a-c}=y^{d-b}. If exactly one exponent differs we get an element of order dividing 2, impossible. If both differ, a-c=2a and d-b=-2b, hence x^{2a}=y^{-2b}. Taking the inverse of the exponent 2 modulo the odd prime p yields x^a=y^{-b}, contradicting noncommutation. Therefore equality occurs only for the same signs.

For equality to an inverse, x^a y^b=y^{-d}x^{-c}, there are four cases. If (c,d)=(-a,-b), the equality gives commutation. If (c,d)=(a,b), the nonidentity word x^a y^b would have order two. If (c,d)=(a,-b), conjugation by y^b would send x^a to its inverse. But conjugation by an element of order p cannot induce inversion of order two on a nontrivial cyclic group of odd order. If (c,d)=(-a,b), conjugation by x^a similarly inverts y^b, impossible. This proves the claim. None of the four words is identity, again by noncommutation. Thus A contains eight distinct elements.

## 6. Orienting the two generators on the target without given labels

Suppose two lifts g,h have φ(g)=φ(h). The x-incidence pairs agree by digit decoding, and their elements are distinct by the infinite-case noncollapse. There is a unique σ∈{-1,+1} such that φ(gx)=φ(hx^σ). Similarly a unique τ with φ(gy)=φ(hy^τ). Set v'=φ(gx), w'=φ(gy); these are distinct by D separation.

The source step from gx to gy has group difference a=x^{-1}y∈M, so c_a(v',w') is positive. The source step from hx^σ to hy^τ has difference b=x^{-σ}y^τ∈M, so c_b(v',w') is also positive. Those incidence assertions hold at all lifts, by digit decoding.

If a and b are distinct inversion classes, use the lift gx of v'. Since c_b(v',w')>0, one of its two b-neighbors, gx b or gx b^{-1}, maps to w'. Yet gx a=gy already maps to w'. This contradicts A separation at the lift gx, because a is distinct from b and b^{-1}. Therefore [a]=[b]. Distinctness of the four marker inversion classes gives σ=τ=+1.

Consequently φ(gx) and φ(gy) depend only on φ(g), not the lift g. Their inverse steps φ(gx^{-1}), φ(gy^{-1}) also depend only on φ(g): in each decoded pair the other neighbor is uniquely determined. The four induced vertex functions are bijections with the expected inverse identities, since source steps cancel. They define a right action of G on VΔ. More explicitly, evaluate a word in x^{±1},y^{±1} by composing these vertex step functions in the word order; starting at φ(g) the result is φ(gw). Two words representing the same element of G yield identical results at all vertices, because this identity holds at every lift. The resulting right action is transitive as φ is onto and x,y generate G.

Let H be the stabilizer of φ(1). The action identification of VΔ with right cosets H\G sends Hg to φ(g).

## 7. Excluding the remaining Schreier quotients

On VΔ, retain only the unweighted virtual incidences c_x and c_y from the base-three decoding. These are symmetric, have no diagonal entries and each row has two distinct neighbors for each color; the two colors have no common neighbor by D separation. Hence this defines an ordinary unlabelled graph Δ_0 whose edges are exactly those of Sch(G,H,{x,y}^±), by the action just proved.

Every automorphism of Δ preserves the virtual incidences and hence induces an automorphism of Δ_0. Consequently Δ_0 is vertex-transitive. Since Δ is infinite, H is not G. If H were a proper nontrivial subgroup, Leemann's Proposition 6.5 says precisely that this finite-generating-system Schreier graph cannot be vertex-transitive. Therefore H={1}. The covering φ is bijective on vertices. Its local outgoing dart bijections then give a bijection of all darts, with inverse respecting initial and terminal vertices and reversal. It is a graph isomorphism. This completes the infinite-target theorem.

For the optional finite-target classification, consider a connected vertex-transitive finite target. If no color is collapsed, Sections 5–7 apply unchanged and give a subgroup H whose finite index forces H=G, since any proper subgroup is finite while G is infinite. This is incompatible with the no-collapse hypothesis. Hence some color s must collapse; Section 4 gives ≤p target vertices. If there is more than one vertex, every noncollapsed color has p vertices forming a simple p-cycle. Any h outside <s> generates G together with s, and h must be noncollapsed (otherwise all images would agree). To avoid any unsupported claim, we do not assert that such p-vertex targets are impossible: the marker separation argument relied on noncollapse of all colors. The proved theorem concerns every infinite target, and the precise finite-target conclusion is only that its order is either 1 or p. No existence assertion for a p-vertex target is needed.

## 8. Significance and scope

This is an explicit finite-multiset Cayley graph construction on every odd-prime Tarski monster. The proof upgrades the previously label-compatible obstruction to arbitrary graph coverings for the literal 2015 permitted multigraph framework. The essential invariant is multiplicity decoding on each ordered pair of target vertices, not triangle counts that can increase under coverings. Odd-order generator cycles prevent foldings of colors in an infinite transitive target. Four marker words then force the two base orientations to agree across lifts.

The unresolved simple-graph issue is not eliminated by this method: removing multiplicities destroys the invariant and ordinary edge-replacement gadgets would in general destroy vertex transitivity or the Cayley property. No answer is asserted for simple Cayley graphs or the stronger question restricted to them. No human expert acceptance, formal verification, or settled priority is claimed.
