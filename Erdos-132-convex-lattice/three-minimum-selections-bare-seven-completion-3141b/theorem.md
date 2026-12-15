# Completing the bare seven-path with three minimum selections (3141 B)

**Abstract.** At least three marked switches leave just five two-variable charts. The measured sites may leave a gap in the palette, so a rank count alone need not reject them. Forward and backward bounds localize every global rank. Two disjoint diameters then let us count possible additional sites by exact, outward-enclosed circle intersections.

Let \(S\) be \(n\) distinct planar sites with largest two distinct distances \(D>1\) and one. Write \(m\) for the minimum. Assume that its original diameter graph, apart from isolates, is the **bare path** \(P_0,\ldots,P_6\), with no other active sites. A pivot \(P_i\), \(1\le i\le5\), is selected if a diameter-isolate \(Y_i\) is unit from \(P_{i-1},P_{i+1}\); its displacement is \(P_iY_i\). Switch \(i\), \(1\le i\le4\), is marked if \(P_{i-1}P_{i+2}=1\).

**Local theorem.** Suppose at least three switches are marked and at least three distinct pivots have selections at displacement \(m\). If the ratio of every distance to its immediate predecessor in the increasing palette of \(S\) is at most two, then either:

* \(S\) realizes at least twelve distinct distances, or
* \(S\) realizes exactly eleven distinct distances and \(n\le16\).

The bound \(16\) is an exclusion bound, not an assertion of sharpness or of attainability. Neither a closing-leg equality nor an ordinary junction is assumed. Only the whole-set palette is required to satisfy the ratio condition.

**Rarity corollary.** Suppose at least three switches are marked and exactly three pivots are selected, without assumptions on their displacements or on distance ratios. If the set has at most eleven distinct distances, two distinct distances each occur on at most \(n\) unordered pairs. At \(n\le24\) the palette bound is automatic for this conclusion.

## 1. Five charts

Suppose there are at most eleven distances under the local hypotheses. We use the common path geometry of [2265, §§1–3][2265] before the minimum-gap restriction and [2956, §1][2956]. The following details specify the inputs to the [checker](verify.py). Divide coordinates by \(D\); squared distances in these units have diameter value \(1\) and unit value \(U=D^{-2}\). Write \(K=1-U\). Take \(P_0=0\), \(V_j=(-1)^j(P_{j+1}-P_j)\) in these coordinates and \(V_0=1\) in the complex plane. The vectors turn strictly in one sense, taken counterclockwise. Let \(z_i\) be the original span \(P_{i-1}P_{i+1}\), and \(v_i\) the tangent of half the angle from \(V_{i-1}\) to \(V_i\). Then
\[
     0<z_i=\frac{2Dv_i}{\sqrt{1+v_i^2}}<1,\qquad
     m=\sqrt{D^2-z_i^2/4}-\sqrt{1-z_i^2/4}
\]
where the second equation applies at each of the three chosen pivots. This is the near unit intersection; the far one would be farther than one from the pivot. Their selecting sites are distinct by the two-active-support bound in [2265][2265]. The displacement is strictly increasing in \(z_i\), so the three chosen \(v_i\) coincide.

Since the unit has rank at most ten, \(m\ge1/512\). The displacement is below \(2(D-1)/\sqrt3\) by integrating \(r/\sqrt{r^2-z_i^2/4}\) from \(1\) to \(D\). Thus \(1.0015<D<1.194\), using [2956][2956] for the upper bound, whence
\[
         1/400<K<.3,\qquad 0<v_i<1/\sqrt{4D^2-1}<.5769.
\]
The active pairs \(P_0P_4,P_2P_6\) are strictly subunit by the switch and closing-leg list in [2265, §1][2265]. All nondiameter pairs are at most unit.

Put
\[
             H(x,y)=\frac{8xy(1-xy)}{(1+x^2)(1+y^2)}.
\]
The normalized squared lag-three chord is \(1-H(v_i,v_{i+1})\) by expansion of the alternating three vectors. Each switch thus gives \(H\ge K\), with equality exactly for a mark. On the domain \(0<x,y<1/\sqrt3\), \(H\) increases strictly in each coordinate: writing \(x=\tan(\alpha/2)\), \(y=\tan(\beta/2)\) yields \(8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2)\), with derivative in \(\alpha\) of sign \(\cos(\alpha+\beta/2)>0\).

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

## 2. Measured ranks and global bounds

The trigonometric and coordinate enclosures are the local formulas of [3141 A, §§1–3][3141A], without any split-fan premise or conclusion. We recall the implementation. At a tangent \(v\) the cosine and sine of the full angle are \((1-v^2)/(1+v^2),2v/(1+v^2)\), and those of its half are \(1/\sqrt{1+v^2},v/\sqrt{1+v^2}\). Use the full-angle rotation from \(V_{j-1}\) to \(V_j\) and \(P_{j+1}=P_j+(-1)^j V_j\). In addition to \(1,U\) record all two-step squares \(4v_j^2/(1+v_j^2)\), the unmarked lag-three square when present, both lag-five squares and all even longer lags. In particular a four-step square uses the dot product of its two successive two-step vectors, whose angular difference is half the first turn plus the middle turn plus half the last. For the six-step square with two-step vectors \(A,B,C\), use
\[
 |A+B+C|^2=|A+B|^2+|B+C|^2-|B|^2+2A\cdot C.
\]
In the last cosine use half the first and last turns plus the three intervening turns.

Intersect the three chosen tangent intervals, rejecting a triple if empty. For their common value \(t\), put \(p=1+t^2,\ L=1+\sqrt{1-Kp}\). Then
\[
      d=(m/D)^2=K^2p/L^2,\qquad
      Y_i=P_i+(-1)^i\frac{Kp}{2L}(V_{i-1}+V_i).
\]
Indeed the near displacement divided by \(D\) is \(K\sqrt p/L\), and the vector sum has norm \(2/\sqrt p\) along the bisector up to sign. Record \(d\), the distances squared from each selecting site to all seven path sites and the three mutual squares. All measured squares except the diameter are in \([d,U]\). This uses the **original** minimum, not merely equality of the displacements.

For any squared-distance intervals \([a,b]\) and \([c,e]\) with \(0<e<a\), put a directed edge from the latter to the former of weight
\[
                     w=\min\{j\ge1:4^j e\ge a\}.
\]
The target's actual global rank is at least the source's rank plus \(w\). Sorting by upper endpoint is a topological order. Propagate rank lower bounds from one along all edges. A nonpositive upper endpoint or a lower rank above eleven rejects the relevant choice. Identical enclosures may be stored once: every pair with that enclosure satisfies the same incoming and outgoing bounds.

For the completion test propagate upper rank bounds from eleven in reverse topological order, reducing every source upper bound to at most its target upper bound minus the weight. A conflicting pair of bounds is impossible. Use the population test only if some lower bound reaches eleven. There must then be **exactly eleven global ranks**, whether or not all are represented by the ten measured sites.

For \(1\le j\le11\) let \(R_j\) enclose the normalized squared distance of the \(j\)-th global rank. Start with \([0,1]\); intersect with every interval whose lower and upper ranks coincide at \(j\). No other interval need be assigned. All possible assignments remain covered. Going downward, intersect \(R_j\) with \([\inf R_{j+1}/4,\sup R_{j+1}]\); going upward intersect \(R_j\) with \([\inf R_{j-1},4\sup R_{j-1}]\). These follow from ordering and the ratio condition. Empty intervals reject.

## 3. Capacity of the completion

The measured sites are ten distinct sites. Every remaining site \(Q\) is a diameter-isolate because the original tree is bare. The following finite test is applied only if \(4\sup R_2<1\); otherwise it makes no deduction.

In each of the disjoint diameter pairs \((P_0,P_1),(P_3,P_4)\), the two distances from \(Q\) cannot both have rank two, by the triangle inequality. Choose the first endpoint of each pair unless its distance has rank two, in which case choose the second. Denote the chosen anchors \(A,C\). Thus the checker must cover four anchor choices and both radii squared \(r,t\) in all \(9^2\) ordered choices of ranks \(1,3,4,\ldots,10\). When a second endpoint is chosen, the distance to the skipped first endpoint must have rank two. This rule does not require that rank two be the only unmeasured rank.

Let \(V=C-A,\ G=|V|^2\). For each such choice enclose
\[
        k=\frac{G+r-t}{2G},\qquad
        g=\frac rG-k^2,\qquad Q=A+kV\ \pm\ \sqrt g\,\mathrm{i}V .
\]
This follows by resolving the two-circle intersection along \(V\) and its perpendicular. If the lower bound of \(G\) is not positive, abandon the capacity test. If \(\sup g<0\) the particular intersection is impossible. Otherwise clip the lower bound to zero and retain both signs, including tangency.

For each resulting rectangle, each of the ten measured sites must have squared distance from it intersecting at least one of \(R_1,\ldots,R_{10}\), or \(R_2\) specifically for a skipped first endpoint. Failure at any one site removes that rectangle. These are only necessary tests; allowing inconsistent rank choices between sites or counting the same point more than once is harmless for an upper bound.

For every surviving rectangle the checker requires its squared diameter, bounded using independent copies of the rectangle, to be **strictly below** \(\inf R_1\). Otherwise the capacity argument is abandoned. Therefore each surviving rectangle contains at most one site by the original minimum separation. A successful call with \(c\) rectangles gives \(n\le10+c\). The ten measured sites were already counted and are never required to be additional points. The code abandons a call at thirteen rectangles; the largest count actually used is six.

## 4. Exact cover and reproduction

The checker starts with the square \([0,\lfloor .577s\rfloor/s]^2\) on the grid \(s=2^{32}\). For \(x>y\) it rejects \(\sup x\le\inf y\) and otherwise narrows the lower \(x\) and upper \(y\) accordingly. It intersects the computed \(K\) with the outward scale interval of §1. The sole complementary tangent in row 2 uses the monotone quadratic inversion of [3141 A, §3][3141A]: at integer endpoints \(k,p\) for \(K,x\), solve
\[
     (8sp^2+C_0)z^2-8s^3pz+C_0s^2=0,\qquad C_0=k(s^2+p^2)
\]
for the smaller root \(z\) in grid units. If the polynomial is positive at the angular cap, that endpoint input is unreachable. The low-\(k\), high-\(p\) query gives a lower bound (unreachable excludes the box), the opposite query an upper bound (unreachable uses the cap).

All interval operations round outward with integers, four endpoint products, squares including a possible zero, positive reciprocals, and integer square root with a unit added on top. Optional width guards defer completion, never reject. A box left live by any admissible triple is split at the floor midpoint of its longest side, first on ties, retaining both closed children. Work, precision or depth exhaustion raises an error.

| Row | Nodes | Maximum depth | Successful capacity calls | Largest \(c\) |
|---:|---:|---:|---:|---:|
| 0 | 17,401 | 22 | 48 | 3 |
| 1 | 6,269 | 22 | 10 | 2 |
| 2 | 6,179 | 23 | 7 | 6 |
| 3 | 2,653 | 20 | 0 | n/a |
| 4 | 4,035 | 20 | 0 | n/a |

All 36,537 nodes close with no unresolved leaf. Capacity counters count successful calls on individual choices of a triple, not a partition of the terminal leaves. Every surviving mathematical realization with at most eleven ranks therefore has exactly eleven ranks and \(n\le16\), proving the local theorem. \(\square\)

## 5. Rarity

Suppose there is a failure. The six diameter pairs are rare and all smaller lengths have at least \(n+1\) pairs. Twelve lengths would require \(6+11(n+1)\le\binom n2\), impossible at \(n\le24\). Thus there are at most eleven distances under either formulation. Their ratios are bounded by two by [1319][1319]. The theorem of [3128][3128] gives displacement \(m\) for each of the three selections: the alternative below the diameter gap requires nineteen or more lengths or all five pivots selected, both impossible. Hence the local theorem gives eleven lengths and \(n\le16\). But \(6+10(n+1)\le\binom n2\) requires \(n\ge23\), a contradiction. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` with the standard library. The [transcript](replay.txt) includes the capacity histogram. See [pinned antecedents](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3128]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-seven-selected-common-minimum-3128/theorem.md
[3141A]: https://github.com/blakestone-x/math/blob/f7f255890ababbba4d8871c0acb5c1f028742910/Erdos-132-convex-lattice/three-minimum-selected-single-terminal-split-3141a/theorem.md
