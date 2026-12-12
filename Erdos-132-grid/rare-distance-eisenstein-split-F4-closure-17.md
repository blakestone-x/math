# The 17-point Eisenstein case over every real quadratic ratio field

**Theorem (using the pinned small-distance classifications below).** Suppose a planar 17-point set \(P\), up to similarity, has coordinates in \(F(\sqrt{-3})\subset\mathbb C\) with \(F=\mathbb Q(\sqrt d)\) a real quadratic field, and at most eight distinct distances. Then at least two distances have multiplicity at most 17. Thus no 17-point counterexample to the first Erdős–Pach #132 question has Eisenstein Gram class over a real quadratic squared-distance-ratio field. This does not settle #132 outside that scope.

The coordinate and Gram formulations agree: normalize an actual squared distance to 1. The Gram entries of two independent displacement vectors are in \(F\) by polarization, and every further displacement has \(F\)-coefficients in this basis. A Gram determinant of square class 3 over \(F\) then gives coordinates \(x+y\sqrt{-3}\) with \(x,y\in F\) (align the unit displacement with 1). Conversely, differences between \(F(\sqrt{-3})\)-coordinates have squared distances in \(F\), and the determinant of the Gram matrix on any independent pair is 3 times a nonzero square in \(F\). The condition can be imposed using the exact ratio field or using a containing real quadratic field; the rational-subfield situation causes no problem in the proof.

## 1. Reduction and imported claims

For \(d\not\equiv5\pmod8\) use [the residue-\(\mathbb F_2\) inert dyadic theorem](rare-distance-dyadic-inert-17.md): every dyadic residue field of a real quadratic field outside the unramified-inert case is \(\mathbb F_2\), and \(X^2-X+1\) is irreducible there. The theorem accounts for ramification of the base, including \(d=3\). For \(d=5\) use [the ramified Eisenstein theorem at 3](rare-distance-ramified-eisenstein-17.md): 3 is inert in \(\mathbb Q(\sqrt5)\), and its Eisenstein norm extension is ramified. It remains to treat squarefree \(d\equiv5\pmod8\), \(d\ne5\), where the dyadic completion of \(F\) is unramified quadratic, its residue field is \(\mathbb F_4\), and the metric norm splits.

Assume a counterexample in this remaining case. We use [the rational-spectrum theorem](rare-distance-eisenstein-unbounded.md) at 17, the ordinary few-distance bound \(g(3)=7\) for the largest 3-distance configuration in the plane (see the table and references in [the 17-point core exclusion](rare-distance-core-exclusions.md)), and only the following consequence of [the pinned four-collinear result](https://github.com/blakestone-x/math/blob/1ed94331c899db09006c445868fcf1c64fa3be1e/Erdos-132-grid/four-collinear-complete.md): at most three points of a 17-point counterexample are collinear.

The [split-grid reduction](rare-distance-eisenstein-split-F4-17.md) and its [exact board checker](verify_eisenstein_split_F4_grid_17.js) leave 12 weighted \(2\times2\) grids. A row or column is a fixed first or second digit in the two local split coordinates, after each coordinate is independently translated and rescaled at its first nonconstant residue level. An edge between points in distinct rows and distinct columns is a *root edge*; all other edges are *deeper*. Each of the 12 grids has precisely three root squared colors and five deeper squared colors, and these two palettes are disjoint. Nine grids have a row or column of 10 points. In each of the other three, there is a row of 9 points and a column of 9 points, sharing respectively 3, 7, or 8 points; the two nonempty exclusive parts are in opposite digit cells. In all grids each row and column has at most five colors.

Our sole new external classification input is Alon Amit and Claude (Anthropic), [v3, sections 3, 4 and 8](https://hexagonmath.org/pdf/2610.00534v3) (bibliographic source; computer-assisted preprint). This is precisely the classification of planar sets of 10 points with at most six distances via \(L_{10}\), its realization proposition (TeX label \(\mathrm{prop:B}\)), and the section-8 realization proposition (TeX label \(\mathrm{prop:nine}\)) for \(L_9\). The paper states 228 ten-point patterns with 282 realizations, and 635 nine-point patterns, of which 633 have finitely many solutions, yielding 811 planar point sets; the other two have parametrized families. These are completeness inputs, not proved anew by our checker. The paper supplies its own certificate checking and identifies the Gröbner computations underlying catalog completeness. Here we only extract exact consequences for the rows with at most five colors from the pinned data and verify the additional geometric obstructions.

## 2. Exact restrictions from the pinned catalog

Let \(A\subset P\) be an internal row or column of cardinality 9 or 10. Its distances are in \(F\) after dividing by any one of its squared distances, and its Gram determinant has class 3 in \(F\). The complete catalog is used with the actual number of distinct colors; rational sets or degenerate parameters lying at a collision of a higher-color parametrization reenter as their own lower-color patterns. The [exact extraction checker](verify_eisenstein_split_catalog_17.js) gives the following:

| Cardinality | Rigid rational | Rigid \(\mathbb Q(\sqrt2)\) | Rigid \(\mathbb Q(\sqrt3)\) | Rigid \(\mathbb Q(\sqrt5)\) | Rigid degree 3 | Rigid degree 5 | Flexible patterns |
|---|---:|---:|---:|---:|---:|---:|---:|
| 9 | 49 | 1 | 1 | 2 | 2 | 1 | 1 (index 124) |
| 10 | 15 | 0 | 0 | 2 | 1 | 1 | 0 |

These are exact catalog records after the at-most-five color filter, not counts of counterexamples or a claim that all records occur in any grid. In each nonrational record the palette contains the canonical number-field generator; the primitive polynomials are verified irreducible, by the discriminant for quadratics and reduction modulo 2 for cubics and quintics. Thus no rigid nonrational case embeds in \(F\), since \(d\equiv5\pmod8,\ d\ne5\). The 15 rational 10-point records have exactly five squared ratios proportional to \(\{1,3,4,7,9\}\), all with rational Gram class 3. Of the 49 rational 9-point records, only one has Gram class 1, with palette proportional to \(\{1,2,4,5,8\}\); it cannot have class 3 in \(F\) because \(\sqrt3\notin F\). The other 48 have rational Gram class 3 and their palettes use either four or five distances. For a rational palette the checker obtains the Gram class from the nonzero value \(4uv-(u+v-w)^2\) for a noncollinear triangle with rational squared sides \(u,v,w\); normalizing by another squared distance does not change this class. In particular, it is enough to inspect a single triangle, though the checker verifies that all noncollinear triangles agree.

We next eliminate the flexible pattern in a 9-point row or column. For the unique \(\le5\)-color flexible pattern, the catalog expresses the squared lengths (indexed from zero, with unit \(x_0\)) as
\[
(x_0,x_1,x_2,x_3,x_4)=
\frac{1}{s^2+3}(s^2+3,\ s^2+6s+21,\ s^2+6s+9,\ 12,\ s^2+12s+39).
\]
The point at infinity of this rational parametrization has \(x_3=0\), so cannot give the positive distinct palette of this pattern. In every valid case \(s=(x_4-3x_3-1)/x_3\in F\). Multiply by the complex change of scale \(s+\sqrt{-3}\) to remove the denominator. An explicit model in the complex basis \(1,\omega=(1+\sqrt{-3})/2\) is
\[
 (0,0),\ (s+1,-2),\ (-4,s+5),\ (s-1,2),\
 (-2,s+1),\ (s+3,0),\ (-2,-2),\ (0,s+3),\ (-4,2).
\]
The checker verifies the 36 pair polynomials \(N(\delta a+\omega\delta b)=\delta a^2+\delta a\delta b+\delta b^2\) against the catalog masks. A full labeled distance matrix determines the planar configuration up to Euclidean isometry. After the similarity and with the known normalization in \(F(\sqrt{-3})\), such an isometry acts by affine maps on the two split coordinates, possibly interchanging them (complex conjugation). Its coefficients are in the split algebra, because the complex affine multiplier is the ratio of differences between two corresponding distinct points of the two models. Multiplicity patterns of the residues at the first nonconstant level of each split projection are invariant under affine changes with nonzero multiplier.

Write \(v\) for the valuation of the dyadic completion, with \(v(2)=1\). Its two split roots reduce to the two nontrivial cube roots \(w,w^2\) of \(\mathbb F_4^\times\), where \(w^2+w+1=0\). In each projection \(a+\omega_j b\), \(j=1,2\), the first nonconstant residues of the model always have **three or four** occupied digits:
- If \(v(s)<0\), divide the coordinates by \(s\) and reduce, obtaining \(0,1,\overline{\omega_j}\) each three times.
- If \(s\) is integral and its residue is not 1, the reductions are \(0,\bar s+1,\overline{\omega_j}(\bar s+1)\), again each three times.
- Otherwise \(s=1+2\sigma\); the two coordinates of each displayed point are divisible by 2. Divide by 2 and reduce \(\sigma\bmod 2\), giving \(3+3+3\) when \(\bar\sigma=0\), and \(3+2+2+2\) for the other three values. The finite calculation is checked for both split embeddings, and is nonconstant in all four cases.

By contrast, in a 9-point row or column of any of the three remaining boards, the other global grid coordinate has exactly two distinct occupied digit values of the subset. Since all points are integral at that global scale, and the subset has a difference of valuation zero in that projection, it already observes the subset's *first nonconstant* level, which has exactly two residue blocks. This excludes the flexible pattern in both the 9-point row and the 9-point column.

## 3. Rational anchors contradict the irrational palette

If a row or column has 10 points, it is a rigid rational 10-point set of Gram class 3. Normalize one of its squared distances to 1 and place its points in a single rational Eisenstein frame, i.e. with both coordinates \(a,b\) rational in \(a+b\sqrt{-3}\). This is possible by taking the normalized edge as \(0,1\), using polarization for the real component and the rational determinant class for the nonzero perpendicular component of an independent displacement. Every further coordinate follows by rational linear algebra. The resulting \(P\) is still represented in \(F(\sqrt{-3})\) since reorienting the common unit edge uses a complex multiplier in that field. The anchor set has at least five rational squared distances.

In any remaining board use its 9-point row \(A\) and column \(B\). The preceding argument makes each a rigid rational class-3 configuration. Normalize an edge shared by \(A\) and \(B\) to \(0,1\); their overlap has size at least 3, so it contains an edge. In the same rational Eisenstein frame, all points in \(A\cup B\) are rational by the unit-edge argument, irrespective of whether the two sets lie on the same side of the common edge. The union has at least 10 points. Within each subset there are at least four distinct squared distances, by \(g(3)=7\). If the union of their internal palettes has only four colors, take an edge between the nonempty exclusive parts, which are in opposite digit cells. It is a root edge and hence has a fifth color, different from all of the four deeper colors. It is rational because its endpoints are rational. Thus these boards also produce at least 10 rational anchors and five distinct rational squared distances.

Write an arbitrary further point \(q\in P\) in that frame as
\[
 q=(u_0+u_1\sqrt d)+(v_0+v_1\sqrt d)\sqrt{-3},\quad
 u_0,u_1,v_0,v_1\in\mathbb Q.
\]
If \(q\) is not rational Eisenstein, \((u_1,v_1)\ne(0,0)\). For an anchor \(a+b\sqrt{-3}\) with \(a,b\in\mathbb Q\), the \(\sqrt d\)-coefficient of squared distance to \(q\) is
\[
 2u_1(u_0-a)+6v_1(v_0-b).
\]
It is a nonconstant affine function of the anchor. All anchors at any rational squared distance from \(q\) therefore lie on one line, with at most three points by the four-collinear restriction. An individual irrational squared color puts its anchors on a level line of that same function and on a circle about \(q\); it accounts for at most two anchors. As five of the eight allowed colors are already rational, \(q\) can see at most \(3+2\cdot3=9\) rational anchors, a contradiction. Hence all points are rational Eisenstein in the common frame. Then the [rational-spectrum theorem](rare-distance-eisenstein-unbounded.md) rules out the original counterexample. This eliminates all 12 boards and completes the union of the real quadratic Eisenstein cases.

## 4. Reproducibility and exact provenance

The Node.js checkers use only built-in modules; Node 18+ is sufficient. Reproduce the combinatorial scan and exact catalog extraction with:

    node verify_eisenstein_split_F4_grid_17.js
    node verify_eisenstein_split_catalog_17.js L9.json solutions9.json L10.json solutions.json

The four inputs are from the immutable [Amit–Claude catalog commit c2b14bc8](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances), the resolved \(\mathrm{g7-v3}\) tag. For unmodified Git object verification, run \(\mathrm{git\ hash\text{-}object}\) on the raw file bytes. The expected object IDs are:

| Input basename | Immutable file | Git blob SHA-1 |
|---|---|---|
| L9.json | [seven-distances/certificates/L9.json](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/certificates/L9.json) | 1af9e30a2612fa9bbd7264b56d7a6e232ee03d31 |
| solutions9.json | [seven-distances/fifteen/solutions9.json](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fifteen/solutions9.json) | 5ce4dbc4d289fea9be3faa707068c88035da2a5d |
| L10.json | [seven-distances/data/L10.json](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json) | b49a49d183e5d6a8187af99674c472ea651765d8 |
| solutions.json | [seven-distances/data/solutions.json](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json) | 1846a0723a220a7f1db69ff42a62055ca57402cb |

The flexible symbolic source can also be found in the same commit's [fifteen.py](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fifteen/fifteen.py). The extraction does not run the external catalog solver or verify the external completeness theorem; its output certifies the arithmetic properties of the listed inputs and our local projection obstruction. No candidate geometries have been assumed beyond those inputs, and the two small scripts do not claim to resolve unrestricted #132.