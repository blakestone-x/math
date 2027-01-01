# Counting linear extensions of planar N-free posets is #P-complete: height four and maximum degree four

Blake Stone — January 1, 2027

## Abstract

Arenas, Schild and Subercaseaux recently proved #P-completeness of counting linear extensions of N-free posets of height three, resolving a conjecture of Felsner and Manneville. They explicitly leave planar variants of their counting problems open. We show that counting linear extensions remains #P-complete for N-free posets whose cover graphs are planar and have height at most four. The cover graphs produced are even subdivisions of planar incidence graphs with trees attached, in particular bipartite and without four-cycles. Separately, with logarithmic rather than fixed height, we prove hardness for planar N-free posets of maximum cover-graph degree four. We replace the nonplanar repeated upper-element gadget by a rooted tree whose exact conditional normalized order volume differs from that of the original gadget by a known factor. No hardness for the still more restrictive planar height-three N-free case is asserted.

## 1. Source, scope, and statement

For a finite poset P, let \(e(P)\) be its number of linear extensions. In this manuscript an N-free poset means exactly the **cover-relation** convention of Felsner and Manneville [FM] and Arenas, Schild and Subercaseaux [ASS]: the induced Hasse-diagram pattern of four distinct elements with precisely the three covering relations \(a\lessdot b,c\lessdot b,c\lessdot d\) is prohibited. This is not the stronger convention of excluding the four-element N as an induced subposet of the transitive closure. The latter defines series-parallel orders and is not the class considered here. Planarity means planarity of the underlying undirected cover graph, not existence of an upward planar drawing.

[ASS, arXiv:2606.29157v2, November 4, 2026, §6] gives an interpolation reduction for N-free posets of height three from exact cover by 3-sets. Its concluding §8 explicitly leaves the planar versions of its counting problems unresolved, noting the repeated-copy and root-apex obstructions. Its general N-free height-three result already resolves the 2015 conjecture of [FM], and is not a novelty claim here. The earlier companion [P] proves planar height-two #LE hardness without the N-free condition, and explicitly excludes any N-free claim.

**Theorem 1.** Under polynomial-time Turing reductions, counting linear extensions is #P-complete on each of the following classes:

1. N-free posets of height at most four with planar cover graph;
2. N-free posets with planar cover graph of maximum degree at most four and height \(O(\log |P|)\).

In both statements hardness holds even when every nontrivial two-connected block of the cover graph is bipartite and every cycle has length at least eight. In particular all constructed cover graphs are bipartite and have no four-cycles.

The theorem settles the unrestricted-height planar N-free exact-counting question and gives two quantitative restrictions. It does not settle hardness when the height is simultaneously at most three, or when height is simultaneously bounded independently of input size and maximum degree four. It does not claim parsimonious hardness or hardness for the stronger upward-planarity convention.

## 2. Planar exact cover input

An instance of #Pl-X3C consists of a universe U of size \(m=3h\) and a list of n triples \(S_1,\ldots,S_n\) of distinct elements of U, whose incidence graph is planar. We count subsets of h triples partitioning U. Empty U, an uncovered element, or \(h>n\) can be handled directly, so assume \(m\ge3\), each element occurs, and \(1\le h\le n\).

The exact primary source [H], Definition 2.12, PDF pp.4–5 and Corollary 3.11, PDF p.14, gives this problem as #P-complete. In fact its parsimonious 1-Ex3MonoSat-to-X3C construction on PDF pp.12–14, Figs.3.6–3.8, has every element in at most three triples. Explicitly, the black element nodes in the variable cycle have degree two except the external connectors of degree one; after identifying a three-node connector with one clause terminal, each terminal node has its two clause incidences and one variable incidence. Clause internal nodes have degree three. Thus the maximum degree on the element side is three; the triple side always has degree three. This is also the bounded-occurrence restriction used explicitly in the same source's §4.4 proofs of reductions from X3C. We use the restricted instance only for Part 2; Part 1 needs no occurrence bound.

## 3. The original ASS rational function

We state and, for clarity, derive the exact source interpolation in normalized order-volume form. This section credits [ASS, §6, Lemmas 6.1–6.2 and the final hardness theorem]; its pole detection and residue count are their mechanism.

Let the core consist of \(4n\) elements: one root edge \(a_i\) for each triple \(S_i\), and one incidence edge \(b_{iu}\) for each \(u\in S_i\). The core inequalities are \(a_i<b_{iu}\) for its three incidences. For q a positive integer, place q private new elements strictly above each \(a_i\), and q new elements strictly above *all* \(b_{iu}\) for each given universe element u. Each new group is an antichain and distinct groups have no imposed comparisons. Let the resulting original amplified poset be \(P_q^{\rm old}\). Its size is

\[
N(q)=4n+q(n+m).
\]

The edge-poset representation in [ASS, §6] uses a common source with q-independent edges to set vertices, followed by incidence arcs and the q-element groups of outgoing arcs at the sets and at universe elements. The only relation among core edges is the displayed star constraint; the otherwise-common source creates no comparisons among its outgoing edges.

For a fixed admissible core order \(\sigma=(e_1,\ldots,e_{4n})\), each of the \(n+m\) groups has a last necessary predecessor in this order: either its own \(a_i\) or the last \(b_{iu}\) at a fixed u. Define \(C_{j,\sigma}\) as the number of groups whose last necessary predecessor belongs to the trailing j entries of the order. Conditional on \(\sigma\), the poset is equivalent to the chain of core edges with q leaves above the indicated predecessor for each group. Thus the normalized number of extensions of the original poset is

\[
 F(q)=\frac{e(P_q^{\rm old})}{N(q)!}
       =\sum_{\sigma}\prod_{j=1}^{4n}\frac1{j+q C_{j,\sigma}} .
 \tag{1}
\]

For completeness, the product also follows by independent uniform values on all elements: conditional on the core times \(0<x_1<\cdots<x_{4n}<1\), each group contributes \((1-x_{\ell})^q\) for its last predecessor index \(\ell\). Reverse the core times by setting \(y_j=1-x_{4n+1-j}\), and integrate successively over \(0<y_1<\cdots<y_{4n}<1\). Every denominator is the prefix sum of the exponents plus its prefix length, precisely \(j+q C_{j,\sigma}\). Formula (1) holds on positive integers q and defines a rational continuation; we do not use the original integral at negative q.

There are at most \(4n(n+m+1)\) potential denominator factors, indexed by \(1\le j\le4n\), \(0\le C\le n+m\). Take

\[
 D(q)=\prod_{j=1}^{4n}\prod_{C=0}^{n+m}(j+q C).
 \tag{2}
\]

Since each summand denominator divides D (multiplicities retained by its indexing), \(D(q)F(q)\) is a polynomial of degree at most \(L=4n(n+m+1)\). Thus polynomially many values of F on positive integers, of size at most \(L+1\), determine its rational continuation exactly.

### The pole at q = -1

Each trailing core entry marks at most one group: an \(a_i\) marks its own group, a \(b_{iu}\) marks u only if it is its last incidence in the order. Therefore \(C_{j,\sigma}\le j\), and the defect \(j-C_{j,\sigma}\) is nondecreasing in j. A vanishing factor at \(q=-1\) occurs precisely if the defect is zero. The initial run of marked trailing entries with zero defect has length at most \(4h\).

Indeed it contains at most m incidence edges, since only one edge per u is marked. If an \(a_i\) lies in a trailing prefix of zero defect, all three of its incidence edges lie in that prefix as well by the core order inequalities. Thus the number of its root edges is at most one third of the number of its incidence edges. The maximum possible length is \(m+h=4h\). Equality holds if and only if the trailing \(4h\) entries consist of the roots and all incidence edges of an exact cover X: necessarily there are h roots, each has its three incidences included, all those incidence edges mark distinct universe elements, and every u is covered. Conversely if these edges form the terminal block of an admissible order, then every entry in it is marked, since each u occurs once there and its other incidences are earlier. This is [ASS, Lemma 6.1] in the present notation.

It follows that every summand of (1) has pole order at most \(4h\) at -1, with equality exactly for an order of the preceding kind. In a surviving order, the first \(4h\) denominator factors (indexed from the end) become \(j(q+1)\). For \(j>4h\), the defect \(j-C_{j,\sigma}\) is then the number of incidence edges from outside X among the additional trailing entries: the u-groups are already counted, and each added root edge marks exactly one new group. At least one incidence edge is added before a root can be added in that reversed order.

There are \((4h)!/4^h\) admissible orders of the final exact-cover block, because it consists of h disjoint four-element stars, each with its root first. All roots and incidences outside X form another collection of \(n-h\) disjoint stars in the earlier block; their order can be any linear extension of those stars, independent of the order of the final block. The sum over their possible orders of the remaining reciprocal defects is \(3^{-(n-h)}\), as in [ASS, Lemma 6.2]. One elementary way to see the identity is to reverse this earlier block and write its independent positive times in decreasing order \(t_1>\cdots>t_{4(n-h)}>0\). Assign integrand \(\exp(-\sum_{\text{incidence edges }e}t_e)\). Changing to the successive gaps of the ordered times gives the integral equal to the product of reciprocals of the prefix counts of incidence edges, exactly the reciprocal defects. Summing over the admissible orders removes the order-simplex partition. For each star there are three incidence times at least its root time \(t_a\), and no other restriction, so the integral for that star is

\[
 \int_0^\infty\left(\int_{t_a}^\infty e^{-t}\,dt\right)^3dt_a
 =\int_0^\infty e^{-3t_a}\,dt_a=\frac13.
\]

The stars are independent; this proves the identity, including the empty product for \(n=h\). Thus each exact cover contributes the same normalized residue, and lower pole orders vanish after normalization. We obtain the exact source formula

\[
 \#\mathrm{Pl\text{-}X3C} =
 4^h3^{n-h}\lim_{q\to-1}(q+1)^{4h}F(q).
 \tag{3}
\]

The source generalizes exactly this same formula from arbitrary X3C; the needed additional requirement here is that oracle inputs giving F(q) have planar cover graphs and are still N-free.

## 4. A field-free exact amplification replacement by rooted trees

For a finite rooted tree order T with q vertices, every ancestor precedes its descendants. Write

\[
 c(T)=e(T)/q!=\prod_{v\in T}|\operatorname{subtree}_T(v)|^{-1}.
 \tag{4}
\]

The hook product follows by recursively interleaving the linear extensions of child subtrees after placing the root: the interleaving count is multinomial, which yields (4) after dividing by q!. It is an explicitly computable nonzero rational with \(O(q\log q)\)-bit denominator.

Suppose q new independent uniform values were required to lie above a fixed real M in \([0,1]\). Their contribution to normalized order volume is \((1-M)^q\). Requiring also the inequalities of T inside this group yields exactly

\[
 c(T)(1-M)^q.
 \tag{5}
\]

This follows by scaling the common interval \([M,1]\) affinely back to \([0,1]\) and using the equiprobability of all \(q!\) relative orders; the endpoint cases follow directly. We may impose the comparison with M just at the root of T, because every other element lies above that root. Thus one group root can replace q simultaneous upper neighbors, removing all large complete bipartite covering subgraphs. The external constraints remain valid, and the original rational function is changed only by the product of explicitly known factors (4).

### Planar height-four construction

In each \(P_q^{\rm old}\), keep the core and the q independent upper leaves above every \(a_i\) as before. For each u replace its q independent upper elements by a rooted star of q elements: a single root \(y_u\) above all \(b_{iu}\) corresponding to u, and q−1 private upper leaves above \(y_u\) only. The condition for the group is exactly the root above the common predecessor maximum, and all other star vertices above the root. Its factor is \(c(T)=1/q\). Denote the resulting poset by \(P_q^{\rm pl}\); it has the same \(N(q)\) elements as the original.

The pointwise comparison (5) at every fixed core labeling and independence of the different private groups give the identity

\[
 \frac{e(P_q^{\rm pl})}{N(q)!}=q^{-m}F(q).
 \tag{6}
\]

Explicitly for a universe group with predecessor maximum M, the new conditional contribution is \(\int_M^1(1-y)^{q-1}\,dy=(1-M)^q/q\). This verifies the comparison including q=1.

The cover graph has vertices \(a_i,b_{iu},y_u\), with edges \(a_i-b_{iu}-y_u\). This is precisely the graph obtained by subdividing every edge of the original planar incidence graph once. Every remaining vertex is in a private star attached at an original \(a_i\) or \(y_u\). These trees can be embedded in small free sectors incident with the attachment vertex, hence the cover graph remains planar. A simple bipartite incidence graph has no cycle shorter than four, so this subdivision has no cycle shorter than eight, and attached trees introduce no cycles. Its bipartiteness is also immediate. The displayed inequalities are exactly cover relations: the core edges go from ranks one to two, the universe group roots lie at rank three, and their leaves at rank four. The set leaves lie at rank two. There are no alternate directed paths with the same endpoints as any of these displayed relations. The maximum chain size is at most four (four is attained when \(q\ge2\) in a nontrivial instance).

For N-freeness, each lower element with an upper cover shared by another lower element has exactly the same set of upper covers as that other lower element. In this construction only \(y_u\) can have more than one lower cover. All its lower covers \(b_{iu}\) have precisely that single upper cover. Every other upper element has at most one lower cover, so the stated shared-cover condition holds everywhere. An induced Hasse N would have two lower elements sharing an upper cover, but only one of them having a second upper cover, contradicting the condition. Equivalently the poset is the edge poset of the directed acyclic graph with arcs \(r_i\to s_i\), \(s_i\to u\), \(u\to z_u\), \(z_u\to\) its q−1 private targets, and q private outgoing arcs from each \(s_i\); the sources \(r_i\) are private rather than common. This is the established edge-poset characterization of [FM] and [ASS, §6], but the local verification above suffices directly. Thus the oracle poset has precisely the promised height, planarity, cycle, and N-free properties.

### Planar degree-four construction

Now take the degree-three incidence inputs described in §2. For both the set and universe amplification groups, replace their q elements by one rooted tree order \(T_q\). Choose it deterministically so that its root has at most one child, all other vertices have at most two children, and its height is \(O(\log(q+1))\). For example for \(q\ge2\) take a root followed by its single child, which is the root of the usual complete binary tree filled in level order on q−1 vertices; q=1 is a single root. Again the group root is above all original necessary predecessors. The underlying graph is once-subdivided incidence graph with rooted trees attached; hence planar, bipartite, all cycles length at least eight.

Denote the resulting poset by \(P_q^{(4)}\). Formula (5) gives

\[
 \frac{e(P_q^{(4)})}{N(q)!}=c(T_q)^{n+m} F(q).
 \tag{7}
\]

The cover graph has maximum degree four: each original \(a_i\) is adjacent to its three incidence elements and one private tree root; each incidence element has exactly two neighbors; each universe root has at most three incidence predecessors and at most one child. The other tree vertices have one parent and at most two children, and set-group roots have one parent and at most one child. There are no new comparisons between distinct groups beyond the transitive consequences of the given core and rooted-tree arrows. Every vertex having two or more lower covers is still a universe-group root; each of its lower covers has exactly that one upper cover. All tree vertices except universe roots have at most one lower cover. Thus the identical shared-cover criterion proves N-freeness, and every displayed arrow is a cover since it has no alternate directed path with the same endpoints.

The height is at most \(2+\operatorname{height}(T_q)=O(1+\log q)\), since a path enters any private group from at most two core elements and can never leave it. As \(N(q)\ge q\), this is \(O(\log(N(q)+1))\) uniformly.

## 5. Complexity and conclusion

For \(q=1,\ldots,L+1\), use one query to the height-four oracle to obtain

\[
 F(q)=q^m e(P_q^{\rm pl})/N(q)!,
\]
or one query to the degree-four oracle to obtain
\[
 F(q)=c(T_q)^{-(n+m)}e(P_q^{(4)})/N(q)!.
\]
Either oracle thus supplies exactly the same rational interpolation samples of (1), without querying any of the nonplanar repeated-copy instances.

The positive q values and \(N(q)=4n+q(n+m)\) are polynomial in the source size. Factorials and oracle outputs have \(O(N(q)\log N(q))\) bits. The hook product (4), its power and q^m have polynomial bit lengths. Multiplying the samples by D(q) yields values of the single polynomial of degree at most L, also with polynomial bit length (D has polynomially many bounded-size integer factors). Exact rational interpolation on these consecutive positive integers takes polynomial time: the Lagrange coefficients use products of polynomially many integer factors and the supplied polynomial-bit rational coefficients, so a common product of denominators is still polynomial-bit. For the residue use (3), replacing q by \(s-1\) in the reconstructed numerator and denominator, multiplying the numerator by \(s^{4h}\), and finding their first nonzero coefficients and orders at s=0. The proof of (3) ensures that the limit is finite. This computes the exact rational limit and the integer exact-cover answer in polynomial time, with the zero case handled by a larger numerator vanishing order (or identically zero numerator).

Since a linear extension is an explicitly checkable permutation, the restriction of counting linear extensions to either promised class belongs to #P. Equations (3),(6),(7) prove both reductions from #Pl-X3C. Therefore both restricted counting problems are #P-complete.

## References and scope

[ASS] Marcelo Arenas, María Alejandra Schild, Bernardo Subercaseaux, *Hardness of Counting Orderings: Taking Gadget Amplification to the Limit*, arXiv:2606.29157v2, November 4, 2026, https://arxiv.org/html/2606.29157v2 . Actual §6 defines the source N-free edge-poset gadget and its rational normalized count; Lemmas 6.1–6.2 and the concluding proof give precisely the negative-pole exact-cover reduction (1)–(3) without planarity. Actual §8 states the planar-variant question and its obstacles. We credit all that interpolation machinery rather than claim a first proof for arbitrary N-free posets.

[FM] Stefan Felsner, Vincent Manneville, *Linear extensions of N-free orders*, Order 32 (2015), 147–155. Original N-free counting-hardness conjecture and structural context; general height-three conjecture already solved by [ASS].

[H] Harry B. Hunt III, Madhav V. Marathe, Venkatesh Radhakrishnan, Richard E. Stearns, *The complexity of planar counting problems*, SIAM J. Comput. 27(4) (1998), 1142–1167, DOI 10.1137/S0097539793304601, https://arxiv.org/pdf/cs/9809017v1 . Direct Def.2.12, Cor.3.11 and Figs.3.6–3.8 consulted, including the elementary degree-three observation of §2 above.

[P] Blake Stone, *Counting linear extensions of planar posets of height two is #P-complete*, January 1, 2027. Existing companion, https://github.com/blakestone-x/math/blob/379af6ebab81f56ac41f26d2b195f5f13226fffd/Theoretical-Computer-Science/ArenasSchildSubercaseaux-PlanarHeightTwoLinearExtensions-ExactCountingHardness-PendantGadget-20270101/paper.md . Its previously established planar height-two theorem uses a different pendant difference-of-powers gadget and explicitly does not claim N-free hardness. Ordinary planar height-two hardness is not a contribution of this manuscript.

Focused recent searches (including the actual latest ASS revision and Subercaseaux's current publication page) found no exact planar N-free counting classification at these bounds. Broad own-repository searches returned the already-published planar height-two and planar perfect-elimination-ordering results, explicitly distinct. Raw World Research State search over 14,045 records returned only unrelated rectangular power sums and labelled-poset injections, and AIRR over 5,204 records returned one unrelated acyclic orientation constant. Independent root mathematical cold audit passed, including exact interpolation residue, local normalization, both planarity/N-free constructions and height/degree accounting. Exact diagnostic: `PlanarNFreeExactAmplificationChecks.py` (4879 bytes), replay output: `PASS 36 exact normalized count comparisons; N-free, height/degree, bipartite and girth checks`. An independent reviewer directly downloaded the Hunt–Marathe–Radhakrishnan–Stearns primary PDF and examined Figs.3.6–3.8 (printed pp.13–14): the Fig.3.6 connector terminals have degree one, its internal element nodes degree two, Fig.3.7 terminals degree two and internal c,g,k degree three, and the Fig.3.8 three-way identifications yield degree at most three; the parsimonious Corollary 3.11 applies. The degree-three input restriction for Part 2 was independently reconstructed from the actual figures.
