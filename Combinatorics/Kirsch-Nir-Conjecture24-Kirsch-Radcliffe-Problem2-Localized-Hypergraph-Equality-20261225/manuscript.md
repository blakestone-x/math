# Localized hypergraph clique inequalities and complete equality classification

Candidate research manuscript, December 25, 2026. Independent audit and priority outstanding.

## 1. Sources, questions and result

Rachel Kirsch and JD Nir, A localized approach to generalized Turán problems, Electronic Journal of Combinatorics 31(3) (2024), #P3.34, DOI 10.37236/12132, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i3p34/pdf/ , propose in Conjecture 24 (printed p.26) a localized edge-count inequality for complete subhypergraphs of a uniform hypergraph. We prove the full conjecture for all its parameters, establish a more general local inequality relative to any intermediate clique count, and characterize equality completely in the nontrivial regime. The generalized theorem also resolves the equality characterization left open by Kirsch–Radcliffe for the maximum-codegree case of their global clique bounds (Problem 2(a),(b), arXiv:2207.02336 §5, published SIAM J. Discrete Math. 2023, DOI 10.1137/22M1507565).

Let H be a finite simple q-uniform hypergraph on vertex set V; q≥2, and 1≤i<q≤t. For an i-set I let d(I) count q-edges containing I, and define x(I) as the unique real x≥q−1 with
\[
d(I)=\binom{x-i}{q-i}.
\]
For d(I)>0 this gives x(I)≥q, while when d(I)=0 it gives x(I)=q−1. The binomial coefficient for a positive integer k and real z≥k−1 is the falling factorial divided by k!, and is strictly increasing for z≥k−1; for k=0 it equals 1. The source Conjecture 24 prints the root range x≥q−i−1, using the convention of its §2.2 that coefficients below the appropriate falling-factorial threshold are zero. Our root choice removes ambiguity at zero degree; it is equivalent wherever a clique occurs, because d(I)>0 then forces the unique root x≥q. If I is contained in a t-clique, d(I)≥C(t−i,q−i), so x(I)≥t.

For any w≥q, write K_w(H) for the family of w-sets whose every q-subset is an edge; for 0≤w<q, use the vacuous convention K_w(H)=C(V,w). Let k_w(H)=|K_w(H)|. For a t-clique T set x(T)=max_{I∈C(T,i)}x(I). In particular x(T)≥t. For any integer u with i≤u≤t define
\[
w_u(T)=\frac1{\binom{x(T)-u}{t-u}} .
\]
All weights on t-cliques are positive and well-defined.

**Theorem 1 (unified localized inequalities).** For every such H and all i≤u≤t,
\[
\boxed{\displaystyle\sum_{T\in K_t(H)}w_u(T)\ \le\ \frac{k_u(H)}{\binom t u}.}\tag{1}
\]
Taking u=q gives exactly Conjecture 24 with k_q(H)=|E(H)|, all q,t,i. Taking u=i gives the localized vertex-resource inequality k_i(H)=C(|V|,i) intended in Kirsch–Nir Theorem 18. Intermediate q<u<t generalizes their edge formulation to a local clique-resource version of Kirsch–Radcliffe's global theorem. Taking u=t is the tautology k_t≤k_t.

To state equality, a family of blocks B of vertices is an i-packing of variable orders if any distinct blocks intersect in strictly fewer than i vertices (equivalently every i-set belongs to at most one block). Its q-shadow is the family of all q-sets contained in some block.

**Theorem 2 (equality when t>q and u<t).** If u≥q, equality in (1) holds exactly when there is an i-packing of blocks of sizes at least t such that:
* all q-subsets of each block are edges of H;
* every remaining edge of H has no i-subset contained in any block;
* the hypergraph formed by remaining edges has no u-clique.

The empty packing is allowed. In particular for u=q, the remaining edge family is empty, so equality holds exactly for q-shadows of variable-order i-packings of blocks of sizes at least t (and any isolated vertices).

If i≤u<q, equality holds exactly when H is the q-shadow of such an i-packing, with every u-subset of V contained in some block. In particular at u=i this is a variable-order Steiner decomposition (every i-set belongs to exactly one block). If i<u<q and |V|≥u, this additionally forces a single block V of size at least t; for |V|<u both sides vanish.

These statements apply also when i=q−1, the full codegree parameter excluded from some prior global equality characterizations. When t=q, edge-resource u=q is tautological, and when u=t equality is always automatic; no nontrivial classification claimed for those cases. The proof of Theorem 2 below assumes t>q.

## 2. Lovász shadow input and local counting

For a nonempty finite family A of a-sets, write |A|=C(y,a) where y≥a. For 1≤b≤a define its b-shadow ∂_b A as all b-subsets of members. Lovász's form of the Kruskal–Katona theorem gives
\[
|\partial_b A|\ge\binom yb.
\]
For b<a equality holds iff y is an integer and A is the complete family of a-subsets of a y-set. The adjacent b=a−1 version with its equality condition is explicitly stated in Peter Keevash, Shadows and intersections: stability and new proofs, Adv. Math. 218 (2008), DOI 10.1016/j.aim.2008.03.023, §1 and Theorem 1, https://people.maths.ox.ac.uk/keevash/papers/kk-journal.pdf . The iterated version follows because shadowing successively down to b gives the same b-shadow and all binomial functions in the decreasing rank recursion are strictly increasing on the relevant positive branch. If equality holds after several steps, the first step must already attain equality, since any strict increase propagates by strict monotonicity; thus the same equality characterization holds for all 1≤b<a. We also use the trivial 0-shadow of a nonempty family, containing only the empty set, of size C(y,0)=1, with no equality classification for this rank needed. This is a classical input, not a new theorem claimed here.

Fix an i-set I. Let
\[
A_I=\{T\setminus I:T\in K_t(H), I\subseteq T\},
\quad U_I=\{U\setminus I:U\in K_u(H), I\subseteq U\},
\quad L_I=\{E\setminus I:E\in H,I\subseteq E\}.
\]
The families have uniformities t−i,u−i,q−i respectively, |L_I|=d(I), and
\[
\partial_{q-i}A_I\subseteq L_I,\qquad \partial_{u-i}A_I\subseteq U_I.
\]
Indeed every q-subset of the t-clique is an edge and every u-subset a u-clique (vacuously when u<q), so extending a shadow set by I gives a member of the appropriate family. These inclusions concern actual extending cliques of H, not just all cliques in the link L_I; this distinction is important for the equality proof.

If A_I is empty, its total weight is zero, at most |U_I|/C(t−i,u−i). Otherwise write |A_I|=C(y,t−i) uniquely for y≥t−i. The first shadow bound gives
\[
\binom y{q-i}\le|\partial_{q-i}A_I|\le d(I)=\binom{x(I)-i}{q-i},
\]
hence y≤x(I)−i, by strict monotonicity for the positive integer q−i. The second shadow bound gives |U_I|≥C(y,u−i) (including the trivial u=i case). Since for T containing I one has x(T)≥x(I)≥t, the denominator of the weight is increasing in x, strictly if u<t. Therefore
\[
\begin{aligned}
\sum_{\substack{T\in K_t(H)\\I\subseteq T}}w_u(T)
&\le\frac{\binom y{t-i}}{\binom{x(I)-u}{t-u}}\\
&\le\frac{\binom y{t-i}}{\binom{y+i-u}{t-u}}\\
&=\frac{\binom y{u-i}}{\binom{t-i}{u-i}}
\le\frac{|U_I|}{\binom{t-i}{u-i}}. \tag{2}
\end{aligned}
\]
All arguments of real binomial coefficients are in the domain with nonnegative factors, and the denominator positive since y≥t−i; the identity follows by splitting the falling factorial of length t−i after its first u−i factors. For u=t, both denominator factors are one and the identity remains valid.

Sum (2) over all i-subsets of the vertex set. Each t-clique is counted C(t,i) times on the left, and each u-clique C(u,i) times on the right, so
\[
\sum_T w_u(T)\le\frac{\binom ui}{\binom ti\binom{t-i}{u-i}}k_u(H)
=\frac{k_u(H)}{\binom tu},
\]
where the last identity counts choosing an i-subset then u−i additional elements of a t-set. This proves Theorem 1 for all parameter cases, including empty vertex or clique sets. The proof needs only Lovász's classical bound; for u=q its inequalities can alternatively be read simply as bounding actual t-extensions by the number of (t−i)-cliques of the link and averaging its degree-normalized contribution.

## 3. Full equality characterization

Assume now t>q and u<t. Every summand inequality in (2) is in the same direction. Equality of the final sum is thus equivalent to equality of (2) for each i-set I, including all empty A_I cases. In particular A_I≠∅ iff U_I≠∅ (one direction because t-extensions have u-subextensions; the reverse from equality of zero bound). Call such an I active. If u=q, active means d(I)>0. If u<q, every i-set extending to any u-set is active, with the convention for u=i. All nonactive I have no t-clique extensions.

For active I, strict increase of the denominator in the middle inequality of (2) when t−u>0 forces y=x(I)−i. The q−i shadow inequalities therefore are equalities:
\[
|\partial_{q-i}A_I|=d(I)=\binom{y}{q-i},\qquad \partial_{q-i}A_I=L_I.
\]
Since 1≤q−i<t−i, the strict equality case of Lovász applies, including q−i=1. Hence y is an integer and there is a set B(I) containing I, |B(I)|=x(I)≥t, such that
\[
A_I=\binom{B(I)\setminus I}{t-i},\qquad
L_I=\binom{B(I)\setminus I}{q-i}.\tag{3}
\]
In particular B(I) is uniquely determined by the union of the members of A_I together with I: t−i≥1 and |B(I)|≥t. Every q-edge containing I lies within B(I), and all t-subsets of B(I) containing I are actual t-cliques in H. Equality of the first inequality in (2), with strict monotonicity of weights, also implies
\[
x(T)=x(I)\quad\text{for every }T\in K_t(H)\text{ containing }I .\tag{4}
\]
In particular all i-subsets of a fixed t-clique are active and have the same x-value. Equality of the final inequality in (2) additionally gives
\[
U_I=\binom{B(I)\setminus I}{u-i}
\]
since the shadow already equals that full family. This also follows by extension to t-sets in (3).

We now show consistency of the blocks. Suppose I active, and J is an i-subset of B(I) differing from I by one vertex. For every v∈B(I), the union I∪J∪{v} has at most i+2≤q+1≤t vertices. Extend it inside B(I) to a t-set T. By (3) this T is an actual t-clique, hence J is active, T⊂B(J) by (3) for J, and x(J)=x(I) by (4) for I and J. Thus every v∈B(I) belongs to B(J), and the latter has the same cardinality, yielding B(J)=B(I). For any i-subset J of B(I), connect I to J by a finite sequence of single-element swaps within B(I) (exchange one element of I\J for one of J\I at a time). Induction using the just-proved statement makes all such i-sets active with the same block B(I). Any two distinct resulting blocks therefore intersect in fewer than i vertices: an i-set in their intersection would have both as its uniquely defined block.

Every q-subset E of B(I) is an edge: select an i-subset J of E, then by the consistency argument B(J)=B(I), and (3) for J gives E\J in L_J. Thus each block is a complete q-graph. Conversely every q-edge containing any active i-set lies wholly in that block by (3). Any remaining edge contains no i-subset in a block, because those are precisely the active i-sets. Every u-clique (when u≥q) must be inside a block: its i-subsets are active and equality in (2) implies it extends within B(I), as noted above. Thus the remaining-edge hypergraph has no u-clique; for u=q this means no remaining edges. When u<q and |V|≥u, all i-sets extend to u-sets and are active, so there are no remaining edges at all. Every u-set lies in its block by the equality statement for U_I. If |V|<u<q, H has no edges and there are no t-cliques; the empty packing suffices. This proves necessity of the described structures.

For sufficiency, suppose first u≥q and the stated block and remainder conditions hold. The blocks are complete q-graphs of orders ≥t and intersect pairwise in fewer than i vertices. Any u-clique with at least one edge within a block lies entirely inside that block: any two q-subsets of the u-clique can be connected via single swaps inside the u-clique, and consecutive q-subsets share q−1≥i vertices. Starting at a block edge, the next edge cannot belong to another block by the intersection property, nor be a remaining edge because it contains an i-subset of that block. Induction over the swaps shows all q-subsets of the u-clique within that block, and their union is the u-clique. If every q-edge of the u-clique were in the remainder, it violates the absence of u-cliques there. Thus every u-clique lies in a unique block (since u≥q>i), and similarly every t-clique lies uniquely in a block since any t-clique contains a u-clique. The latter also follows from the same swap proof. For every block B of size r, all its i-subsets have exactly C(r−i,q−i) incident q-edges in H, because no other block or remaining edge can contain that i-subset. Thus x(T)=r for each T⊂B of size t. Its contribution is
\[
\binom rt/\binom{r-u}{t-u}=\binom ru/\binom tu .
\]
Summing across blocks gives equality by the exact u-clique count. This includes empty blocks/zero u-cliques; no assumption of connectivity.

When u<q and every u-subset is covered by a block, with H exactly its q-shadow, the same swap argument confines every t-clique to one block. Every u-set is counted exactly once across blocks, because u≥i and distinct blocks do not share i-sets. The same binomial identity proves equality. If i<u<q and |V|≥u, every pair of i-sets differing by one vertex fits in some u-set, hence is in the same block by coverage and intersection uniqueness. Exchange paths between arbitrary i-sets in V force all i-sets to belong to one block, necessarily V (the union of its i-sets). This proves the additional simplification stated in Theorem 2. The case |V|<u<q is trivial because both left and right count zero.

## 4. Resolution of the bounded-codegree equality question

Consider an integer r≥t>q and a global maximum i-degree bound Δ_i(H)≤C(r−i,q−i). For every t-clique, x(T)≤r, so (1) gives the known global inequality
\[
k_t(H)\le k_u(H)\frac{\binom{r-u}{t-u}}{\binom tu}
=k_u(H)\frac{\binom rt}{\binom ru}. \tag{5}
\]
We do not claim this unweighted inequality as new. Under equality in (5) and u<t, local inequality (1) is also equality, and if a t-clique exists then x(T)=r for every t-clique by strict monotonicity. Hence every block in the classified structure has size exactly r. For u=i and u=q there are no extra edges by Theorem 2, so the equality cases are precisely r-uniform Steiner system shadows (u=i) and r-uniform i-packing shadows (u=q) respectively. If the corresponding resource k_i or k_q is zero, the empty structures are the corresponding degenerate equality cases, with any isolated vertices where allowed. These characterizations hold also for i=q−1 (which was excluded from parts of the known characterization).

Kirsch–Radcliffe, Many cliques in bounded-degree hypergraphs, arXiv:2207.02336 (2022 preprint; SIAM J. Discrete Math. 2023, DOI 10.1137/22M1507565), Theorems 47, 51 and 53 give the global vertex-, edge-, and intermediate-clique-resource bounds at integer r and equality in several parameter ranges; notably Theorems 47,51 leave the case i=q−1 unresolved. Their §5 Problem 2(a) explicitly asks whether a q-uniform hypergraph on n vertices with maximum (q−1)-degree at most r−q+1 attaining
\[
k_t(H)=\frac{\binom n{q-1}}{\binom r{q-1}}\binom rt
\]
can fail to be a Steiner shadow. Problem 2(b) similarly asks whether one with m edges attaining
\[
k_t(H)=m\binom rt/\binom rq
\]
can fail to be a packing shadow. In the nontrivial regime r≥t>q, both answers are no by (5) with i=q−1, u=i and u=q respectively. The new reasoning uses equality of the number of **actual** t-clique extensions through each i-set, rather than just saturation of its link clique count. Kirsch–Radcliffe Theorem 47 allows the degenerate boundary t=q, so the unrestricted literal Problem 2 cannot be answered negatively there. Indeed let q=t=3, r=4, V={∞,0,1,2,3,4}, with finite indices modulo 5, and take the ten triples {∞,j,j+1} and {j,j+1,j+3} for j=0,…,4. Every pair containing ∞ occurs twice; each adjacent finite pair occurs once in each orbit, and each diagonal finite pair twice in the second orbit. Thus every pair has codegree 2=r−q+1, while k_3=10=C(6,2)C(4,3)/C(4,2). A Steiner 2-(6,4,1) system is impossible because its block count would be 15/6, and a packing shadow has a number of triples divisible by C(4,3)=4, whereas 10 is not divisible by 4. This gives yes to the literal degenerate versions of both Problem 2(a,b), but no throughout the nontrivial regime t>q. The edge-count equality at t=q is tautological. The example is included as a boundary clarification, not as a new design-theoretic discovery.

## 5. Prior and scope

Exact primary sources:
* Rachel Kirsch and JD Nir, A localized approach to generalized Turán problems, Electronic Journal of Combinatorics 31(3) (2024), #P3.34, DOI 10.37236/12132, printed §5.2 Theorem 18 and §6 Conjecture 24 (p.26). https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i3p34/pdf/
* Rachel Kirsch and Jamie Radcliffe, Many Cliques in Bounded-Degree Hypergraphs, SIAM J. Discrete Math. (2023), DOI 10.1137/22M1507565, arXiv:2207.02336, https://arxiv.org/pdf/2207.02336, Theorems 21,27,29 (global bounds), 47,51,53 (equality ranges) and §5 Problem 2.
* L. Lovász, Combinatorial Problems and Exercises, Exercise 13.31(b), approximate Kruskal–Katona theorem. P. Keevash, Shadows and intersections: stability and new proofs, Adv. Math. 218 (2008), DOI 10.1016/j.aim.2008.03.023, https://arxiv.org/abs/0806.2023 and https://people.maths.ox.ac.uk/keevash/papers/kk-journal.pdf , explicit equality statement. These are classical shadow inputs.

The proof of localized Conjecture 24 is a direct extension of the link averaging and Lovász bound in Kirsch–Nir Theorem 18; that method and all nonlocalized bounds are expressly credited. The original Theorem 18 has an evident mismatch in the printed root equation and subsequent proof (the first uses x rather than x−i, whereas the proof and Theorem 19 use x−i). We use the exact root in its Conjecture 24 consistently. The genuinely stronger conclusions are the unified localized inequalities over intermediate resources, variable-order equality classification, and elimination of the nontrivial maximum-codegree exception of Kirsch–Radcliffe Problem 2. No claim to solve their other open problems about exact optima for nondivisible parameters or non-binomial degree thresholds, nor Kirsch–Nir's cycle conjectures. Indexed December 25, 2026 searches for both exact sources, localized clique Conjecture 24, and maximum-codegree packing/Steiner equality Problem 2 found those papers but no matching resolution. Independent December 25, 2026 direct WRS gate: DOI10.37236/12132 and arXiv2207.02336 searches zero works; title 'localized generalized Turan hypergraphs Kirsch Nir' zero; full-text 'Kirsch Nir localized hypergraph clique Conjecture 24' and 'Kirsch Radcliffe bounded degree hypergraph packing shadows codegree' zero matching pages among 12,635 PDF versions. Priority remains provisional; no external or formal verification claimed.
