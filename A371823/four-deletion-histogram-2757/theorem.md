# Exact four-deletion histogram for circular insertions and cuts


Let an oriented circle carry a permutation of 1,…,m with m≥13 and circular Manhattan breadth at least 6, meaning d(v,w)+|v−w|≥6 for any distinct old values, with d the shortest cyclic position distance. Write N=m+1. For each old gap insert N, then read the resulting linear child from each of the N cuts. Count all mN indexed children. The four-deletion deficit L is binom(N,4) minus the number of distinct standardized patterns from deleting four positions.

Set d_j=d(m,m−j), j=1,2,3; write [S] for the indicator of S. Define
A=2(N−6)[d₁=5]+2(N−5)[d₂=4]+(N−4)[d₃=3],
B=(N−7)[d₁=6]+(N−6)[d₂=5]+(N−4)[d₃=3]+(N−5)[d₃=4].
The following gives the whole histogram:
- deficit binom(m−1,3): 2N−2;
- deficit binom(m−2,2): 4N−6;
- deficit m−2: A;
- deficit m−3: 6N−12−A;
- deficit 2: B;
- deficit 1: 8N−20−A−2B;
- deficit 0: mN−20N+40+A+B.

The number of insertion gaps having no deficit at **every** cut is m−20+2[d₁=5]+[d₁=6]+2[d₂=4]+[d₂=5]+2[d₃=3]+[d₃=4].

## Argument

Apply the [existing per-child criterion](https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/A371823/insertion-deletion-mean/README.md) at k=4, with exactly the same breadth assumption. At v_i=m−i, i=0,1,2,3, let h_i be its linear distance to the inserted maximum. It contributes a deficit only for h_i≤4−i, and then contributes binom(m−i−h_i,4−i−h_i). Contributions add because the parent four-deletion patterns are internally injective, as are parent three-deletion patterns, so every cross-class collision costs exactly one and is distinguished by the largest retained old value. For t=i+h_i the raw count of contributions in its weight category is 2∑_{h=1}^t(N−h)=t(2N−t−1).

The eligible footprint of v_i consists of gap midpoints at old oriented distance at most (4−i)−1/2 from v_i. The footprints of v₁,v₂,v₃ are pairwise disjoint because breadth gives their separations at least 5,4,5 respectively and their combined reaches are only 4,3,2. Thus there is no triple overlap and every overlap involves v₀. The possible pair reaches are respectively 6,5,4, so m≥13 ensures at most one circular direction supplies overlap. Regard that shortest arc as the integer interval [0,d_j], with v₀ at 0. For a midpoint between them, the short new edge counts satisfy h₀+h_j=d_j+1. In the case d₃=3 there is also the midpoint just beyond v₃, with (h₀,h₃)=(4,1), both arcs going the same way. There are no other outside midpoints: the far endpoint of the shorter footprint is too far beyond the longer endpoint except this one case. Listing the eligible possibilities:
- j=1,d=5: opposite-side (3,3),(4,2), both combining one m−3 and one 1 over N−6 cuts.
- j=1,d=6: opposite-side (4,3), two units over N−7 cuts.
- j=2,d=4: opposite-side (3,2),(4,1), each combining m−3 and 1 over N−5 cuts.
- j=2,d=5: opposite-side (4,2), two units over N−6 cuts.
- j=3,d=3: opposite-side (3,1), combining m−3 and 1 over N−4 cuts; same-side (4,1), two units over N−4 cuts.
- j=3,d=4: opposite-side (4,1), two units over N−5 cuts.

The counts of cuts come from the union of the short edge arcs from the inserted maximum to each old value: length h₀+h_j for opposite sides and max(h₀,h_j) for same side. The longer arc never also qualifies for the same old value, since m≥13. Combining contributions gives A entries of weight m−2 and B of weight 2 while reducing the separate entries accordingly. Without overlaps the four raw positive counts sum to 20N−40, so zero has the stated count. Union cardinality for the old gap footprints gives all-cut validity. In particular the cutoff m>20 guarantees at least one insertion gap preserving circular breadth at least six, whether or not the actual greedy child chooses such a gap.

## General second-moment companion

For the already verified parent conditions at arbitrary k≥1 and m≥2k+1, same per-child weights w_i(h)=binom(m−i−h,k−i−h) on h≤k−i. For each pair i<j, take every gap in the intersection of their short footprints. The pair's contribution to the cross term of sum_Q L_k(Q)^2 is 2 w_i(h_i)w_j(h_j)(N−U), where U=h_i+h_j on different sides of the gap and max(h_i,h_j) on the same side. The diagonal is 2∑_{i,h}(N−h) w_i(h)². This is an exact pair-distance kernel (use both possible lifts of the second old vertex if their footprints overlap on both arcs); only the pair's relative cyclic displacement up to reflection matters. Higher moments may involve triple intersections.


