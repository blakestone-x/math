# Exact metric dimensions in the upper cone of direct products of three complete graphs

## Theorem and source scope

Let \(G=K_a\times K_b\times K_c\) be the **direct** graph product, with \(3\le a,b\le c\). Vertices are triples \((i,j,k)\) and adjacency requires all three coordinates to differ. Since the factor orders are at least three, the graph has diameter two: two distinct vertices are at distance one if they differ in every coordinate, and distance two otherwise (a common neighbor is obtained by choosing each coordinate different from both corresponding values).

Foster-Greenwood and Uhl, *Metric Dimension of a Direct Product of Three Complete Graphs: The Middle Cone Family*, arXiv:2507.16169v1 (22 July 2025), Section 5.1 and Proposition 5.1, define the upper cone by \(2c>ab\) and ask which graphs there can have metric dimension \(2c\) or \(2c-1\). Proposition 5.1 excludes only certain basic landmark systems, not arbitrary resolving sets. We obtain the complete upper-cone answer whenever both smaller factors have order at least four:
\[
 \boxed{a,b\ge4,\ c\ge\lfloor ab/2\rfloor
 \ \Longrightarrow\
 \dim(K_a\times K_b\times K_c)=3c-\lfloor ab/2\rfloor.}
 \tag{A}
\]
In particular throughout the upper cone with \(a,b\ge4\), the metric dimension is strictly larger than \(2c\); the result also includes the boundary \(c=\lfloor ab/2\rfloor\).

For a smaller factor of order three, write the other as \(a\ge3\). We additionally determine
\[
 \boxed{
 \dim(K_a\times K_3\times K_c)=
 \begin{cases}
 2c-1,&c=2a-1\text{ or }2a,\\
 2c,&2a<c\le3a,\\
 3c-3a,&c\ge3a.
 \end{cases}}
 \tag{B}
\]
These formulas agree at their common boundary and concern the upper cone. We do not claim the residual strip \(3a/2<c<2a-1\) with smaller factor three, nor the lower cone. The particular case \(K_3\times K_3\times K_8\) falls under (B), giving 16, but this exact value already has a machine-checked proof in the TruReturing project (credited below).

## 1. Footprints and external cross centers

Let \(W\) be any set of landmarks. For a vertex outside \(W\), its distance vector is determined by the set of landmarks with at least one matching coordinate, called its footprint in the source's Section 2.3. Two unselected vertices are resolved exactly when their footprints differ. Pairs involving a selected landmark are automatic because distance zero to that landmark is unique.

Let \(U_k\subseteq[a]\times[b]\) be the first-two-coordinate cells of landmarks in fiber \(k\) (fixed third coordinate). For a cell \((i,j)\), write \(X_{ij}=\{(i,y):y\in[b]\}\cup\{(x,j):x\in[a]\}\) for its row-column cross. Define the external cross-center set
\[
 Q_k=\{(i,j)\notin U_k:\ U_k\subseteq X_{ij}\}.
 \tag{1}
\]
For distinct fibers \(k,\ell\), an element of \(Q_k\cap Q_\ell\) would make \((i,j,k)\) and \((i,j,\ell)\) nonlandmarks with identical footprints. On all other fibers their first two coordinates are the same and their third coordinates match neither fiber. On fibers \(k,\ell\), all local landmarks are already matched by the common cross. Hence a resolving set must have pairwise disjoint \(Q_k\).

Conversely this disjointness suffices to distinguish nonlandmarks with the same first two coordinates. If \((i,j,k)\) and \((i,j,\ell)\) are unselected, at least one of \(U_k,U_\ell\) has a cell outside \(X_{ij}\), or the center would lie in both sets. That landmark matches one vertex by third coordinate but matches neither first two coordinates of the other vertex, hence distinguishes them.

The external-cross principle also appears in the known TruReturing exact \(K_3\times K_3\times K_8\) proof below. The general packing count and constructions extend it; no priority for this elementary collision mechanism is claimed.

## 2. Universal lower bounds

If a fiber is empty its \(Q_k\) is the entire grid, so there can be at most one empty fiber. For a singleton \(U_k=\{(u,v)\}\), its external centers are exactly the cells in its row or column other than itself, giving \(|Q_k|=a+b-2\).

There cannot be two singleton fibers in a resolving set. If the singleton cells agree, their external-cross sets coincide and are nonempty. If they share a row with distinct columns, choose a third column in that row, giving a common external center, available since \(b\ge3\). For a shared column use the analogous argument since \(a\ge3\). If they differ in both coordinates, an opposite cross corner gives a common external center different from both singleton cells. In every case pairwise disjointness fails.

If a fiber has two landmarks, its \(Q_k\) has size determined as follows:
* If the two cells differ in both coordinates, the only centers covering both are the opposite cross corners, both external. Thus \(|Q_k|=2\).
* If they share a row and have different columns, a center must lie in that row because no one column covers both. Its cells except the two landmarks are external centers, giving \(|Q_k|=b-2\).
* If they share a column, analogously \(|Q_k|=a-2\).

Thus a double has at least one external center, and at least two if \(a,b\ge4\). If there is an empty fiber, every other fiber must have at least three landmarks by disjointness and the singleton/double count; this gives \(|W|\ge3(c-1)\).

If no fiber is empty, let \(u\in\{0,1\}\) count singleton fibers and \(v\) count double fibers. Remaining fibers use at least three landmarks, so
\[
 |W|\ge3c-2u-v.
\tag{2}
\]
For \(a,b\ge4\), packing the external centers gives \(2v+(a+b-2)u\le ab\). As \(a+b-2\ge6\ge4\), we obtain \(2(2u+v)\le ab\), hence \(2u+v\le\lfloor ab/2\rfloor\). The empty-fiber alternative also has \(3(c-1)\ge3c-\lfloor ab/2\rfloor\). Thus for any resolving set,
\[
 |W|\ge3c-\lfloor ab/2\rfloor \quad (a,b\ge4).
\tag{3}
\]

For \(b=3,a\ge3\), packing instead gives \(v+(a+1)u\le3a\), so \(2u+v\le3a\), and including the empty-fiber case yields
\[
 |W|\ge3c-3a .
\tag{4}
\]
We also have \(|W|\ge2c-1\) by at most one singleton and no empty fiber, or by \(3(c-1)\ge2c-1\) if an empty fiber exists. The general \(2c-1\) bound is already in earlier Foster-Greenwood–Uhl work; the present proof recovers it. If \(b=3,c>2a\), a hypothetical resolving set of size at most \(2c-1\) has no empty fiber because \(3(c-1)>2c-1\) for \(c>2\). It must have exactly one singleton and \(c-1\) doubles, since otherwise the total exceeds \(2c-1\). Packing their centers gives \((a+1)+(c-1)\le3a\), or \(c\le2a\), contradiction. Thus \(|W|\ge2c\) for \(c>2a\).

These bounds hold for arbitrary resolving sets, not merely basic landmark systems excluded in the source's Proposition 5.1.

## 3. Full construction for \(a,b\ge4\)

Set \(s=\lfloor ab/2\rfloor\), and suppose \(c\ge s\). We first pair grid cells into \(s\) cross-center pairs. Their rows and columns differ, they cover the entire grid except possibly one cell, and their pairs of opposite (swapped) corners also cover the entire grid except possibly one cell. The latter requirement is important for resolving pairs with different first-two coordinates. Number rows and columns from zero for this construction.

* If \(a\) is even, pair rows \(0,1\), \(2,3\), and so forth. In each pair \(i,i+1\) use every column \(j\) in the pair \(((i,j),(i+1,j+1\bmod b))\). All pairs and their swapped corners \((i,j+1\bmod b),(i+1,j)\) cover that two-row rectangle exactly once.
* If \(b\) is even, use the symmetric construction on column pairs.
* If both are odd, use the row-pair construction on the initial \(a-3\) rows and all columns. In the remaining three rows, use column pairs on the initial \(b-3\) columns, cyclically shifting the row coordinate within the three rows; again both the pairs and swapped corners cover each rectangle once. In the final \(3\times3\) square, in relative coordinates \(0,1,2\), take four pairs
\[
 ((0,0),(1,1)),\quad ((0,1),(1,2)),\quad
 ((0,2),(2,0)),\quad ((1,0),(2,2)).
\]
Their centers cover all cells except \((2,1)\). Their swapped-corner pairs are
\(((0,1),(1,0)),((0,2),(1,1)),((0,0),(2,2)),((1,2),(2,0))\),
also covering all cells except \((2,1)\). The combined rectangles thus give precisely \(s\) disjoint center pairs with the required opposite-corner property.

Assign each center pair \(((i,j),(i',j'))\) to its own third-coordinate fiber. Put its two landmarks at \((i,j'),(i',j)\). By Section 2 its external centers are exactly the prescribed pair. They are pairwise disjoint across the double fibers, and the actual landmark cells cover each grid cell once, except possibly one omitted cell.

In every remaining \(c-s\) fiber put three landmarks in distinct rows and columns, for instance at \((0,0),(1,1),(2,2)\). No row-column cross covers such a triple, since a row and column each contribute at most one of its points. Thus the triple fibers have empty external-center sets. All \(Q_k\) are pairwise disjoint, resolving every pair of nonlandmarks having the same first two coordinates. The count is \(2s+3(c-s)=3c-s\).

For any pair \((i,j,k),(i',j',\ell)\) of nonlandmarks with \((i,j)\ne(i',j')\), their crosses have at least six cells in their symmetric difference:
* For the same row but different columns, exactly \(2(a-1)\).
* For the same column but different rows, exactly \(2(b-1)\).
* If both differ, exactly \(2(a-2)+2(b-2)+2=2(a+b-3)\). These are the cells in the two different rows except the two selected columns, the cells in the two different columns except the two selected rows, and the two distinct centers themselves.

Across the double fibers every cell of the symmetric difference appears as a landmark except possibly one. Discard the at most two double fibers whose third coordinates equal \(k\) or \(\ell\); they remove at most four actual cells. At least \(6-1-4\ge1\) cell of the symmetric difference remains represented in another double fiber. Its third coordinate matches neither vertex, and its first-two coordinates put it in exactly one cross. It therefore distinguishes the pair. This proves all pairs are resolved, with no restriction on whether \(k,\ell\) equal triple or double fibers. Together with (3) it proves (A).

## 4. Smaller factor three: stated ranges

Use a grid with \(a\ge3\) rows and three columns numbered \(0,1,2\). A horizontal complement double centered at \((i,j)\) means the two cells in row \(i\) with columns other than \(j\), both landmarks in a single fiber. Its unique external center is \((i,j)\). Distinct centers therefore give disjoint external-center sets.

Call a row strong if it has complement doubles centered at both column 1 and column 2, each in its own distinct fiber. These designated doubles contain respectively columns \(\{0,2\}\) and \(\{0,1\}\); there can be other doubles too. Two separation facts will be used.

(i) For vertices having different rows, if one row is strong, its vertex matches every landmark of both designated doubles. The other vertex has a different row, so its column cannot cover both cells in either double. To match them all it would have to have third coordinate equal to both different fibers, impossible. Thus such pairs are resolved.

(ii) For vertices having the same row but different columns, choose another strong row (possible if at least two rows are strong). On the two designated doubles of that other row, neither vertex matches by its first coordinate. If one column is 0, its vertex matches the col0 landmark of both doubles. The other-column vertex could match both such landmarks only by matching both fibers, impossible. If the columns are 1 and 2, name the two doubles \(D_1\) centered at col1 (landmarks col0,col2), and \(D_2\) centered at col2 (landmarks col0,col1). To have equal footprints, the col1 vertex must cover the col2 landmark in \(D_1\) by its third coordinate, so that coordinate is the index of \(D_1\); likewise the col2 vertex must have third coordinate the index of \(D_2\) to match the col1 landmark there. But then the col1 vertex matches the col0 landmark in \(D_1\) by third coordinate, while the col2 vertex does not, contradiction. Hence these pairs are resolved as well.

### 4.1. The cases \(c=2a-1\) and \(c=2a\)

In one fiber select the singleton \((0,0)\). For each other row \(i=1,\ldots,a-1\) select both complement doubles centered at \((i,1)\) and \((i,2)\), one per separate fiber. This uses \(1+2(a-1)=2a-1\) fibers; there are at least two strong rows since \(a\ge3\). The double centers are outside the singleton's row and column, thus disjoint from its external-center set, and are mutually distinct. For \(c=2a\), append the row-0 complement double centered at \((0,0)\) in a new fiber. Its center equals the singleton cell, which is not an external center of the singleton, and is distinct from the other centers. Thus all external centers are disjoint.

Every pair with the same first two coordinates is resolved by Section 1. Different rows include at least one strong row because only row 0 is possibly nonstrong; apply (i). Same row and different columns is resolved by (ii). The count is \(1+2(c-1)=2c-1\), giving equality with the lower bound.

### 4.2. The cases \(2a<c\le3a\)

Start with the \(2a\) complement doubles centered at columns 1 and 2 in every row, one per fiber. Add \(c-2a\) further doubles centered at column 0 in distinct rows. Every row is strong and all \(c\) centers distinct. The same arguments (i), (ii) and the disjoint-center condition resolve every pair. Landmark count \(2c\) is optimal by Section 2.

### 4.3. The cases \(c\ge3a\)

Use all \(3a\) complement doubles, one per distinct grid cell as center. In each remaining fiber select any triple of cells in distinct rows and columns; its external-center set is empty. All rows remain strong. Thus the same separation arguments apply even to vertices in the new triple fibers. The count is \(2(3a)+3(c-3a)=3c-3a\), optimal by (4). This completes (B).

## 5. Prior scope and exact checks

Primary sources:

* B. Foster-Greenwood and C. Uhl, *Metric Dimension of a Direct Product of Three Complete Graphs: The Middle Cone Family*, arXiv:2507.16169v1 (2025), Section 2.3 footprint formulation, Section 5.1 upper cone definition and open question, Proposition 5.1 basic-landmark-system result, Example 5.2 bounds 15–16 for \(K(3,3,8)\). Their earlier EJC 31(2) (2024), paper P2.13, DOI:10.37236/12399, provides diagonal results and the general lower bound \(2c-1\).
* TruReturing, *Metric dimension of the direct product \(K_3\times K_3\times K_8\)*, Lean theorem D5/S3/Combinatorics/Graph/Distances/K338MetricDimension.metric_dimension_eq_sixteen, release b8e7ee0a1ad2, https://www.trureturing.org/research/foster-greenwood-uhl-2025-k338-metric-dimension/ . It proves exact value 16 and uses the external cross-center obstruction for two fibers. We credit that exact case and related argument as prior; (B) is a broader family theorem, not a first proof of \(3,3,8\). This manuscript itself is not a Lean proof.
* Gledel–Jäger and related recent AI results concern the Cartesian graph product with a different metric counting coordinate disagreements, not the direct product addressed here.

Direct WRS registry (12,447 works) exact source 2507.16169, title “metric dimension direct product three complete upper cone”, author phrase “Foster Greenwood Uhl metric dimension product complete”, and full-text queries “metric dimension direct product three complete upper cone”, “cross center fiber metric dimension” all returned zero matches on December 25, 2026. Indexed literature searches identified the above TruReturing exact case, original middle-cone work, prior diagonal work, and unrelated Cartesian product results; no matching general formula (A) or (B) was found. This search is provisional, not confirmation of priority.

An accompanying exact construction checker computes bitset footprints for every nonlandmark, asserts injectivity, and verifies the exact landmark count: 190 constructions, comprising all \(4\le a,b\le8\) with \(c=\lfloor ab/2\rfloor,\lfloor ab/2\rfloor+1,\lfloor ab/2\rfloor+2\), and all \(3\le a\le12\) in the smaller-factor-three ranges from \(c=2a-1\) through \(3a+2\). All pass. This checks the finite constructions and every pair via footprint uniqueness; the lower bounds follow from Section 2.

For the full upper cone with both smaller factors at least four the source's question is answered negatively and the exact optimal value is stronger than merely excluding \(2c\) and \(2c-1\). No claim is made for the residual min-factor-three upper strip or lower cone. No external peer review of this family theorem is claimed.
