# Common-displacement selections at graph distance four or more need eleven lengths (2931)

Let a finite planar set of distinct points have greatest and second greatest distances $D>1$ and $1$ after scaling. Suppose its diameter graph is a forest with **at least two components containing edges**. In each component retain all extreme spokes and suppress only strictly intermediate true leaf mates in a pivot's original fan; this gives a retained path by [1964]. No site is removed when counting distances. A selection at a retained internal pivot $X$ is an original diameter-isolate $Y$ at unit distance from both its extreme diameter mates. The displacement is $XY$.

**Theorem.** If two pivots of the same retained component, at path distance at least four edges, have selections of the same displacement $q\ge 1/13$, then the original set determines at least eleven distinct positive distances.

The result has no order or multiplicity hypothesis. It does not assume $q$ is the minimum, any unit switch between successive fans, or any restriction on additional selections or intermediate mates. The proof uses the two actual selections and a turn budget, not a reconstruction of the other components.

**Order-21 consequence.** In a failure of two rare distances (rare means realized by at most 21 pairs) with exactly two nontrivial diameter components, all selected pivots in any one retained path have index differences at most three. Indeed [2788, §1][2788] gives the forest, at most ten realized distances, and the displacement bound $q>1/13$ at actual selections before any minimum-equality assumption. By [2795] and [2803] these displacements are common and the selected mates are the retained extremes. Apply the theorem. This does not exclude the closer pairs, or treat a connected diameter tree.

## 1. The costs of the true turns

Take the segment $P_0,\ldots,P_{k+1}$ from one preceding mate to one following mate, so the designated pivots are $P_1,P_k$ with $k\ge5$. Write $Y_1,Y_k$ for their selecting isolates. Let $t_j=P_{j-1}P_{j+1}$ denote the chord at the $j$th pivot and $\theta_j$ its full angle, $1\le j\le k$.

Two disjoint diameters properly cross: their endpoints are strictly exposed and they cannot be opposite sides of a quadrilateral by strict diagonal sums. Any diameter in a different component crosses both spokes of each pivot considered here. The mates lie on the same side of its line and are active, so in the quadrilateral with those mates the exterior diameter and the mate chord are opposite sides. Both diagonals join different components and are at most one. Consequently
$$
 0<t_j<2-D,\qquad t_j=2D\sin(\theta_j/2),\qquad 0<\theta_j<\pi/3.
$$
For three consecutive path edges the outer two cross, and the end chord is at most one by acyclicity. Thus Ptolemy gives
$$
                     t_jt_{j+1}\ge D(D-1).                             \tag{1}
$$

The selecting isolate lies on the pivot side of the mate chord: the opposite unit-circle intersection is more than one from the pivot, while all distances at an isolate are at most one. For a selected chord $x$,
$$
 q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.                                  \tag{2}
$$
This is increasing in $D$, and strictly increasing in $x>0$ by rationalization. Thus $t_1=t_k=x$ and
$$
 D^2=1+q^2+2q\sqrt{1-x^2/4}>1+1/169+\sqrt3/13>(106731/100000)^2.
$$
Use $\sqrt3>34641/20000$ for the last comparison. Because $q<w=\sqrt{D^2-1/4}-\sqrt3/2$, [2797, part 1][2797] says that every unit partner of either selecting isolate is a diameter mate of its pivot. If the isolates coincided, the two distinct pivots would share two mates, forming a diameter cycle. All $k+4$ sites under consideration are therefore distinct. This uses the **short mixed** assertion, not the mixed-minimum matching.

Write $\psi=\arccos(1/D)$. The original rotating order gives
$$
                L+4\psi\le\pi,\qquad L=\sum_{j=1}^k\theta_j.             \tag{3}
$$
For clarity, in [1964]'s half-turn list the two coordinates advance in the cyclic order of the active polygon. This is the order of the directed diameters on rotating the supporting direction through $\pi$, with end swap: at a diameter direction the two endpoints uniquely extremize projection, since a tie would violate the opposite disk. All edges at each pivot form a consecutive interval, and connectedness then places each component in a single cyclic block. There is more than one block, so we can start in a gap. Full turns use disjoint open angular intervals of their fans; intermediate leaves subdivide these intervals without changing their sum. At each transition between blocks the sum of the facing directed diameters equals the sum of the two exchanged-head vectors, each of length at most one. This charges at least $2\psi$ at **each** such gap. This is the ordinary angular calculation of [2870, §1][2870]; for more than two blocks we only charge two gaps.

Set $c=\sqrt{1-1/D}$. By (1) we have $\theta_j\theta_{j+1}\ge c^2$. In particular two disjoint adjacent pairs give $L\ge4c$. If $D\ge7/6$ then $4c\ge4/\sqrt7>\pi/3$ and $\psi>\pi/6$, contradicting (3). Hence
$$
 16/15<D<7/6,\qquad 1/13\le q<w<1/5,\qquad 1/13<t_j<14/15 .           \tag{4}
$$
For the middle bound use $w^2+\sqrt3w=D^2-1$. For the lower chord bound every index has a neighbor, so (1) gives $t_j>D(D-1)/(2-D)>1/13$ since $13d(d-1)>2-d$ at $d=106731/100000$.

If $k\ge7$, weight the first six successive product inequalities in the angles by $3/4,1/4,1/2,1/2,1/4,3/4$. The exponents on odd indices are $3/4$ and on even indices one. Thus the odd and even geometric means of the first seven turns have product at least $c^2$, and their sum with multiplicities bounds $L$ below by $2\sqrt{12}\,c$. As in [2870], $c>251127/10^6$, $\psi>35704/10^5$ by the lower diameter bound (square for the first; for the second use $1-z^2/2+z^4/24-z^6/720>1/d$ at $z=35704/10^5$). Using $\sqrt{12}>3.464$ gives $2\sqrt{12}\,c+4\psi>22/7$, impossible. It remains to consider $k=5,6$.

## 2. Independent intervening spans

We use all $k$ real parameters $D,x,t_2,\ldots,t_{k-1}$; in particular **none of the intervening turns is forced by a marked switch**. Place $P_h=(0,0), P_{h+1}=(D,0)$ where $h=\lfloor(k+1)/2\rfloor$. Choose the reflection so the oriented diameter bearings increase in path order, with the actual traversal alternating signs as the two coordinates of the rotating word advance. Reversing the block merely changes which reflection is chosen.

Construct both flanks by taking $d=-1$ from $i=h$ and $d=1$ from $i=h+1$. At the current pivot $j=i,i+d,\ldots$ put $\epsilon=(-1)^{|j-i|}$ and let $H$ be the sum of full turns already made on this side. Set $A=H+\theta_j/2$. The incoming vector is $D\epsilon(d\cos H,\sin H)$; the outgoing vector is $-D\epsilon(d\cos(H+\theta_j),\sin(H+\theta_j))$. Their sum gives the next site, and at a designated pivot the inward bisector gives its isolate:
$$
 \begin{split}
 P_{j+d}&=P_{j-d}+\epsilon t_j(d\sin A,-\cos A),\\
 Y_j&=P_j-\epsilon q(d\cos A,\sin A)\qquad(j=1\text{ or }k).            \tag{5}
 \end{split}
$$
This fixes all sites up to the starting isometry. No direction choice for (5) is left over.

The squared lengths $D^2,1,q^2,t_1^2,\ldots,t_k^2$ all occur. They account for consecutive and second-neighbor path pairs and each isolate with its pivot and both supports. Every other pair of these sites is measured as well. All such lengths are at most one: nonconsecutive path vertices cannot be adjacent in the tree, and the two additional points are original isolates. We may use zero as a lower enclosure endpoint, since the actual points are distinct. The certificate exhibits eleven distinct lengths by disjoint interval tests, not by assuming any ordering among the remaining labels.

## 3. Exact exhaustion

[verify.js](verify.js) starts at the closed parameter bounds (4), imposes (1) in both directions and intersects the two end-span intervals after tightening. In (2) it uses the monotone endpoint bounds and intersects with (4). The necessary angular condition (3) is tested by
$$
                    D^2\cos(L/2)\ge2\sqrt{D^2-1}.
$$
In each box take a **lower** sine of each half-angle by directed downward division of the lower span by twice the upper diameter. Recover the corresponding positive cosine and sum those lower half-angles by sine/cosine addition. At a feasible point their sum is between zero and $L/2\le\pi/2$, hence their cosine gives an upper bound on $\cos(L/2)$. No inverse trigonometric rounding is required. The coordinate calculation instead uses intervals covering the full half-angle sines. It checks the diameter, chord and seam relations in (5); failure to enclose a path identity raises an assertion, while incompatible prescribed seam distances or nondiameter bounds reject the box.

For each remaining box, order the squared-distance intervals by nondecreasing upper endpoint. Select one whenever its lower endpoint strictly exceeds the last selected upper endpoint. Eleven disjoint closed intervals certify eleven distinct realized lengths. Otherwise subdivide the longest weighted side ($D$ weight four, spans weight one) into two closed subintervals sharing the integer midpoint. Unresolved terminals abort. All interval endpoints have scale $2^{24}$, with integer floor and ceiling operations directed outwards. Checked safe-integer products or integer fallback, quotient correction by integer comparisons, and square roots corrected by consecutive squares avoid reliance on rounded analytic values. Closed overlaps never certify distinctness.

| internal turns $k$ | path vertices | boxes | maximum depth | unresolved |
|---:|---:|---:|---:|---:|
| 5 | 7 | 125,075 | 32 | 0 |
| 6 | 8 | 85,677 | 35 | 0 |

The binary counts and controls are in [replay.txt](replay.txt); see [sources.md](sources.md) for public antecedents and reproduction. This completes the proof.

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2788]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[2795]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[2803]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[2858js]: https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/verify.js
[2919js]: https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/verify.js
