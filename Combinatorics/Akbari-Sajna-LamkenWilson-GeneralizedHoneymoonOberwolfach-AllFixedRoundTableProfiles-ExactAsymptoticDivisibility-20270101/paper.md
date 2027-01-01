# All fixed round-table profiles in the generalized honeymoon Oberwolfach problem

## Exact asymptotic divisibility criterion via colored digraph designs

**Abstract.** Fix any nonempty finite list \(m_1,\ldots,m_t\ge2\), and put \(m=\sum_i m_i\). For every sufficiently large number \(n\) of couples, the generalized honeymoon Oberwolfach problem with \(n-m\) two-person tables and round tables of sizes \(2m_1,\ldots,2m_t\) is solvable if and only if \(m\mid2n(n-1)\). This resolves the sufficiently-large-idle-population versions of Akbari's 2026 Problems 1 and 2 and extends them to arbitrary fixed profiles on all admissible residue classes. We use the known HOP contraction of spouses and the classical Lamken–Wilson colored directed decomposition theorem, calculating its two exact divisibility indices. The number of evenings is exactly \(2n(n-1)/m\). The threshold may depend on the entire fixed round-table profile. We do not assert sufficiency for every finite \(n\), nor for profiles growing with \(n\).

## 1. Problem and theorem

Let the participants be \((v,0),(v,1)\) for \(v\in[n]\), with these two participants spouses. Let \(s=n-m\ge0\). At each evening all participants sit at \(s\) two-person tables and the specified \(t\) circular tables, everybody beside their spouse. Across all evenings each unordered pair of people who are not spouses must sit beside one another exactly once. At a two-person table there is no nonspouse adjacency. At a circular table of size \(2m_i\ge4\), each person has exactly one nonspouse neighbor and their spouse as the other neighbor.

Akbari [A], §3, gives the necessary condition
\[
m\mid2n(n-1), \tag{1}
\]
since an evening uses exactly \(m\) nonspouse edges and there are \(4{n\choose2}=2n(n-1)\) such edges. Her actual §7 Problems 1 and 2 ask whether (1) is sufficient, respectively for all two-round-table profiles and for all profiles with \(m\le10\). Her Theorem 1.1 gives certain congruence classes for two round tables; Theorem 1.2 gives odd \(n\) and the stricter congruence \(2m\mid n(n-1)\) when \(m\le10\). The companion [A2] establishes full sufficiency for one round table at all \(n\) satisfying (1).

**Theorem 1.** For every fixed list of integers \(m_1,\ldots,m_t\ge2\), with \(t\ge1\), there exists \(N=N(m_1,\ldots,m_t)\) such that for every \(n\ge N\) the specified HOP instance with \(n-m\) two-person tables has a solution exactly when (1) holds. Every solution has exactly
\[
L=2n(n-1)/m \tag{2}
\]
evenings.

Necessity and (2) are already in [A]. Sufficiency, which includes all even and odd admissible sufficiently large \(n\), follows below. In particular, since there are only finitely many unordered integer lists of sum at most any fixed \(M\), we can choose one threshold \(N_M\) valid simultaneously for all such lists. This yields a single threshold for all cases in Problem 2; for Problem 1 the threshold can depend on its two table sizes.

## 2. A three-color directed encoding

Let \(D_n\) be the loopless directed graph on couple indices \([n]\) having one arc of each of three colors \(00,11,01\) on every ordered pair of distinct indices. Encode an unordered physical nonspouse edge \(\{(u,a),(v,b)\}\) as follows:

- if \(a=b=0\), use both arcs \(u\to v,v\to u\) of color \(00\);
- if \(a=b=1\), use both arcs of color \(11\);
- if \(a\ne b\), use one color-\(01\) arc, from the couple with endpoint label 0 to the couple with endpoint label 1.

The arc bundles corresponding to different physical edges are disjoint and partition all arcs of \(D_n\). Same-label edges are doubled because a template will always contain both reverse arcs of such an edge, so an arc decomposition into our templates preserves the physical edge bundles exactly.

This is the known Akbari and Jerade–Lepine–Šajna HOP-colored contraction (two undirected colors, one directed color), with each undirected edge replaced by opposite arcs to fit the Lamken–Wilson theorem. We give the direct interpretation, not claim a new contraction theorem.

Form a fixed template on \(m\) abstract couple indices whose underlying undirected multigraph \(F\) is the disjoint union of cycles \(C_{m_1},\ldots,C_{m_t}\). A length-two cycle has two parallel edges on two distinct vertices; no loops are used. Orient each cycle cyclically (for a two-cycle take one arc each way). At each abstract couple \(v\), choose a bit \(\epsilon_v\in\{0,1\}\). Assign its outgoing half-edge to port \(\epsilon_v\) and its incoming half-edge to port \(1-\epsilon_v\). An abstract cycle edge is now one physical edge between its endpoint ports. Encode these physical edges by the preceding rule, forgetting the auxiliary cycle orientations and keeping only the resulting three-colored digraph \(G_\epsilon\).

Let \(\mathcal G\) be this finite family, with duplicate isomorphism types optionally removed. Each member is a simple edge-colored digraph in the relevant sense: there are no loops and no repeated arc of the same color on an ordered pair. For cycles of length \(\ge3\) their underlying edges have distinct unordered pairs. For a two-cycle, the two physical edges have disjoint ports at each couple. They therefore either connect equal labels (one 00 and one 11) or connect opposite labels (one 01 arc each way). Thus even for a two-cycle no same-color ordered arc is repeated.

Any copy of a member in \(D_n\), preserving colors and directions, lifts back to physical nonspouse edges on \(m\) distinct couples. Each used couple has exactly one such edge at each port. Adding the spouse edge makes an alternating 2-regular graph: a cycle of \(F\) of length \(m_i\ge3\) becomes one circular cycle of length \(2m_i\), by replacing each abstract vertex by its spouse edge. A double edge \(C_2\) becomes a four-cycle with two spouse and two nonspouse edges. Each unused couple sits at one of the \(s=n-m\) two-person tables.

Consequently any \(\mathcal G\)-decomposition of \(D_n\) gives a HOP solution. A physical nonspouse edge corresponds to either a unique 01 arc or a symmetric pair of arcs of another color. The latter pair belongs to a single copy, since every template uses symmetric-color arcs in pairs. Each physical edge is therefore used exactly once, and all couples sit beside their spouses every evening. No coordination of different copies in an evening is required: each single copy is one evening, with all other couples sitting at two-person tables.

## 3. Classical colored directed decomposition theorem

We use the Lamken–Wilson theorem [LW, Theorem 1.2] for a fixed finite admissible family of simple edge-colored digraphs on a common color palette of size \(r\), and the complete directed graph having one arc per color per ordered pair of distinct vertices. Here is its standard formulation, also explicitly given in [CKZZ, Theorem 3.1 and preceding definitions].

For a template \(G\), let \(\mu(G)\in\mathbb Z^r\) be its vector of directed edge counts by color. For a vertex \(v\) of \(G\), let \(\tau(v,G)\in\mathbb Z^{2r}\) be its vector of indegrees and outdegrees by color. Define \(\beta\) as the gcd of the positive integers \(b\) for which \(b\mathbf 1_r\) is a nonnegative integral combination of template edge vectors. Define \(\alpha\) as the gcd of the analogous positive integers \(a\) for which \(a\mathbf 1_{2r}\) is a nonnegative integral combination of template vertex degree vectors. Admissibility asks for the all-ones edge vector to be in the nonnegative rational cone of the template edge vectors (one may discard useless templates; our family even admits a strictly positive combination).

The theorem says there is a threshold depending only on the fixed family such that a decomposition exists at every sufficiently large \(n\) with
\[
\alpha\mid n-1,\qquad\beta\mid n(n-1). \tag{3}
\]
We compute \(\alpha,\beta\) exactly for \(\mathcal G\), using repetitions of vectors only in these numerical combinations, not asserting existence of a design until applying the theorem.

## 4. Exact edge index and admissibility

Every used port label occurs once at each of the \(m\) active couples. If \(e_{00},e_{11},e_{01}\) count physical edges by endpoint label type, then
\[
2e_{00}+e_{01}=m=2e_{11}+e_{01}.
\]
Write \(h=e_{00}=e_{11}\). The directed color count is
\[
\mu(G_\epsilon)=(2h,2h,m-2h). \tag{4}
\]

The possible \(h\) include every integer between 0 and
\[
H=\sum_{i=1}^t\lfloor m_i/2\rfloor.
\tag{5}
\]
Indeed, within a cycle of length \(\ell\) first choose all bits 0. Every edge connects port 0 of its tail to port 1 of its head, so \(h=0\). Flip the bits at \(j\) pairwise nonadjacent vertices, for any \(0\le j\le\lfloor\ell/2\rfloor\). At each flipped vertex the incoming edge becomes 00 and the outgoing edge becomes 11. Distinct flipped vertices modify disjoint cycle edges; this also holds for a two-cycle, where at most one is flipped. Other edges retain mixed labels. This cycle contributes exactly \(j\) to \(h\). Choosing the cycles independently supplies every integer in (5). Conversely, within any cycle the two equal-label edge counts are equal, by counting its ports of each label, so each contributes at most \(\lfloor\ell/2\rfloor\) to \(h\). Hence (5) is precisely the interval of possibilities.

Admissibility follows by averaging all \(2^m\) bit assignments uniformly. At each cycle edge the distinct endpoint bits are independent fair bits, so each equal-label type has probability \(1/4\) and the mixed type probability \(1/2\), even for a two-cycle. The expected vector (4) is \((m/2,m/2,m/2)\). Scaling the average by \(2/m\) gives a positive rational combination equaling \(\mathbf1_3\). After combining duplicate isomorphism types all coefficients remain positive.

Now let \(b>0\) be an integer. A combination of \(K\) template vectors gives
\[
(b,b,b)\quad\Longleftrightarrow\quad
2\sum_{j=1}^K h_j=b,\qquad mK=2b. \tag{6}
\]
Thus \(b\) must be even and \(m\mid2b\).

Conversely, suppose \(b\) is positive even with \(m\mid2b\), and put \(K=2b/m\). Each cycle length is at least 2, and \(\lfloor\ell/2\rfloor\ge\ell/3\), hence \(H\ge m/3\ge m/4\). The integer target \(b/2=Km/4\) lies in \([0,KH]\). Every integer in this interval is the sum of \(K\) integers \(h_j\in[0,H]\): take the appropriate number of \(H\)'s, at most one nonzero remainder and otherwise zeros (including the all-\(H\) endpoint). Realize each \(h_j\) by the preceding bit construction. These vectors satisfy (6). Thus the positive diagonal integers in the edge monoid are exactly
\[
\{b\in\mathbb Z_{>0}:2\mid b,\ m\mid2b\},
\]
so
\[
\boxed{\ \beta=\operatorname{lcm}\!\left(2,\frac{m}{\gcd(m,2)}\right).\ } \tag{7}
\]

## 5. Degree index and conclusion

Order the degree coordinates by indegree and outdegree of 00, then 11, then 01.

First, in the all-zero-bit assignment every vertex has one incoming and one outgoing mixed-label arc, so its degree vector is
\[
u=(0,0,0,0,1,1).
\]
Second, choose any abstract vertex and flip only its bit. At this vertex one physical edge now has both ports 0 and the other both ports 1. Each becomes opposite arcs of its respective color. Its degree vector is
\[
v=(1,1,1,1,0,0).
\]
This also holds for a two-cycle. Since \(u+v=\mathbf1_6\) is a nonnegative integral combination,
\[
\boxed{\ \alpha=1.\ } \tag{8}
\]

All templates have positive size, are fixed independently of \(n\), are simple in the colored directed sense, and form an admissible family. The theorem applies. The first divisibility in (3) is automatic; by (7) and the evenness of \(n(n-1)\), the second divisibility in (3) is exactly \(m\mid2n(n-1)\). Thus the decomposition exists for every sufficiently large \(n\) satisfying (1). Lifting each template copy to one evening as in §2 proves sufficiency. The number of evenings is (2) by the direct count. \(\square\)

The arithmetic in (7)–(8) depends only on the total \(m\), whereas the unspecified existence threshold from the classical theorem may depend on the profile. There are no further asymptotic congruence obstructions. This separates the fixed-round-table asymptotic problem from the finitely many small orders for each profile and the genuinely different growing-table and spanning versions.

## 6. Sources and exact scope

[A] Masoomeh Akbari, *On the Generalized Honeymoon Oberwolfach Problem*, [arXiv:2603.05736v1, March 2026](https://arxiv.org/html/2603.05736v1). Actual §1 gives Theorems 1.1–1.2, §3 gives necessary congruence (1), Definitions 3.1–3.2 give the HOP coloring/orientation and Theorem 3.3 gives the contraction equivalence. Actual §7 Problems 1–2 explicitly ask sufficiency of (1), without an asymptotic qualifier. Our theorem answers their sufficiently-large-\(n\) regime for fixed round-table sizes, not their complete finite-order statements.

[A2] Masoomeh Akbari, *A complete solution to the generalized honeymoon Oberwolfach problem with one round table*, [arXiv:2607.01130v1, July 2026](https://arxiv.org/html/2607.01130v1). The single-round-table case is already fully resolved and is not claimed as new. The contribution is the uniform fixed-profile asymptotic theorem for any number of round tables, particularly multiple distinct sizes.

[LW] Esther R. Lamken and Richard M. Wilson, *Decompositions of Edge-Colored Complete Graphs*, J. Combin. Theory Ser. A **89** (2000), 149–200, [DOI 10.1006/jcta.1999.3005](https://www.sciencedirect.com/science/article/pii/S0097316599930054), Theorem 1.2. The entire asymptotic decomposition theorem is classical and provides the only large-order existence input. The actual publisher abstract identifies the theorem and its degree/edge-count arithmetic. An accessible exact formulation including both monoids and both congruences is [CKZZ].

[CKZZ] Yeow Meng Chee, Han Mao Kiah, Hui Zhang and Xiande Zhang, *Optimal Codes in the Enomoto–Katona Space*, Combinatorics, Probability and Computing **24** (2015), 382–406, [DOI 10.1017/S0963548314000509](https://doi.org/10.1017/S0963548314000509), [actual author PDF](https://ymchee66.github.io/home/PDF/enomotokatonajournal.pdf), §3 pp.389–390, Theorem 3.1 explicitly states [LW, Theorem 1.2] with the definitions of \(\alpha,\beta\) used here. Their definitions and adjacent examples allow opposite arcs of a color; the templates here never repeat an arc of one color on a fixed ordered pair.

Current targeted searches for generalized HOP, fixed round tables, asymptotic general profiles and Lamken–Wilson in this context returned Akbari's original and one-table papers, the preceding HOP contraction literature and classical graph-design existence theorems, but no matching theorem for arbitrary fixed profiles. Broad own-repository author and problem searches did not locate a prior theorem. Raw WRS (14,045 records), AIRR (5,212 records), native LeftToSolve and broad own-repository searches located no matching theorem. Independent internal cold reconstruction checked the arc encoding including double edges, both exact monoids, and the final arithmetic; no mathematical gap was identified.
