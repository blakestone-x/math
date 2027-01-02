# Complete two-eigenvalue criterion and diagonal-gauge normal form for Cartesian graph products

2 January 2027. Complete independently reconstructed proof, scoped novelty as documented below.

## 1. Main statements and exact prior scope

For a finite simple graph G and field F=R or C, let S_F(G) denote the real symmetric or complex Hermitian matrices, respectively, with offdiagonal entries nonzero exactly at graph edges; diagonal unrestricted. Let q_F(G) be the minimum possible number of distinct eigenvalues. For a graph with at least one edge, q_F(G)=2 precisely when there exists A∈S_F(G) with A²=I, by affine spectral normalization. We call such a matrix a Hermitian involution (real symmetric if F=R).

Let G₁,...,G_k be finite connected simple graphs, each with at least two vertices, and let their Cartesian product have vertex tuples adjacent exactly when they differ in one coordinate and the corresponding pair is an edge of that factor.

**Theorem 1.** For every k≥2 and either field F,
 q_F(G₁□...□G_k)=2
 if and only if each q_F(G_i)=2 and at most one factor is nonbipartite.

In particular for two factors with q_F=2 the exact product value is two if at least one is bipartite, and three otherwise. More generally if all factors have q_F=2, the exact value is three when exactly two factors are nonbipartite, regardless of the number of additional bipartite factors. If r≥3 factors are nonbipartite, the proven bounds are 3≤q_F(product)≤r+1; no exact value for all such products is asserted.

**Theorem 2 (two-factor normal form).** Suppose G,H are connected nontrivial graphs, G bipartite with grading D=diag(ε_u), where ε_u=+1 on one part and −1 on the other. Every Hermitian involution A∈S_F(G□H) is, by a diagonal orthogonal sign conjugation (F=R) or diagonal unitary phase conjugation (F=C), transformed into
 A' = V⊗I_H + D⊗W,                                 (1)
where V∈S_F(G) is hollow (zero diagonal), W∈S_F(H), and for some 0<c<1
 V²=c I_G, W²=(1−c) I_H.                             (2)
Conversely every (1) with these properties is a Hermitian involution on precisely this graph. This is an exact normal form for all realizations, not merely a way to construct one. In particular every such product involution has equal multiplicities of eigenvalues ±1, regardless of the factor realization W's multiplicity balance.

**Theorem 3 (all-factor normal form).** Under Theorem 1's affirmative conditions, reorder the factors so the first k−1 are bipartite. Fix their gradings D_i. Then every product Hermitian involution is diagonally gauge-equivalent to
 Σ_{i=1}^{k−1} D₁⊗...⊗D_{i−1}⊗V_i⊗I_{i+1}⊗...⊗I_k
  + D₁⊗...⊗D_{k−1}⊗W_k,                            (3)
where each V_i is hollow in S_F(G_i), W_k∈S_F(G_k), their squares are positive scalar multiples of respective identities, and those k scalars sum to one. Conversely all matrices (3) with those properties realize the product and are involutions. If G_k is also bipartite, its final W_k may itself be written as its hollow part V_k plus a scalar multiple of D_k; its hollow part has positive scalar square, and that scalar plus the square of the diagonal coefficient equals the last square coefficient in (3). Thus this form also separates the total grading-diagonal term in the all-bipartite case.

The prior rook-graph question in Furst–Grotts [FG, printed p.13] is **already answered in the real case** by Barrett et al. [BFFNRT, Lemma 3.3], which proves q_R(K_m□K_n)=3 for m,n≥3 via a rectangle-product obstruction. Fallat et al. [FGHP, Corollary 41] credits that exact result and proves q_R(H(d,n))≥3 for d≥2,n≥3. We credit these as actual solutions, not open claims. The sufficient graded tensor construction has precedents in Ahmadi et al. [AACFMN, Corollaries 6.8–6.9] for K2 and hypercubes, Bjorkman et al. [BHPRT, Proposition 3.6] for C4, and Hong–Lai–Liu [HLL, Corollary 4.2] for signed adjacency matrices. The contribution here is the full connected-factor iff criterion over both fields, the all-realization gauge normal form, and the consequent exact multiplicity rigidity and products with arbitrary numbers of factors in the described cases. No first proof of the special real rook graph result is claimed.

## 2. Product fiber identities

We first prove the two-factor assertions. Write product vertices (i,j) with i∈V(G), j∈V(H). Suppose A∈S_F(G□H) is an involution. For each j let B_j be the principal matrix on the G-fiber with H-coordinate j, and for each i let C_i be the principal matrix on the H-fiber with G-coordinate i. Their diagonal entries are those of A at the corresponding vertices.

The square of each B_j is diagonal. Indeed, for distinct i,k, the entry of A² between (i,j) and (k,j) receives no contribution from vertices outside the fiber: a vertex adjacent (or equal) to (i,j) outside the fiber has first coordinate i and second coordinate different from j, so it cannot equal or be adjacent to (k,j) when k≠i. Consequently (A²)_{(i,j),(k,j)}=(B_j²)_{ik}=0. Since B_j commutes with its own diagonal square, the commutator's (i,k) entry gives
 (B_j)_{ik} [(B_j²)_{kk}−(B_j²)_{ii}]=0.
Along every G edge the matrix entry is nonzero, so connectedness implies all diagonal values of B_j² equal a constant c_j. This scalar is positive because B_j has at least one nonzero offdiagonal entry and is Hermitian; its squared diagonal values are sums of squared moduli. After division by sqrt(c_j), B_j becomes an involution on G, giving q_F(G)=2. The same reasoning applied to each C_i proves q_F(H)=2. These arguments do not depend on bipartiteness and allow complex phases.

Denote the edge entries along G and H coordinates by
 v_j(i,k)=A_{(i,j),(k,j)} for ik∈E(G),
 h_i(j,l)=A_{(i,j),(i,l)} for jl∈E(H).
All are nonzero, and reversing the ordered pair on an edge conjugates the corresponding entry (leaves it unchanged over R). The two diagonal opposite vertices of any Cartesian rectangle on edges ik and jl have exactly two common neighbors in the product, even if the factors have other triangles or square cycles. Specifically (i,j) and (k,l) can be met from (i,l) or (k,j), and from no other vertex (each product step changes only one coordinate). They are distinct nonadjacent, so
 h_i(j,l) v_l(i,k) + v_j(i,k) h_k(j,l)=0.             (4)
Thus
 h_i(j,l)/h_k(j,l) = −v_j(i,k)/v_l(i,k).             (5)

Apply the same relation to the other rectangle diagonal, equivalently swap j,l. The left side of (5) is conjugated, and the right side becomes −v_l(i,k)/v_j(i,k). It follows that |v_j(i,k)/v_l(i,k)|=1, because for nonzero complex z the equation conj(z)=z^{-1} is equivalent to |z|=1. Equation (5) then gives |h_i(j,l)|=|h_k(j,l)|. Connectedness in each factor proves exact modulus separation:
 |v_j(i,k)| is independent of j, and |h_i(j,l)| independent of i.     (6)
Every step holds for signs over R as well as arbitrary complex phases.

## 3. Odd-cycle incompatibility, and the sharp existence criterion

If G is nonbipartite, choose any directed traversal i₀,i₁,...,i_{s−1},i_s=i₀ of an odd cycle of its underlying undirected graph (orientation here just specifies the order of matrix entries). For each H-coordinate j put
 t_j=∏_{a=0}^{s−1}v_j(i_a,i_{a+1})≠0.
For any oriented edge jl of H, multiply (5) over the consecutive G-cycle edges. The left side telescopes to 1. The right side becomes (−1)^s t_j/t_l=−t_j/t_l, so
 t_j=−t_l for every edge jl∈E(H).                    (7)
This is impossible along an odd cycle in H by repeated sign alternation, since every t_j≠0. Thus H must be bipartite. The argument is valid over C because it uses ordinary nonzero products and division, not a special real sign or equal magnitudes. The two factors cannot both be nonbipartite. Together with Section 2 this proves necessity of the two-factor Theorem 1. It generalizes the triangle×triangle rectangle obstruction of [BFFNRT, Lemma 3.3]; that lemma is fully credited for the earlier complete-graph case.

For sufficiency, suppose G is bipartite and G,H both have q_F=2. We need a hollow involution on G. Choose an arbitrary involution on G. In bipartition order it is
 C=[D_X B; B* D_Y],
where D_X,D_Y are real diagonal and the nonzero rectangular B entries are exactly the G edges. The offdiagonal block of C²=I is D_XB+BD_Y=0. At every edge this says its two diagonal values are opposites, so connectedness forces D_X=d I_X,D_Y=−d I_Y for a common real d. The diagonal block equations give BB*=(1−d²)I_X and B*B=(1−d²)I_Y. This scalar is positive because B is not zero. Therefore the two part sizes are equal (B has full row and column ranks), and replacing B by B/sqrt(1−d²) and setting the diagonal blocks to zero gives a hollow involution V₀∈S_F(G). It anticommutes with the grading D (each edge crosses between opposite signs). This argument also records the useful balanced-partition fact for every connected bipartite q_F=2 graph.

Take any involution W₀∈S_F(H) and choose α,β>0 with α²+β²=1. Then
 A=α V₀⊗I_H + β D⊗W₀
belongs to S_F(G□H), because the offdiagonal directions are disjoint and all the required factor-edge entries nonzero. Its square is
 α² I+β² I+αβ(V₀D+DV₀)⊗W₀=I.
This proves sufficiency. It is the same graded product mechanism as in the earlier signed and hypercube cases [AACFMN,BHPRT,HLL], but applies to any weighted realizations of the factors, with no restriction on the diagonal of the other factor. The new converse above is independent of those constructions.

## 4. Exact diagonal-gauge normal form

Assume G is bipartite. In the notation of §2, choose a spanning tree T of G and a root i_*. For each fixed j∈V(H), choose unit-modulus scalars z_{i,j} by propagation along the rooted tree, with z_{i_*,j}=1, so that after conjugating A by the diagonal unitary with these scalars every tree edge v_j(i,k) is positive real. This is possible because there are no cycles in the tree and every tree edge weight is nonzero: when the parent's phase is already fixed, choose the child's phase uniquely to make the conjugated weight positive real. In the real case the choices are signs ±1. By the modulus separation (6) all these transformed tree weights have the same positive value at all j. Conjugation preserves graph support, Hermitian symmetry and the involution; hence all previous equations hold also after this gauge. We now use v,h for the transformed entries.

For any tree edge ik, its vertical ratio in (5) is one for every H edge; therefore h_i(j,l)=−h_k(j,l). Fix grading signs ε_i so ε_{i_*}=1. Since G is bipartite, along the tree the signs alternate exactly by its grading. Thus
 h_i(j,l)=ε_i h_{i_*}(j,l)                           (8)
for every vertex i and H edge jl. For an arbitrary G edge ik (including each nontree edge), ε_i=−ε_k, and all h terms in (8) are nonzero. Its horizontal ratio in (5) is −1, so v_j(i,k)/v_l(i,k)=1 on every H edge jl. By connectedness of H, v_j(i,k) is independent of j. Denote its common value by V_{ik}, and let V have diagonal zero and zero entries on G-nonedges. This is a hollow matrix in S_F(G). Denote W_off the hollow H matrix whose edge entries are h_{i_*}(j,l). Equation (8) represents all horizontal offdiagonals as D⊗W_off. Write d_{i,j} for the real diagonal entry of the gauged A at (i,j).

For any G edge ik and fixed j, compute (A²)_{(i,j),(k,j)}. As in Section 2 it receives no contribution from outside the G-fiber. Inside that fiber, because G is bipartite the endpoints of an edge cannot have a common third neighbor: there is no triangle. Therefore the only possible contributions are the diagonal terms of the two vertices, and
 (d_{i,j}+d_{k,j}) V_{ik}=0.
Since V_{ik}≠0, the diagonal values alternate exactly along every edge of connected G. Hence d_{i,j}=ε_i d_{i_*,j}. Define W=W_off+diag(d_{i_*,j})∈S_F(H). We have reconstructed the entire matrix exactly:
 A'=V⊗I_H + D⊗W,
including every diagonal entry and with no remaining arbitrary position-dependent terms.

The hollow V anticommutes with the grading D. Squaring therefore gives
 I=A'²=V²⊗I_H+I_G⊗W².                             (9)
Taking entries with one differing G coordinate and identical H coordinate, and vice versa, proves that V² and W² are themselves diagonal. The diagonal equation says (V²)_{ii}+(W²)_{jj}=1 for every i,j. Hence all (V²)_{ii} equal a scalar c and all (W²)_{jj}=1−c. Both are positive because V and W each have a nonzero edge entry and are Hermitian. Thus 0<c<1 and (2) holds exactly. The converse is immediate from the same square identity and disjoint factor directions. This completes the proof of the two-factor normal form.

If a specified grading differs by a common sign from the one obtained with the chosen root, absorb that common sign into W. This does not change its support or square coefficient, so either prescribed grading is permitted.

The diagonal gauge changes never mix vertices or alter topology. They are only unitary phase factors assigned to individual vertices; over R they are orthogonal diagonal sign matrices. In particular (1) is stronger than a classification up to arbitrary global similarity (under which any involutions with the same multiplicities would be equivalent).

The equality of part sizes in Section 3 applies to V/sqrt(c). Thus tr D=0, and since V is hollow tr V=0. Taking traces of (1) gives tr A'=0, and hence the numbers of +1 and −1 eigenvalues are exactly equal. This proves the universal multiplicity assertion, including for an arbitrary Hermitian or symmetric matrix on the product with two distinct values before affine normalization. It is not just a property of the constructed family.

## 5. Multiple factors and exact small nonbipartite-count values

Cartesian products are associative and commutative up to relabeling coordinates. A product of connected nontrivial graphs is connected and nontrivial. Such a product is bipartite iff every factor is bipartite: if all are bipartite color a tuple by the product of its factor signs, which reverses along every product edge; conversely each factor is an induced subgraph on its coordinate fiber, so an odd factor cycle is an odd cycle of the product.

We may now apply the two-factor criterion repeatedly. If the full product admits q_F=2, splitting off one factor at a time proves every factor admits q_F=2 by the fiber argument, and the two-factor obstruction shows there cannot be two nonbipartite factors (put one in the first group and the other in the complementary group, which is then also nonbipartite). Conversely, if at most one nonbipartite factor occurs, start from that factor if one exists (otherwise start from any factor) and attach each remaining bipartite q_F=2 factor in succession by the graded construction of Section 3. This proves Theorem 1 for any k≥2.

For the all-factor normal form, reorder factors so G₁,...,G_{k−1} are bipartite. Apply the two-factor result to G₁ and the product H₁=G₂□...□G_k. After a diagonal gauge,
 A'=V₁⊗I_{H₁}+D₁⊗W₁,
with V₁ hollow, V₁²=c₁I and W₁²=(1−c₁)I, and both coefficients positive. Divide W₁ by sqrt(1−c₁) and apply the same normal form to it (when its product has ≥2 factors). Implement this gauge on the original matrix as I_{G₁}⊗U_{H₁}, which is itself diagonal over the full product and leaves V₁⊗I_{H₁} unchanged. Substitute the new form into D₁⊗W₁, absorbing the outer positive scalar into each new factor matrix. Continue the finite recursion until the last factor, to obtain exactly (3). At every step the square coefficients split the positive remaining coefficient into two positive pieces. Therefore all k coefficients in (3) are positive and sum to one. Conversely, all pairwise cross terms among summands in (3) cancel, because for i<j the ith slot has V_i D_i + D_i V_i=0 and other factor slots commute; the squares sum to the identity. Since each coordinate's edge direction appears in exactly one summand and the other factors there are diagonal gradings or identity, the support is precisely the product. This proves Theorem 3, including its converse.

If the last factor is bipartite, W_k²=c_kI with c_k>0. The same connected bipartite block argument of Section 3 (with c_k replacing one) gives W_k=V_k+d_kD_k, V_k hollow and V_k²=(c_k−d_k²)I, with c_k−d_k²>0. The diagonal term in the full (3) is d_k D₁⊗...⊗D_k. This is the asserted grading refinement. In all cases k≥2 and at least one bipartite factor occurs, so the trace proof from two-factor form establishes equal multiplicities ±1 for every full-product involution.

Finally suppose all factor q_F values are two, with r nonbipartite factors. If r=0 or1 then q(product)=2 by Theorem 1. If r≥2, combine all bipartite factors with one of the nonbipartite factors by the affirmative theorem. The product is now a Cartesian product of r connected q_F=2 graphs (each nonbipartite); this grouping is just a relabeling. For each factor take an involution T_i, and construct the ordinary Kronecker sum
 S=Σ_{i=1}^r I⊗...⊗T_i⊗...⊗I.
It has the required support and spectrum contained in {−r,−r+2,...,r}, since the summands commute and are simultaneously diagonalizable in a tensor product eigenbasis. Thus q≤r+1, the classical equally spaced Kronecker-sum bound [BHPRT, Prop.3.1]. From Theorem 1, q≥3. For r=2 these bounds coincide. This includes products of any two nonbipartite q=2 graphs with an arbitrary number of bipartite q=2 factors, over the same field.

In particular for any m,n≥3, q_F(K_m□K_n)=3 (the real assertion [BFFNRT] is prior), and for min(m,n)=1 or2 and max(m,n)≥2 the value is two, except that K1□K1 is edgeless and has q=1. For Hamming products of three or more nonbipartite complete graphs this paper makes no stronger claim than the preceding bounds; the Fallat–Gupta–Herman–Parenteau [FGHP] higher-dimensional conjecture q(H(d,n))=d+1 is not claimed solved.

A further simple line-graph consequence is exact for connected bipartite base graphs with at least two edges. Let L(G) have the edges of G as vertices, adjacent when sharing an endpoint. A connected bipartite G not complete bipartite contains an induced path u-v-w-x of length three: pick nonadjacent vertices on opposite sides and take the first four vertices of a shortest path between them (odd length at least three). The two end edges uv and wx have exactly one common neighbor in L(G), namely vw, because the base is bipartite and u,x are not joined (the subpath is induced). In a purported q=2 realization the square entry at these nonadjacent line vertices would be a single nonzero product, impossible. Thus G must be complete bipartite. Since L(K_mn)=K_m□K_n, the already known rook special case and Theorem 1 give q_F(L(G))=2 iff the base is K_mn with min(m,n)≤2 (and at least two base edges); for one base edge the line graph is K1 with q=1. This consequence is stated as a deduction from the standard unique-two-step obstruction and the established complete case, not a separate novelty claim.

### 5.1. Exact disconnected-component extension

For any finite nonempty graphs G₁,...,G_k, without a connectedness assumption, the Cartesian product has q_F=2 precisely when it has an edge, every connected component of every factor that contains an edge has q_F=2, and at most one factor has a nonbipartite connected component. Indeed the connected components of the Cartesian product are exactly the products obtained by selecting one connected component from each factor. They are connected since one can move along paths in each coordinate separately, and there are no product edges between distinct such selections. A singleton factor component is K1 and may be omitted from that connected product. For a global q_F=2 realization the matrix is block diagonal by connected components; its affine involution normalization restricts to an involution on each component. On each component containing edges both signs must occur. Thus selecting any given nontrivial factor component and arbitrary components from the remaining nonempty factors, the fiber argument forces q_F=2 in that component. If two factors each possess a nonbipartite component, selecting both gives a connected component ruled out by Theorem 1. Conversely, under the stated conditions, each selected nontrivial product component admits q_F=2 by Theorem 1 (or is itself a single factor component). Choose an involution on each such component, and a scalar sign on each isolated vertex. Their direct sum is a graph realization with exactly two distinct values since at least one edge exists. The all-edgeless product has q_F=1 instead. The gauge normal form applies individually on every connected component with two or more nontrivial selected factors; it does not assert equal global multiplicities when isolated or one-factor components also occur.

## 6. Antecedents and current scope

[AACFMN] Bahman Ahmadi, Fatemeh Alinaghipour, Michael S. Cavers, Shaun Fallat, Karen Meagher, Shahla Nasserasr, *Minimum number of distinct eigenvalues of graphs*, Electronic Journal of Linear Algebra 26 (2013), 673–691, https://arxiv.org/pdf/1304.1205 . Actual Corollaries 6.8–6.9 show the K2-product and hypercube cases. The orthogonal realization equivalence and bipartite block arguments belong to established graph inverse-eigenvalue methods.

[FG] Veronika Furst and Howard Grotts, *Tight frame graphs arising as line graphs*, Pump Journal of Undergraduate Research 4 (2021), 1–19, author PDF https://arxiv.org/pdf/2007.08673 . Actual printed p.13 asks the Cartesian complete-graph question; Proposition 4.14 gives K2□Kn. Its real complete-graph question was answered in [BFFNRT], not here for the first time.

[BFFNRT] Wayne Barrett, Shaun Fallat, Veronika Furst, Shahla Nasserasr, Brendan Rooney, Michael Tait, *Regular graphs of degree at most four that allow two distinct eigenvalues*, Linear Algebra and its Applications 679 (2023), 127–164, https://arxiv.org/pdf/2305.10562 . Actual Lemma 3.3 states and proves q_R(K_m□K_n)=3 for m,n≥3; its proof uses block offdiagonal equations and the triangle rectangle product obstruction, which our general odd-cycle argument extends. Exact antecedent is credited.

[FGHP] Shaun Fallat, Himanshu Gupta, Allen Herman, Johnna Parenteau, *Minimum number of distinct eigenvalues of distance-regular and signed Johnson graphs*, arXiv:2411.00250, actual https://arxiv.org/pdf/2411.00250 , Corollary 41 gives q_R(H(d,n))≥3 for d≥2,n≥3, and expressly credits [BFFNRT] for the two-dimensional equality; Conjecture 1 concerns higher-dimensional antipodal-path equations. We make no assertion of its full resolution.

[BHPRT] Beth Bjorkman, Leslie Hogben, Scarlitte Ponce, Carolyn Reinhart, Theodore Tranel, *Applications of analysis to the determination of the minimum number of distinct eigenvalues of a graph*, Pure and Applied Functional Analysis 3 (2018), 537–563, https://arxiv.org/pdf/1708.01821 . Actual Proposition 3.1 gives the equally spaced Kronecker-sum upper bound, Proposition 3.6 supplies the C4 graded tensor construction with an arbitrary factor of symmetric nonzero spectrum. Both mechanisms are prior.

[HLL] Zhen-Mu Hong, Hong-Jian Lai, Jianbing Liu, *Induced subgraphs of product graphs and a generalization of Huang's theorem*, Journal of Graph Theory 98(2) (2021), 285–308, DOI 10.1002/jgt.22692, author version https://arxiv.org/pdf/2001.00730 . The actual signed Cartesian-product Corollary 4.2 computes the two-eigenvalue construction when a signed factor is bipartite and the signed factors have two opposite adjacency eigenvalues. The graded-product construction here is not claimed new in the signed special case; Theorem 1's general weighted necessity and Theorems 2–3's full gauge classification are distinct.

Independent prior lane direct current and explicit Hexagon search plus two native normalized claim-only rankings of AIRR 5,397 and WRS 14,045 records at 15:07 UTC found no exact full connected Cartesian-product iff criterion or arbitrary-realization diagonal phase normal form. Actual nearby prior sources above were inspected, not merely identified from titles. Own full immutable tree at main 47a87aaf, normalized Cartesian/two-eigenvalue/bipartite/Furst–Grotts/odd-cycle-product aliases yielded no exact result. This is a scoped prior screen and not an absolute priority guarantee. Independent root, prior and combinatorics lanes reconstructed the complete rectangle, scalar square, odd-cycle, tree gauge, recursive normal-form and disconnected-component arguments without gap. No peer-review nor Lean claim.
