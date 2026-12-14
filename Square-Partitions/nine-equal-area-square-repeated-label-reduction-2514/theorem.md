# From repeated labels to three pressure-balanced nine-chamber networks

A computer-assisted reduction for the unit square. The [scalar and finite checks](coverage.md) are separate from the [concentration lemma](concentration.md), [block repair](repair.md) and the variational argument below. In particular, a successful arithmetic replay is **not** a verification of the unrestricted variational argument.

## 1. Statements

Let $\mathcal F=(F_i)_{i=0}^8$ be a measurable partition up to null sets of $Q=(0,1)^2$. Take
$$
 a=\frac19,\quad L=\frac12\sum_i P(F_i;Q),\quad
 e=\frac12\sum_i\big||F_i|-a\big|,\qquad
 P=\frac{29}4,\quad \Phi=L+P e.
$$
Here $P(F_i;Q)$ denotes relative perimeter, and $P$ without arguments is the penalty coefficient. Thus $L$ counts interior interfaces once, not the walls. The error $e$ is total area deficit, equally total area excess. In particular the coefficient on the **sum** of the absolute mass errors is $29/8$, not $29/4$. Use the exact constants
$$
 T=3.901,\qquad E=.0033,\qquad \tau=.0032,\qquad \gamma=.00315.
$$
The allowance $E$ bounds $e$ in the finite comparison; it is not a bound on the discarded area. The optimization tube has the smaller radius $\tau$.

**Finite-network lemma.** Suppose the interface has finitely many embedded positive-length regular piecewise $C^1$ arcs, with only trivalent interior vertices after suppressing degree-two bends, distinct degree-one wall tips on open sides and no other contacts, self-intersections or overlaps. Isolated simple loops are allowed. The connected open complementary faces are labeled, with distinct labels across each arc; a label may occupy many faces. Neither the faces of a label nor the interface are assumed connected as a union. If
$$
 e\le E,\qquad \Phi<T,
$$
keep a largest face of each label and let $z$ be the total true area of all other faces. Any such choice satisfies $e+z<\gamma$. The block assignment of [the repair proof](repair.md) yields exactly nine connected faces, one per label, with error $e'\le e+z$, and
$$
 L-L'\ \ge\ \frac{\sqrt{2\pi z}}6\ >\ Pz\qquad(z>0).
$$
For $z=0$ it changes nothing. The repaired interface is connected, of one of the three incidences below. The repair need **not** preserve the individual masses.

**Variational reduction.** For arbitrary partitions with $e\le\tau$ and $\Phi<T$, necessarily $e\le\gamma$. If there is one such partition, the constrained minimum
$$
 M=\min_{e\le\tau} \Phi
$$
exists. Every minimizer has $e=0$ and, up to null sets, is an embedded pressure-balanced circular-arc or segment network with $120^\circ$ junctions, perpendicular wall incidence and nine connected Jordan faces, one per label. Its incidence is one of:

* two adjacent corner forks;
* two opposite corner forks;
* three corner forks.

In each case there are two tips per open side. The nearest tips on either side of each selected corner have arms meeting at one triple with a stem to the central cycle. Each other tip has a direct arm to that cycle. Attachments are distinct and in cyclic order, with no other edges or contacts. The cycle has six edges for two forks and five for three. Up to relabeling and square symmetries these are exactly the three incidences of [2504](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md).

Consequently $M$ is also the minimum for exact areas, and **every** exact-area minimizer is a minimizer in the tube. This last comparison uses existence of a subthreshold competitor, not any uniqueness assertion. The [2495 constructions](../nine-equal-area-square-six-constructions-2495/theorem.md) furnish such a competitor if desired. We do not use any stationary uniqueness or exclusion calculation. No particular one of the three incidences is selected here.

## 2. Proof of the finite lemma

The [concentration lemma](concentration.md) bounds $z<.067$ and controls the sum of square roots of the discarded true areas. The [block comparison](repair.md) then rules out multiple repaired interface components. For one component, each incidence receives a cutoff $s\in\{.001,.0032\}$. For $z\ge s$ a choice, block by block, between keeping separate faces with copies of a body and merging them gives a contradiction. For $z\le s$ the deletion saving lets us apply the connected-face threshold in 2504. The degrees of the three surviving actual graphs give the stated saving and the improved allowance $e+z<\gamma$. These steps include the threshold endpoints. The [coverage certificate](coverage.md) documents the finite inequalities and their quantifiers.

## 3. Passing only the error bound to the limit

Let $e\le\tau$ and $\Phi<T$. This entails finite perimeter. Use [Braides, Conti and Garroni, Theorem 2.1 and Corollaries 2.4–2.5](https://arxiv.org/pdf/2105.14530) for the finite-valued partition map on the Lipschitz square. This gives polyhedral partitions with convergent mass vectors and total interior jump length (the constant cost for a change of label). Local $L^1$ convergence suffices on this bounded domain with a finite label set. Subdivide the finitely many segments at intersections, discarding noninterfaces.

For each approximation make the following changes in arbitrarily small disjoint neighborhoods of exceptional vertices. At an interior vertex use two consecutive rays with sector labels $A,B,C$. If $A=C$, join the two rays to cut off $B$. Otherwise meet them in a triple and continue inward with one ray separating $A,C$. This is possible in a thin annulus inside the two rays' sector, preserving the cyclic order on a smaller circle. Repeat until there are at most three rays; join two by a path or meet three in a triple. One lone ray is impossible for a cyclic list of distinct adjacent labels. At a wall or corner, connect incoming rays cut by a small half-circle or quarter-circle to distinct tips on one open side segment, in reverse boundary order along the two arcs. The convex neighborhood admits noncrossing chords, keeping the ordered sectors and avoiding the corner. Costs in area and length tend to zero for a fixed finite graph as the radii decrease. Choose them tending to zero also along the approximation sequence.

Since $\tau<E$ and the energy condition is strict, the finite lemma applies eventually. Taking the limit gives $e\le\gamma<\tau$. No connectivity, exact area condition or individual face is passed through this approximation.

## 4. Actual minimizers and their wall regularity

Assume a competitor with $e\le\tau$ and $\Phi<T$ exists. The direct method gives a minimizer: BV compactness on $Q$ for each indicator, closedness of the partition condition in $L^1$, lower semicontinuity of relative perimeter and continuity of $e$. It has $\Phi<T$, so by §3 its tube constraint is strictly inactive. Take **any** such minimizer.

Reflect the labels evenly to the nine tiles of $A=(-1,2)^2$. For the planar cluster convention take eight bounded chambers and let the ninth also occupy the exterior of $A$. There is no interface measure on the internal tile seams, by equality of the reflected BV traces. Choose $r_0>0$ with $\pi r_0^2<\tau-e$. For any competitor differing compactly inside a ball of radius $r<r_0$ compactly contained in $A$, its restriction to each affected tile pulls back to an admissible partition: error changes by at most the area of changed labels there. Indeed that area is
$$
 d(\mathcal F,\mathcal G)=\tfrac12\sum_i|F_i\triangle G_i|
$$
and $|e(\mathcal F)-e(\mathcal G)|\le d(\mathcal F,\mathcal G)$. Apply minimality tile by tile, summing the resulting inequalities. New seam lengths are nonnegative and the old ones vanish. Canceling the unchanged portion gives
$$
 L_{\rm old}(B)\le L_{\rm new}(B)+P d_{\rm changed}(B).
$$
This is the local $(P,r_0)$ cluster condition, with the exterior included in the distance and no symmetry required of the competitor. See [Cicalese, Leonardi and Maggi, (1.12), (1.15)–(1.16), §5.1 and Theorem 5.2](https://arxiv.org/pdf/1409.6652). Thus near the compact closed square, in standard representatives, there are locally finitely many embedded $C^{1,1}$ arcs meeting only in locally finitely many $120^\circ$ triples.

On a mirror line the labels are fixed by reflection. A triple there would interchange two distinct sectors in its tangent cone, impossible. A regular tangent must be reflection-invariant; a parallel one interchanges the two different labels of the tangent half-planes. Only perpendicular crossings remain. Both perpendicularities cannot hold at a square corner. Consequently all wall intersections are isolated transverse crossings, finite by compactness and closedness of the interface, and there are no corner contacts. The network restricted to the original square meets the finite lemma's hypotheses; the finitely many connected faces carry the original labels, possibly repeated at this stage.

Reapply the finite lemma **to this minimizer**. If $z>0$ then $e'\le e+z<\gamma<\tau$ and the saving strictly exceeds the possible penalty increase $Pz$. This contradicts minimality. Thus $z=0$ and the incidence is one of the three stated. These embeddings have Jordan faces: the center is a simple cycle, and each peripheral interval closes along its two arms and either their common junction or the corresponding stems and intervening cycle edge. There are no repeated tips or attachments except the specified forks.

## 5. Pressure and exactness

For a smooth compactly supported interior vector field, let $b_i$ be the first variation of chamber $i$'s area and $\ell$ that of $L$. These are linear functionals. If all $b_i$ vanish then the change of the absolute-value penalty is $o(|t|)$ along the flow; both signs of time are admissible and force $\ell=0$. The possible $b$ fill the sum-zero hyperplane: fields on regular subarcs transfer area between adjacent chambers, and the chamber adjacency graph is connected. Therefore $\ell=\sum_i p_i b_i$ for pressures modulo a common constant. For an oriented edge tested with speed $u$ in the left normal, the left volume derivative is $-\int u$ and $\ell=-\int\kappa u$ with signed turning curvature $\kappa$. Hence $\kappa=p_{\rm left}-p_{\rm right}$ almost everywhere. The $C^{1,1}$ arcs are consequently circular arcs or segments, with the same pressures throughout the drawing.

Now $e<.04$ and $L+2.2e\le\Phi<T$. The [2509 pressure theorem](../nine-equal-area-square-pressure-bridge-2509/theorem.md) gives pressure span $<2.585<P$. If $e>0$, choose an excess label $i$ and a deficit label $j$. Take $b_i=1,b_j=-1$ and all other derivatives zero. Then $e$ has derivative 1 along this flow, even for labels currently at their target since those have zero derivative. Minimality for both signs requires $p_i-p_j=-P$, impossible. Thus every tube minimizer is exact. Every exact competitor is admissible with $\Phi=L$, proving both directions of the minimum comparison.

## 6. Dependency pins and scope of replay

Use the following SHA-256 pins for the named mathematical inputs. The manifest hash refers to the corresponding numbered file of byte digests.

|Input|theorem.md|Manifest|
|---|---|---|
|2504, connected-face threshold, component and disk lemmas|`a111f0c72ee67bfb91323a28f962656a066a056b38585b89f6581f5213283556`|`2b31d72b05d2ba1e50a92e740cf3aa95617a5d3e13fbe189902c71e1826ef6c9`|
|2509, three pressure bounds|`fe39b926f33cdc4f21a2123856e461b0ac5528be62890d87d1a3ba264e840411`|`2aa19bacbb880e46515c539dc4d8b4bd56eb6eae1f206b8b3aced0f928327e07`|
|2495, optional exact-area witness below $T$|`1f0e4cc984a083f7419d3767bb979c88ae6fdb8774dd21774ed1d578b382e817`|`b8d06af919194056a6b7cea24dcaf36677641811109ec74a6e5583e8e03965dc`|

The new replay has no machine inputs outside this directory. From here use ordinary Python 3.10 or later, standard library only:

```bash
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
```

The imported mathematical statements require their own verification, including the signed-body data specified in 2509. The arithmetic of this packet does not certify regularity, concentration, variational arguments or graph completeness by itself.
