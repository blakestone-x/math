# All orders at a nonsplit ternary metric place

A distance is **rare** for $n$ distinct planar sites if at most $n$ unordered pairs realize it. This is a sufficient arithmetic condition for [Erdős–Pach #132](https://www.erdosproblems.com/132), not an unconditional solution.

**Theorem.** Let $n\ge 5$. Let $F\subset\mathbb R$ be the field generated over $\mathbb Q$ by ratios of nonzero squared distances of the sites. Suppose $F$ embeds into a characteristic-zero complete discretely valued field $K$ with residue field $\mathbb F_3$. For noncollinear sites let $\delta$ represent the Gram determinant square class of two independent differences, with one squared distance normalized to one. If $-\delta$ is nonsquare in $K$, there are two distinct rare distances. Collinear sites need no field condition.

The two-color setup is the same deepest-level reduction as in the four-order argument (batch 2545). The decisive new estimate here counts **one specified shorter distance**, not both collectively. In particular we do not assume that every six-site part has three or more diameter pairs.

## 1. From norm levels to a common two-color board

In the collinear case each distance occurs at most $n-1$ times by looking to the right. Otherwise use the normalized coordinates of [2538, §2][cluster]. Namely put one unit segment at $(0,0),(1,0)$; inner products lie in $F$ by polarization. Taking $\delta$ as the square of a nonzero vertical coordinate, each site has form $(x,\sqrt\delta\, y)$ with $x,y\in F$ (choose the vertical orientation suitably). Changing the basis of differences multiplies the determinant by a nonzero square, and changing the squared-distance normalization does so too.

In $L=K(\sqrt{-\delta})$ the local sites $x+\sqrt{-\delta}\,y$ have difference norms equal to the embedded normalized squared distances. With normalized integer valuations, the unique extension has ramification index $e$ and residue degree $f$ with $ef=2$ by [Stacks, Remark 15.113.6](https://stacks.math.columbia.edu/tag/0EXQ). Hence $v_K(N(w))=2v_L(w)/e=fv_L(w)$, since conjugation preserves the valuation. Make all sites integral by multiplying by one common nonzero scalar; the norms change by one common factor.

Let $j$ be the largest valuation of a difference of distinct local sites. Partition by congruence modulo $\mathfrak m_L^j$. There is at least one within-part pair. Every such difference has valuation exactly $j$, every cross-part difference smaller. Thus no physical distance occurs both within and between parts. In each part the next digits are distinct. For $f=1$ this gives parts of size at most three, so the [cluster theorem of 2538][cluster] proves the result.

For $f=2$, take a uniformizer $\pi$ of $K$, also a uniformizer of $L$. Subtract a local origin in each part, divide by $\pi^j$, and reduce modulo $\pi$. The resulting digits lie in $\mathbb F_9=\mathbb F_3[i]$, $i^2=-1$. Conjugation induces Frobenius: it cannot act trivially on the residue extension, since then all residue squares would lie in $\mathbb F_3$, whereas $(1+i)^2=2i$ does not. Thus the norm reduces to $x^2+y^2$ on the digit $x+iy$. A pair in one part has color $1$ or $-1$ as its two digits differ in one or both coordinates. This is the residue of the scaled difference norm divided by $\pi^{2j}$, so a color, taken across all parts, is a union of whole distance classes. The ratio of squared distances from opposite colors is a unit in $K$ with residue $-1$.

Each color graph on the full $3\times3$ board has degree four, so each color has at most $2n$ pairs in all. Suppose there are fewer than two rare distances. By [2199][forest] the diameter graph is a forest, so the diameter $D$ is rare and every other length occurs at least $n+1$ times. Thus each color contains at most one non-$D$ length. If the within-part pairs realize at most one non-$D$ length altogether, [2538][cluster] applies. If $D$ never occurs within parts, all parts are at most two-distance sets and so have size at most five by [Erdős–Fishburn, Theorem 1][ef]; again apply [2538][cluster].

We are left with exactly three within-part labels, $D$ and two shorter lengths, one per color. Write $s$ for the single length in the **pure** color and $t$ for the shorter length in the **mixed** color containing $D$. We may take pure edges to be those in a common row or column: the bijection $(x,y)\mapsto(x+y,x-y)$ interchanges the colors if necessary. In particular the following are residues of units:
$$
 s^2/D^2\equiv-1,\qquad t^2/D^2\equiv 1,\qquad s^2/t^2\equiv-1.
$$
We will bound the number of $t$ pairs in every part by the size of that part.

## 2. Small subsets of the board

By [Erdős–Fishburn, Theorem 1][ef] each part has at most seven sites, and a seven-site three-distance set is a regular heptagon or a regular hexagon with its center. Their multiplicities are respectively $(7,7,7)$ and $(12,6,3)$, by cyclic separation and the six radii. But any seven cells have $10$ or $11$ pure edges, by deleting two vertices of degree four from the full $18$ edges. Neither list allows this.

There is no five-site subset of a part without a $D$ edge. Indeed such a subset would have at most two distances, and would be a regular pentagon by the same theorem. Its squared diagonal-to-side ratio is $(3+\sqrt5)/2$ (Ptolemy gives the diagonal-to-side ratio $r$ satisfying $r^2=r+1$). This puts $\sqrt5$ in $F$ and hence a square root of $5$ in $K$, impossible: $5$ is a unit, so any square root would be a unit whose residue squares to $-1$ in $\mathbb F_3$. This does not assume anything about the ramification of $K$ above $3$.

Each color separately is isomorphic to the rook graph (same row or column). On four cells there are at most four edges of either specified color: for rooks, a triangle lies in one row or column and any fourth cell meets it at most once, while five edges on four vertices would contain a triangle. At sizes one through three the complete graph bound already suffices. On five cells there are at most $18-4\cdot4+4=6$ mixed edges by deleting four cells. At least one surviving mixed edge must be $D$ by the pentagon exclusion. This gives the desired $t$ count for parts of sizes at most five.

On six cells there are at most $18-4\cdot3+3=9$ mixed edges. Equality requires the three deleted cells to form a mixed triangle, one in each row and column. Thus each remaining cell has exactly two pure neighbors. There is no pure triangle, so the pure graph is a six-cycle. There must be at least two $D$ edges, and if exactly two, they are disjoint: otherwise deleting one vertex would leave five sites without $D$. Consequently a violation of the desired $t$ bound requires **nine mixed edges, a pure six-cycle and exactly two disjoint diameter pairs**.

## 3. The exceptional six-cycle cannot occur

The four diameter endpoints form a strictly convex quadrilateral with the two diameters as diagonals. Each is strictly exposed by the tangent to the disk of radius $D$ centered at its mate. Diameters cannot be opposite sides because the sum of the diagonals strictly exceeds the sum of such sides by triangle inequalities at their intersection.

Among those four vertices the induced pure graph is obtained from the six-cycle by deleting two vertices. Deleting adjacent vertices leaves a four-vertex path; deleting opposite vertices leaves two disjoint edges; deleting vertices at cyclic distance two leaves a three-vertex path and an isolated vertex. The pure edges are all sides of the quadrilateral, and the other sides have length $t$.

* **Four-vertex path.** In cyclic order take $AB=BC=CD=s$, $DA=t$. Since $AC=BD=D$, triangles $ABC$ and $DCB$ are congruent by SSS. As $A,D$ are on the same side of $BC$, reflection about the perpendicular bisector of $BC$ sends $A$ to $D$. This gives a cyclic isosceles trapezoid: the angles at $B,C$ agree and those at $A,D$ agree, so opposite angles are supplementary. Ptolemy gives $D^2=s^2+st$, hence $s/t=D^2/t^2-s^2/t^2\in F$. But its square has residue $-1$ in $K$, impossible.
* **Two disjoint edges.** Both pairs of opposite sides are equal, giving a parallelogram, and the equal diagonals make it a rectangle. Then $1=s^2/D^2+t^2/D^2\equiv0$, impossible.
* **Three-vertex path and isolate.** Write $Y,X,Z$ for the path and $W$ for the isolate. The diagonals must be $XW$ and $YZ$, since $XY=XZ=s$. Also $WY=WZ=t$. Scale $D$ to one. Both $X,W$ lie on the perpendicular bisector of $YZ$; put $X=(0,0)$, $W=(1,0)$, $Y=(h,1/2)$, $Z=(h,-1/2)$. Thus
$$
 s^2=h^2+1/4,\qquad t^2=(1-h)^2+1/4.
$$
  Each of the two omitted cycle vertices is a pure neighbor of $W$ and neither is a pure neighbor of $X$, which already has both its neighbors. For either one, say $U$, this gives $UW=s$ and $UX=t$ (all diameter pairs are accounted for). Subtracting the squared-distance equations gives $U_x=1-h$, so $U_y=\pm1/2$. Then one of $UY,UZ$ is at least one, impossible because both must be strictly shorter than the diameter.

In every case we have a contradiction. Therefore each part of size $k$ has at most $k$ pairs of length $t$. Since no cross-part pair has length $t$, its total multiplicity is at most $n$, a contradiction. This proves the theorem.

## Scope and check

This extends the two-color counting method by bounding the mixed shorter label separately. No assertion of historical priority, split-metric theorem, or unrestricted rarity result is made. The argument is analytic; the accompanying Python check enumerates the board subsets and all disjoint mixed matchings in the exceptional six-cell boards, independently of any geometric classification software.

[cluster]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ef]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf
