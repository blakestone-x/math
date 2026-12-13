# Comparing a global layer of local triangles

Let $P$ consist of $m$ distinct planar sites. Fix disjoint parts of $P$ of size at most $2s$, $s\ge1$. They need not cover $P$. Use $M\ge1$ distinct **placements**, ordered noncollinear triples within parts. Their ordered shapes are taken up to arbitrary Euclidean isometry, including reflection.

A real **proper conic** here is the nonempty real zero set of a polynomial of degree two with invertible homogeneous matrix. Assume that for each placement every proper conic through its three anchors contains at most $L_0$ sites of its part, with $L_0\ge3$ an integer.

An incidence consists of a placement and a test $x\in P$. Its record is the ordered triple of squared distances from $x$ to the anchors. Take any nonempty subset of the incidences, called a layer. Assume:

* Each shape represented in this layer has at least $R$ placements in the full placement family, $1\le R\le M$.
* For each fixed shape and fixed record together, there are at most $D_*$ incidences of the layer.

Write
$$
b=M/R,\qquad b_0=\min(b,ms^{4/3}/R),\qquad H=\min(M,mL_0^2).
$$

**Global comparison theorem.** For every fixed $\varepsilon>0$ the number $Q$ of ordered pairs of incidences of the layer with the same record, including identical incidences, satisfies
$$
\begin{aligned}
Q\ll_\varepsilon D_* \big(
 &M[m+b+(m b_0)^{2/3}]\\
 &+m^{2/3}(Mb)^{2/3}H^{1/3}
 +m^{10/21}(Mb)^{19/21+\varepsilon}H^{2/21}\big).
\end{aligned}
\tag{1}
$$

For the most useful application $M\asymp ms^2$, yet $L_0=O(\sqrt s)$, so $H=O(ms)$. The local selection lemma below supplies such placements when the parts have no large line or conic. The global bound counts proper conics in the **same physical test plane for all first placements**. The separate bound for lines uses a shared side, not the proper-conic assumption.

## 1. A local selection lemma

**Lemma.** Let a part have $t$ sites, $s\le t\le 2s$, $s\ge10$. Suppose each line and each proper conic contains at most $s/10$ sites of this part. At least $t^3/2$ ordered triples of distinct sites are noncollinear and have the required proper-conic property for
$$
L_0=\lceil 10\sqrt s\rceil .
$$

Any two different proper conics meet in at most four points. Indeed an invertible homogenized quadratic is irreducible even over $\mathbb C$, since the product of two linear forms has symmetric matrix of rank at most two. Apply the degree-two case of Bézout. Equivalently, after a real affine change a proper conic has equation $x^2+y^2=1$, $xy=1$ or $y=x^2$. On the circle another quadratic is a trigonometric polynomial of degree at most two, with at most four zeros unless identically zero (multiply by $e^{2\mathrm i\theta}$). On the hyperbola substitute $(z,1/z)$ and multiply by $z^2$, and on the parabola substitute $(z,z^2)$, obtaining degree at most four. In each case identical vanishing makes the second polynomial a multiple of the first, by comparing coefficients.

List all proper conics containing more than $L_0$ sites. There are only finitely many because any five sites belong together to at most one. Suppose there are $k$ conics on this list with total membership $I$ in the part. Cauchy–Schwarz on site degrees gives
$$
I^2/t\le I+4k^2,\qquad k\le I/L_0 .
$$
Since $4t/L_0^2\le8/100$, this gives $I\le2t$. Thus the number of ordered triples entirely on any listed conic is at most $(s/10)^2 I\le 2t^3/100$. By fixing two distinct sites, the number of collinear triples is at most $t(t-1)s/10\le t^3/10$. Subtract both costs from $t(t-1)(t-2)$ to obtain the lemma. No requirement is imposed on a conic containing only one or two anchors.

## 2. From common records to comparison curves

Fix a first placement and an opposing shape represented in the layer. Each first test yields only one record and can therefore be compared with at most $D_*$ incidences of the opposing shape, however many placements that shape has. The same shape as the first costs at most $m D_*$ per first placement.

For a different shape, [the confocal simplex lemma, 1769](../confocal-simplex-fiber-multiplicity-1769/theorem.md) (theorem file SHA-256 `d34ed4acbeb0db0b795a6c1a516d2ca0a3a6858ecfae43215b301d59cbeb05a1`) associates to the pair a degree-two comparison equation in the original coordinates of the first test. The second test is an invertible affine image of the first, since the two ordered distance differences are affine coordinates for either noncollinear triangle. All common records require the first test to satisfy the comparison equation.

A real quadratic equation in the plane has a proper conic, a union of at most two lines, a singleton, or an empty set as real locus. This follows by diagonalizing the quadratic part and completing squares, including the case of a rank-one quadratic part and a linear term in its kernel direction. The number of represented shapes is at most $b$ by the first hypothesis on the layer. Singletons and empty loci therefore cost at most $MbD_*$.

## 3. The line exception

If a comparison equation contains a line $\ell$, its affine test map restricts to an isometry on $\ell$: compare the quadratic coefficient along a unit-speed parametrization in one of the equal squared distances. Postcompose by an isometry sending the image of one line point back to it and the image unit direction back to the original unit direction. The resulting map fixes the entire line pointwise. After this change of the second realization, each opposing anchor is the first anchor or its reflection in $\ell$, since its distances agree on all of $\ell$. This is the reflection argument of [1740 §2 of the comparison note](../rare-distance-nine-twentieths-growth-1740/comparisons.md#2-why-each-line-has-at-most-three-opposing-shapes). Complementary reflection choices give congruent shapes. Thus for a fixed first placement each line belongs to at most three **different** opposing shapes other than the original, even with on-line anchors, repeated line factors or two line components.

Moreover some two of the three anchors have the same reflection choice. Their **corresponding side length is unchanged**. Fix one of the three side positions and a positive length. In a part of size $t$, the number of possible ordered endpoint pairs at that length is $O(t^{4/3})$ by the equal-radius point–circle estimate. Each pair gives at most $t$ local choices for the third anchor. Over the disjoint parts the resulting count of placements is
$$
O\!\left(\sum t^{7/3}\right)=O(ms^{4/3}).
$$
The incidence estimate is [1703, §6, (20)](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf), uniform in the positive radius by scaling. Every represented opposing shape with this side has at least $R$ placements in the full family, all with this same side. Hence at most $O(b_0)$ opposing shapes are possible, allowing the three side choices. In particular there are $O(b_0)$ distinct lines at the fixed first placement.

The ordinary point–line bound, also in 1703 (20), with the line multiplicity cap above gives total line cost
$$
O\big(M D_*[(m b_0)^{2/3}+m+b_0]\big).
\tag{2}
$$
When no such line occurs this estimate is immediate. We did not divide by the number of placements per shape after restricting to one orientation.

## 4. Proper conics counted over all placements

Take a comparison conic once for every first placement and every different represented shape that supplies it. Identify coincident proper conics and assign the resulting multiplicities as weights. Coincident proper conics have proportional polynomials by §1. The total weight is at most $M b$.

For a given proper conic, [1769 (4)](../confocal-simplex-fiber-multiplicity-1769/theorem.md) bounds its weight by $m(L_0-1)(L_0-2)$: the first anchor fixes the only possible dual parameter, the other two must be on that nonsingular dual conic in the same part, and the first placement then fixes the opposing shape. Uncovered sites may be put in singleton parts for this invocation. This works also when the quadratic part has rank one. The dual conic contains the three anchors, so is nonempty and the local hypothesis applies. Independently, at a fixed first placement the parameter and opposing shape are unique, so the weight is at most $M$. Hence the maximum weight is at most $H$.

The projective coefficient space of all conics is a fixed five-dimensional family. Distinct proper conics have no common irreducible component. Apply [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13). For $j=1,\ldots,H$, let $b_j$ count distinct conics of weight at least $j$. The unweighted bound at that threshold is
$$
O_\varepsilon\big((m b_j)^{2/3}+m+b_j+
             m^{10/21} b_j^{19/21+\varepsilon}\big).
$$
Since $\sum b_j\le Mb$, one has $\sum b_j^\theta\le H^{1-\theta}(Mb)^\theta$ for $0<\theta<1$; also $b_j^\varepsilon\le(Mb)^\varepsilon$. Summing the incidence estimates and multiplying by $D_*$ gives precisely the last two costs of (1), together with $O(D_*[mH+Mb])$. These linear costs are covered by the first line of (1) because $H\le M$. Combining with the earlier cases proves the theorem.

**Checks.** Run `python3 -B verify.py` with assertions enabled. The finite diagnostics are not a computer proof of the general incidence theorem. No priority, external review or formal verification claim is intended.
