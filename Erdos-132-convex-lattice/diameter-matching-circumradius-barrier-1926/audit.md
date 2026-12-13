# Independent audit: active disk survival, matching size f≥4

**PASS** analytic proof only, exact theorem.md SHA-256
4fa0e634a81ee8d4c510a2e33e14d930735d1a8d9694beb91ef07db3b45aea94.
I rechecked 1899's strict order and derived the two-jump comparison
directly, independently of 1923. Neither sufficient tests nor the
interior-contact corollary force sparsity of the whole third rank.

1. Strictly exposed A, alternating matched endpoints and the normal
half-turn order imply some one-step turn ≤π/f and some two-step turn
≤2π/f. Adding D times the corresponding two normals gives a sum
of two cross vectors. In one step both norms ≤1. In two steps each
is of index gap f−2, in [2,f−2]; the mate is at gap f, and strict
visibility order forces both to be subunit. Likewise any neighbor-
to-neighbor chord of index gap two is subunit. In particular d exists,
and d≥D cos(π/f)>1/√2, p≤sec²(π/8)−1=3−2√2.
2. For an obtuse consecutive triple, the horizontal coordinates put
T strictly between the chord endpoints. A farthest point in the
intersection of their unit disks from T is a corner: on either open
arc an interior maximum would have to be antipodal to T from the
arc center, which points away from the other center. The lower corner
is farther. The circumcenter O has ordinate −√(R²−z²/4); if R≥1 the
lower lens corner L is no lower than O, so the maximum of (T−O)·(O−L)
on the upper minor arc is at its endpoints and |T−L|≤1. Otherwise
the summit maximizes it, giving (3) sharply. The derivative in z
is z/4 times the difference of reciprocal square roots (smaller
radicand first), positive; the R derivative is 1−R/√(R²−z²/4)<0.
When R>1/2 substitute 1>z before squaring the resulting strict
inequality; R>b. For 0<b<1/2, R_*−1/2=(b−1/2)²/(2b)>0; R_*<1
since b>1−√3/2. I obtain s=p/(2b), 1−R_*²=s(√3−s).
Because .267<2b<.436 and p<.172, p/.436<s<.645<√3/2.
Thus (1−R_*²)/p > (1.732−.172/.436)/.436 >3.
3. A strict circle witness both persists locally under changing radius
and implies nonempty interior; for large radii inward movement from
the center along the exposing normal gives one. Feasibility on a given
circle is intersection of finitely many arcs each of length <π in
angle; such arcs are closed under taking shorter arcs between points,
and one suffices to contain the intersection. At a boundary contact X
of center T, (T−X)·(Q−T)≤−|Q−T|²/2 for all other centers Q: explicitly |X−Q|²≤|X−T|² gives
2(X−T)·(Q−T)≥|Q−T|². Thus inward normals expose the centers in cyclic
order. Three tight normals in the open semicircle forced by an
interior point exclude a local feasible arc on the middle circle
(each departing side violates one extreme), so exclude global survival
of that center. Junction limits exist simultaneously along a subsequence;
two different limits on a failed circle would supply a positive arc by
the shorter-arc observation. No change of adjacency is assumed through
a collapse. At the common limit the enclosing circle through P,T,Q has
all other active vertices across PQ, by strict convexity. For an acute
or right angle at T the opposite circular segment is the convex hull
of an arc of angle ≤π and diameter |PQ|≤d. At least one of the f≥4
disjoint diameter edges avoids P,T,Q, a contradiction. The obtuse
estimate therefore applies to the largest bad radius.
4. For a failed radius ≥d, monotonicity in R first and z second
gives D≤g(d), and g' is negative on [1/√2,1]. Since Dc≤d,
D>g(Dc) suffices; moving the linear term to the left and squaring
positive quantities gives exactly the displayed threshold. On a
full jump the equal diagonals and cross legs force an isosceles
trapezoid (subtract squares at the two base endpoints), so opposite
base lengths multiply to p. The reverse half-period therefore
permits x_(i+1)≤x_i. Expanding with A=T_(i+1), B=T_(i+2),
U=U_i, V=U_(i+1), I get |BU|²=|AU|²+|BV|²−|AV|²+
2(B−A)·(V−U)=2−D²−2(B−A)·(U−V). Its gap f−2 forces |BU|≤d;
the product bound gives 1−d²≤3p as stated. Finally interior sites
have all A distances <1 and hence ≤d; the three-contact obstruction
applies there. No criterion is used as a converse.
