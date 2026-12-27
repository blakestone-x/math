# A bridge obstruction to the generalized Erdős distance conjecture

Independently internally audited mathematical result. Not a priority or external acceptance claim.

## Primary source and precise scope

S. Dewar, N. Frankl, D. Mansfield, A. Nixon, J. Passant and A. Warren, *Generalised Erdős distance theory on graphs*, arXiv:2505.06590, https://arxiv.org/abs/2505.06590 and direct current HTML https://arxiv.org/html/2505.06590. Section 6.4, Conjecture 6.6 (HTML lines 1301–1305 on the current source), proposes a lower bound by a positive graph-dependent constant times |P|^{|V|-1} for the image of P^V under the graph distance measurement map, for every fixed connected graph of minimum degree 2 and every finite planar point set P. Its equation (1), lines 69–72, uses the vector of squared Euclidean edge lengths indexed by the edges of the fixed graph. Thus coordinates are ordered by edge label, and the source domain is all vertex assignments P^V, not merely injective placements. The same conclusion for unsquared distances is equivalent by coordinatewise square root.

Conjecture 6.5 immediately preceding imposes different hypotheses (one degree of freedom and flex-genus at least two). The bridge obstruction below addresses the literal subsequent broader Conjecture 6.6 only; it does not refute Conjecture 6.5. In particular two disjoint rigid triangles connected by a single edge have two relative degrees of freedom. Section 6.4 itself recognizes the logarithmic loss for a dangling edge in a one-degree-of-freedom graph. The point of this note is that a bridge has exactly the same obstruction even when neither endpoint is a leaf.

Prior gates: exact arXiv ID query on current blakestone-x/math before work found no entries. Conventional exact-source queries for Conjecture 6.6, bridge and triangles, and indexed Hexagon/AI-proof archive queries did not find a direct resolution at the time; this is provisional rather than an exhaustive priority guarantee. The only number-theoretic input is classical Landau–Ramanujan: if S(X) counts positive integers at most X representable as the sum of two integer squares, then S(X) is asymptotic to K X/(log X)^{1/2}, with K>0 (Landau 1908). For a direct modern research reference see Moree–te Riele, *Principal forms X²+nY² representing many integers*, p. 1, equation (1), https://pure.mpg.de/rest/items/item_3122284_3/component/file_3122285/content . No new number theory is asserted. The rigid-block lower bound also uses the source's own Corollary 1.8, not a new rigidity theorem.

## Theorem

Let G=(V,E) be a fixed finite connected simple graph with v=|V| and b bridges. For integer m≥2 put P_m={0,...,m−1}², n=m². Write D_G(P)=f_G(P^V) for the set of edge-length-squared vectors. Then
\[
 |D_G(P_m)|=O_G\big(n^{v-1}(\log n)^{-b/2}\big).
\]
Consequently, if b≥1, the proposed lower bound in Conjecture 6.6 cannot hold for this graph even if its minimum degree is arbitrarily large (but fixed). For the simplest example take two vertex-disjoint triangles connected by a single edge; its six vertices have degrees 2 or 3 and its grid count is \(O(n^5/\sqrt{\log n})=o(n^5)\). More generally, two disjoint copies of K_{d+1} joined by one edge give minimum degree exactly d for every fixed d≥2.

Furthermore, if every connected component after deleting all the bridges of G is either a singleton or a graph with at least three vertices generically Euclidean rigid in the plane, the displayed grid order is sharp:
\[
 |D_G(P_m)|=\Theta_G\big(n^{v-1}(\log n)^{-b/2}\big)
 \qquad (m\to\infty).
\]
In particular this applies to all the explicit examples above, and to any tree of fixed planar rigid blocks joined by bridges, including singleton blocks. Bridge-freeness is therefore necessary for the proposed universal lower bound, but no sufficiency of bridge-freeness is claimed.

## Bridge decomposition and upper bound

Delete every bridge. Let H_1,...,H_c be the resulting connected components, with V_i of size v_i. Contraction of these components gives a connected tree: a cycle (including a two-edge parallel cycle) would give an alternate path in G between the endpoints of one of its supposed bridges, using the connected components, contrary to its status. No contracted bridge is a loop for the same reason. Hence c=b+1 and Σ_i v_i=v.

Fix an anchor vertex in each V_i. For a map from V_i to P_m, subtract its anchor position from all its vertex positions. There are at most (2m−1)^{2(v_i−1)} choices for the resulting relative integer coordinate tuple. All squared lengths of internal edges of H_i are determined by that tuple. Thus
\[
 |D_{H_i}(P_m)|\le (2m-1)^{2(v_i-1)} .
\]
When v_i=1 the internal edge vector is empty and its image has cardinality 1, as this bound requires.

Every bridge gives a single squared distance, which is zero or a positive sum of two squares at most 2(m−1)². In particular there are at most 1+S(2(m−1)²) possibilities for each bridge coordinate. The internal edge sets of all H_i and the b bridge edges partition the labeled coordinates of D_G(P_m). The realized image is a subset of their Cartesian product. Consequently
\[
 |D_G(P_m)|\le
 \left(\prod_{i=1}^{b+1}|D_{H_i}(P_m)|\right)
 (1+S(2(m-1)^2))^b.
\]
The power of n from the internal factors is Σ_i(v_i−1)=v−b−1, since c=b+1. The classical counting theorem gives the bridge factors \(O(n^b/(\log n)^{b/2})\), with the zero square harmless. Multiplication proves the first assertion. No assertion of independence of bridge distances or internal labels is needed for this upper bound.

The explicit barbell graph is connected and simple, has six vertices and minimum degree exactly two. Its bridge deletion leaves exactly two triangles. On the sequence n=m²→∞ the ratio to n^5 is bounded by a constant times (log n)^{-1/2}, tending to zero. The quantifier over all finite P in the original source is thereby contradicted. It also gives the same negative result if the source is strengthened to require injective placements: the injective image is a subset of this image. The matching lower theorem below is stated only under the source's P^V convention.

## A finite-grid product lower bound and matching order

In fact one can realize all combinations of block labels on a smaller integer grid and sufficiently short bridge labels. Set
\[
 \ell=\lfloor m/(10(b+2))\rfloor,\qquad Q=P_\ell,
\]
and consider m large enough that ℓ≥2. Then
\[
 |D_G(P_m)|\ge
 \left(\prod_{i=1}^{b+1}|D_{H_i}(Q)|\right)
 S((\ell-1)^2)^b.
\]
This holds for arbitrary G regardless of rigidity.

To see it, root the contracted tree at H_1. For every component independently choose an internal length vector in D_{H_i}(Q) and select one representative assignment x_i:V_i→Q. For every nonroot component, its incoming bridge has one endpoint a_i∈V_i, which we designate as the component's anchor; pick any anchor for the root. Translate each representative to its own anchor, so that y_i(w)=x_i(w)−x_i(a_i) is integer, y_i(a_i)=0, and every coordinate of y_i(w) has absolute value at most ℓ−1.

Independently choose a positive sum-of-two-squares integer squared length L_e≤(ℓ−1)² for each bridge e. Choose an integer pair u_e with squared Euclidean norm L_e. Its infinity norm is at most ℓ−1.

Place the root anchor at the central integer point z=(floor((m−1)/2),floor((m−1)/2)), translating all its representative y_1 accordingly. Recursively in the tree, suppose e is the bridge from a previously placed parent endpoint p to its child anchor a_i. Place a_i at the already chosen location of p plus u_e and place every other vertex of V_i with the same anchor translation of y_i. There is never a second prescribed position for a child anchor, because the contracted graph is a tree.

All internal squared lengths are the selected ones, and all bridge squared lengths are L_e. At each descent a child's anchor differs from its parent's anchor by the sum of the latter's internal displacement to the outgoing bridge endpoint and u_e, with infinity norm at most 2(ℓ−1). The tree path has at most b bridges. Thus every placed vertex is within (2b+1)(ℓ−1) in infinity norm of z. The chosen scale guarantees (2b+1)(ℓ−1) < m/4 for all sufficiently large m (indeed (2b+1)/(10(b+2))<1/5), so the translated integer positions all lie in P_m. Different blocks or vertices may coincide; this is allowed by the precise source map P^V. No labels are lost by any such coincidence because internal lengths and prescribed positive bridge lengths are exactly maintained.

Finally two different choices of the internal and bridge labels differ in at least one labeled edge coordinate. Therefore the construction certifies at least the displayed product cardinality, independently of any nonuniqueness of the chosen representative assignments or integer pairs.

Now suppose each H_i is rigid in the plane with v_i≥3 or is a singleton. For the nonsingleton components, use directly Corollary 1.8 of the source (HTML lines 147–153): the image on any finite P in the plane is Ω_{H_i}(|P|^{v_i−1}) when H_i is rigid in the plane and has at least three vertices. In particular this lower bound applies to Q. Singletons satisfy the same numerical bound with constant 1. As ℓ is a fixed positive fraction of m up to a floor, |Q|=Θ_G(n); by Landau–Ramanujan, S((ℓ−1)²)=Θ_G(n/√log n). The product lower bound is consequently Ω_G(n^{v−1}/(log n)^{b/2}), exactly matching the earlier upper bound.

There are no hidden hypotheses on the internal placement shape or on the bridge displacement directions: the source lower bound already counts internal length vectors, and the explicit position construction realizes all the product choices within a common ambient grid. The bound also holds if b=0, in which case the rigidity lower bound is simply the previously known source theorem and the present argument adds no novelty for rigid graphs.

## Conclusions and boundaries

The source's minimum-degree requirement does not rule out the same sum-of-two-squares logarithmic loss already known for a pendant edge. Every fixed bridged graph exhibits at least a half-logarithmic loss per bridge on planar square grids; the loss is exact for bridge components which are rigid blocks or singletons. This is a direct negative answer to literal Conjecture 6.6, while the natural replacement involving bridgeless graphs and the separate one-degree-of-freedom Conjecture 6.5 remain unproved here.

The result is a source-specific consequence of elementary graph decomposition, the classical Landau–Ramanujan counting theorem, and (for the matching lower bound) the original paper's prior rigid-graph distance lower bound. It is not a new statement about the distribution of sums of two squares. No accepted erratum, exhaustive priority, or external endorsement is asserted.
