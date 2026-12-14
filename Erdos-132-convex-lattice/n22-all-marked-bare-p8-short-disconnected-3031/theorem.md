# All-marked bare retained P8, short minimum and disconnected inactive graph at order 22 (3031)

Let S be 22 distinct planar sites. Normalize the top two lengths to D>1 and 1. Write m for the least length and w=√(D²−1/4)−√3/2. A length is rare if realized on at most 22 original unordered pairs. Suppose the original diameter graph has one edge-bearing component, the bare eight-vertex path P_0,…,P_7. Suppose no unit pair joins two diameter-isolates, m≤w/√2, and the minimum-distance graph on the fourteen original diameter-isolates is disconnected. Call a double an original isolate with two original active unit partners. If there are exactly six doubles, or all seven active unit candidates are marked as unit (the five switches and two closing legs), then two distinct lengths are rare.

The result does not claim bare disconnected closure when more than six doubles occur and some active mark is missing. It is on the original sites, not an assertion about a smaller population.

## 1. Original marks force the regular nonagon

Assume failure. The seven diameter pairs make D rare, hence every other length has ≥23 pairs. Let i be the original pin count, J the actual double count and e the actual active unit count. The original no-cut support ledger is μ(1)=e+(14−i)+J, e≤7, so e+J≥9+i. The support/contact argument of [3030, §3 before the final outer-walk use][angle] holds without connectedness: no active minimum pairs occur, the 14 inactive sites have ≥23 minimum edges, and i≥4. Consequently J=6 forces e=7, and e=7 always forces J≥6. We may assume all marks and J≥6.

Orient actual diameters E_j=(−1)^j(P_(j+1)−P_j), j=0,…,6, as in [2265 §§1–3][rows]. The six strict positive turns x_i lie in (0,π/3) and sum to less than π. Each five-switch unit identity reads
    8D² sin(x_i/2) sin(x_(i+1)/2) cos((x_i+x_(i+1))/2) = D²−1.
The left side is symmetric and strictly increasing separately in this range (differentiate in x; the relevant cosine is cos(x+y/2)>0). Comparing neighboring identities gives x_1=x_3=x_5=α and x_2=x_4=x_6=β. Put θ=α+β and normalize E_0 by rotation to D. The even-row successive differences are D(1−exp(iα)) exp(ikθ) and the odd-row successive differences are D(exp(iθ)−exp(iα)) exp(ikθ), k=0,1,2. Both within-row closing chords are marked one, and the common factor 1+exp(iθ)+exp(2iθ) is nonzero since 0<3θ<π. Hence sin(α/2)=sin(β/2) and α=β=φ.

The actual increments P_(j+1)−P_j now have the single fixed ratio −exp(iφ), so the eight active points lie on a circle of radius R. The closing leg and a switch give 2R sin(3φ)=1=2R cos(3φ/2). Since 0<6φ<π, both sine arguments are in (0,π/2), and φ=π/9, R=1/√3. After translation, rotation and reflection, if ζ=exp(2πi/9), then P_j=R ζ^(4j). These are exactly eight vertices of a regular nonagon, with root index 5 missing. This recovers the local all-marked contraction of [2780, §3][prior] without its order-21 counts. The actual diameter is D=2R cos10°, hence 1.136<D<1.139 by the rational bounds in the replay.

## 2. Exact exposed role separation

Use units of 40° for angular indices. The retained active order has seven short gaps of span 40° and one long gap from 4 to 6 of span 80°. By [2265 §§1–2][rows], the only possible doubles are their unique inward unit junctions. At a gap of half-span a its inward junction has direction opposite the chord midpoint and radial distance
    ρ(a)=√(1−R² sin² a)−R cos a.
This quantity is positive (compare squares using R<1), and is increasing on the two half-spans, since its derivative has the sign of 1−R cos a/√(1−R² sin² a)>0. The short roles have indices 2,3,4,5,6,7,8 at common radius ρ=ρ(20°); the long role has index .5 and radius ρ_L=ρ(40°). The ordinary short role is at index 5 from the ordinary base P_7P_0 with outer indices 1 and 0. The long role is from the other ordinary base P_6P_1 with outer indices 6 and 4. Hence the ordinary roles have opposite directions and are separated by ρ+ρ_L.

The replay verifies ρ>.43 and ρ_L>.48 by lower bounding the radicals and upper bounding R, sine and cosine. Thus the ordinary roles have distance >.91. Any two distinct short roles have distance ≥2ρ sin20°>.24. Each long-short angular separation is at least 60°, so the pair distance is at least ρ>.43: the squared distance for radii u,v≥ρ is at least u²+v²−uv≥ρ². In particular all distinct roles have distance >.24.

Any three roles have diameter >.55. For three shorts some pair is at angular distance ≥80° (the adjacency graph on short roles at 40° is triangle-free), and 2ρ sin40°>2·.43·.64>.55. For a triple with the long role, if one short is separated from it by ≥100° their distance is at least √2·.43>.55. The only two shorts closer in angle are indices 2 and 8. These have mutual angular separation 120°, so their distance also exceeds .55.

## 3. Exactly 14 inactive sites: all disconnected partitions

At 1.136<D<1.139, [3030, §2][angle] bounds every actual selected seam displacement by Q=.146, using angular estimates independent of inactive connectedness. There are at least J−2≥4 internal selected seams. On the original failure, [2946 §5][transfer] applies: seven diameter edges imply at most ten lengths by the pair count and an actual selector exists. Since each inward displacement q>σ=D−1>m, its alternative q=m is impossible, and q≥√2m. Thus m≤.146/√2<.104. Also two selected adjacent internal pivots would have their distinct seam isolates at distance ≥D−2Q>.844>8m. Any four of the six pivot positions include adjacent ones.

Use Harborth's bound c(N)=floor(3N−√(12N−3)) for the inactive minimum graph. Its ≥23 edges leave the following disconnected partitions; the table gives the main edge floor and the largest outer-walk cap of any nonsingleton component, in numbers of edges. For each component the lower edge count is 23 less the sum of Harborth capacities outside it, and the walk cap follows by Euler. The exact partition enumeration accompanies the proof.

    partition       main floor    max nonsingleton walk
    13+1                 23               13
    12+2                 22               11
    12+1+1               23               10
    11+3                 20               10
    10+4                 18                9
    9+5                  16                8
    8+6                  14                7
    7+7                  11                7

Every double is exposed on the inactive set by a supporting original active unit disk, hence belongs to the outer walk of its component if nonsingleton. A cap L on this walk implies any two selected roles in it have distance ≤Lm/2, by the two arcs of the walk between the exposed vertices. In partitions 12+1+1,10+4,9+5,8+6,7+7 all nonsingleton caps are ≤10, so no component can have three selected roles: the pair distances in a component are at most 5m<.52, against the triple-role separation. Each singleton can hold only one role. Thus these partitions allow at most four roles, below J≥6.

For 13+1,12+2,11+3, the small component has ≤3 sites and diameter at most 2m<.208, so it contains at most one selected role by the pair separation. If both ordinary roles are selected, they cannot both occur in the main component, whose walk cap gives their distance ≤13m/2<.676; one is outside and consumes that single outside slot. Thus all at least four internal roles are in the main component. If at most one ordinary role is selected, at least five internal roles occur and at most one is outside, so again at least four are in the main component. Two have adjacent pivots, demanding an outer walk of length >16m by the adjacent-seam separation. The main cap is ≤13m. All partitions are contradictory.

[angle]: https://github.com/blakestone-x/math/blob/948ef820b5f1be243f24d7c7183dfc47c784d03c/Erdos-132-convex-lattice/n22-bare-p8-short-connected-inactive-3030/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/952335c6ca00a93f5e2d7a2d666d965c8c22f276/Erdos-132-convex-lattice/retained-p8-no-cut-small-minimum-2780/theorem.md
[rows]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[Harborth, 1974, pp. 14–15]: https://gdz.sub.uni-goettingen.de/download/pdf/PPN378850199_0029/PPN378850199_0029.pdf#page=20

Run `python3 verify.py` for exact rational checks of the radii, angle margins, role separations and complete integer contact partitions. Expected output is `replay.txt`.
