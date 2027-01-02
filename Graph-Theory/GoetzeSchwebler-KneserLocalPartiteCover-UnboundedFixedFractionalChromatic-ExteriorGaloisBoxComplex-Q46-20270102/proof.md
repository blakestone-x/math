# Local bipartite covering numbers grow without bound at fixed fractional chromatic number

**A negative answer to Goetze–Schwebler Question 46(i)**

## Abstract

Goetze and Schwebler asked whether the local bipartite covering number of a graph can be bounded above by any function of its fractional chromatic number. They conjectured a negative answer, specifically suggesting Kneser graphs with a bounded ratio of the two ground-set parameters. We confirm the conjecture on exactly this family, quantitatively. If the edges of the Kneser graph \(KG(n,m)\) can be covered by \(r\)-colorable subgraphs, each vertex occurring in at most \(k\) guests, then
\[
                n-2m\le 2\binom{rk}{k}.
\]
In particular \(KG(3m,m)\) has fractional chromatic number exactly three and its local bipartite covering number grows at least as \((\log_2 m-1)/2\). More generally the local \(r\)-partite covering number has logarithmic lower growth for every fixed \(r\ge2\), and this logarithmic order is sharp by the classical ordinary coloring upper bound. The proof bounds the chain length of Galois-closed neighborhood families of bounded-width partial-word conflict graphs through an exterior-algebra skew set-pairs argument. This gives a bounded-dimensional equivariant sphere image of their biclique complexes, whereas the Kneser biclique complex accepts an equivariant sphere map of dimension \(n-2m\). We give the latter map and the complete topological transfer explicitly. The result does not assert the corresponding uniform statement for the larger classes of arbitrary fractional-chromatic-number-bounded guests at parameters \(r>2\).

## 1. Statement and setting

For a finite simple graph \(H\) and an integer \(r\ge2\), let \(\lambda_r(H)\) denote the smallest integer \(k\ge0\) such that the edges of \(H\) can be covered by finitely many guest subgraphs each admitting a proper coloring with at most \(r\) colors, with every host vertex occurring in at most \(k\) of the guest vertex sets. Guest subgraphs are arbitrary subgraphs, not necessarily induced or complete multipartite. The bipartite guest case is \(\lambda_2(H)\). This is the local covering number in the framework of Knauer–Ueckerdt [KU] and Goetze–Schwebler [GS]. All overlaps are allowed.

The Kneser graph \(KG(n,m)\) has as vertices the \(m\)-element subsets of \([n]\), with an edge between two disjoint subsets. We use \(n\ge2m\) and \(m\ge1\).

**Theorem 1.** For all \(n\ge2m\), integers \(r\ge2\) and \(k\ge1\),
\[
 \lambda_r(KG(n,m))\le k
                  \quad\Longrightarrow\quad
                   n-2m\le2\binom{rk}{k}.                         \tag{1}
\]
In particular, for every \(m\ge1\),
\[
 \chi_f(KG(3m,m))=3,\qquad
  \lambda_2(KG(3m,m))\ge
                      \frac{\log_2 m-1}{2}.                       \tag{2}
\]
For general fixed \(r\ge2\) the same graphs satisfy
\[
 \lambda_r(KG(3m,m))\ \ge\
  \frac{\log(m/2)}
       {\log(r^r/(r-1)^{r-1})}.                                  \tag{3}
\]
Natural logarithms are used in (3); its numerator may be negative at a small \(m\), where the inequality is merely vacuous.

No function of \(\chi_f\), even without any monotonicity assumption on that function, can bound \(\lambda_r\) for a fixed finite \(r\ge2\), because the fractional chromatic number in (2) is exactly three for every member of the family. This gives the negative answer to [GS, Question 46(i)], previously [S, Question 8.1], and proves the Kneser-family suggestion in the source.

For completeness, the logarithmic order indeed matches the elementary coloring upper bound, once one uses the classical upper coloring \(\chi(KG(n,m))\le n-2m+2\) (only an upper bound is needed). Give distinct full \(r\)-ary words of length \(\lceil\log_r t\rceil\) to \(t\) ordinary color classes of any graph. For each word coordinate, the edges whose endpoint words have unequal symbols induce an \(r\)-colorable guest. Thus
\[
 \lambda_r(KG(n,m))\le \lceil\log_r(n-2m+2)\rceil.
\]
The ordinary Kneser upper coloring can be seen directly: color a subset by its smallest element in \(\{1,\ldots,n-2m+1\}\) if it intersects that initial segment, and otherwise by one final color. Two subsets of the latter color lie in a set of \(2m-1\) elements and cannot be disjoint; the other classes each have a shared element. Combining with (1) shows order \(\Theta_r(\log(n-2m+2))\) for all fixed \(r\) as \(n-2m\to\infty\). This does not identify the sharp leading constant.

The equality \(\chi_f(KG(3m,m))=3\) is elementary without invoking a full Kneser chromatic theorem: assign \(m\) colors, namely its elements, to each \(m\)-subset out of the \(3m\) colors. Disjoint subsets receive disjoint color sets, giving fractional chromatic number at most three. Three disjoint \(m\)-subsets form a clique, giving the reverse inequality. More generally the classical Kneser formula \(\chi_f(KG(n,m))=n/m\) (cited explicitly in [GS], Section 6.1) shows that divergence occurs at every fixed rational fractional chromatic number \(s>2\), by taking \(n/m=s\) and letting \(m\) tend to infinity along the resulting integral ray. The exact lower endpoint 2 is different, since a graph with fractional chromatic number at most two is bipartite and has local bipartite covering number at most one.

The statement for arbitrary \(r\)-colorable guests does not settle a stronger per-\(r\) assertion about guests whose fractional chromatic number is at most \(r>2\). Those classes include graphs of unbounded ordinary chromatic number. The literal universal query in [GS, Question 46(ii)] includes the case \(r=2\) already answered negatively here; the separate behavior for other real \(r>2\) is not claimed.

## 2. The partial-word conflict graph

For a finite index set \(I\), let \(U(I,r,k)\) be the graph whose vertices are partial words \(a\in([r]\cup\{*\})^I\) with at most \(k\) specified coordinates. Two different words are adjacent precisely when there is a coordinate specified by both at which their symbols are different. Call this property a conflict, and denote the support of a word by \(\operatorname{supp}(a)\). The graph has no loops.

Lemma 2. A finite graph \(H\) has \(\lambda_r(H)\le k\) if and only if there exists a finite set \(I\) and a graph homomorphism \(H\to U(I,r,k)\).

Indeed, index the guests of a cover by \(I\), give each an \(r\)-coloring, and specify the word coordinate of a vertex by its color in that guest when present, leaving it unspecified otherwise. Every edge is covered by some guest and hence conflicts. The support bound is exactly the local load. Conversely, from a homomorphism into the word graph, for each coordinate take the host subgraph on vertices specifying it, and take precisely its host edges with unequal specified symbols. These are \(r\)-colorable guests; every edge has a conflict, so the collection covers all edges with the required load. Extra conflicts on nonedges are harmless. The argument is the exact assignment representation used in our preceding Goetze–Schwebler Question 47 paper [Q47], and uses the same product-color mechanism as [GS].

Nothing here says that nonadjacent vertices must be given nonconflicting words. In particular, no representation by complete multipartite guests is being implicitly assumed.

## 3. Exterior bound for chains of common-neighbor sets

For any finite loopless graph \(G\) and any subset \(A\subseteq V(G)\), put
\[
 {\cal N}(A)=\{v\in V(G):v\text{ is adjacent to every member of }A\}.
\]
The empty intersection convention gives \({\cal N}(\varnothing)=V(G)\). The operation reverses inclusions, and symmetry of adjacency gives \(A\subseteq{\cal N}^2(A)\). These imply
\[
 {\cal N}^3={\cal N},\qquad
 {\cal N}^4={\cal N}^2.
\]
Indeed applying the inclusion to \({\cal N}(A)\) gives \({\cal N}(A)\subseteq{\cal N}^3(A)\), while applying the order-reversing operation to \(A\subseteq{\cal N}^2(A)\) gives the other inclusion. It follows that \(\operatorname{cl}(A)={\cal N}^2(A)\) is an inclusion-preserving, extensive, idempotent closure. Call \(A\) closed if \(\operatorname{cl}(A)=A\).

Lemma 3. In any word graph \(U=U(I,r,k)\), a strictly increasing inclusion chain of closed vertex sets has at most \(1+\binom{rk}{k}\) members.

Proof. Let \(A_1\subsetneq A_2\subsetneq\cdots\subsetneq A_\ell\) be closed sets. Their common-neighbor sets form a strictly decreasing chain: if two adjacent such common-neighbor sets were equal, applying \({\cal N}\) again would give equality of their closed sets.

For \(1\le i<\ell\), choose \(y_i\in{\cal N}(A_i)\setminus{\cal N}(A_{i+1})\). Then some \(x_i\in A_{i+1}\) fails to be adjacent to \(y_i\), and \(x_i\notin A_i\) because \(y_i\) is adjacent to every member of \(A_i\). For \(j<i\), one has \(x_j\in A_{j+1}\subseteq A_i\), and therefore \(x_j\) is adjacent to \(y_i\). Thus the pairs have the asymmetric pattern
\[
            x_i\not\sim y_i,\qquad x_j\sim y_i\quad(j<i).         \tag{4}
\]

Use the finite signed coordinate universe \(I\times[r]\). Define
\[
 S_i=\{(a,(x_i)_a):a\in\operatorname{supp}(x_i)\},
\qquad
 T_i=\{(a,c):a\in\operatorname{supp}(y_i),\ c\in[r]\setminus\{(y_i)_a\}\}.
\]
Then \(|S_i|\le k\), \(|T_i|\le (r-1)k\), and the defining conflict rule identifies adjacency of \(x_j,y_i\) exactly with \(S_j\cap T_i\ne\varnothing\). Hence (4) says
\[
 S_i\cap T_i=\varnothing,\qquad S_j\cap T_i\ne\varnothing\quad(j<i).
                                                                    \tag{5}
\]
This remains valid if a nonadjacent pair consists of the same word.

For explicitness, the skew set-pairs bound following from (5) is proved here by exterior powers. Pad each \(S_i\) and \(T_i\) respectively to sizes \(k\) and \((r-1)k\) using fresh elements unique to that individual set. This changes none of the intersections. Assign to every element in the resulting finite universe a vector in \(\mathbb R^{rk}\), such that any \(rk\) distinct vectors are linearly independent: distinct real parameters on the Vandermonde moment curve \(t\mapsto(1,t,\ldots,t^{rk-1})\) give such a choice. Fix any ordering within each set and form its exterior product, denoting the \(k\)-vector of \(S_i\) by \(s_i\) and the \((r-1)k\)-vector of \(T_i\) by \(t_i\).

The scalar coefficient of \(s_j\wedge t_i\) in a fixed volume form is zero whenever \(j<i\), because of a repeated vector by (5), and is nonzero for \(j=i\), because the \(rk\) elements there are distinct. Consequently the square matrix of these coefficients (indices \(1,\ldots,\ell-1\)) is triangular with nonzero diagonal, and has full rank \(\ell-1\). It factors through the vector space \(\bigwedge^k\mathbb R^{rk}\), of dimension \(\binom{rk}{k}\). This proves \(\ell-1\le\binom{rk}{k}\), as asserted. This is a direct skew Bollobás–Frankl set-pairs argument; the classical linear-algebra method is not a novelty claim.

The bound is independent of \(|I|\), which is the crucial point for graphs with arbitrarily many guests.

## 4. A bounded-dimensional equivariant image of the word biclique complex

We give the topological transfer in detail, without assuming any specialized facts about the box complex of the word graph.

For a finite loopless graph \(G\), let \(\mathsf{H}(G)\) be the following topological space of ordered pairs of probability distributions on its vertex set:
\[
 \mathsf{H}(G)=
 \{(p,q)\in\Delta(V(G))\times\Delta(V(G)):
         \text{every }x\in\operatorname{supp}(p)
          \text{ is adjacent to every }y\in\operatorname{supp}(q)\}.
\]
Here \(\Delta(V)\) is the ordinary simplex of nonnegative probability vectors supported on \(V\). Since both distributions have mass one, both supports are nonempty. The space is the standard product-cell realization of \(\operatorname{Hom}(K_2,G)\): it is the union of polytopal cells \(\Delta(A)\times\Delta(B)\) for nonempty cross-complete pairs \(A,B\). The involution exchanges the two distributions, and is fixed-point-free because \(G\) is loopless. A graph homomorphism \(H\to G\) induces a continuous equivariant map \(\mathsf{H}(H)\to\mathsf{H}(G)\) by pushing forward each probability distribution. All cross edges survive, so this map has exactly the required codomain.

Let \(P(G)\) be the face poset of these product cells, namely all ordered cross-complete pairs of nonempty sets \((A,B)\), ordered by simultaneous inclusion in each coordinate. The barycentric subdivision of the finite polytopal complex is its order complex \(|P(G)|\), whose simplices are the nonempty chains. To see the identification, associate to every cell its ordinary barycenter in the ambient product of Euclidean simplices and linearly join barycenters along each chain of faces. The usual triangulation of a convex polytope by coning the barycentrically triangulated boundary to its interior barycenter is compatible across all faces, giving a homeomorphism onto the complex. This construction is equivariant with respect to swapping the two factors, because that linear swap takes every cell to the swapped cell and every chosen barycenter to its corresponding barycenter. Thus \(\mathsf{H}(G)\) and \(|P(G)|\) are equivariantly homeomorphic.

Now let \(P^{\rm cl}(G)\) be the subposet of pairs whose two coordinate sets are Galois-closed. Simultaneous closure defines an order-preserving equivariant map
\[
       P(G)\longrightarrow P^{\rm cl}(G),\qquad
       (A,B)\longmapsto(\operatorname{cl}(A),\operatorname{cl}(B)).
                                                                    \tag{6}
\]
Indeed \(B\subseteq{\cal N}(A)\), and \({\cal N}(A)\) is closed by the triple-neighborhood identity from §3. Hence \(\operatorname{cl}(B)\subseteq{\cal N}(A)\). Every vertex of \(\operatorname{cl}(A)={\cal N}({\cal N}(A))\) is adjacent to every vertex of \(\operatorname{cl}(B)\). This verifies the cross-complete condition, and neither closure is empty because it contains the original nonempty set. Monotonicity and equivariance are immediate. An order-preserving map defines a continuous simplicial map on realizations, possibly collapsing consecutive vertices of a chain to the same image. Thus (6) gives an equivariant map \(\mathsf{H}(G)\to |P^{\rm cl}(G)|\).

Specialize to the word graph \(U=U(I,r,k)\). Put \(b=\binom{rk}{k}\). Along any strict chain in \(P^{\rm cl}(U)\), each coordinate set changes at most \(b\) times by Lemma 3. At every strict step at least one changes. Therefore a strict chain has at most \(2b+1\) members.

For \(p\in P^{\rm cl}(U)\), let \(\operatorname{rk}(p)\) be the largest number of members of a strict chain ending at \(p\), so \(1\le\operatorname{rk}(p)\le2b+1\). Comparable distinct elements have different ranks. The swap involution \(\iota(A,B)=(B,A)\) preserves rank and has no fixed element, because \(A=B\ne\varnothing\) would violate looplessness. Choose for each two-element orbit an arbitrary sign \(\epsilon(p)\in\{-1,1\}\) at one element and use the opposite sign at the swapped element. Send the order-complex vertex \(p\) to the signed standard basis vector
\[
     \epsilon(p)e_{\operatorname{rk}(p)}\ \in\ \mathbb R^{2b+1}.
\]
Extend linearly across every simplex. No convex combination along a chain can be zero, since all basis indices used there are distinct and the barycentric weights sum to one. Normalize the resulting vector to unit length. This gives a continuous map into the sphere \(S^{2b}\), and swapping both coordinate sets negates the vector. Combining all arrows proves the following exact statement.

Lemma 4. For every finite \(I\) and \(r\ge2,k\ge1\), there exists an equivariant continuous map
\[
                       \mathsf{H}(U(I,r,k))\longrightarrow S^{2\binom{rk}{k}},
                                                                    \tag{7}
\]
where the domain involution is factor swap and the target involution is antipodal.

The empty-poset case is vacuous. In our application a homomorphism from a nonempty-edge Kneser graph ensures the relevant space is nonempty. The construction uses only a bound on the lengths of chains; it does not require finding an exact homotopy type or invoking an expedient identification of neighborhood complexes.

## 5. An explicit high-dimensional Kneser sphere map

For \(n\ge2m\), put \(d=n-2m\). We prove directly the equivariant map
\[
                         S^d\longrightarrow\mathsf{H}(KG(n,m)).       \tag{8}
\]
This is the usual Gale-lemma mechanism, included here with the precise hemisphere and continuity checks.

Choose distinct real numbers \(t_1<\cdots<t_n\). For \(1\le i\le n\), let
\[
 v_i=(-1)^i \frac{(1,t_i,\ldots,t_i^d)}
                         {\|(1,t_i,\ldots,t_i^d)\|}\in S^d .
\]
We first prove every open hemisphere of \(S^d\) contains at least \(m\) of these indexed points (repeated equal points, if \(d=0\), are counted by index). Equivalently, for each unit vector \(x\in S^d\), the list of inner products \(\langle x,v_i\rangle\) has at least \(m\) positive and at least \(m\) negative entries.

Indeed \(\langle x,v_i\rangle\) has the sign of \((-1)^ip(t_i)\), for a nonzero real polynomial \(p\) of degree at most \(d\). First suppose none of \(p(t_i)\) is zero. The signs of the sequence \(p(t_i)\) can change at most \(d\) times, since each change requires a distinct real root in a disjoint open interval \((t_i,t_{i+1})\). It follows that this sequence splits into at most \(d+1\) consecutive constant-sign runs, on each of which \((-1)^ip(t_i)\) alternates in sign. Its total positive-minus-negative count in absolute value is therefore at most \(d+1\). Each count is at least \((n-d-1)/2=m-1/2\), hence at least \(m\) by integrality.

If some \(p(t_i)=0\), there are at most \(d\) such indices because \(p\) is nonzero. To preserve the existing positive count while filling all zero positions with negative entries, choose a real polynomial \(q\) of degree at most \(d-1\) by Lagrange interpolation on those zero nodes so that \((-1)^iq(t_i)<0\) at each. For sufficiently small \(\eta>0\), the perturbed polynomial \(p+\eta q\) has no zero evaluations and preserves all original nonzero signs, while all former zeros now have negative twisted signs. The zero-free case implies that the original positive count was at least \(m\). Choose the opposite prescribed interpolation signs to prove the corresponding lower bound for the original negative count. If \(d=0\) there are no zero nodes, so the first case already applies. This proves the hemisphere assertion without a general-position assumption on \(x\).

For a Kneser vertex \(S\subseteq[n]\), \(|S|=m\), define
\[
 w_S^+(x)=\prod_{i\in S}\max(0,\langle x,v_i\rangle),\qquad
 w_S^-(x)=w_S^+(-x).
\]
The sums of the positive and negative weights over all \(m\)-subsets are respectively positive for every \(x\), by the hemisphere assertion. Normalize each family by its sum to get two probability distributions \(P_x,Q_x\) on the Kneser vertices. They vary continuously with \(x\). A set in the support of \(P_x\) uses only indices of strictly positive inner product; a set in the support of \(Q_x\) uses only strictly negative ones. Every such pair of sets is disjoint and hence adjacent in the Kneser graph. Thus \((P_x,Q_x)\in\mathsf{H}(KG(n,m))\). Replacing \(x\) by \(-x\) swaps the distributions, proving (8).

This direct construction establishes exactly the equivariance needed below; no assertion stronger than this standard Gale-type lower bound on the topological complexity of the Kneser graph is used.

## 6. Combining the arrows

Suppose \(\lambda_r(KG(n,m))\le k\). Lemma 2 supplies a graph homomorphism \(KG(n,m)\to U(I,r,k)\) for a finite index set \(I\). The functorial push-forward from §4 gives a continuous equivariant map on the corresponding spaces. Compose it with (8) on the left and (7) on the right:
\[
 S^{n-2m}\ \longrightarrow\
     \mathsf{H}(KG(n,m))\ \longrightarrow\
     \mathsf{H}(U(I,r,k))\ \longrightarrow\
     S^{2\binom{rk}{k}}.
\]
Both sphere actions are antipodal, and every arrow is equivariant. By the Borsuk–Ulam theorem, an odd continuous map \(S^d\to S^h\) cannot exist when \(d>h\): embed \(S^h\) in \(\mathbb R^d\) when \(h+1\le d\), and Borsuk–Ulam would give an antipodal pair with equal images, forcing the odd map's image to be zero, contrary to lying on a sphere. Consequently \(n-2m\le2\binom{rk}{k}\). This proves (1).

At \(n=3m,r=2\), inequality (1) says \(m\le2\binom{2k}{k}\le2\cdot4^k\), so \(k\ge(\log_2m-1)/2\). For general \(r\ge2\), the binomial theorem with \(p=1/r\) gives
\[
 1\ge\binom{rk}{k}(1/r)^k(1-1/r)^{(r-1)k},
\]
so \(\binom{rk}{k}\le(r^r/(r-1)^{r-1})^k\), proving (3). Together with the fixed fractional chromatic number and the coloring upper bound from §1, this proves all stated consequences.

## 7. Exact sources, credit, and limits

[GS] Miriam Goetze and Lucas Schwebler, *On the Computational Complexity of Local and Global Covering Numbers*, arXiv:2607.18833v1, July 21, 2026, https://arxiv.org/html/2607.18833v1. Actual primary Section 6.1, Question 46(i) and (ii), lines 790–807 in the rendered source, directly read. The conjectural Kneser-family direction, standard fractional Kneser formula, and exact statement of the question are theirs. They establish a logarithmic lower bound in terms of fractional chromatic number (Theorem 2); we do not reassert that lower bound as novel. This proof gives the converse failure even on their suggested Kneser family, quantitatively.

[S] Lucas Schwebler, *Graph Coverings: Algorithms, Complexity and Structural Results*, bachelor's thesis, Karlsruhe Institute of Technology, March 13, 2026, https://i11www.iti.kit.edu/_media/teaching/theses/ba-schwebler-2026.pdf. Question 8.1 in §8.1, p.55 directly asks the same upper-bound question for bipartite guests and specifically points to Kneser graphs.

[KU] Kolja Knauer and Torsten Ueckerdt, *Three ways to cover a graph*, Discrete Mathematics 339 (2016), 745–758. Local covering framework credited. The global coloring bound used in §1 is the ordinary elementary Harary–Hsu–Miller product coloring mechanism.

[Q47] *A complete complexity dichotomy for fixed-multiplicity local partite graph covers*, immutable main 785674b1adf117c8a8615d872f3315915b500786, https://github.com/blakestone-x/math/blob/785674b1adf117c8a8615d872f3315915b500786/Graph-Theory/SchweblerKnauerUeckerdt-LocalPartiteCoverFixedMultiplicity-CompleteNPComplexity-FiniteAnchorHomomorphism-20270102/proof.md. The arbitrary-subgraph conflict representation is antecedent there; the exterior chain and equivariant topological proof here are distinct.

[F] Peter Frankl, *An extremal problem for two families of sets*, European Journal of Combinatorics 3 (1982), 125–127. Classical skew set-pairs theorem; we gave the uniform-size exterior proof needed here explicitly. No new general set-pairs inequality is claimed.

[L] László Lovász, *Kneser's conjecture, chromatic number, and homotopy*, Journal of Combinatorial Theory, Series A 25 (1978), 319–324. The topology of Kneser graphs and Borsuk–Ulam techniques are classical; the moment-curve hemisphere argument in §5 is the Gale mechanism. The continuous two-distribution realization is the standard \(\operatorname{Hom}(K_2,G)\) complex; its functoriality, barycentric subdivision and exact maps are made explicit in §§4–5 rather than relying on a claimed new Kneser topology theorem.

The new ingredient is the exterior bound on common-neighbor closure chain lengths of bounded-width word-conflict targets and its equivariant consequence, uniform in the number of coordinates. It is not an ordinary chromatic-number bound on these word graphs; such a bound would be false. We do not claim the sharp constant in the logarithmic local-cover growth, Question 48 for complete bipartite guest complexity, or Question 46(ii) per-\(r\) behavior for the genuinely broader fractional-chromatic guest classes at real \(r>2\).

The research director and both independent peer reviewers cold-reconstructed the complete 23,463-byte mathematical core. They checked the exact skew set-pairs extraction, padded wedge triangular rank bound, simultaneous closure and equivariant rank-sign map, moment-curve hemisphere estimate including Lagrange perturbations at zeros, continuous Kneser probability distributions and Borsuk–Ulam composition, fixed fractional chromatic number, and logarithmic-order scope without finding a gap. Fresh full-record registry search at 06:48 UTC January 2, 2027, WRS 14,045 and AIRR 5,356, found zero matching Goetze/Schwebler/Kneser local-cover or associated aliases. Actual [GS] Question 46 and the still-listed problem GEWU ORP2619 were directly checked; focused current searches found no solution. The exact [Q47] parent is pinned above. These are independent internal proof audits and scoped prior checks, not external peer review or formal verification.
