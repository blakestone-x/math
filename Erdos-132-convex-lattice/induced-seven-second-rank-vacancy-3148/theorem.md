# A missing global rank for three equal selections on any induced seven-path (3148)

**Abstract.** Three equal displacements and three marked lag-three chords force either twelve distances or a consecutive ratio exceeding two. Where ten core sites do not alone force the lower bound, a backward rank calculation shows that no pair can realize the required second-smallest length, even after permitting further diameter endpoints. This strengthens [3141 B][3141B] beyond the bare-tree and minimum-displacement setting.

Let \(S\) be any finite set of distinct planar sites with greatest two distinct distances \(D>1\) and one. Suppose \(P_0,\ldots,P_6\) are seven distinct sites forming an **induced diameter path**, meaning \(P_jP_{j+1}=D\) while every nonconsecutive pair among them has distance at most one. A mark at \(i\), \(1\le i\le4\), means \(P_{i-1}P_{i+2}=1\). A selection at \(i\), \(1\le i\le5\), is an actual site \(Y_i\) unit from both \(P_{i-1},P_{i+1}\), with displacement \(P_iY_i\).

**Theorem.** Suppose there are at least three marks and three distinct selected pivots with one common displacement \(q\). If every ratio of consecutive distinct distances of \(S\) in increasing order is at most two, then \(S\) realizes at least twelve distinct distances.

There is no minimum condition on \(q\), no assumption that the \(Y_i\) are diameter-isolates, no restriction on the size or other diameter edges of \(S\), and no ratio hypothesis on a subconfiguration. In particular, marks are literal distances between the displayed retained vertices, not switch equalities at other spokes.

**Rarity corollary.** For the same marked and selected sites, if there are at most eleven distinct distances then two distinct distances occur on at most \(n=|S|\) unordered pairs each. As in [3131][3131], the diameter is rare by the planar diameter bound. The theorem forces a ratio greater than two, whose lower member is rare by [1319][1319], and is not the diameter. For \(n\le24\) the palette restriction may be omitted: failure with twelve lengths would require \(6+11(n+1)>\binom n2\) pairs.

## 1. Selector geometry is local

Assume the hypotheses of the theorem and at most eleven global distances. The seven path sites alone have diameter \(D\) and second distinct distance one, since there is a mark. Their diameter graph is the bare path by inducedness. Thus [2265, §§1–3][2265] before the minimum-gap deductions and [2956, §1][2956] apply to these seven sites for their geometric facts alone. In particular \(D<1.194\), the spans \(z_i=P_{i-1}P_{i+1}\) lie in \((0,1)\), and \(P_0P_4,P_2P_6<1\) because those two pairs are neither switches nor closing legs of this path. We use no ratio assertion on the restricted set.

At any selected pivot write \(A=P_{i-1}, B=P_{i+1}\), \(M=(A+B)/2\) and
\[
            a=\sqrt{D^2-z_i^2/4},\qquad b=\sqrt{1-z_i^2/4}.
\]
The pivot lies on the perpendicular bisector at distance \(a\) from \(M\); the two unit intersections are at distance \(b\) from \(M\). The opposite-side point has distance \(a+b>D\) from the pivot, since \(D-a=z_i^2/(4(D+a))<1/4<b\). Thus
\[
     Y_i=\frac ba P_i+\frac{1-b/a}{2}A+\frac{1-b/a}{2}B,\qquad
     q=a-b.
\]
All three coefficients are positive, and \(P_i,A,B\) are noncollinear. Hence \(Y_i\) is strictly inside their triangle. It cannot be an endpoint of **any** diameter of \(S\): the closed radius-\(D\) disk centered at a putative mate contains the triangle, and its boundary cannot contain an interior point of that triangle. In particular \(Y_i\) is not one of the seven path sites.

For distinctness apply [2265, §§1–2][2265] to the seven sites together with a single such \(Y_i\). The diameter graph there is the path plus that isolate. The positive-arc support bound gives at most two active unit supports at it, so it cannot also realize a different pivot's distinct support pair. The ten measured sites are therefore distinct; all pairs incident to a chosen \(Y_i\) have length at most one.

Divide coordinates by \(D\); squared distances in these units have diameter value \(1\) and unit value \(U=D^{-2}\). Write \(K=1-U\). Take \(P_0=0\), \(V_j=(-1)^j(P_{j+1}-P_j)\) in these coordinates and \(V_0=1\) in the complex plane. The vectors turn strictly in one sense, taken counterclockwise. Let \(v_i\) be the tangent of half the angle from \(V_{i-1}\) to \(V_i\). Then \(z_i=2Dv_i/\sqrt{1+v_i^2}\). The displacement \(a-b\) increases strictly with \(z_i\), so the three chosen \(v_i\) coincide.

Integrating the derivative of \(\sqrt{r^2-z_i^2/4}\) from \(1\) to \(D\) gives \(q<2(D-1)/\sqrt3<1\). Since the unit has rank at most ten, \(q\ge1/512\). Thus \(1.0015<D<1.194\), whence
\[
         1/400<K<.3,\qquad 0<v_i<1/\sqrt{4D^2-1}<.5769.
\]

## 2. Five charts

Put
\[
             H(x,y)=\frac{8xy(1-xy)}{(1+x^2)(1+y^2)}.
\]
The normalized squared lag-three chord is \(1-H(v_i,v_{i+1})\) by expansion of the alternating three vectors. Each adjacent turn pair thus gives \(H\ge K\), with equality exactly for a mark. On the domain \(0<x,y<1/\sqrt3\), \(H\) increases strictly in each coordinate: writing \(x=\tan(\alpha/2)\), \(y=\tan(\beta/2)\) yields \(8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2)\), with derivative in \(\alpha\) of sign \(\cos(\alpha+\beta/2)>0\).

Here are the chart rows. The last column lists all triples to test, in pivot numbering; the code subtracts one. In rows 1–4, \(x>y\).

| Row | Half-angle tangents | \(K\) | Chosen pivots |
|---:|---|---|---|
| 0 | \(x,y,x,y,x\) | \(H(x,y)\) | all ten triples |
| 1 | \(x,y,y,y,y\) | \(H(y,y)\) | any three of \(2,3,4,5\) |
| 2 | \(a,x,y,y,y\), \(H(a,x)=K\) | \(H(y,y)\) | \(345\) |
| 3 | \(x,x,y,x,y\) | \(H(x,y)\) | \(124\) |
| 4 | \(y,x,x,y,x\) | \(H(x,y)\) | \(235\) |

For four marks, symmetry and strict monotonicity give row 0. Otherwise reverse the path as needed to put the sole unmarked switch first or second.

* First: the list is \(r,s,b,s,b\) with \(H(s,b)=K<H(r,s)\), so \(r>b\). If \(s=b\) this is row 1. Otherwise a triple requires \(r=s\), giving row 3.
* Second: the list is \(a,r,s,b,s\) with \(H(a,r)=H(s,b)=K<H(r,s)\), thus \(a<s,\ b<r\). If \(s=b\), this gives \(a<s<r\), row 2. If \(s\ne b\), three equal entries require \(r=s\): no triple among \(a,r,b\) is possible since \(b<r\), and \(a<s\). Then \(a=b\), giving row 4.

## 3. Measured ranks and global bounds

The trigonometric and coordinate enclosures are the local formulas of [3141 B, §§1–2][3141B], with the minimum condition removed. We recall the implementation. At a tangent \(v\) the cosine and sine of the full angle are \((1-v^2)/(1+v^2),2v/(1+v^2)\), and those of its half are \(1/\sqrt{1+v^2},v/\sqrt{1+v^2}\). Use the full-angle rotation from \(V_{j-1}\) to \(V_j\) and \(P_{j+1}=P_j+(-1)^j V_j\). In addition to \(1,U\) record all two-step squares \(4v_j^2/(1+v_j^2)\), the unmarked lag-three square when present, both lag-five squares and all even longer lags. In particular a four-step square uses the dot product of its two successive two-step vectors, whose angular difference is half the first turn plus the middle turn plus half the last. For the six-step square with two-step vectors \(A,B,C\), use
\[
 |A+B+C|^2=|A+B|^2+|B+C|^2-|B|^2+2A\cdot C.
\]
In the last cosine use half the first and last turns plus the three intervening turns.

Intersect the three chosen tangent intervals, rejecting a triple if empty. For their common value \(t\), put \(p=1+t^2,\ L=1+\sqrt{1-Kp}\). Then
\[
      d=(q/D)^2=K^2p/L^2,\qquad
      Y_i=P_i+(-1)^i\frac{Kp}{2L}(V_{i-1}+V_i).
\]
Indeed the near displacement divided by \(D\) is \(K\sqrt p/L\), and the vector sum has norm \(2/\sqrt p\) along the bisector up to sign. Record \(d\), the distances squared from each selecting site to all seven path sites and the three mutual squares. Each of these nondiameter squares must be at most \(U\). There is **no** check that other distances are at least \(d\).

For any squared-distance intervals \([a,b]\) and \([c,e]\) with \(0<e<a\), put a directed edge from the latter to the former of weight
\[
                     w=\min\{j\ge1:4^j e\ge a\}.
\]
The target's actual global rank is at least the source's rank plus \(w\). Sorting by upper endpoint is a topological order. Propagate rank lower bounds from one along all edges. A nonpositive upper endpoint or a lower rank above eleven rejects the relevant choice. Identical enclosures may be stored once: every pair with that enclosure satisfies the same incoming and outgoing bounds.

For the rank-vacancy test propagate upper rank bounds from eleven in reverse topological order, reducing every source upper bound to at most its target upper bound minus the weight. A conflicting pair of bounds is impossible. Use the vacancy test only if some lower bound reaches eleven. There must then be **exactly eleven global ranks**, whether or not all are represented by the ten measured sites.

For \(1\le j\le11\) let \(R_j\) enclose the normalized squared distance of the \(j\)-th global rank. Start with \([0,1]\); intersect with every interval whose lower and upper ranks coincide at \(j\). No other interval need be assigned. All possible assignments remain covered. Going downward, intersect \(R_j\) with \([\inf R_{j+1}/4,\sup R_{j+1}]\); going upward intersect \(R_j\) with \([\inf R_{j-1},4\sup R_{j-1}]\). These follow from ordering and the ratio condition. Empty intervals reject.

## 4. Why no new point can supply rank two

The preceding test forces eleven **realized** global ranks in every case sent to the following additional rejection. Suppose \(4\sup R_2<1\), as otherwise the verifier defers this test.

Let \(Q\) be any site outside the ten measured sites. Its distances to the seven path sites are permitted to equal \(D\). In each of the disjoint diameter pairs \((P_0,P_1),(P_3,P_4)\) the two distances from \(Q\) cannot both have rank two, by the triangle inequality. For each pair choose the first endpoint unless its distance has rank two, in which case choose the second. Call the resulting anchors \(A,C\). We allow four anchor choices and all \(10^2\) ordered choices of squared radii \(r,t\) from the rank intervals \(R_1,R_3,\ldots,R_{11}\), including **the diameter and repeated choices**. The same anchor rules apply even when other rank intervals overlap.

Let \(V=C-A,\ G=|V|^2\). For each choice enclose
\[
        k=\frac{G+r-t}{2G},\qquad
        g=\frac rG-k^2,\qquad Q=A+kV\ \pm\ \sqrt g\,\mathrm{i}V .
\]
This is the two-circle intersection in the basis \(V,\mathrm{i}V\). If the lower bound of \(G\) is not positive, abandon the vacancy test. If \(\sup g<0\), the particular intersection is impossible. Otherwise clip the lower bound to zero and retain both signs, including tangency.

For each resulting rectangle, the squared distance interval from it to **each** of the ten measured sites must meet some interval \(R_1,\ldots,R_{11}\). For a skipped first endpoint it must meet \(R_2\) specifically. A failing test discards only that rectangle. In particular, other diameter incidences, ordinary junctions and sites with no active supports are not excluded by a preassigned graph. Even allowing a diameter to a selector in this extra-site filter is a harmless relaxation. Each possible additional site is covered, though some rectangles may have inconsistent radius or rank choices. No claim is made that the surviving rectangles are occupied, disjoint or singletons.

For a rejection the checker requires **all** of these squared intervals to be disjoint from \(R_2\):

1. The measured intervals of §3, covering all pairs of the ten original sites.
2. Every surviving rectangle against every one of the ten sites.
3. The full Cartesian square of the surviving rectangles, including a rectangle against an independent copy of itself.

The last test covers two sites lying in the very same rectangle. Thus even when the number of extra sites is unbounded, no pair anywhere in \(S\) can realize its second-smallest length, a contradiction. This is not a count of distinct visible clusters and does not require the rank interval \(R_2\) to be disjoint from its neighbors a priori.

## 5. Exact cover and reproduction

The checker starts with the square \([0,\lfloor .577s\rfloor/s]^2\) on the grid \(s=2^{32}\). For \(x>y\) it rejects \(\sup x\le\inf y\) and otherwise narrows the lower \(x\) and upper \(y\) accordingly. It intersects the computed \(K\) with the outward scale interval of §1. The sole complementary tangent in row 2 uses the monotone quadratic inversion of [3141 B, §4][3141B]: at integer endpoints \(k,p\) for \(K,x\), solve
\[
     (8sp^2+C_0)z^2-8s^3pz+C_0s^2=0,\qquad C_0=k(s^2+p^2)
\]
for the smaller root \(z\) in grid units. If the polynomial is positive at the angular cap, that endpoint input is unreachable. The low-\(k\), high-\(p\) query gives a lower bound (unreachable excludes the box), the opposite query an upper bound (unreachable uses the cap).

All interval operations round outward with integers, four endpoint products, squares including a possible zero, positive reciprocals, and integer square root with a unit added on top. Optional width guards defer the vacancy test, never reject. At thirteen or more candidate rectangles the test is likewise abandoned, not declared successful. A box left live by any admissible triple is split at the floor midpoint of its longest side, first on ties, retaining both closed children. Work, precision or depth exhaustion raises an error.

| Row | Nodes | Maximum depth | Rank-two vacancy calls succeeding | Most rectangles in one success |
|---:|---:|---:|---:|---:|
| 0 | 17,443 | 26 | 71 | 3 |
| 1 | 6,305 | 26 | 10 | 2 |
| 2 | 6,189 | 24 | 7 | 2 |
| 3 | 2,653 | 20 | 0 | n/a |
| 4 | 4,035 | 20 | 0 | n/a |

All 36,625 nodes close, with zero unresolved leaves. The vacancy counts are successful calls for individual choices of a triple, not a partition of the leaves. Thus no configuration under the hypotheses has at most eleven lengths. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` with the standard library. See the [checker](verify.py), [transcript](replay.txt) and [pinned antecedents](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3131]: https://github.com/blakestone-x/math/blob/fe91fda3145a75955ace8d71a31ff82082090cef/Erdos-132-convex-lattice/seven-four-common-selection-rank-gap-3131/theorem.md
[3141B]: https://github.com/blakestone-x/math/blob/5baefc31931ff69673389c86d7047f21cceb8adc/Erdos-132-convex-lattice/three-minimum-selections-bare-seven-completion-3141b/theorem.md
