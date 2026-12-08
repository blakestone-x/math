# Six frequent roots: empty shoulders in the split dyadic quartic case

**Reduction.** Consider the split dyadic quartic case for a hypothetical 17-point counterexample to Erdős–Pach #132: the metric is split at a place with completion unramified of degree four over \(\mathbb Q_2\), and the independently normalized split root palette consists of exactly six actual squared colors, all frequent, with the diameter deeper. Then no minimum-root-degree pivot can have an empty exclusive shoulder. Together with the [positive-shoulder reduction](rare-distance-f16-six-frequent-positive-shoulders-17.md), this rules out this exact six-frequent-root case. It does not address seven actual root colors.

## 1. Reduction to an inside axis

Use the [previous split normalization](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). Project to two split coordinates \(U,V\), independently translate and divide by powers of the uniformizer \(\pi\), so both are integral on the set and nonconstant modulo \(\pi\). For any pair, its normalized squared color is a common nonzero scalar times its original squared distance, and equals the product of its two coordinate differences. A root pair differs in both digits; it has product valuation zero, and its root norm residue is the product of the two digit differences in \(\mathbb F_{16}\). Other pairs have positive product valuation and are deeper. The products on distinct points are nonzero, so their two coordinate differences are nonzero even if one or both reduce to zero; use \(v(0)=+\infty\) for the ultrametric inequality.

The [core bounds](../Erdos-132-grid/rare-distance-core-exclusions.md) give eight colors, exactly one rare (the diameter, of multiplicity at least four), and seven frequent of multiplicity at least 18. Thus the deeper palette is the diameter together with one frequent color, and there are \(108\le R\le114\) root pairs. Each row or column uses only the two deeper lengths and has at most five points by the planar two-distance bound. Let \(t\) be the minimum root degree; \(t\le \lfloor2R/17\rfloor\le13\). If one exclusive shoulder of a minimizing pivot is empty, the union of its two axes is a single axis, with \(I=17-t\le5\) points. Therefore \((I,t)=(5,12)\) or \((4,13)\). Call these \(I\) points inside and the other \(t\) points outside.

All inside–outside pairs are root: there is no root pair within the inside axis, each inside point has at most \(t\) possible outside root neighbors, and its root degree is at least \(t\). Every outside point then has at least \(t-I\) root neighbors within the outside set, so every row or column contains at most \(I\) outside points. No outside point shares either digit with any inside point.

Within the inside axis the squared palette has two distinct values; a four-point subset suffices for the [Gram mask theorem](four-point-two-color-ratios-17.md). The squared ratio 2 forces a square; adjacent side vectors would put \(i\) in the metric field and hence in this split completion. The ratio \(2+\sqrt3\) requires \(\sqrt3\) in the same completion. Both are impossible in an unramified dyadic field: either square root reduces to 1, so both \(v(s-1),v(s+1)\ge1\), whereas their product \(s^2-1\) has valuation one. The remaining possibilities are 3 and \(T=(3+\sqrt5)/2\), both local units: 3 is odd, and \(T\) and its inverse are integral, satisfying \(X^2-3X+1\).

Consequently both deeper colors have the same normalized product valuation \(k\ge1\). If a digit site contains two points \(P,Q\) and another site on the same row contains \(S\), the products for \(P S,Q S\) both have valuation \(k\), and their column differences are units. Their row-coordinate differences thus both have valuation \(k\), and the ultrametric inequality makes the row difference on \(P Q\) of valuation at least \(k\). Its column difference also has positive valuation, contradiction. The column version is identical. Every nonsingleton site is therefore isolated in both axes. The inside is either one site or consists solely of singleton sites.

## 2. Exact small shapes

The [small shape checker](verify_f16_two_deep_shapes_17.js) exhausts the 64 labeled four-vertex masks, testing the doubled Gram determinant at each of 3 and \(T\), using the exact quotient \(T^2=3T-1\). It also enumerates all 1,024 five-vertex masks and retains just those whose four-vertex restrictions pass.

- For ratio 3, the long-edge graph on four vertices is a single edge or a triangle. The two masks are the unit-side \(60^\circ\) rhombus (one long diagonal) and an equilateral triangle of side \(\sqrt3\) together with its center, respectively. These geometries realize the labeled squared matrices, which determine the shape up to congruence. The only surviving five-vertex mask type is a long triangle plus two isolated vertices. Both isolated vertices would be equidistant from that same noncollinear triple and hence would be its unique circumcenter. Thus five points with this ratio are impossible.
- For ratio \(T\), the long graph on four vertices is the four-vertex path, the long graph of a regular pentagon with one vertex missing. The only surviving five-vertex graph is a five-cycle, the long graph of a regular pentagon. After normalizing the short length to one, the pentagonal diagonal has squared length \(T\). For example the diagonal/side ratio is \(1+2\cos(2\pi/5)=(1+\sqrt5)/2\), by the fifth-root equation, and its square is \(T\). These equal labeled squared matrices again establish congruence. In particular a four-point subpentagon has exactly three long edges, and the full pentagon has five.

These mask counts are necessary tests; the impossible five-point ratio-three masks are discharged geometrically, rather than treated as actual configurations.

## 3. Inside singleton sites

Swap axes so the inside lies in the digit column \(V=0\). Write \(J\) for the \(I\) inside row digits. Every outside site \((x,y)\) has \(y\ne0\), and its cross residues are \(y(x+J)\), contained in the active root norm palette \(\mathcal R\) of size at most six.

**The ratio-three case.** Here \(I=4\). In the \(U\) coordinate translate an inside point to zero. In \(V\) subtract that point's coordinate and divide by \(\pi^k\); all pair differences in \(V\) have valuation exactly \(k\), because all four \(U\) digits differ. After reducing there is one common nonzero product residue \(\lambda\) for every inside pair, since the two squared colors differ by the unit 3 reducing to 1. Relative to the inside point at the origin, the other digits are \((u,\lambda/u)\). Thus two distinct nonzero \(U\) digits \(u,v\) satisfy
\[
    (u+v)(\lambda/u+\lambda/v)=\lambda,
    \qquad (u/v)^2+(u/v)+1=0.
\]
The four \(U\) digits form an affine \(\mathbb F_4\)-line. Each image \(y(x+J)\) is also such a line. Two distinct affine lines in the affine plane over \(\mathbb F_4\) intersect in at most one point, and their union would need at least seven residues. Hence all outside image lines coincide. Their common direction forces \(y\) into one multiplicative coset of \(\mathbb F_4^\times\), at most three column digits. Each such column holds at most four outside points by Section 1, less than the 13 outside points required.

**The pentagonal case.** The \(I\) inside points are a regular pentagon or a subpentagon. In an oriented complex identification of the metric plane they are \(b+a\zeta^j\) for a primitive fifth root \(\zeta\), with five or four consecutive indices. The quotient of two successive oriented side differences is \(\zeta\) (or its inverse in the opposite orientation), so it belongs to the quadratic metric field. This holds also for a subpentagon, which contains three consecutive vertices. Therefore the split \(U\) projection sends the model to an affine image of a full set or four members of the fifth roots in the completion. The projected fifth roots have distinct residues: an order-five root cannot reduce to 1 since it is a zero of \(X^4+X^3+X^2+X+1\), which is a unit at 1. Since the \(U\) digits vary inside, the \(U\)-multiplier of the projected template has valuation zero: its pair differences are all unit template differences times this multiplier. The projected center is then integral as well. Thus \(J\) consists of five or four points of the same affine norm circle \(b+a\mu_5\) in \(\mathbb F_{16}\), viewed as a two-dimensional vector space over \(\mathbb F_4\), where \(\mu_5\) is the kernel of the norm from \(\mathbb F_{16}^{\times}\) to \(\mathbb F_4^{\times}\). Letters \(a,b\) here denote residue values.

Distinct affine norm circles have at most two points in common. Write the circle with center \(b\) and nonzero radius as \(N(w-b)=c\), for the quadratic norm \(N(w)=w w^4\). If the centers differ, subtracting the two equations imposes a nonzero affine linear equation over \(\mathbb F_4\), since \(u\mapsto d^4u+du^4\) is nonzero for \(d\ne0\) (put \(u/d\notin\mathbb F_4\)); restricting the norm equation to its line gives a genuine quadratic with nonzero leading coefficient \(N(e)\) for nonzero line direction \(e\). If the centers agree, distinct radii are disjoint.

If \(I=5\), all image circles \(y(x+J)\) coincide because two distinct ones would need at least eight palette residues. If \(I=4\) and two distinct image 4-subsets of the same circle occur, they fill that circle; no other image circle can occur because a distinct-circle 4-subset and that full circle would need at least seven residues. The remaining \(I=4\) possibility has at most one selected 4-subset per circle. Two different selected 4-subsets intersect in at most two points; if the palette has size six, their two-point complements must be disjoint, so there are at most three subsets (for a smaller palette there is at most one). A fixed image 4-subset comes from at most one outside site: an affine multiplier and translation carrying this subset to itself fixes the full circle by the just-proved intersection bound. It fixes its center and its missing point; the latter is not the center, so the multiplier is one and the map is the identity. With at most three sites of population at most four, 13 outside points cannot occur.

It remains to discharge the branch with one common image circle and all its five residues active, which holds automatically for \(I=5\) and for \(I=4\) when two distinct omissions occur. The common center \(z=y(x+b)\) forces \(x=b+z/y\). The common norm radius forces \(y/y'\in\mu_5\) between outside sites. If \(y=y'\), then also \(x=x'\), giving no outside root pair. Otherwise the outside product is
\[
       (x+x')(y+y')=z\,(y/y'+y'/y).
\]
For each of the four nontrivial \(\eta\in\mu_5\), \(\eta+\eta^{-1}\) is a root of \(H^2+H+1\), by dividing the fifth-root identity by \(\eta^2\) in characteristic two. Thus there are at most two outside root residues (zero is not a root residue). Each of the five common-circle residues has at most \(t\) inside–outside edges: each outside point gives at most one edge in that residue as all inside sites are singletons with distinct \(U\) digits. Every active residue carries at least one frequent color and needs at least 18 edges. Since \(t\le13\), all five need additional outside edges, contrary to the two-residue bound. This completes the multisite argument without enumeration.

## 4. Inside single site: finite necessary census

Translate its digit site to \((0,0)\) and independently scale both residue coordinates to send an outside site of maximal population to \((1,1)\). Outside sites have both coordinates nonzero; they give radial product \(xy\) to the inside. Every actual root residue occurs. If an active residue \(\lambda\) carries \(f_\lambda\) actual root colors, then \(\sum f_\lambda=6\) and its weighted edge count satisfies
\[
        18 f_\lambda\le E_\lambda\le18f_\lambda+6,
        \qquad \sum E_\lambda=R\le114.
\]
All outside points in radial residue \(\lambda\) have all their edges to the inside in that residue. If \(f_\lambda=1\), they number at most one by the monochromatic \(K_{2,3}\) obstruction. If \(f_\lambda=2\), they number at most four for \(I=4\) and three for \(I=5\), by the square-free two-color \(K_{4,5}\) obstruction. Both are established in the [split-grid proof](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). There can be at most four active residues: six active residues give at most six outsiders, and five active residues give at most eight. In every active residue the numerical cap \(\lfloor(18 f_\lambda+6)/I\rfloor\) also applies to its radial population.

The [standalone checker](verify_f16_six_frequent_inner_cell_17.js) enumerates \(h=1,2,3,4\) active residues containing 1 up to Frobenius, and outside supports containing \((1,1)\). At each addition its root products with both the inside point site and previous outside sites must lie in the chosen palette; zero products are allowed and are deeper. An exact field multiplication table in \(\mathbb F_2[X]/(X^4+X+1)\) is validated independently. Every chosen residue must occur. It enumerates each integer allocation of six colors to residues and weights occupied sites with positive integers, inside weight \(I\), outside total \(t\), the weight of the normalized outside site at least that of every other outside site, and row and column population at most \(I\). Nonisolated sites are singleton by Section 1. Completion additionally demands root degree at least \(t\) at every vertex.

The geometric pruning is the already proved [root-color pruning](rare-distance-f16-five-root-with-diameter-17.md) and its [six-frequent implementation](rare-distance-f16-six-frequent-positive-shoulders-17.md): a mono frequent graph cannot lie in one additive \(\mathbb F_4\)-direction; mono \(K_4\), mono \(K_{2,3}\), and a doubled site in a mono triangle are forbidden; the two-color \(K_{2,9}\) and \(K_{4,5}\) are forbidden. The last test is at completion; upper tests in the weighted recursion give each not-yet-assigned site its current minimum weight one, and all are monotone. Three or more colors in a residue receive no biclique pruning. All these are necessary tests; no coordinates in the real plane are inferred from a profile.

| Inside \(I\) | Active residues | Palette representatives | Supports | Static allocations | Complete weights passing upper tests | Degree pass | Windows pass | Final biclique pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 1 | 4 | 4 | 0 | 0 | 0 | 0 |
| 4 | 2 | 4 | 37 | 125 | 18 | 18 | 18 | 18 |
| 4 | 3 | 25 | 17,247 | 15,012 | 0 | 0 | 0 | 0 |
| 4 | 4 | 94 | 76,383 | 980 | 0 | 0 | 0 | 0 |
| 5 | 1 | 1 | 4 | 4 | 5 | 5 | 1 | 1 |
| 5 | 2 | 4 | 37 | 125 | 82 | 82 | 18 | 18 |
| 5 | 3 | 25 | 17,156 | 12,196 | 424 | 424 | 8 | 8 |
| 5 | 4 | 94 | 76,019 | 980 | 0 | 0 | 0 | 0 |

The counts are of normalized necessary descriptions (not isomorphism or realization counts). The checker also asserts the following profile features; its output includes full sorted residue edge and outside weight histograms.

- \(I=4\): the only allocations are three colors in each of two residues. Every different pair of sites is root. The outside weights are \(4,4,4,1\) at \(R=112\), and \(4,4,3,2\) at \(R=114\).
- \(I=5\): one active residue leaves \(R=108\) and outside weights \(4,4,4\). Two active residues leave \(111\le R\le114\), with at least one outside site of weight four or more whenever \(R<114\). Three active residues leave \(R=114\) only.

## 5. Finish the surviving descriptions

Write \(\Delta\) for the diameter. Its squared value is the larger deeper color, and \(\mu_\Delta\le136-R-18\) because the other deeper color is frequent.

- \(I=5\): the inside pentagon alone contributes five diameter edges. With \(R=114\), the maximum four diameter edges is impossible. With \(111\le R<114\), an outside site of weight at least four gives at least three more edges by the subpentagon count, for at least eight diameter edges in total, above the upper bound of seven. With \(R=108\), the three outside sites of four points give nine edges in addition to the inside five, above the upper bound of ten.
- \(I=4\), pentagonal ratio: at \(R=112\) or 114 there are respectively four or three four-point sites including the inside. They contribute at least 12 or nine diameter edges, above the respective bounds six or four.
- \(I=4\), ratio three: every four-point site is a rhombus (one diameter edge) or centered triangle (three diameter edges). At \(R=112\), the four sites must include at least three rhombi, since two centered triangles alone contribute six and the other two sites add at least two. At \(R=114\), all three four-point sites must be rhombi, since even one centered triangle would give at least five total diameter edges. Pick two rhombi in either case. Their sites differ in both digits by the checker; all cross edges have a single root norm residue, which carries exactly three actual colors. But [two such deep split rhombi require at least four cross colors](rare-distance-split-rhombi-four-cross-colors.md). This contradiction finishes the last branch.

Replay with Node.js 18 or later, no packages or input data:

    node verify_four_point_two_color_ratios_17.js
    node verify_f16_two_deep_shapes_17.js
    node verify_f16_six_frequent_inner_cell_17.js

The separate positive-shoulder verifier can be replayed as in its own note if auditing the union. Neither the result here nor the union excludes a seven-actual-color root palette.
