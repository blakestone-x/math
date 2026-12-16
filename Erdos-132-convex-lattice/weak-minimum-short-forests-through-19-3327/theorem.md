# Weak-minimum short forests at the nineteen-site frontier

**Theorem.** Let S have n≤19 distinct planar sites, three largest distances D>1>d after normalization, and minimum at least sqrt(D²−1/4)−sqrt(3)/2. Suppose its diameter graph is a forest with h nontrivial components. Let R be the order of a retained path in it (intermediate fan leaves suppressed only to define R). In each of the following cases there are two distinct distances with unordered multiplicities at most n:

1. (h,R)=(5,6) or (6,5), with no original hidden leaves;
2. (h,R)=(7,4) or (8,3), without any hidden-leaf assumption.

Cuts, pins, and original missing marks are unrestricted except as explicitly stated above. This is not unrestricted Erdős #132.

## Real scale and original budget

The diameter D is already rare. Assume μ(1)>n and μ(d)>n. Put p=D²−1, δ=1−d², σ=D−1, ρ=μ(1)−n. The local original weak-minimum argument of [3200][3200] excludes an actual selected seam. Six induced original diameter edges give D≤sec(π/12)<26/25 as in [3326][3326] and [3282][3282]: choose one per component if h≥6, or choose v1v2 and v4v5 on the retained 6-path and one from each of the other four components if h=5. Those two edges span an induced matching also in the original diameter forest, since suppression removes leaves only.

Use the population notation of 3326. Briefly a,c are active/cut sizes, u is the hidden count, B the bare count, T=h−B−1 the other nonbare count, and q,g are occupied jumps and cut components. The original marks missing are s switches, b vacant legs, w occupied arms; M=s+b+w. There are i pins, e singles and j ordinary doubles. Write E for supported singles and doubles and F for E and the pins. Their internal pair lengths are at most d because they have no diameter or unit pair within F.

For δ≥p apply [2081][2081] directly on S. For δ≤2p/3 the original (4),(5) of [3202][3202] give
    μ(d)−n≤n−(a−u)−c−2h−1≤0.
Indeed g≥q, ρ≥1, the two residual subtractions are nonnegative, the number of nonbare stars is at most h−B (even when R=3), and a−u≥R+2(h−1). This argument already allows all original hidden leaves.

In the remaining middle bands the original vacancy test [3202][3202] §3 gives at most one double per vacant jump and none at occupied jumps. With f=h−q−j≥0, the original unit identity is ρ=B−f−(g−q)−M−i−u. Therefore, as in [3326][3326],
    N:=n−R−2h ≥ 2u+M+2T+q+e+2i,                 (1)
    j=h−q−f ≥ 2+T+M+i+u−q.
The four rows in the theorem have N≤3,2,1,0 respectively. The last two rows cannot have hidden leaves in the middle band, by (1). The first two rows assume this explicitly. Hence all middle-band counts below concern actual hidden-free S; no deletion is performed.

## Strict lower middle

Here 2p/3<δ<p−2σ², so D+d>2. For R≥4 use the literal strip and column bound of [3293][3293], with pin exterior cap [3307][3307] and internal F bound |F|, in the same local form justified in [3326][3326]. It gives
    μ(d)−n≤n−2R−5h+6−c+f+3(s+b)+2w+i
            ≤n−2R−2h−c−2i≤0.
For R=4 the marked strict-interior rebate R−4 is zero: there are no such positions and none is invoked. The terminal/angular and strip comparisons involve only actual facing cells, exact present units, and the same scale bound; their roles are unchanged. For R=3,h=8, (1) forces n=19 and M=T=q=e=i=0. There is a true three-site star and seven bare components. Dropping all special/interior column rebates, the same local strip/column rules give at most a exterior pairs (no cuts, no missing-mark bill, no singles). The internal count is at most |F|=n−a. In this use the true star has its actual two mates, as in the true-star check in [3293][3293]; there is no four-edge window or nonstar terminal rebate.

## Upper middle: charge cancellation

Now p−2σ²≤δ<p. Let Λ=max(R−4,0). The local upper strip and slot bounds used in [3326][3326] give
    outside nonpin cost ≤ c + a − Λ + r + k + M,           (2)
where r is the number of occupied strict interior columns restoring their base, and k≤e counts extra full columns. To check the range, if w>0 then q>0; (1) gives T=0 since N≤3, and the literal [3319][3319] strip-plus-mixed-arm bound is c+w. The other two mark classes add at most s+b, one per actual absent flag by the real switch/direct-or-outer and vacant legs arguments. All ordinary double, exit and remaining standard XZ/XYZ column sources have actual terminal owners. Every empty strict interior therefore supplies its base rebate, and a full extra column needs an actual single. For R=4 and R=3 there are no strict interiors, so this reasoning charges a+r+k with r=0 and does not call any strict-center or long-path assumption. The angular column and original word counts are local, not a larger-order theorem. The at most 2i exterior pairs touching a pin are paid separately by the local simultaneous ray cap of [3307][3307] (h≥3, δ≤p, D²<2d²).

For (h,R)=(5,6) or (6,5), the upper supported graph on E is a forest. Here are the size conditions for the transfer of the actual [3298][3298]/[3319][3319] host, before using its count. If s≤1 the [3321][3321] five-vertex lemma leaves every strict center empty of singles. If s≥2, (1) gives e≤1 for R=6 and e=0 for R=5. Thus on the chosen path at least one strict center is unrepresented (there are two and one strict centers, respectively); the terminal-to-terminal route in the host is cut. The host uses genuine same-component mate adjacency, at most one true bridge per gap, and double shortcuts only across bare components, all with actual-shore nominations. These ingredients only need such a hole, not a longer path; simultaneous missing switch marks do not affect the local nomination tests, as in [3323][3323]. The actual E graph inherits a bipartite coloring and is a forest, since it is a planar diameter graph at length d when there are edges and hence has no even cycle. Each strict singleton here is isolated in E: its mate candidates are actual nonleaf adjacent pivots; no ordinary double can nominate the strict support, and the no-seam-contact local lemma of 3321 for adjacent nonleaf pivots forbids their singleton tie. There is at most one strict singleton in total since its existence requires s≥2 and then e≤1. Thus internal E pays at most |E|−r−L, where L may be taken as 1 whenever j>0 and 0 otherwise.

There are at most one pin and one missing vacant leg when a pin is present, and then there are no occupied jumps with any missing arms: i=1 uses 2 of N≤3, and an arm defect would use another two via w and q. If i=1 and q>0, the same population sum retaining the nonnegative term c−2q in (1) gives q=1 and c=2, so the actual occupied jump is a singleton. A pin cannot tie a supported member under these conditions. The local [3313][3313] exposure/radial proof excludes the seam, requires both original vacant legs to be absent for a vacancy target, and allows only a single behind two absent occupied arms for an occupied target. These use only the actual terminal geometry and actual marked leg or arm, not an exact switch or a path order. Thus internal F has no additional pin edges. Combining with (2) and n=a+c+|E|+i,
    μ(d)−n ≤ k + M + i − Λ − L ≤ N−q−Λ−L.
If q≤1 then j≥1, so L=1 and the result is nonpositive (N≤3, Λ=2 or N≤2, Λ=1). If q≥2 we take L=0 and the right side is likewise nonpositive.

For (h,R)=(7,4), N≤1, so i=T=r=0, e≤1 and j≥1. Moreover |E|≤n−a≤3. If only doubles are present, the literal [3298][3298] reciprocal opposite-shore rule places all double–double edges on the cycle of seven vacancies (occupied jumps can only remove positions); each such edge crosses a common bare component. An induced subgraph on at most three selected positions contains no triangle. If a single and two doubles are present and the doubles tie, they must again lie at consecutive jumps around a common bare component. A single tying both needs its unique support on an opposite shore of both double junctions, hence at one endpoint of this same bare edge (distinct jumps have no other common terminal). The two doubles that tie must have chosen **different** endpoints of that common bare, so their opposite-shore nominations on it are different and cannot nominate the same support. Thus there is no triangle in this case either. Therefore E has at most |E|−1 d-pairs. Combining with (2) and r=i=Λ=0 gives μ(d)−n≤e+M−1≤0.

For (h,R)=(8,3), all defects, cuts, pins and singles are absent by (1), as in the lower middle. Use (2) with Λ=r=k=M=0 and the elementary |F| internal count. This finishes the four stated cases.

## Immutable references

[2081]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3282]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[3293]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[3298]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[3307]: https://github.com/blakestone-x/math/blob/9b2b326eef2e5c7ca51b4967256e438a108e6b13/Erdos-132-convex-lattice/strict-lower-middle-original-pins-3307/theorem.md
[3313]: https://github.com/blakestone-x/math/blob/437d1222e0a74ae36d6d35e9b30e85bbc75893b7/Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313/theorem.md
[3319]: https://github.com/blakestone-x/math/blob/2883ba292f0b1da3fa8c5fe58a3c3bf506381980/Erdos-132-convex-lattice/upper-three-or-more-occupied-arms-3319/theorem.md
[3321]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[3323]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[3326]: https://github.com/blakestone-x/math/blob/55a4636055e8398039132c5820bebb3ab6596555/Erdos-132-convex-lattice/weak-minimum-shorter-paths-through-19-3326/theorem.md
