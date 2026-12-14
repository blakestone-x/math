# Four-pin debit for short minima in planar diameter configurations (3073)

Let a finite planar set have two largest realized distances D>1 and 1, original minimum m, and at least two nontrivial diameter components. Assume D<11/10 and m<w, where w=√(D²−1/4)−√3/2. Active sites A are diameter endpoints. Supported isolates B have an original unit partner; the other isolates I are pins. If there are exactly four pins, the total number of minimum pairs meeting a pin is at most **14**. There is no assumption of an order or palette bound, of no cuts, or of no selected seams in this lemma.

By [2221], case (a) and §4, each pin has at most three contacts at distance m in A∪B, at most one of which is active; the pins with three contacts form an independent set in the minimum graph on I. Let K count pin-pin contacts and C count contacts between I and A∪B. Since four sites cannot be mutually equidistant, K≤5. For K≤2 use C≤12; for K=3 use C≤11; for K≥4 use C≤10, since deficient pins cover the pin-contact edges and one pin covers at most three. Thus only K=5, C=10 could violate the claim.

With K=5 the two degree-two pin vertices Y,Z are opposite apices of equilateral triangles on a common pin base. They are the unique nonadjacent pair, at separation √3m. With C=10 exactly two pins are deficient, with degree two into A∪B; the other two must be Y,Z, each having exactly three contacts into A∪B. Retain those six contacts, allowing an identical site to be counted in both triples.

## A common comparison direction

Choose one original diameter mate for every active contact and one actual unit support for every supported contact. The corresponding norm vectors N point from the mate/support to the contact site; their lengths are D for active and 1 for supported. For any two contact sites their separation is at most x=(2+√3)m, so the norm vectors differ by at most D+x. Now m<3/25, since w²+√3w=D²−1 and (3/25)²+(3/25)√3>21/100. In particular x<56/125=.448. Each minor angle between the six directions is <120 degrees: since their lengths are at least one, the chord between the corresponding *unit directions* is at most the difference of the actual vectors, which is <1.548<√3. Lift about one direction into (−120,120) degrees. Every lifted difference is <240 degrees, so the minor-angle inequalities imply every lifted difference is <120 degrees.

Two supported directions are consequently separated by <120 degrees on the lift. For two active directions the chord of their unit directions is at most 1+x/D<1.448<2 sin(52 degrees). For mixed directions the cosine is at least 1/(2D)−x−x²/(2D)>−1/10>cos(112 degrees). Therefore the open intervals on this same lift with radius 60 degrees about supported directions and radius 52 degrees about active directions intersect pairwise. Finite interval intersection supplies one direction v strictly inside all six intervals.

## The contradiction at the two apices

We use the two local bullets beginning “We show the ray to Z is obtuse to v” in [2221], §4. Their implication is pointwise: if a pin has three contacts in A∪B and v is within 60 degrees of its supported contact normals and 52 degrees of its active contact normal, the ray from that pin to **any other inactive minimum neighbor** is obtuse to v. To see why that formulation applies, after fixing v the first bullet uses only the angular cells of the three supported rays and the extra inactive ray, and the second uses the active contact's mate, the two supported ray cells, and the extra inactive ray. Neither bullet uses that the extra neighbor has three contacts. The earlier use of two degree-three pins in that proof was to construct v jointly for two triples. Here we constructed v independently for these particular six contacts. All local scale and norm hypotheses of 2221 case (a) hold because D<1.1 and m<w.

Place the shared pin base horizontally. Apply the implication to both rays from Y to the base endpoints and both rays from Z to those same endpoints. At the upper apex the two bearings are −120 and −60 degrees, so v must lie in (30,150) degrees modulo 360. At the lower apex the two bearings are their opposites, requiring v in (210,330) degrees. The intervals are disjoint. Thus K=5,C=10 is impossible, and the stronger debit is proved.

## Original-ledger use

In the strict seam-free many-component ledger, where a is the original active count, β the number of multiedge components, s⋆ the multiedge stars, c the actual cut endpoints, r the occupied jumps, and n the original order, the minimum-pair argument uses the pin contribution plus the other three disjoint classes. Whenever the no-supported-cycle and original unit-charge inputs of [2954 §§1–2] are valid, the four-pin conclusion above replaces the usual defect 3 by 2, giving
`2a+(β−s⋆)+(c−r) ≤ n−1`.
For a=11 and at least one nonstar the left side is at least 23. It is impossible at n=23 **in the four-pin stratum**, and at n=24 it forces c−r=0, hence no cuts since c≥2r. The same exclusions hold for fewer pins when the corresponding weaker pin bound has defect at most two. This paragraph does not assert the no-supported-cycle input at a new order, and does not eliminate any roster with at least five pins.

[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[2954 §§1–2]: https://github.com/blakestone-x/math/blob/c067e0e3bc50aeba1867dba4f721aaac85c3c324/Erdos-132-convex-lattice/n22-strict-no-seam-higher-components-2954/theorem.md

Reproduction: `sha256sum -c 3073.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The companion checks exact scalar guards and the finite four-pin graph arithmetic, not the geometric argument. No priority, external peer review, or unrestricted Erdős #132 proof is claimed.
