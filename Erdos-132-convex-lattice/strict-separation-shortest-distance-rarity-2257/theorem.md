# Rare minimum below both top gaps

Let n distinct planar sites have at least three distinct distances. Normalize their three largest as D>1>d, write m for the minimum and μ for unordered multiplicity. There is no diameter graph restriction.

**Theorem.** Suppose

    m < min(D−1, 1−d).                                          (1)

If λ=μ(1)−n>0, then μ(m)≤n−2. More precisely, for D≤√2,

    μ(m)+2λ+L ≤ n,                                             (2)

where L counts diameter leaves in excess of the first per mate, as defined below. Consequently (1) always implies two rare distances, meaning represented lengths with at most n occurrences: the diameter and either the second length or the minimum. No claim is made at either equality in (1).

**Context.** The diameter-neighbor argument appears in [Cinna Davis, Middle separation, lower threshold](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/middle-separation/), which uses m<D−1 alone and gives rarity under full support at the top two ranks, with a further estimate allowing unsupported sites. See also [1907 §1](../joint-five-quarters-relative-gap-1907/theorem.md). The [separated layers test 2106, Theorem 2](../minimum-distance-rarity-supported-forests-2106/theorem.md) uses (1) with an additional count condition and D<5/4, not requiring a rich second rank. Here the strict second gap in (1) allows another identical-neighbor argument. Combining its saving with the existing unit contact ledger removes any further condition on the unsupported population for the two-rare conclusion. We use no classification by order.

## 1. Costs at the minimum

Let A be the diameter endpoints, B the nonactive sites with unit partners, and I the remaining sites, with sizes a,b,i. Unit partners of B may belong to A or B. In the diameter graph put

    L = Σ_P max(k_P−1,0),

where k_P is the number of degree-one neighbors of P. Thus the active graph stripped of all but one leaf per mate **simultaneously** has a−L sites. Both ends of a single-edge component survive. In particular a−L≥2.

An m-pair touching A lies inside A and its two ends have the same diameter neighbors: any such neighbor of one is at distance at least D−m>1 from the other. Two distinct sites cannot share two diameter neighbors: the two common neighbors would be the intersections of two radius-D circles with centers at distance at most D and hence would be at least √3 D apart. Thus such a pair consists of leaves at one mate. The leaves at each mate lie on a diameter-circle arc of width at most π/3 by the bound D on their mutual distances (unwrap about any one leaf and compare the two extremes). Only consecutive leaves on that arc can realize m. Hence the contribution from A is at most L.

At an m-pair outside A the ends have the same set of unit partners, since a unit partner of either is at distance at least 1−m>d from the other and a nonactive site has no diameter partner. In particular there is no B-to-I minimum edge. Each equivalence class in B with identical sets of unit partners lies on a unit circle, so contributes at most its size: from any vertex at most two points on that circle can be at length m. If D≤√2 a class having two or more common partners cannot even contain two sites, since the intersections of two unit circles whose centers are at distance at most √2 are at least √2 apart, whereas B has diameter at most one.

Write v for the number of B sites that have at least two partners in A and none in B. With M_I the number of m-pairs within I, we have proved

    μ(m) ≤ L+b+M_I,           and if D≤√2, μ(m) ≤ L+b−v+M_I.    (3)

We have M_I≤3i, more precisely M_I≤3i−6 if i≥3, M_I≤i otherwise. Indeed minimum segments cannot cross by strict diagonal sum, nor can any pass through another site, so the simple planar graph bound applies.

## 2. Original unit ledger and D≤√2

Use [1878 §1, (1) and (2)](../second-distance-excess-top-gap-1878/theorem.md) on A∪B. This retains **all** original diameters and all unit pairs and hence both rank names. Isolates I have no role in either length. In that ledger let r count the B sites on cuts (unit pairs in B), and q the number of pairs of active polygon gaps occupied by cuts, zero if none. With a=2 take q=1 if there are cuts. Let v′ be the total number of unit contacts to A from the b−r noncut B sites, minus b−r. Then

    μ(1) ≤ (a−L−2q)+(r+3q)+(b−r+v′),       v′≤a−2q.
    i+λ ≤ v′+q−L ≤ a−L−q.                                      (4)

These bounds do not require D<√2. In particular the first term counts only active pairs, the second includes all cut-incident pairs, and the last needs no assumption of exactly two supports.

For D≤√2 every B site has at most two active unit partners, so v′=v. Here are details for the closed endpoint of the [1872 contact proof](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md). Three such partners on the unit circle centered at X in B have pairwise smaller angles at most π/2. Unwrapping around one gives a common arc of width at most π/2, since the extreme spread is at most π and the extreme pair satisfies the same bound. Take a diameter mate T of the middle one. The ray opposite XT is angularly closest to that middle direction, allowing ties, since the middle partner is farthest from T. Thus this opposite ray lies between the two adjacent angular bisectors bracketing the middle direction, in the short arc (the circular nearest-direction cell). All three partner directions make angles at most π/2 with it. As XT>0, all three distances to T are strictly above one, hence all D. Two circles with distinct centers cannot have three common points.

Now 2i+2λ≤2v+2q−2L≤v+a−2L. Substitute in (3):

    μ(m) ≤ L+b−v+3i = n+L−a−v+2i ≤ n−L−2λ,

which proves (2).

## 3. Large diameters

Suppose D>√2. In the **original** active graph there is no induced matching of two edges. Otherwise orient the two diameter vectors acutely or perpendicularly; their sum has norm at least √2 D>2. Regrouping across the two edges expresses it as a sum of two vectors of length at most one, impossible. Here we deliberately do not use that strict inequality at D=√2.

The active graph is connected, since two edges from different components would be such a matching. It has at most a edges by the planar diameter bound (also given by the diameter-word count in [2238 §§1,3](../near-diameter-active-strip-classification-2238/theorem.md): the steps in a half-period advance the coordinates by a in total). Thus it is a tree or has a unique cycle.

* In a tree a simple path of four edges has first and last edges inducing the forbidden matching. Hence graph diameter is at most three. The tree is an edge, a star or two adjacent centers with leaves (take a longest path and attach only at its internal vertices without increasing its length). Thus a−L≤4.
* In the unicyclic case a cycle of length at least six has disjoint edges 12 and 45 inducing the forbidden matching, since there is no chord. A four-cycle is impossible by the common-diameter-neighbor argument of §1. A five-cycle admits no attachment: a first branch edge at vertex 1 and edge 34 of the cycle would induce the matching. In a triangle, a depth-two branch is likewise impossible: the edge between depths one and two and the opposite triangle edge would induce the matching. Thus only leaves can be attached to a triangle, giving a−L≤6 in all cases.

All structural tests were made before stripping; the count merely retains one leaf per mate. Let c=a−L. By (4), λ≥1 gives i≤c−q−1, so 2i≤2c−2≤c+4. If i≥3, (3) gives

    μ(m) ≤ L+b+3i−6 = n+2i−c−6 ≤ n−2.

If i≤2, (3) instead gives μ(m)≤L+b+i=n−c≤n−2. This completes the proof. The diameter itself always contributes at most n pairs, and m≤d<1<D ensures that the two witnesses are distinct.

The optional [diagnostic](verify.py) checks the two ledger inequalities over finite ranges and enumerates small abstract graphs for the large-diameter reduction. Run python3 -IB verify.py and compare with [replay.txt](replay.txt). No search is used in the proof.
