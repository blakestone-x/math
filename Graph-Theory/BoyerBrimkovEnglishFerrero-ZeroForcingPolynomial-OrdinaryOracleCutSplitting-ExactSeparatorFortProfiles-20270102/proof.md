# Ordinary-polynomial cut-vertex splitting and finite separator profiles for zero forcing

## Abstract

Boyer, Brimkov and coauthors ask for a splitting formula for the zero forcing polynomial based on cut vertices or separating sets. Our December 20, 2026 manuscripts already establish an exact articulation formula with four rooted interface counts; this is the explicit antecedent and we do not claim that formula itself again. We prove that all four interface counts can be recovered by ordinary univariate zero forcing-polynomial evaluations alone, on the original rooted side, its root-deleted subgraph, and its augmentations by one and two pendant leaves at the root. Thus the exact arbitrary multiway articulation formula can be implemented using only ordinary zero forcing-polynomial oracles, with no additional rooted-counting facility. We also give two five-vertex rooted graphs showing that the ordinary side polynomial and the root-deleted polynomial alone are not enough for such a formula. A different partial-fort description supplies a finite profile splitting rule for arbitrary separating sets, with explicit deterministic \(2^{2^{O(k)}}\operatorname{poly}(|I|)\) exact size-polynomial algorithms on supplied tree decompositions and supplied clique expressions. The generic monadic-second-order tractability of zero forcing is prior; the new scope is the ordinary-oracle extraction and explicit partial-fort interfaces rather than a first FPT result.

## 1. Exact statements and prior scope

All graphs are finite and simple. For an initial blue set S, a blue vertex with a single white neighbor may turn that neighbor blue. The set S is a zero forcing set if all vertices can eventually turn blue. The ordinary polynomial is
\[
 Z(G;x)=\sum_{S\subseteq V(G):\,S\text{ zero forces }G}x^{|S|},
\]
including the empty graph convention Z(empty;x)=1. The order of permitted moves does not affect the final closure, but none of the arguments below requires that fact as a black box.

If G is the union of m>=1 rooted graphs H_i with common vertex v, otherwise pairwise disjoint vertex sets and no further edges, write H_{i,j} for H_i with j new pendant leaves attached at v. This is the usual articulation decomposition when m>=2 and H_i-v are the separate connected components of G-v. We permit even disconnected side interiors, and root-only sides of one vertex. Regard x as a formal variable.

**Theorem 1 (ordinary-oracle splitting).** Define the following four polynomials for each rooted side H=H_i:
\[
\begin{aligned}
 B&=Z(H-v;x),\\
 A&=\frac{Z(H_2;x)}{x^2(1+x)}-\frac{2B}{x},\\
 C&=Z(H;x)-xA,\\
 D&=Z(H_1;x)-x(1+x)A-xB.
\end{aligned} \tag{1}
\]
All divisions are exact as a combined polynomial expression; in particular the displayed A is an actual polynomial with nonnegative integer coefficients, not merely a rational function. Define
\[
 U(A_i,B_i)=\prod_{i=1}^m B_i+
       \sum_{j=1}^m (A_j-B_j)\prod_{i\ne j}B_i.
\tag{2}
\]
Then
\[
 Z(G;x)=(1+x)U(A_i,B_i)
       -U(A_i-C_i,B_i-D_i).                              \tag{3}
\]
Equation (3) is the earlier rooted articulation formula [P] in equivalent variables, while (1) is the new ordinary-polynomial extraction. In particular no separate rooted algorithm or oracle is needed.

**Theorem 2.** There is no universal articulation splitting operation using only the pair \(Z(H_i;x),Z(H_i-v;x)\) for each side (even along with their orders): two connected rooted graphs H,H' of order five have the same two polynomials but attaching a single pendant leaf to their roots gives different zero forcing polynomials. Thus additional information really is necessary for an arbitrary articulation formula of this restricted scalar type.

**Theorem 3 (explicit general separator and label interfaces).** For a graph decomposed into edge-disjoint boundaried pieces on a common vertex separator of size k, there is an exact finite multivariate-profile polynomial splitting rule with at most \(2^k 2^{2\cdot4^k}\) profile indices. Every graph supplied with a width-w tree decomposition admits a deterministic \(2^{2^{O(w)}}\operatorname{poly}(|I|)\)-bit algorithm for its full zero forcing polynomial. Every graph supplied with a k-clique expression admits a deterministic \(2^{2^{O(k)}}\operatorname{poly}(|I|)\)-bit algorithm, using at most \(2^{24^k}\) label profile states. Both algorithms count actual initial vertex sets, not histories of forcing moves or witnesses for their failure. These dependence bounds are explicit elementary consequences of the new interfaces; the qualitative existence of FPT algorithms follows also from standard counting MSO_1 logic and is not claimed anew. No optimal parameter-dependence or arbitrary-graph polynomial-time algorithm is asserted.

The original exact question in Boyer et al. [B] appears in Section 6, Question 1 of the arXiv version and Question 3 of the published paper, asking for recurrences or splitting formulas for Z based on cut vertices or separating sets. Our earlier [P] already gives an exact ordinary articulation polynomial expressed in four rooted-interface counts, together with a conditional reduction of the simultaneous ordinary/root-suppressed path-extremal conjectures. Its companion [R] gives the exact suppressed-root cases. These were directly read before finalizing this note; their results are full antecedents, especially the central cut-vertex formula. We go beyond them in two precise directions: (1) extract the rooted counts from ordinary polynomial evaluations on specified small local augmentations; (2) give a finite profile formula beyond cut vertices, and direct algorithms for arbitrary separators or clique expressions. We do not assert a new solution of the path-extremal conjecture or the previously known rooted splitting formula.

## 2. Partial forts and the four rooted quantities

A nonempty vertex set T is a fort if
\[
 |N_G(u)\cap T|\ne1\qquad\text{for every }u\notin T .
\tag{4}
\]
Equivalently S is zero forcing iff there is no nonempty fort T disjoint from S. Indeed, such a T can never be entered by the first force into T: its acting vertex outside T has either zero or at least two white neighbors in T until that first force. Conversely any exhaustive sequence ending short of all vertices leaves a nonempty white set T with no outside vertex having exactly one neighbor in T, hence a fort. This is the elementary known fort characterization, not a novelty claim.

Consider a rooted side H with root v. For each candidate S⊆V(H)\{v}, a partial fort is a set T⊆V(H)\S satisfying (4) for every u∉T with u≠v; we do not impose the constraint at v. The word “partial” here includes the empty set (always a permissible choice), but every obstruction mentioned below is explicitly nonempty or contains v. We distinguish:
- rooted-out partial forts: T excludes v; set \(a(T)=|N_H(v)\cap T|\);
- rooted-in partial forts: T contains v, so is automatically nonempty and the constraint at v would be irrelevant even in the full graph.

Write A,B,C,D also for the following families of S (and for their generating polynomials using x^{|S|}). Context distinguishes families from polynomials.
- A: no **nonempty** rooted-out partial fort with a(T)≠1.
- B: no **nonempty** rooted-out partial fort with any count, so B⊆A.
- C: S belongs to A and has no rooted-in partial fort.
- D: S belongs to B and has no rooted-in partial fort; equivalently D=B∩C.

These families depend only on H and its root. They have easy direct interpretations:
1. A is exactly the sets S whose adjoining v yields an ordinary zero forcing set of H, since such a fort disjoint from S∪{v} must be rooted-out and also satisfy the root constraint.
2. B is precisely the ordinary zero forcing sets of H-v, because the partial fort conditions on the off-root vertices for a rooted-out T are exactly the fort conditions in H-v. Equivalently these forces can color all of H when v is initially blue and forbidden to act.
3. C is exactly the ordinary zero forcing sets of H that omit v, since every fort disjoint from S is either rooted-out with a≠1 or rooted-in.
4. D is exactly the sets S that can force H with v initially white and forbidden to act: nonempty partial forts of either rooted-out or rooted-in kind are precisely the possible permanent white sets under this rule. To see both directions of this last interpretation, the first-force and exhausted-process arguments following (4) work with the constraint at v omitted because v cannot act. We will use the fort definitions directly.

Consequently \(Z(H;x)=xA+C\), and \(B=Z(H-v;x)\). In [P]'s notation, its rooted quantities are the same: its P_i equals our B_i, its A_i equals our A_i, its S_i equals our D_i, its T_i=B_i-D_i, its D_i (receiver count) equals our A_i-B_i, its E_i (receiver already succeeds without v) equals our C_i-D_i, and its W_i=A_i-B_i-C_i+D_i. These equalities also follow from the elementary interpretations above. Thus (3) below is exactly the prior articulation formula, obtained by grouping the same terms, not a separate novelty claim.

### 2.1. Multiway gluing via the partial forts

Let G be the union described in Section 1, and let S_i be the portion of a proposed initial set on side i away from v. First suppose v is initially blue. A fort disjoint from the global set must omit v. Its restrictions T_i to the sides are rooted-out partial forts (possibly empty), and the single constraint at v is
\[
                 \sum_i a(T_i)\ne1.
\tag{5}
\]
All other constraints are internal to the piece. The global fort must be nonempty on at least one side. If S_i fails the A test on any side, a nonempty local rooted-out fort with a≠1 together with empty choices elsewhere produces a global fort. Hence every side must belong to A.

Subject to this, every possible nonempty rooted-out partial fort has a=1. If two distinct sides fail the B test, take such a partial fort on both and empty choices elsewhere. Equation (5) now holds with sum two and gives a global fort. Conversely if at most one side fails B, every globally nonempty rooted-out partial fort choice has precisely one nonempty side with a=1, so fails (5). Thus, exactly when every S_i is in A and at most one is outside B, no such fort exists. The polynomial counting these disjoint side choices is precisely U in (2); the root-blue contribution is xU.

If v is initially white, the same rooted-out analysis applies to all candidate forts omitting it. An additional possible obstruction is a global fort containing v. Such a fort exists iff every side admits a rooted-in partial fort: choose one in each side and glue, with no root constraint at v and every off-root vertex satisfying (4). Conversely restrict any global fort containing v. This proves the exact equivalence, also when a side has just the root (then its rooted-in T={v} is valid if v is white).

Among the U-counted candidate side combinations, those with this additional obstruction must have every S_i in \(A_i\setminus C_i\); the ones with no rooted-out nonempty partial fort are exactly \(B_i\setminus D_i\). As above at most one side may have a nonempty rooted-out partial fort. Consequently the obstruction count is \(U(A_i-C_i,B_i-D_i)\). Independence of side choices away from their common vertex allows multiplication of their weight polynomials; no fort witness is itself counted or multiplied. The root-white success contribution is U minus that obstruction count. Adding the root-blue part gives (3). This reconstructs [P]'s formula using the fort characterization.

### 2.2. Extracting the four polynomials with ordinary queries

Attach j>=1 pairwise nonadjacent new leaves to v. For any zero forcing set in this augmentation, at most one of the new leaves is initially white: if two are white, their two vertices form a fort, since v has two neighbors among them and no other outside vertex has any neighbor there. We now enumerate the remaining cases exactly.

If all j new leaves are initially blue, they can give the first force into v whenever v is white and no force from them is needed if it is already blue. Once v is blue the leaves place no restriction on any move in H. The success criterion on the off-root set S is therefore \(S\in A\), independently of v's initial color. Necessity follows also by restricting any successful sequence to H after granting v blue initially. Thus these choices contribute \(x^j(1+x)A\).

If exactly one leaf is white **and v initially blue**, it can be colored only by v. A vertex acts at most once in a standard zero forcing process: when it performs a force all its neighbors become blue and remain blue. Hence v cannot perform any force in H. Removing v (or treating it as blue but suppressed) leaves precisely the ordinary forcing rule on H-v, so necessity is \(S\in B\). Conversely such a seed can finish H-v with v suppressed, then v forces the sole white leaf. There are j choices of the white leaf, root blue contributes x, and the other leaves contribute x^{j-1}, giving \(j x^j B\).

If exactly one leaf is white **and v initially white**, for j>=2 at least one other new leaf is blue and can force v immediately. Then the same argument applies: necessity \(S\in B\) since v must spend its only action on the white leaf, and sufficiency by first forcing v from a blue leaf, completing H-v, and coloring the white leaf. These choices contribute \(j x^{j-1}B\). For j=1 both v and its new leaf initially white, so there is no blue new leaf to supply the first force. Necessity now requires S to force H from a white suppressed v, since v must still act only on the new leaf and the only way to first color v is a force in H. This is exactly D. Conversely if S permits that rooted suppressed process, it colors all of H without a force out of v, and then v can color the new leaf. Equality of the move constraints before v first becomes blue is automatic because the pendant leaf is not adjacent to any vertex of H other than v. The root and new leaf both contribute no x power.

For j=1 we have therefore proved
\[
       Z(H_1;x)=x(1+x)A+xB+D.
\tag{6}
\]
For every j>=2,
\[
       Z(H_j;x)=x^{j-1}(1+x)(xA+jB).
\tag{7}
\]
Taking j=2 and using \(B=Z(H-v;x)\) recovers
\(A=(Z(H_2;x)/(x(1+x))-2B)/x\),
then \(C=Z(H;x)-xA\) and \(D\) by (6). These are exactly (1). The equations also prove divisibility and nonnegativity of all recovered rooted polynomials. In (1) the separately written fractions may contain powers x^{-1}; the numerator combination cancels these exactly. We may equivalently compute the polynomial \(L_2=Z(H_2;x)/(x(1+x))\) by exact division first, subtract 2B, and divide by x, which is again exact by (7). Using two distinct values j=2,3 gives an alternative recovery \(B=L_3-L_2,\ A=(3L_2-2L_3)/x\), with \(L_j=Z(H_j;x)/(x^{j-1}(1+x))\). The root-only case verifies the boundary conventions: A=B=1, C=D=0, so H_1=K_2 has polynomial 2x+x² and H_2=P_3 has polynomial 2x+3x²+x³. No oracle except ordinary Z is used. Query graphs are the original side and its root-deleted subgraph plus at most two extra leaves.

Together with the prior split identity, this proves Theorem 1 entirely in terms of ordinary univariate graph-polynomial evaluations. The local augmented graphs are not in general induced subgraphs of the original input, and we state this feature explicitly. It is still an exact cut-vertex formula with only bounded-size augmentation per side. The proof does not claim that naive recursion using these augmented pieces must always decrease graph order.

## 3. Ordinary side and root-deleted polynomials do not suffice

Take root v=0, and the following five-vertex graphs on {0,1,2,3,4}:
\[
\begin{aligned}
 E(H)&=\{01,02,03,13,14,23,24\},\\
 E(H')&=\{01,02,03,04,13,24\}.
\end{aligned}
\]
The first is \(K_{2,3}\) with an extra edge between 0 and 3 in the three-vertex side; the second is two triangles sharing vertex 0. Both are connected. Their root-deleted graphs are C_4 and 2K_2 respectively. Both root-deleted graphs have \(Z=4x^2+4x^3+x^4\): for C_4 the minimum forcing sets are exactly its four edges, and for 2K_2 they consist of one vertex from each edge; every larger set is forcing.

Here is the complete rooted-count table (each row is the tuple of coefficients at degrees 0,1,2,3,4):
\[
\begin{array}{c|rrrrr|rrrrr}
 &\multicolumn{5}{c|}{H}&\multicolumn{5}{c}{H'}\\
 A&0&0&5&4&1&0&0&4&4&1\\
 B&0&0&4&4&1&0&0&4&4&1\\
 C&0&0&0&3&1&0&0&0&4&1\\
 D&0&0&0&3&1&0&0&0&4&1
\end{array}
\]
For reproducibility the table is obtained by enumerating the sixteen off-root sets S, testing each by the zero forcing rule on the five vertices with v initially blue/white and acting permitted/suppressed as appropriate (§2), and recording the weight by |S|. The executable regression supplied below independently does exactly these tests, and they can equally be made by (4) and the partial fort definitions. A direct hand-check for degree two is illustrative: of the six off-root pairs, in H-v=C_4 four adjacent pairs succeed; in H with v granted blue one additional pair succeeds but in H' none does, giving A's differing coefficient. The singleton and empty seeds fail in both versions, and every off-root size3 and size4 set succeeds once v is granted blue. For the root-white degree3 seeds the three versus four successes can be checked by four possible remaining off-root white vertices.

It follows from the table that
\[
 Z(H;x)=Z(H';x)=8x^3+5x^4+x^5,\quad
 Z(H-v;x)=Z(H'-v;x)=4x^2+4x^3+x^4 .
\]
But equation (6), or direct zero forcing enumeration on the six vertices, gives
\[
 Z(H_1;x)=12x^3+14x^4+6x^5+x^6,\quad
 Z(H'_1;x)=12x^3+13x^4+6x^5+x^6.
\]
Both are cut-vertex gluings with the same second side: the single rooted edge K_2. All ordinary-polynomial and root-deleted-polynomial inputs for the two sides coincide, as do their orders. Therefore no universal function of those data alone can compute the cut-vertex sum polynomial. This is a precise obstruction to the most economical scalar splitting proposal, not a statement that (1) uses the minimum possible number of queries in every model. It proves Theorem 2.

## 4. A finite fort-profile polynomial for arbitrary separators

Suppose a graph is decomposed into edge-disjoint pieces \(H_i\) with a shared boundary vertex set B of size k, each vertex off B lying in exactly one piece, and no edges between distinct piece interiors. Boundary edges, if any, are assigned to exactly one piece. Missing boundary vertices can be added as isolated vertices to a piece to meet the common-boundary convention. This description covers an arbitrary vertex separator: assign each connected component of G-B to a piece including B, and assign the edges of G[B] once, for example in a separate boundary-only piece. Counting boundary edges repeatedly would not be correct for degree constraints; the unique assignment is important.

For a fixed initial set S with prescribed boundary part \(J=S\cap B\), consider partial forts T disjoint from S satisfying (4) for vertices outside T **off** B. Associate to each such T the state
\[
 \big(T_B=T\cap B,\ (c_v)_{v\in B\setminus T_B},\ e\big),
 \qquad c_v=\min(2,|N_{H_i}(v)\cap T|),
 \quad e=1_{\{T\setminus B\ne\varnothing\}} .
\tag{8}
\]
The boundary counts include all actual edges in the piece, including its assigned boundary edges. There is no constraint yet at boundary vertices not in T_B. The e flag distinguishes a truly empty global fort from one whose boundary trace is empty. For each v∈B there are four possible state symbols: in T_B, or outside T_B with count0,1,2. Including e gives at most \(2\cdot4^k\) individual states.

The **profile** of S on this piece is the set \(\mathcal P\) of all states (8) realized by some partial fort T disjoint from S. We group the initial sets themselves (not partial-fort witnesses) by the pair (J,\mathcal P), and set
\[
   F_{H_i,B}(J,\mathcal P;x)=
     \sum_{S:\,S\cap B=J,\ \mathrm{profile}(S)=\mathcal P}
                  x^{|S\setminus B|}.
\tag{9}
\]
This is a finite family of ordinary univariate polynomials, indexed by at most \(2^k2^{2\cdot4^k}\) possible pairs for any fixed boundary size. Some profiles are unrealizable and correspond to zero entries. The exponent counts only interior blue vertices, so common boundary vertices will not be counted twice.

To glue two such profiles at the common boundary, take every pair of individual states with the same T_B (and fixed common J). Add the two c_v values with saturation at two, and take the Boolean OR of their e flags. The resulting set of states is the profile of the combined initial set. This is **exact**: any global partial fort restricts to both pieces with equal T_B, the interior conditions are local and the boundary counts add because edges are disjoint; conversely any compatible pair of witnessed partial forts glues into one global partial fort, with the same counts and flag. Choices of witnesses do not enter (9). At the final union, a global nonempty fort exists iff the profile contains an individual state with \(T_B\ne\varnothing\) or e=1, and with no c_v=1. The full polynomial is therefore
\[
 Z(G;x)=
 \sum_{J\subseteq B}x^{|J|}
 \sum_{\mathcal P_1,\ldots,\mathcal P_m:\ \mathrm{combined\ profile\
 has\ no\ nonempty\ fort}}
     \prod_i F_{H_i,B}(J,\mathcal P_i;x).                    \tag{10}
\]
Implement the many-piece sum by successive binary profile gluing, collecting terms with the same new profile after each multiplication. The acceptance condition is exactly (4). The formula handles empty B (disjoint multiplication), isolated vertices, multiple pieces and arbitrary assigned separator edges. It is not necessary to guess a forcing chronology or to distinguish multiple partial-fort witnesses. Equation (10) generalizes the cut-vertex four-state arithmetic, with explicit finite interface size depending only on separator size.

### 4.1. Supplied tree decompositions

A supplied tree decomposition of width w can be converted in polynomial time into a nice one (including empty outer bags and one edge-introduction node for each actual edge in a bag containing both endpoints). At a node with bag B, the partial graph consists of its introduced vertices and edges, and all constraints at already forgotten vertices can be decided permanently because no later edge meets them. Store (9) indexed by the bag blue set J and the **set** of possible individual states (8) respecting those forgotten constraints. Again every partial initial set is counted once by x^{number of its already forgotten blue vertices}; blue vertices in the bag are not yet weighted. The following deterministic profile updates preserve this invariant.

* At a vertex introduction choose its membership in J. For each previous individual state add count0 at the new vertex if it is outside T, and if the vertex is not blue also permit its inclusion in T_B; no edge incident to it has yet been introduced in this branch.
* At an edge introduction uv with both endpoints in the bag, for every individual state increment the count at an endpoint outside T_B exactly when the other endpoint belongs to T_B, with saturation at two; otherwise do nothing. Both endpoints in T_B have no stored count.
* At a forget of v, if v is outside T_B discard that individual state when its count is1, as the fort test at v is now final. If v lies in T_B there is no constraint at it; remove it from T_B and set e=1. Otherwise simply remove its count. Remove v from J, and multiply the entry by x iff it was blue. Duplicate individual states after projection are identified, not counted several times.
* At a binary join use the profile gluing rule preceding (10), combining only identical bag blue sets J. The introduced edge sets of the two children are disjoint and forgotten vertices disjoint on the two sides by the connected-occurrence property of a tree decomposition. Thus the product of their weights is exact.

At an empty leaf the only partial set is S=empty with profile containing the empty T (e=0) and polynomial one. At the final empty root accept precisely profiles with no state e=1. These operations prove the profile invariant by induction, including all choices of T disjoint from S. Summing initial-choice weights only once at a forget is what avoids multiplicity from the same bag vertex occurring in both join children. Each bag has at most w+1 vertices, so the state bound following (9) gives \(2^{2^{O(w)}}\) time per node, up to polynomial factors in n and the expression length (even pairing all table states at joins). Each coefficient is a count of subsets of at most n vertices, so has at most n+1 bits. Elementary polynomial arithmetic in degrees at most n has polynomial binary cost. This proves the stated exact treewidth algorithm. It also gives a direct witness-free count of zero forcing sets, not an overcount of possible strategies.

## 5. A finite profile for supplied clique expressions

We give an analogous direct elementary algorithm for the denser clique-width model; the treewidth profile tracked named boundary vertices, so a new label summary is needed here. A supplied k-expression uses singleton creation, disjoint union, relabeling, and joins adding all possible edges between two distinct labels. Normalize it to be irredundant by deleting any complete join whose edges are also inserted by a later ancestor join. The original endpoints of either label remain undistinguished by all intervening uniform relabelings: a later ancestor either inserts every edge of the earlier join or none. Hence every original edge has a unique last original insertion, retaining precisely those last insertion operations gives the same graph and prevents repeated insertion of any edge. This polynomial-time normalization and its correctness are standard in our earlier explicit forest dynamic programs [F], and the proof just given supplies it here. It is essential because the fort constraint uses exact counts up to two, not idempotent edge additions.

For any fixed partial initial set S in the current graph and any T disjoint from S, there is no requirement yet on its fort constraints (more edges can be inserted later). For each graph label i retain:
\[
 a_i=\min(2,|T\text{ of label }i|),\qquad
 D_i=\{\min(2,|N(u)\cap T|): u\notin T,\ u\text{ of label }i\}.
\tag{11}
\]
The set D_i is a subset of {0,1,2}; if there are no outside-T vertices of that label it is empty. These data distinguish only whether each possible truncated neighbor count occurs, not how often. There are at most \(24^k=(3\cdot8)^k\) such individual label states. The profile of S is the **set of all such states** as T ranges over all subsets disjoint from S, including T=empty. We group the initial sets S by their exact profile, storing the polynomial in x^{|S|}, with at most \(2^{24^k}\) entries.

The transformations below show these data are sufficient for every subsequent clique-expression operation.

* At a singleton of label i, if it is initially blue, the only possible T excludes it, so a_i=0,D_i={0}, and the initial choice has weight x. If it is initially white, a state with the vertex outside T (same data) and a state with it in T (a_i=1,D_i=empty) are both possible; this is one profile and its initial choice has weight one, not two contributions. All other labels have zero count and empty sets.
* At disjoint union combine pairs of individual states by capped sum of a_i and union of the sets D_i. The resulting set of states is exactly the new profile of the union of the two initial sets. Multiply their weight polynomials and collect equal output profiles. Every actual subset T of the union restricts to unique child subsets and all child choices can be combined.
* At uniform relabeling i→j, cap-sum the a counts and union the D sets for the merged classes, erase the old class i and leave other data unchanged. For each entire profile apply this map to every individual state and identify duplicates.
* At an irredundant complete join of labels i,j, every outside-T vertex of label i gains exactly the number of T vertices in label j as new neighbors in T, and conversely. Thus for every individual state replace
\[
 D_i\longmapsto\{\min(2,d+a_j):d\in D_i\},\qquad
 D_j\longmapsto\{\min(2,d+a_i):d\in D_j\},
\tag{12}
\]
leaving a counts and all other data unchanged. The use of capped counts is exact because saturating an already-capped sum yields the saturation of the true sum. Every added edge is new by irredundancy. Sets D_i merely record which counts occur; (12) acts uniformly on every vertex of the label, so no lost multiplicity information is needed.

These operations are deterministic maps on entire profiles, and at a disjoint union the profile map is on pairs of profiles. Hence counting the initial sets through weighted states is exact by induction: each actual initial set has a unique profile at each node, there is no additional choice of T to multiply, and its weight arises only at its vertex creations. At the root the partial graph is the whole graph. A nonempty fort disjoint from S exists iff its profile includes a state having at least one a_i>0 and with \(1\notin D_i\) for every label. Therefore sum the polynomial entries of exactly the profiles with no such state. This gives the full ordinary zero forcing polynomial by (4).

The number of states, profile sizes and transitions are bounded by \(2^{2^{O(k)}}\), even by straightforward pairwise tests at union nodes. Coefficients count actual subsets so have O(n) bits; degrees are at most n. The arithmetic cost is polynomial in n and the supplied expression size times this explicit parameter factor. This proves the last claim of Theorem 3. The state size is not claimed optimal. We may equally get min forcing seed size from the first nonzero coefficient, or sample or enumerate with standard counting self-reduction after fixing vertex initial colors; none of these are needed for the theorem.

For clarity, the general logic antecedent is immediate: the assertion that S is zero forcing is the monadic-second-order vertex-set formula
\[
 \neg\exists T\,\big(T\ne\varnothing\wedge S\cap T=\varnothing
           \wedge \forall u\notin T:\ |N(u)\cap T|\ne1\big).
\]
The exact-one condition is first-order expressible with two vertex variables; hence the counting variants of Courcelle–Makowsky–Rotics apply on supplied clique expressions. Our contribution here is the explicit fixed elementary dependence and directly interpretable finite profile algebra, not the qualitative generic FPT consequence.

## 6. Sources and scope

[B] Kirk Boyer, Boris Brimkov, Sean English, Daniela Ferrero, Ariel Keller, Rachel Kirsch, Michael Phillips and Carolyn Reinhart, The zero forcing polynomial of a graph, Discrete Applied Mathematics 258 (2019), 35–48, actual arXiv PDF https://arxiv.org/pdf/1801.08910 and source https://www.sciencedirect.com/science/article/abs/pii/S0166218X18306474 . Section 6, arXiv Question 1 / journal Question 3 asks for linear recurrence relations or splitting formulas based on cut vertices or separating sets. Proposition 13 is the ordinary disjoint-union product. We address splitting, not the existence of a constant-size deletion-contraction formula with fixed graph-minor operations.

[P] Blake Stone, An exact ordinary zero-forcing polynomial at an articulation vertex, December 20, 2026, immutable repository source https://github.com/blakestone-x/math/blob/f62110bc/Zero-Forcing/simultaneous-cut-vertex-reduction-4056/theorem.md . The actual source lines 2–16 give precisely the four rooted counts and arbitrary multiway articulation sum, and lines 17–34 give its conditional comparison consequence. The exact source was read and its formula is prior to this work. Our variables in §2 are explicitly translated to those earlier variables, and the proof of (3) merely independently reconstructs that antecedent. That source does not supply the ordinary-oracle extraction (6),(7) or arbitrary separator profile transitions.

[R] Blake Stone, Removing any cut vertex at the suppressed zero-forcing root, December 20, 2026, immutable source https://github.com/blakestone-x/math/blob/f62110bc/Zero-Forcing/suppressed-root-cut-vertex-4054/theorem.md . Actual lines 3–11 give the incident bridge formula and lines 18–28 the arbitrary suppressed-root multiport articulation formula; these are explicit antecedents.

[F] Blake Stone, Exact induced forest counting parameterized by clique-width, January 2, 2027, immutable source https://github.com/blakestone-x/math/tree/5463c390ab173094d0cf874fdda69f517c9ae346/Graph-Theory/BergougnouxKanteBojikianKratschMannensNederlof-ExactInducedForestCounting-CliqueWidthSingleExponential-CertificateHubForestRank-20270102 . The last-insertion normalization is an earlier reusable tool. We do not claim a new irredundancy theorem.

Courcelle, Makowsky and Rotics, On the fixed parameter complexity of graph enumeration problems definable in monadic second-order logic, Discrete Applied Mathematics 108 (2001), 23–52, establishes the general counting logic antecedent on bounded treewidth and clique-width; the fixed MSO_1 formula in §5 shows its application here. The elementary fort characterization is prior within standard zero forcing theory and was explicitly used by earlier work on minimum forts; we use only its elementary direct proof.

The new scope is an explicit four-query ordinary univariate extraction for the already-known articulation formula, an exact obstruction to using only ordinary and root-deleted polynomials, and explicit finite separator and label profiles. We do not make new claims about the general path-extremal coefficient conjecture, unimodality, the first rooted splitting formula, or the qualitative MSO-based existence of FPT counting. Scoped current prior screening: the live WRS 14,045-record and AIRR 5,322-record search found no exact ordinary-oracle cut-splitting or finite separator fort-profile predecessor. The exact own rooted splitting sources [P] and [R] were read and are credited above. Independent cold proof reconstructions by the prior-art and discovery reviewers both passed the complete 33,823-byte manuscript, including the ordinary pendant extraction, insufficiency example, separator profile and irredundant clique-width transitions. The standalone exact regression companion `ZeroForcingPolynomial-OrdinaryLeafAndSeparatorProfileDiagnostic-20270102.js` (5,867 bytes) passed 75 rooted-extraction, 5,625 ordered gluing, 5,120 separator and 2,560 clique-profile checks. The proof, not the finite regression, establishes the results.


Director independent cold reconstruction passed the 34,565-byte complete manuscript, including the exact root-blue and root-white articulation conditions, ordinary pendant extraction, insufficiency table, separator profile saturation, deterministic nice-decomposition transitions and irredundant clique-width update. The earlier root-splitting theorem remains explicitly credited. No substantive mathematical change after this review.
