# Exact and approximate greedy uniformisability of every pendant corona, and exact classification of every tree

Private candidate v2, 25 December 2026. Independent mathematical and priority audits required. This advances the structural classification direction in John Fairfax-Ball, *Uniformising random greedy maximal independent sets on graphs with at most five vertices*, arXiv:2611.26675v1, §6. The small-order theorem, component product law, false-twin contraction, explicit P4 rates, P5/P6 and star-corona obstructions, clique-corona construction and prior star-corona approximate uniformity are known results by Fairfax-Ball, credited below. The candidate contributions are a general conditional branch obstruction, **the exact weighted-clock classification of all trees**, **the exact classification of coronas of all graphs**, and **the complete approximate classification of coronas of all graphs**: AEGU iff the core is chordal. We do not claim a classification of all graphs or novelty for the known special cases.

## 1. Model and statements

For a finite simple graph G assign each vertex v an independent exponential arrival time of strictly positive finite rate lambda_v. Inspect vertices in increasing arrival order and accept each if no already accepted neighbor exists. Ties have probability zero. The terminal set is an inclusion-maximal independent set (MIS), not necessarily maximum. Write P_G,lambda for the output law on all MIS of G, and U_G for the uniform law on these MIS. The graph is exponentially greedy uniformisable (EGU) if P_G,lambda=U_G for some finite positive rates. It is approximately EGU (AEGU) if the infimum of total variation distance to U_G over such positive rate vectors is zero. Exact and approximate notions differ.

For any vertex v of G whose deletion gives components H_1,...,H_r, let N_i=N_G(v)∩V(H_i). Say branch H_i is flexible if it has both an MIS intersecting N_i and an MIS disjoint from N_i, using MIS within H_i.

**Theorem A (articulation obstruction and full tree classification).** If a vertex has at least two flexible branches, then G is not EGU. In particular a finite nonempty tree T is EGU if and only if its diameter is at most 3. A finite forest is EGU if and only if each nonempty tree component has diameter at most 3. This holds for arbitrary strictly positive finite per-vertex rates, not just the equal-rate model.

For a finite graph H, its pendant corona is the graph H∘K1 obtained by attaching one private degree-one leaf l_x to each core vertex x∈V(H), with no further new edges.

**Theorem B (full exact corona classification and output inequalities).** A pendant corona H∘K1 is EGU if and only if every connected component of H is a clique. More generally if x,y∈V(H) are nonadjacent and have a common neighbor, then, for every positive finite rate assignment on H∘K1, the probabilities of the four corona MIS corresponding to core sets ∅,{x},{y},{x,y} satisfy
\[
P(\{x\})P(\{y\})>P(\varnothing)P(\{x,y\}).
\]
The strict inequality is independent of all rates and all other core edges. The clique-corona positive construction and star-corona special negative cases are prior; the new assertion is the converse for every core graph.

**Theorem C (complete approximate corona classification).** The corona H∘K1 is AEGU **if and only if H is chordal** (has no induced cycle of length at least four). For chordal H there is an explicit family of finite positive rates indexed by R>1 and a constant C_H<∞ such that total variation distance to uniform is at most C_H/R. For nonchordal H, writing M for the total number of independent core sets (including empty), every positive finite rate vector has
\[
 \|P_{H\circ K_1,\lambda}-U_{H\circ K_1}\|_{\rm TV}
 \ge \frac{1}{16(2M)^6}>0.
\]
(The constant is not claimed optimal.) Thus every chordal non-cluster core gives unattained approximate uniformity, while every nonchordal core has strictly positive distance, and every cluster core achieves exact uniformity.

Each theorem concerns the exact model in the primary source. §6 asks for general structural characterisations beyond the registered five-vertex result and rate-design guidance. The statements above completely classify two infinite natural families (both exact and approximate for coronas) and give a broad separator obstruction, but do not claim to decide all open directions in the source.

## 2. General articulation obstruction

Fix v, write c=lambda_v>0 and C=T_v~Exp(c). Independently run the same greedy process on each component H_i of G−v, disregarding v entirely. Let I_i be its output MIS, and let tau_i be the arrival time of the earliest accepted vertex of I_i∩N_i, setting tau_i=∞ if this intersection is empty. The joint branch outputs and times are independent across components, and independent of C.

Every prescribed MIS of H_i has strictly positive standalone probability: choose all its clocks earlier than every clock outside it, an ordering chamber of positive probability. On that event exactly the prescribed MIS is selected, by independence and maximality. Conditional on any fixed branch MIS intersecting N_i, tau_i is finite and strictly positive almost surely. Moreover for each t>0 the conditional survival \(S_i(t)=P(\tau_i>t\mid I_i)\) lies strictly between zero and one. To see the positive side, require all clocks in the branch to exceed t; by memorylessness the relative ordering then has unchanged law and the prescribed MIS still has positive probability. For the strict upper side, require all branch clocks to lie in (0,t), in any fixed ordering chamber producing I_i. This also has strictly positive probability by the joint positive exponential density. For a branch MIS avoiding N_i the conditional survival is identically one.

Two pathwise facts:

(i) In the full G process, v is rejected iff some standalone branch process accepts a vertex of N(v) before C, equivalently min_i tau_i<C. Indeed before C there is no accepted v and the processes on all components agree exactly with their standalone runs. If v is rejected, it never blocks anything thereafter, so the remaining branch outcomes also agree exactly. This proves, for any tuple (I_i) with at least one intersecting N_i, that it produces a full MIS without v of probability
\[
 P_G\left(\bigcup_i I_i\right)
 = \Big(\prod_i P_{H_i}(I_i)\Big)
   E_C\left[1-\prod_i S_i(C)\right].
\tag{1}
\]
It is a valid MIS because v is dominated and each component MIS dominates its own component. Conditional independence in (1) is exact: the independent branch processes were conditioned separately on their prescribed output sets.

(ii) If every standalone branch output avoids N_i, then in the full graph v is accepted, and the branch outcomes do not change. No N_i vertex would be accepted in standalone, and adding the accepted v can only additionally block these already nonselected vertices. Formally induct on the merged arrival order: all previously accepted branch vertices agree with standalone, and at a branch clock the only extra possible blocker is v, adjacent only to vertices already rejected in standalone. When v arrives, no previously accepted branch vertex neighbors v, so it is accepted. Thus the full MIS {v}∪∪I_i has probability **at least** the product of standalone branch probabilities. Equality is not asserted because other standalone outputs might change when v is accepted.

Let branches 1,2 be flexible and choose distinct minus/plus MIS I_1^−,I_1^+,I_2^−,I_2^+, with minus avoiding N_i and plus meeting N_i. Fix arbitrary MIS in all other components. Put a_−,a_+,b_−,b_+ for their four positive standalone masses, and d>0 for product of fixed branch masses (empty product1). Let u(t),w(t) denote conditional survival for branches 1,2 respectively under their plus MIS. Put x(t)=product conditional survivals for all fixed branches. Each x(t)>0 at finite t, and 0<u(t),w(t)<1 for t>0.

**Case 1: some fixed branch meets N_i.** All four tuples are valid, distinct full MIS without v, so (1) gives probabilities
\[
 p_{--}=d a_-b_- F_0,\quad
 p_{+-}=d a_+b_- F_1,\quad
 p_{-+}=d a_-b_+ F_2,\quad
 p_{++}=d a_+b_+ F_{12},
\]
where
\[
 F_0=E(1-x(C)),\quad
 A=E[x(C)(1-u(C))],\quad B=E[x(C)(1-w(C))],\quad
 E_*=E[x(C)(1-u(C))(1-w(C))],
\]
and \(F_1=F_0+A,\ F_2=F_0+B,\ F_{12}=F_0+A+B-E_*\).
The expectation is over the center exponential clock with the branch conditional survival functions already integrated. Here A,B>0 by pointwise positivity, and E_*,F_0>=0. Hence
\[
 F_1 F_2-F_0 F_{12}=AB+F_0 E_*>0.
\]
Outer standalone probabilities in the products cancel exactly, so \(p_{+-}p_{-+}>p_{--}p_{++}\). An exactly uniform law is impossible.

**Case 2: every fixed branch avoids N_i.** Then x(t)=1. The three tuples with at least one plus are valid full MIS without v, as above; for -- use instead the distinct full MIS containing v. The latter has mass \(p_{--}^\prime\ge d a_-b_-\) by (ii). Let \(F_1=E(1-u(C)), F_2=E(1-w(C)), F_{12}=E(1-u(C)w(C))\). They satisfy 0<F_1,F_2<1 and \(F_{12}\ge\max(F_1,F_2)>F_1F_2\). (The first two are strict expectations because C>0 finite a.s. and conditional survivals lie in (0,1).) Therefore
\[
 p_{--}^\prime p_{++}\ge d^2a_-a_+b_-b_+F_{12}
 >d^2a_-a_+b_-b_+F_1F_2=p_{+-}p_{-+}.
\]
Again uniformity is impossible. This uses only the lower bound on the center-in event, not a false equality with standalone product. In either case no possible positive rate vector yields uniformity. Notice the two cases have opposite minor signs, and we do not claim a universal sign independent of which four MIS are selected. This proves the articulation obstruction.

## 3. Consequences for every tree

If a tree T has diameter at least 4, take a length-four simple subpath a−b−v−d−e in a diameter path. Deleting v separates b and d into different branches since T has no cycles. In the b branch the only neighbor of v is b, and b has another neighbor a. The branch MIS containing b exists by extending {b} greedily; one avoiding b exists by extending {a} to an MIS, since a is adjacent to b and therefore excludes it. The d branch is analogous. Thus both flexible and Theorem A excludes all positive weights.

Conversely:
* One vertex has exactly one MIS and is trivially EGU.
* A single edge and every tree of diameter 2 are stars. A star with nonempty leaf set has exactly two MIS, its center and all leaves. Choose center rate equal to total leaf rate, so their first-clock races split probabilities equally.
* Every tree of diameter 3 is a double star: two center vertices adjacent, and every other vertex a private leaf of one of them, with each center having at least one leaf. Collapse each set of leaves attached to a given center to one representative with rate the sum of the individual rates. This preserves the MIS law under the natural bijection, by the false-twin contraction already established in Fairfax-Ball's repository IG-P7. Indeed the first leaf arrival has exactly the aggregate exponential rate and is independent of the other clocks; if it is rejected because center accepted, all leaves reject, whereas if it accepts, center can never accept and all leaves subsequently accept. This proof is reproduced for completeness. The four-vertex reduced graph is P4. Use the known Fairfax-Ball P4 rates (1,sqrt(3)−1,sqrt(3)−1,1) along the path, which give the two endpoint-selected probability \(1/(1+\sqrt3-1)^2=1/3\) by independent endpoint versus adjacent center races; the other two MIS have equal probability by reflection and total2/3. Divide each outer rate1 arbitrarily into positive rates among its actual leaves. Thus every double star is EGU.

For any forest, components act independently and their MIS sets form a direct product, so independence and product uniformity give EGU iff each component is EGU. This component product law is prior. Empty forests, if allowed, have unique empty MIS and satisfy the vacuous condition. This establishes the complete weighted-clock tree/forest classification without assuming induced-P5 heredity (which is false for arbitrary graphs).

## 4. Exact pendant-corona law

Work on H∘K1 for an arbitrary finite core H. Every MIS contains exactly one of each core vertex i and its private leaf l_i, because they are adjacent and l_i has no other neighbor. The chosen core set is independent in H and conversely every independent set I of H gives one such MIS, by adjoining all private leaves of core vertices outside I. Thus uniform corona MIS is exactly uniform over all independent core sets, including empty.

Let core and leaf rates respectively r_i,t_i>0. Put p_i=r_i/(r_i+t_i) in (0,1), s_i=r_i+t_i, a_i=1−p_i. Call core i eligible if its clock precedes its leaf clock. The eligible indicators are independent Bernoulli(p_i). Conditional on all these indicators, the minima of their pairs are independent Exp(s_i), by the exponential race calculation; in particular for eligible i its actual core arrival is that minimum, of distribution independent of eligibility, and independent across different pairs. The core outcome can be obtained by greedily accepting eligible core vertices in increasing eligible arrival times with edges of H, ignoring ineligible cores. Ineligible core's leaf arrives first, is accepted (its only neighbor has not arrived), and permanently blocks that core. An eligible vertex's own leaf has not arrived when it is inspected; it accepts unless an earlier accepted core neighbor blocks it. If blocked, its leaf later accepts. Thus the equivalence is pathwise.

Fix an independent set I of H. For each i∈I it must be eligible. Conditional on these eligibilities and their independent arrival times z_i, every outside vertex w∉I must either be ineligible or, if eligible, arrive after at least one chosen neighbor from I. These conditions are also sufficient: induct on the ordered eligible arrivals, checking every outside eligible vertex has a previously accepted selected neighbor, while independent chosen vertices do not block one another. Define min of empty set as infinity. The event of exact core output I has probability
\[
 P(I)=\left(\prod_{i\in I}p_i\right)
 E\left[\prod_{w\notin I}
 \left(a_w+p_w e^{-s_w\min\{Z_i:i\in I\cap N_H(w)\}}\right)\right],
\tag{2}
\]
where \(Z_i\) are independent Exp(s_i). The product factors result from independence of all outside pairs conditional on chosen times; if no selected neighbor, factor is a_w. In particular
\(P(\varnothing)=D:=\prod_i a_i>0\).

For convenience let eta_i=p_i/a_i>0, and for w outside I write
\[
 F_w(I)=1+\eta_w\max_{i\in I\cap N(w)} e^{-s_w Z_i}
\]
with max empty=0. Equation (2) becomes
\(P(I)=D\prod_{i\in I}\eta_i\,E\prod_{w\notin I}F_w(I)\).

Now suppose x,y are nonadjacent and have a common neighbor. For any finite positive realized times z_x,z_y, compare the factor product for singleton x times that for singleton y, to the joint factor product for {x,y}. Since x,y nonadjacent, the extra individual factors at y and x are1. Every outside vertex adjacent to neither or to exactly one contributes exactly the same factor to both products. Every common neighbor w gives the strict inequality
\[
 (1+\eta_w e^{-s_w z_x})(1+\eta_w e^{-s_w z_y})
 >1+\eta_w\max(e^{-s_w z_x},e^{-s_w z_y}),
\]
because both exponentials and eta_w are positive. At least one common neighbor exists; all factors positive. Therefore the full singleton product is strictly greater than joint factor product pointwise. Integrate the singleton products over independent Z_x,Z_y, factor their expectations by independence, multiply by \(D^2\eta_x\eta_y>0\) to conclude
\(P(\{x\})P(\{y\})>P(\varnothing)P(\{x,y\})\).
This is a strict four-output inequality for all positive rates, with no assumed symmetry or rate normalization.

If H is not a disjoint union of cliques, one connected component has two nonadjacent vertices and a shortest path between them of length at least2. Its first three vertices furnish the required x,z,y (no shortcut x−y). Hence uniformity impossible. Conversely if H is disjoint cliques, each clique corona is EGU by Fairfax-Ball IG-P8; explicitly for a clique of m vertices choose all leaf rates1 and all core rates beta=(m+1)^(1/m)−1. The m+1 independent core sets are empty and singletons. Empty probability is (1+beta)^(−m)=1/(m+1) by (2); all singleton probabilities equal by symmetry, hence also1/(m+1). Independent component laws give uniformity of the union. This proves Theorem B, including the trivial empty core case.

## 5. Complete approximate corona classification

### 5.1. Sufficiency for every chordal core

The following construction uses the classical clique-tree characterization of finite chordal graphs (connected maximal cliques can be arranged in a tree with the running intersection property). Handle each connected nonempty core H separately, or process one component after another. Choose a rooted clique tree of H and process its nodes in preorder. For clique Q let S_Q=Q∩parent(Q) be its separator (empty for root), and B_Q=Q\\S_Q the vertices introduced there. Running intersection means each vertex's containing cliques form a connected subtree, so B_Q partition all vertices according to their topmost containing clique. If x∈B_Q and some vertex y introduced in an earlier **block outside Q's subtree** is adjacent to x, then y∈S_Q: a maximal edge clique containing x and y lies in the subtree rooted at Q, because x is absent in the parent and its containing cliques are connected. Since y appears in an earlier block outside this subtree, its connected occurrence path to the edge clique passes through parent(Q) and Q, forcing y∈S_Q. Conversely every member of S_Q is adjacent to every x∈B_Q. Distinct child subtrees have no cross edge between their newly introduced vertices: an edge clique containing both would be within the occurrence subtree of one, and the other vertex would then have to occur in the separating ancestor, contradicting its introduction in a different child subtree. These are the exact conditional separation facts needed.

We first design an **ideal discrete procedure** for uniform sampling of all independent sets of H. For each block Q, if any earlier selected vertex lies in S_Q, then all of B_Q must be excluded. If no selected vertex lies there, the block's chosen subset can be empty or any singleton of B_Q, because B_Q is a clique and no other earlier vertex is adjacent to B_Q. For each option j (empty j=0, or singleton j=1,...,m_Q in a fixed order), define w_j as the number of independent-set completions over all vertices introduced in this clique subtree, conditional on the option and that every S_Q vertex is excluded. These are positive finite integers; for instance the stipulated option and no descendant selections is always a completion. Crucially they depend only on Q and the option, not on earlier choices outside the clique separator, by running intersection/no cross edges. For blocks with empty B_Q (if a redundant clique decomposition is used), there is only the empty choice and no pair probabilities. For maximal clique trees adjacent distinct maximal cliques introduce at least one new vertex at each nonroot node.

When no separator vertex is selected, choose the empty or singleton option with probability w_j/(sum_{h=0}^{m_Q} w_h). Conditional on the option and separator assignments, independently recurse into each child subtree, whose feasible choices depend only on the selected vertices of its own separator. If a separator vertex is selected, the new block option is forced empty; children are processed recursively with precisely their updated separator status. The independent-set counting decomposition proves by induction that this procedure samples uniformly conditional on each feasible separator assignment: for a free block the option weights are its exact completion counts, and for a forced block there is only one option, then child completions are a cartesian product. This argument applies to the root with empty separator and gives the uniform entire independent-set distribution. No sampling complexity bound or exact count oracle is needed for existence.

Implement these local categorical choices with independent pair races, keeping probabilities fixed once per core vertex. For the j-th vertex in B_Q, set
\[
 p_j=\frac{w_j}{w_0+\sum_{h=j}^{m_Q}w_h}\in(0,1).
\tag{3}
\]
With independent Bernoulli(p_j) trials inspected in the fixed block order, select the first success or no vertex. The probability of first success j is \(w_j/(\sum_{h=0}^{m_Q}w_h)\) by telescoping the earlier failure factors, and all failures give w0/total. If earlier selected separator blocks the entire block, ignore its Bernoulli trials. Thus this realizes the ideal procedure: earlier vertices in B_Q are mutually adjacent, so after one core choice they necessarily block all later ones. All pair winners across vertices are independent.

To approximate the ideal procedure by actual exponential arrival clocks of H∘K1, order all core vertices i=1,...,n in the block preorder and respective internal order; pair vertex i with its private leaf. Give their two clocks rates \(p_i R^{n-i}\) and \((1-p_i)R^{n-i}\), using (3) for every vertex and taking R>1. Their race winners are independent Bernoulli(p_i) regardless of R. The good event says both clocks of every earlier pair precede both clocks of every later pair. Put \(\delta_0=\min_i\{p_i,1-p_i\}>0\). For any earlier clock x in pair i and later clock y in pair j>i,
\[
 P(T_y<T_x)=\lambda_y/(\lambda_x+\lambda_y)
 \le \delta_0^{-1}R^{-(j-i)}\le\delta_0^{-1}/R.
\]
There are fewer than 4n² such pairs of clocks; hence the bad event has probability <=4n²/(\delta_0R). On the good event, the actual greedy process inspects both members of every pair before proceeding to the next pair. If its core is blocked by an earlier selected core neighbor, its leaf is chosen regardless of the pair winner. Otherwise the pair race winner is accepted, and if core wins its leaf is blocked. This is exactly the above ideal block procedure, pathwise using the same pair winners. Its unconditional ideal law is uniform; do not condition the race winners on the good event (which could bias them). Coupling actual output with ideal on the good event yields
\[
 \|P_{H\circ K_1,\lambda(R)}-U_{H\circ K_1}\|_{\rm TV}
 \le 4n^2/(\delta_0 R)\to0.
\]
Disconnected chordal cores can process components as separate rooted clique trees, the same bound and independent product target apply. Empty core has unique empty set. Thus every chordal core corona is AEGU, and by Theorem B precisely the non-cluster ones have unattained uniformity. This generalizes the prior star-corona limiting family. We next prove the converse and an explicit strictly positive distance bound for every nonchordal core.

### 5.2. Quantitative obstruction for every nonchordal core

Strengthen the minor of Section 4 quantitatively. As before consider a nonadjacent pair x,y with common neighbor z, and independent \(Z_x\sim{\rm Exp}(s_x)\), \(Z_y\sim{\rm Exp}(s_y)\). At w=z, let \(\xi_x=e^{-s_z Z_x}\) and \(\xi_y=e^{-s_z Z_y}\). The excess of the product of singleton normalized factors over the joint factor at z equals
\[
 (1+\eta_z\xi_x)(1+\eta_z\xi_y)
 -(1+\eta_z\max(\xi_x,\xi_y))
 =\eta_z\min(\xi_x,\xi_y)+\eta_z^2\xi_x\xi_y
 \ge\eta_z^2\xi_x\xi_y.
\]
Every other factor's singleton product is at least its joint factor, and both are at least1. For products of such factors, the total excess is at least the excess of the factor at z: replace every other larger factor by its corresponding smaller one, then factor out a product >=1. Consequently the product comparison in Section 4 gives the exact uniform lower bound
\[
\begin{split}
 P(\{x\})P(\{y\})-P(\varnothing)P(\{x,y\})
 &\ge D^2\eta_x\eta_y\eta_z^2
       E[e^{-s_z Z_x}e^{-s_z Z_y}]\\
 &=D^2\eta_x\eta_y\eta_z^2
     \frac{s_x}{s_x+s_z}\frac{s_y}{s_y+s_z}.
\end{split}
\tag{4}
\]
The last step integrates the two independent actual exponential eligible times. This inequality holds in every finite positive rate vector, not just limits.

Now suppose H is nonchordal. It has an induced cycle of length at least four. Among the vertices of this cycle choose z minimizing the pair rate sum s_z (break ties arbitrarily). Its two neighbors x,y along the cycle are nonadjacent because the cycle is induced, and \(s_x,s_y\ge s_z\). Hence both fractions in (4) are at least1/2. Notice this directly uses an induced cycle of H, not an invalid induced-subgraph heredity of EGU and not an ordering assumption: equivalently the descending s-order cannot be a reverse perfect elimination order. It provides an appropriate induced P3 in any rate assignment.

Put M equal to the finite number of independent core sets including empty, so the target uniform probability of each outcome is u_0=1/M. Let \(\delta=\|P-U\|_{\rm TV}\). If \(\delta\ge1/(2M)\) then the claimed smaller lower bound follows at once. Otherwise every output probability is at least \(u_0-\delta>1/(2M)\), by the singleton-event definition of total variation. In particular \(D=P(\varnothing)\ge1/(2M)\). For every vertex i, the event of singleton core output {i} implies eligibility of core i, hence \(p_i\ge P(\{i\})\ge1/(2M)\). Since \(a_i=1-p_i\le1\), this also gives \(\eta_i=p_i/a_i\ge1/(2M)\), with no need to assume the rates themselves are bounded. Substituting in (4) yields
\[
 P(\{x\})P(\{y\})-P(\varnothing)P(\{x,y\})
 \ge \frac{1}{4(2M)^6}.
\tag{5}
\]
On the other hand every one of the four probabilities differs from u_0 by at most delta. For any two such probabilities a,b,
\[
 |ab-u_0^2|
 \le |a-u_0|b+u_0|b-u_0|\le2\delta
\]
since probabilities are at most1. Thus the left side of (5) is no greater than \(4\delta\), and
\[
 \delta\ge 1/[16(2M)^6].
\]
If delta≥1/(2M), the same weaker bound trivially holds. The bound holds for all positive rate assignments, independent of their magnitudes or ratios. This proves no corona with nonchordal core can be AEGU. Together with §5.1 it completes Theorem C, not merely a one-way sufficient condition.

## 6. Prior work, exact checks, and scope

Primary source arXiv:2611.26675v1, https://arxiv.org/pdf/2611.26675, §2 genuine exponential priority recurrence, §3 explicit P3/P4 positive rates, §4 theorem on <=5 vertices and P5 algebraic strict minor, §6 explicitly leaves structural characterizations beyond five, quantitative forbidden-example distance, and rate-design algorithms as future directions. Our all-core approximate classification gives an explicit quantitative uniform TV obstruction for exactly the nonchordal cores. The earlier equal-rate Fairfax-Ball arXiv:2610.02276 predicts exact equal-rate tree uniformity iff K1 or K2 and is distinct: we prove the existential arbitrary positive-rate classification instead.

Directly inspected the author's linked public repository https://github.com/jfairfaxball-348/Inverse-Greedy (public Git tree and README). Prior proof notes:
* https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/proof/FALSE_TWIN_INVARIANCE.md, IG-P7, exact false-twin collapse (used in Section 3);
* https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/proof/P6_OBSTRUCTION.md, exact P6 obstruction and quantitative TV bound, prior; the present theorem covers all longer trees but does not assert that all have positive TV separation;
* https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/proof/STAR_CORONA_OBSTRUCTION.md, IG-N5 and IG-N6, proves all star coronas (>=2 spokes) non-EGU but AEGU; uses exact rational corner-law minor under two-clock arm races. Our articulation survival-generalization and arbitrary-core corona minor extend this prior technique, and the chordal core approximation extends its known family;
* https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/proof/CLIQUE_CORONA.md, IG-P8, exact clique-corona positive rates (reproduced in Section 4);
* https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/proof/APPROXIMATE_EGU_CLOSURE.md, component/join approximate closure and exact union law prior, cited rather than claiming novelty. No exact all-tree weighted classification, general articulation obstruction, arbitrary-core corona converse or complete chordal approximate classification found in the inspected README and proof-directory tree.

The clique-tree theorem itself is classical: see J. R. S. Blair and B. W. Peyton, *An introduction to chordal graphs and clique trees*, Graph Theory and Sparse Matrix Computation, IMA Volumes in Mathematics and its Applications 56, Springer 1993, pp.1–29. The standard graph-theoretic theorem and independent exponential race law are prior, not contributions.

Internal GitHub code search of blakestone-x/math for Fairfax-Ball and 2611.26675 returned no results. Public Left To Solve direct queries exact arXiv ID and author/tree/exponential terms returned no corresponding record; generic articulation terminology returned unrelated hits. Indexed queries for EGU tree diameter/cut vertex and corona chordal approximation returned the above primary sources and repository; author's own research page still describes weighted larger-order classification as open. Direct WRS exact 2611.26675 title/summary had no match; the title query for Fairfax–Ball exponential graph uniformity returned WRS-P009926-v1 on connected six-vertex graphs, a small-order adjacent result, and direct full-text queries for Fairfax–Ball exponential uniform corona articulation and Fairfax–Ball corona returned zero. Independent direct scope verification confirms Zixuan He, *Uniform sampling of maximal independent sets by exponential clocks on connected six-vertex graphs*, WRS-P009926-v1, 15 December 2026, DOI 10.5281/zenodo.25223549, https://worldresearchstate.com/research/papers/WRS-P009926/v/1/, classifies all 112 connected six-vertex graphs (94 yes, 18 no). Credit this exact finite-order classification to He; it is not a claimed contribution here. The record does not state the general corona or tree classifications. Additional WRS direct full-text query `Fairfax Ball chordal core corona` and title/summary query `corona chordal greedy uniform` both zero. Priority provisional. No claim of settled novelty, human peer review, or Lean formalization.

An independent exact Fraction first-choice recursion checked both articulation minor signs in 1,735 nontrivial tree cases (all labeled Prüfer trees up through 6 vertices plus 600 seeded random trees of orders7–12; positive-baseline sign 1,209 checks, no-baseline sign 2,261 checks). Every check passed. The same checker enumerated all non-cluster labeled core graphs of orders3–5 (1,024 cores), chose an induced P3 endpoints and exact random positive integer rates on each corona, and all arbitrary-core four-output strict minors passed. These are exact rational checks, no numerical optimization or proof of generality by enumeration. Checker: check.py, 4,285 bytes SHA256 d4cc1812eaf2cafe6ea8fce449db61001723f93324010873ca22422c05dc0a00.
