# Optimal reciprocal-radius density gap for bounded matchstick graphs

Internally audited theorem, 28 December 2026. Two independent source/math cold reviews, director reconstruction and direct WRS/Diderot checks completed; no external priority claim.

## 1. Exact source and theorem

Panna Gehér, János Pach, Konrad Swanepoel, Géza Tóth, *On the number of edges of restricted matchstick graphs*, arXiv:2506.01589, latest v2 October11 2026, https://arxiv.org/html/2506.01589v2. Definition: distinct vertices drawn in the Euclidean plane and straight unit edges intersect only at common endpoints. Nonadjacent vertices can be arbitrarily close; this is **not** restricted to penny graphs. Problem2 asks the maximum e_r(n) for drawings inside a fixed radius-r disk. Section4 concluding item3 explicitly asks whether the density gap can be improved to order 1/r: e_r(n)≤(2−c(r))n with c(r)=Θ(1/r), in the setting of sufficiently large n for fixed r. Their Proposition4 already gives, for r>1, n≥2r,

 e_r(n) > (2−1/(ceil(2r)−1))n−ceil(2r).

Their Theorem2 and proof §3 yield a positive but exponentially small upper-gap coefficient of order exp(−O(r²)), plus fixed-radius additive constants. The lower construction is fully prior. The source also uses rhombus chains and the at-most-one-common-rhombus fact from Gehér–Tóth 2025 Claim5 in §2. We credit that fact; our narrow-angle sweep proves it directly in the scope needed below. The source's other conjecture on unrestricted triangle-free matchstick edges sqrt(2n) deficit is not claimed solved here.

**Theorem.** Every matchstick graph on n vertices and e edges lying in a closed disk of radius r≥1, connected or disconnected, satisfies

 e ≤ (2−1/(20r)) n +15r².                 (1)

Consequently for n≥600r³ it satisfies e≤(2−1/(40r))n. Together with the prior Proposition4, this answers the latest §4 item3 affirmatively: the optimal order of the eventual fixed-radius gap is Θ(1/r) as r→∞. More explicitly both liminf and limsup of 2−e_r(n)/n lie between 1/(20r) and 1/(ceil(2r)−1), for fixed r>1. No claim that the normalized density limit necessarily exists or that either numerical coefficient is the sharp constant. The fixed-radius upper bound is uniform in n and r≥1, hence also meaningful for growing radii r=o(n^{1/3}).

The proof strengthens the narrow-angle component mechanism: for any finite edge-to-edge collection of rhombi of unit side in a disk, with interior-disjoint faces whose unoriented edge directions lie in one arc of width π/4, the number of rhombi is at most half their exposed-side count times (floor(2r/cos(π/8))+1). Neither global convexity of the collection nor simply connectedness is required. The key is a vertical-depth sweep, with simultaneously active track count controlled by the disk width rather than the total number of rhombus chains.

## 2. Angle binning loses only area-order many rhombi

All bounded simple four-edge faces of a matchstick graph are nondegenerate rhombi: their opposite vertices are the two distinct intersections of the same pair of unit circles. Hence opposite edges parallel and equal, and the quadrilateral convex. Their interiors are disjoint and their total area ≤πr².

Unoriented edge directions are angles mod π. Partition this circle, with random uniform initial shift, into four half-open bins of width π/4. Choose shift avoiding the finitely many edge directions on bin boundaries (probability1). Call a rhombus bad if its two unoriented directions lie in different bins. For angle φ∈(0,π/2] between its directions, probability of badness is at most min(1,4φ/π)≤2 sinφ, since sinφ≥2φ/π. Its area is sinφ. Therefore expected bad count ≤2πr², so some shift gives bad count B≤2πr²<7r². Discard bad rhombi from the collection (do not delete any vertices or edges of the original graph). Group the remaining good rhombi into components by sharing edges. A common edge pins a common bin; thus every component has all directions in one bin. Distinct such components may share vertices but not edges, and all interiors remain disjoint.

## 3. Vertical-depth sweep lemma for one narrow component

Rotate axes so the bin midpoint is horizontal. Orient every edge toward increasing x. Its horizontal projection length is at least a=cos(π/8)>9/10. Each nondegenerate rhombus R has an open horizontal projection interval I_R (between its leftmost and rightmost x). At every x∈I_R its interior vertical slice is a single nonempty open interval.

### 3.1. Acyclic vertical-depth order

Define a directed graph on the rhombi as follows: for each pair with intersecting open x-projections, direct from the lower to the higher rhombus. This is well-defined independent of the chosen x in the intersection. Indeed vertical slice endpoints are continuous on each projection interior by convexity, and disjoint interiors mean one whole open slice is below the other. This order cannot reverse on their connected interval of overlap without their interiors meeting. Equality of one bottom endpoint and the other's top endpoint is allowed for a shared side, without invalidating the strict order of open slices.

The directed graph is acyclic. Its underlying graph is an interval-intersection graph, so any cycle of length≥4 has a chord: choose a vertex of the cycle whose projection interval has minimum right endpoint; its two neighbors on the cycle both start strictly before and end at or after that endpoint, hence overlap in an open interval, yielding a chord. Any chord of a shortest directed cycle would furnish a shorter directed cycle using one of the two directed subpaths. Thus the shortest directed cycle would have length3. But three pairwise intersecting open intervals have a common interior x (interval Helly), and vertical height at this x gives a consistent transitive order, excluding a directed triangle. We may therefore process the rhombi in a topological order, lower before higher whenever their open projections overlap. The argument covers disconnected slices, holes and arbitrarily nonconvex boundary.

### 3.2. Tracks and their ordered lifetimes

In each rhombus there are two lower edges (forming its increasing-x lower chain) and two upper edges (its increasing-x upper chain). Each lower edge is opposite and parallel to exactly one upper edge. Make a directed connection from each lower edge to its opposite upper edge through the rhombus. Vertices of this auxiliary graph are all edges that belong to at least one rhombus of the component. A component-interior edge belongs to one face below it and one above it; their interiors lie on opposite sides and their x projections overlap on the whole edge interior. Thus such an auxiliary vertex has exactly one incoming connection from the lower face and one outgoing connection to the upper face. An exposed edge (one incident component face) has just one such connection. Along every directed chain of connections successive faces strictly increase in processing order. Consequently there are no cycles, and all auxiliary components are directed paths, each beginning at one exposed lower edge and terminating at one exposed upper edge. Call them tracks. Each track consists of one or more rhombus passages and carries a fixed unoriented edge direction, since connections are between parallel edges. Each rhombus belongs to two distinct tracks: otherwise the same chain would pass through the same face twice, impossible in strict processing order. Writing P for number of exposed-side incidences, the exact number T of tracks is P/2, counting each exposed side only once.

A track is born at its first processed rhombus and dies at its last processed rhombus; these can coincide. After any processing step (including before the first step and after the last) call the tracks with at least one processed and one unprocessed rhombus active. The active track has exactly one current carried edge between its last processed face below and next unprocessed face above, by strict chain order. This edge is internal to the component. Conversely any internal edge with processed face below and unprocessed face above corresponds to one active track.

### 3.3. The key simultaneous-activity bound

The open x-projections of the current edges of different active tracks are pairwise disjoint. Suppose two current edges cross a common vertical line x, chosen away from all vertex x-coordinates. The two heights are distinct because edges cannot cross or overlap. Above the lower edge is its incident unprocessed rhombus U, and below the upper edge is its incident processed rhombus V. They cannot be the same face because their statuses differ. The interior slices of U and V are disjoint. Since the lower edge is below the upper edge and U extends upwards from the first while V extends downwards from the second, U must lie below V at this x (the reverse would require the upper edge below the lower edge). Hence U precedes V in the processing order, contradiction. Any open overlap of edge projections would admit such a generic x, so no overlap.

Each active edge has projection length ≥a and all lie in an interval of length 2r. Thus the number of simultaneously active tracks is at most

 M=floor(2r/a).                          (2)

This controls active width even when the union of all rhombi is very far from a rectangle.

### 3.4. Self-contained at-most-one crossing proof for the sweep

Two tracks can cross only by sharing the same rhombus, and their direction slopes are distinct if they do. We prove they share at most one such face. This is also the known rhombus-chain fact cited in the source; the following proof suffices independently for narrow components.

At a processing step for face R, the open x-projection of any unrelated active carried edge E (its track does not pass through R) cannot overlap I_R. Otherwise choose x in overlap, avoiding all vertex x. E lies strictly below or above R's closed slice: it cannot meet its interior or touch its boundary at a generic interior edge point unless it were a side of R, by the plane embedding. If E below R, its immediate unprocessed face above E is different from R, lies below R, and overlaps R's projection. That face must already have been processed. If E above R, its immediate processed face below E is different from R, lies above R, and cannot yet have been processed. Both contradictions. Therefore processing R changes the horizontal order of its participating still-active tracks only relative to one another; it cannot move a current edge past an unrelated active edge. (The carried edges of participating tracks immediately before and after are sides of R if those tracks are active at the corresponding time, hence both projections contained in its closed x-projection.)

For two tracks crossing at R, the lower chain traversed left to right uses the smaller-slope edge first and larger-slope edge second, by convexity of the lower boundary. The upper chain has the reverse order. Thus crossing reverses the horizontal order of their current carried edges from smaller-slope first to larger-slope first, whenever both orders are defined. If a track is born at this crossing, only the post-crossing order may be defined; if it dies, only the pre-crossing order may be defined. Suppose they cross twice, and take two consecutive crossing events. Both tracks must persist between them. Immediately after the first crossing, both are active and the larger slope is to the left; immediately before the second, both are active and the smaller slope must be to the left. But no intervening step can reverse their order unless they share a rhombus, excluded by consecutiveness. Contradiction. This proof handles simultaneous births and deaths without requiring active status at a track's sole face.

### 3.5. Counting crossings by births

Let q_i be the number of rhombi in the component. Each is a distinct unordered crossing pair of tracks by §3.4. Charge each pair to the track born later, and break ties at common births arbitrarily. If the births have different processing steps, the earlier track must be active immediately before the later track's birth step: it already passed its first face and has a crossing with the later track still to process, at that step or later. Thus at most M earlier tracks can be charged to the later birth, by §3.3. There are at most two tracks born at any one face, because only two tracks pass through a face. A track receiving a simultaneous-birth charge receives at most one additional charge. Consequently

 q_i ≤ (M+1) T = (M+1)P/2.               (3)

All parts are geometric or finite counting statements, requiring no assumed generic separation outside an edge-to-edge rhombus collection. The center-slope equality is impossible at a nondegenerate crossing; equal slopes for disjoint tracks irrelevant.

## 4. Global planar incidence accounting, including disconnected drawings

Write c for the number of graph connected components (including isolated vertices), f_k for the number of bounded planar faces of boundary-walk length k, counting edge incidences even if a bridge is counted twice, and b for unbounded-face length. No bounded face has length less than3 in a simple plane graph: an edge bridge traversed twice alone encloses no bounded open region; loops, parallel edges absent. A bounded face of total length3 is a nondegenerate equilateral triangle and has area √3/4 (possibly containing isolated vertices, which do not change area). Its interior is disjoint from other bounded face interiors, so f_3≤4πr²/√3<8r². A bounded face of total length4 necessarily has a simple four-cycle outer boundary; additional nontrivial boundary walks, if any, require at least two more edge incidences, impossible for length4. Isolated interior vertices irrelevant. A triangle boundary with one extra incidence impossible because excursions along bridges count twice. Thus every length4 face qualifies as a full nondegenerate rhombus; even if isolated vertices lie inside, neither its geometric interior nor the counting argument is affected.

Euler's formula with c components and edge–face incidence gives

 n−e+Σ_{k≥3}f_k=c,     2e=b+Σ_{k≥3} k f_k.

Put δ=2n−e and S=b+Σ_{k≥5}(k−4)f_k. Eliminating bounded face count yields the exact identity

 S=2δ−4c+f_3.                          (4)

In particular S≥0 and S≤2δ+f_3. This permits δ<0 in small examples with triangles; all inequalities below remain valid.

After angle binning, let Q=f_4−B be the number of good rhombi. Summing their exposed-side counts P over edge-components, an exposed side borders the unbounded face, a bounded non-four face, or a bad rhombus; two good faces sharing an edge are in the same component. Each face-side incidence can supply at most one such exposed side. Hence

 P_total≤b+3f_3+Σ_{k≥5} k f_k+4B
       ≤5S+3f_3+4B
       ≤10δ+8f_3+4B,                   (5)

using k≤5(k−4) for k≥5. The slight waste b≤5b is harmless; sharp constant not asserted. Formula (3) for each component, with same M and its own rotated axes, gives Q≤(M+1)P_total/2. Independently Euler and (4) yield

 Q=n−δ+c−f_3−Σ_{k≥5} f_k−B
   ≥n−δ−f_3−S−B
   ≥n−3δ−2f_3−B.                       (6)

Combine to obtain

 n ≤ (5M+8)δ + (4M+6) f_3 + (2M+3) B.

Since both latter coefficients are smaller than 5M+8 (M≥0),

 δ ≥ n/(5M+8)−f_3−B
   ≥ n/(5M+8)−15r².                    (7)

For r≥1, a>9/10, M≤20r/9, and 5M+8≤(100/9+8)r<20r. Substituting into (7) proves (1). If there are no rhombi, apply (5)–(6) with Q=0 and the same conclusion; no exceptional components or minimum-degree hypotheses needed. For arbitrary bounded planar containers with diameter D and area A, the same proof has appropriate bounds M≤D/a and f_3+B≤(4/√3+2)A (using convex hull area if container is nonconvex or edges not contained). This is a direct geometric corollary; source disk question primary.

## 5. Asymptotic and prior positioning

Taking n→∞ at fixed r>1, (1) bounds the liminf density deficit from below by 1/(20r), and source Proposition4 bounds limsup from above by 1/(ceil2r−1). In particular even if no density limit is known, they sandwich all subsequential deficits within matching order; for n≥600r³, c(r)=1/(40r) serves in §4 item3's exact inequality. The numerical constant in this proof is not optimized, and the exact normalized limiting function (if it exists) remains open. The upper bound does not assert the original unrestricted triangle-free matchstick conjecture of their §4 item1. For arbitrary r<1, the same finite bound with M as defined gives a positive eventual gap; the Θ(1/r) phrase is specifically r→∞.

Prior gates at drafting: direct source latest arXiv2506.01589v2 §2 eq5, §3 Prop4 and §4 item3 verified. Source explicitly credits the rhombus-chain crossing lemma Gehér–Tóth 2025 Claim5 and Kannan–Soroker / Kenyon parallelogram tiling related ideas. All prior lower constructions and earlier upper bound credited. Live repo code queries exact ID2506.01589, restricted matchstick graphs, Winkler matchstick returned zero; this establishes no detected internal source duplicate, not certainty of absence. Conventional targeted web searches for bounded matchstick radius gap reciprocal, original authors, and indexed WRS, Diderot, aiXiv returned original source and unrelated recent work (including Stewart arXiv2612.36683 exact triangle-free *penny* graph edge theorem, distinct and fully credited if mentioned). Direct WRS library https://worldresearchstate.com/research/ accessible, but q search, index JSON and JavaScript full-text search inaccessible via current web tool; direct Diderot https://projectdiderot.com/ accessible but search query unavailable. Separate direct archive priority review subsequently found no matching theorem (source ID, author aliases and rhombus terms searched); priority provisional. No absolute priority or external acceptance claim. No public action.
