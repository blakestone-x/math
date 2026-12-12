# Two subfield obstructions in the split dyadic residue-\(\mathbb F_{64}\) case

These are **scoped necessary conditions**, not a closure of the \(\mathbb F_{64}\) case or of real sextic ratio fields. The local setup applies to the inert-at-2 degree-six case after the [finite-unramified](../Erdos-132-grid/rare-distance-ramification-parity-17.md) and [strict-principal splitting](../Erdos-132-grid/rare-distance-strict-principal-splitting-17.md) inputs: the completion has residue \(E=\mathbb F_{64}\), and the unique dyadic prime \((2)\) is strictly principal, forcing the metric extension to split there. The arguments below use the resulting split model, not a pigeonhole bound for residue \(\mathbb F_{16}\).

For each of the 17 physical points use its normalized split digits \(p_i=(x_i,y_i)\in E^2\). After translating and separately normalizing the two split coordinates to be integral, the scaled squared distances are products of their differences, with one common scale relating them to the original squared distances. A pair is **root** if both coarse digits differ. Its residue is
\[
 q(p_i+p_j)=(x_i+x_j)(y_i+y_j),\qquad q(x,y)=xy.
\]
All other pairs are deeper and have product residue zero. Every actual squared color has one fixed valuation in this normalization, so no color occurs in both layers. Write \(\mathcal R\subset E^\times\) for the active root product residues.

## 1. Relative-trace affine-flat obstruction

Suppose either every pair is root, or the **only deeper squared color is the diameter**. Then, for each \(k\in\{\mathbb F_4,\mathbb F_8\}\), \(\mathcal R\) cannot lie in a proper affine \(k\)-subspace of \(E\) which misses zero. In particular an affine translate of a scalar \(\mathbb F_8\)-line missing zero is impossible.

Indeed, if \(\mathcal R\subset r_0+U\) for a \(k\)-linear subspace \(U\) with \(r_0\notin U\), choose a \(k\)-linear functional equal to one at \(r_0\) and zero on \(U\). The nondegenerate finite-field trace pairing represents it as \(L(r)=\operatorname{Tr}_{E/k}(\ell r)\). Let \(Q=L\circ q\), whose polar form is
\[
 \beta((x,y),(x',y'))=\operatorname{Tr}_{E/k}(\ell(xy'+x'y)).
\]
Because \(E^2\) has \(k\)-dimension \(2[E:k]\), every Gram rank of this form is at most 6 for \(k=\mathbb F_4\), and at most 4 for \(k=\mathbb F_8\).

Let \(A_D\) be the adjacency matrix of the diameter graph when the diameter is the sole deeper color, and the zero matrix in the all-root case. The matrix \(M_{ij}=Q(p_i+p_j)\), indexed by physical points, is \(I+J+A_D\) over \(k\), with \(J\) all ones. In the even-sum coefficient hyperplane
\[
 H=\{(c_i)\in k^{17}:\sum_i c_i=0\},
\]
the \(J\) term vanishes, and the individual \(Q(p_i),Q(p_j)\) terms in the polarization identity vanish as well. Thus the rank of \(M|_H=(I+A_D)|_H\) is the Gram rank of the pullback of \(\beta\) under \(c\mapsto\sum_i c_i p_i\). If all pairs are root, \(I|_H\) has rank 16: its possible radical is the intersection of \(H\) with the span of the all-ones vector, and 17 is odd. This already contradicts either subfield bound (also the binary bound 12 in that all-root case).

We show \(\operatorname{rank}(I+A_D)|_H\ge8\) in the sole-deeper-diameter case. Here are the needed geometric facts and their rook-grid consequences.

* Two disjoint Euclidean diameter edges cross properly. Their endpoints are extreme, so four distinct endpoints form a strict convex quadrilateral. If the two disjoint edges were opposite sides, their sum would be strictly less than the diagonal sum by applying triangle inequalities at the intersection of those diagonals, but both are diameters.
* No even diameter cycle is possible. Fix the first edge of a purported even cycle, with endpoints \(v_0,v_1\). The consecutive vertices \(v_2,\ldots,v_{2m-1}\) alternate strictly across its line because the intervening edges cross it. The number of transitions is odd, so the two closing edges \(v_1v_2\) and \(v_{2m-1}v_0\), on opposite sides, cannot cross.
* A diameter triangle excludes any disjoint diameter edge: a segment cannot cross all three sides. Two diameter triangles cannot share a vertex either. The neighbors of a diameter endpoint lie on its circle in a single arc of width at most \(60^\circ\). To see this, start from any one neighbor; the other neighbor angles are within \([-60^\circ,60^\circ]\), and the separation of the extremes then has to be at most \(60^\circ\) by the pairwise diameter bound. At most one pair in such an arc is itself at diameter distance.

In the split grid, sharing an axis is now exactly being joined by a diameter edge. Every axis has at most three physical points. A multiply occupied cell is isolated in both axes: if a third point shares just its first digit, the two diameter products to that point have the common positive valuation \(d\), and both first-coordinate differences then have valuation \(d\). The first-coordinate difference inside the cell has valuation at least \(d\), and its second-coordinate difference has positive valuation, contradicting the same diameter valuation \(d\). The other axis is identical. The remaining singleton cells are edges of the simple bipartite incidence graph between the two digit axes; their diameter graph is its line graph. A cycle in the incidence graph would give an even diameter cycle. If there is no triangle, every axis has degree at most two, hence the diameter components are paths (including isolated cells and isolated doubled-site edges). If there is a triangle, it is unique and the rest of the edges can only be leaves attached to its vertices. There is at most one leaf on each triangle vertex: a singleton-cell triangle must share one axis, and two leaves on the other axis of one vertex would themselves make another triangle. An isolated tripled cell can only give the no-leaf triangle. Thus at least 11 vertices are isolated in the triangle case.

For a path of size \(s\), the kernel of \(I+A_{\mathrm{path}}\) has dimension at most one, and can be nonzero only for \(s\equiv2\pmod3\). The endpoint and interior recurrences give the sequence \(u,u,0,u,u,0,\ldots\), and the last endpoint supplies precisely that congruence. All singular path components have size at least two; at most eight can fit among 17 points. Thus \(\operatorname{rank}(I+A_D)\ge9\) for paths. In the triangle case its isolated coordinates alone give rank at least 11. Restricting any bilinear form to a codimension-one subspace lowers rank by at most two, since it deletes one row and one column in an adapted basis. The restricted form here is alternating: the diagonal of \(I+A_D\) is one and \(v^\top(I+A_D)v=(\sum_i v_i)^2=0\) on \(H\). Consequently its rank is even and at least eight in either branch. This contradicts both relative-trace dimension bounds. There is no analogous claimed contradiction from the binary rank bound 12 when the diameter is deeper.

## 2. A scalar-\(\mathbb F_8^\times\) palette becomes the anisotropic norm plane

Assume **all pairs are root** and \(\mathcal R\) lies in a scalar multiple of \(k^\times\), where \(k=\mathbb F_8\). Then \(\mathcal R\) must equal the entire scalar multiple, so all seven residues are active. In an at-most-eight-color set only one residue can carry more than one actual squared color. The following proof uses the quadratic extension \(E/k\) inside the split residue field \(E\); it is not an assertion about a different completion having split residue \(\mathbb F_8\).

Every digit projection is injective. Independently rescale the two coordinates and translate a chosen pair to \((0,0),(1,1)\). The residue scaling is the inverse product of the chosen pair, so the normalized palette lies in \(k^\times\). For every site \((x,y)\) the products \(xy\) and \((x+1)(y+1)\) belong to \(k\) (allowing zero at the two normalized sites), hence so does \(x+y\). Consequently \(x,y\) are either both in \(k\), or are \(E/k\)-conjugates with \(y=x^8\).

There is a site \((\alpha,\alpha^8)\) with \(\alpha\notin k\), since 17 distinct first digits cannot all belong to \(k\). If \((c,d)\) is any site with both coordinates in \(k\), its product to that outside site must lie in \(k\). Comparing that product with its conjugate gives
\[
 0=(\alpha+c)(\alpha^8+d)+(\alpha^8+c)(\alpha+d)
   =(\alpha+\alpha^8)(c+d).
\]
Thus \(c=d\). Every site is therefore \((x,x^8)\), and the product residue of two sites is \(N(x+x')\), where \(N(z)=z^9\) is the norm from \(E\) to \(k\).

For each \(r\in k^\times\), the graph on \(E\) with edges \(N(x+x')=r\) is the Hamming graph \(H(3,4)\): vertices are triples in \(\mathbb F_4^3\), with adjacency meaning that just one coordinate differs. For \(r=1\), the kernel of \(N\) is cyclic of order nine. Choose a generator \(\zeta\). The nine nonzero edge differences are the nonzero parts of the three additive lines
\[
 \mathbb F_4,\quad \zeta\mathbb F_4,\quad \zeta^2\mathbb F_4.
\]
They form a direct sum, because \(\zeta\notin\mathbb F_4\) and has degree three over \(\mathbb F_4\). For another \(r\), multiply those differences by an element of norm \(r\). An independent set in this graph contains at most one vertex per line in any one coordinate direction, hence has size at most \(4^2=16\) (the bound is attained by \(\{(a,b,a+b)\}\)). Thus 17 occupied sites force an edge of each residue \(r\), as claimed.

### A useful geometric consequence in that norm plane

In the preceding scalar-subfield branch, let \(x,x+v,x+w,x+v+w\) be four occupied sites with \(v,w\) independent over \(k\). At least one of \(N(v),N(w),N(v+w)\) must be a residue carrying more than one actual squared color. Suppose otherwise. Then in the corresponding real planar quadruple all three pairs of opposite edges have equal lengths. Write those four real points as
\[
 m+\sigma_1 U+\sigma_2 V+\sigma_1\sigma_2 W,
 \quad \sigma_1,\sigma_2\in\{1,-1\}.
\]
The three opposite equalities give \(U\cdot V=U\cdot W=V\cdot W=0\). Because the four points are distinct and planar, exactly one of these vectors is zero and the other two are perpendicular and nonzero; the quadruple is a rectangle. Its Pythagorean relation passes to the commonly scaled squared colors, and then to characteristic two, forcing \(N(v)+N(w)+N(v+w)=0\). This is impossible: the sum is \(v^8w+vw^8\), which is nonzero exactly when \(w/v\notin k\). In the eight-color case this requires every such parallelogram to contain the one residue carrying two colors.

The optional standalone \(\texttt{node verify_f64_split_subfield_norm_17.js}\) checks the finite-field, norm-fiber, Hamming-graph, and polar identities directly. No search claiming realization or exclusion of the remaining palettes is used here.
