# Vacant-end savings in two short diameter forests through 19 sites

**Theorem.** Let S consist of n≤19 distinct planar sites, with its three largest distances normalized to D>1>d. Suppose its minimum is at least sqrt(D²−1/4)−sqrt(3)/2 and its diameter graph is a forest with h nontrivial components and a retained path of order R after suppressing strictly intermediate leaves of diameter fans. If (h,R) is (6,4) or (7,3), there are two distinct distances each occurring on at most n unordered pairs. There is no hidden-leaf, cut, pin, or mark restriction beyond the conditions stated. Here (h,R) uses an actual retained path, which need not be longest. This is not unrestricted Erdős #132.

Write μ for unordered multiplicity, ρ=μ(1)−n, p=D²−1, δ=1−d² and σ=D−1. The diameter is rare by the forest. Assume ρ≥1 and μ(d)>n. The local weak-minimum test cited in [3327][3327] excludes every selected seam, and at least six induced original diameter edges (one from each of six distinct components) give D≤sec(π/12)<26/25 by the original head exchange. For δ≥p apply [2081][2081] directly. At δ≤2p/3 apply the original [3202][3202] (4),(5), including all hidden leaves. They give μ(d)−n≤n−t−c−2h−1, where t is the retained active population and c the cut population; this follows from g≥q, ρ≥1 and the nonbare star count at most the nonbare component count, as in [3327][3327]. Since t≥R+2(h−1), this is nonpositive. Below we use 2p/3<δ<p.

## Budget on the actual original set

Write a for the original active size, u for hidden leaves, B for bare components, T=h−B−1 for other nonbare components besides the chosen path; q,g for occupied jumps and cut components; c=2q+x for cut sites, with x≥0, x=0 if q=0. Let M=s+b+w count absent switches, vacant legs and occupied arms; e,i,j count genuine singles, pins and ordinary doubles. Denote those singles/doubles by E and the union with pins by F. By [3202][3202] §3 at most one actual double is at a vacancy and none at an occupied jump, so f=h−q−j≥0. Its original identity (5) gives
    1≤ρ=B−f−(g−q)−M−i−u .
The actual population n=a+c+e+j+i and a≥R+2(h−1)+T+u then give
    N:=n−R−2h ≥ 2u+M+2T+q+x+e+2i .                 (1)
The maximum N is 3 for (6,4) and 2 for (7,3).

## Two raw middle-band counts; no richness needed on the counted set

Here state the counts for an actual hidden-free set with the same true path/components, geometric cap and weak minimum, and write its own letters n,a,c,M,e,i,j,f for its actual population and marks. These estimates can be used on the original set if u=0 or on the actual reduced set below. The short path does not need to be longest.

In the strict lower band 2p/3<δ<p−2σ², we have D+d>2. Use [3293][3293]'s local strip c−q+w and nonpin column count a+e−(2h−a★)+3(s+b)+w, where a★ is the number of actual nonbare stars. We retain **no** strict-interior long-path rebate. These counts use the actual marked/unmarked strips, special positions at true terminal pivots, bare ends and stars, and the comparisons in actual adjacent cells. In particular the true-star and bare tests do not require a nonstar path, as also used in [3327][3327]. All special positions are distinct within their original components except for the two terminal-pivot roles in a genuine star, already counted once in 2h−a★. The actual upper bounds on mate and flank lengths for the coarse special comparison are unaffected by path length. A missing active flag damages at most two special positions and an absent arm at most one, exactly as in 3293. Apply the local pin-to-polygon cap 2i from [3307][3307], using h≥3, δ<p and D²<2d². All pairs in F are at most d, so at most |F| internal pairs are at d. Summing before any richness budget gives
    μ(d)−n ≤ n−a−c−3h+a★+f+3(s+b)+2w+i
            ≤ n−R−5h+3−c+f+3(s+b)+2w+i .            (2)
The last line uses a≥R+3h−3−B and a★≤h−B. For an original hidden-free set, f+M+i≤B−1≤h−2 from the original budget, so (2) is at most n−R−2h−3−c≤0.

In the upper band p−2σ²≤δ<p we use the local actual-word counts of [3323][3323] and [3326][3326]. We allow a full base for every ordinary exterior column, with at most k≤e extra full columns because any extra full column needs a genuine single. We do not subtract any strict-interior rebate or add any strict-center restoration here. The separate direct vacant and combined switch/direct-or-outer bills are at most b+s. If T=0, the actual strip-plus-occupied-arm exception costs at most c+w, by [3319][3319]: a deficient jump saves at least one from c_J+w_J, and the possible mixed exceptions for terminal leaves of the unique nonbare path use distinct occupied jumps. If w=0 the same bound is just c, without a T condition. These local rules refer to actual words, switches, marks and occupied cells present in the set being counted. If a necessary word cannot fit on a short path there is no such passed word, not an extra charge. For original hidden-free sets, (1) implies w=0 or T=0: w>0 costs both a missing arm and an occupied jump, while T>0 separately costs two. The reduced sets below always have w=0.

We can then subtract idle columns. At every bare endpoint, and at either terminal pivot of the actual chosen four-vertex path (only for R=4), a standard nonpin column is idle if it has no actual single/double support and no incident occupied jump, by the actual tests used in [3328][3328]. Indeed no genuine XZ or standard mixed XYZ fallback belongs at a bare endpoint or a nonstar terminal pivot; such fallback owners are actual terminal leaves in a multiedge component. Any supported double/single column source must support the owner at unit length, and an ordinary exit needs an incident occupied jump. Direct and missing-flag exceptions were already charged separately. Thus the idle bases are disjoint from those exception bills. Put κ=2 at R=4 and κ=0 at R=3, where we do not count any star-pivot idle. Counting distinct candidate sites and deleting at most two per actual double, one per single, and four per occupied jump gives the usable count
    I₀=max(0,2B+κ−2j−e−4q).
Since c≥2q and n=a+c+e+j+i, we also have
    I₀≥2B+κ−2(n−a)+e+2i.                           (3)
Thus the nonpin exterior and strip counts together cost at most a+c+M+e−I₀. Including pin exterior at most 2i and the elementary internal F count |F| gives
    μ(d)−n≤ M+e+2i−I₀.                              (4)
When F is nonempty and consists solely of ordinary doubles in a proper subset of the h vacancy positions, one more may be saved. By the local reciprocal opposite-shore argument in [3298][3298], a d-edge between actual doubles requires two different neighboring jumps across a common bare component (each selected junction needs an opposite-shore support in the other). Thus these d-edges are contained in the subgraph induced by the selected jump positions in the cyclic h-gap graph. There is at most one real double per jump, so a proper subset gives a forest and at most |F|−1 pairs. The argument neither needs a long-path host nor any assumption on missing switch marks.

## Upper band with no original hidden leaf

For (h,R)=(6,4) we have a≥14+T, B=5−T. Formula (3) with n≤19 gives I₀≥2+e+2i. Therefore (4) closes whenever M≤2. If M=3, (1) forces n=19, q=e=i=T=0. The actual active population is 14 (the chosen path and five bares), and j=5, all at distinct vacancies among six gap positions. The preceding elementary forest saving reduces M−2 from one to zero.

For (h,R)=(7,3), a≥15+T, B=6−T. Formula (3) with κ=0 gives I₀≥4+e+2i, and M≤2, so (4) is strictly negative. This proves all original no-hidden cases.

## The unique hidden leaf and both remaining bands

When u≥1, (1) forces u=1, T=i=0 and e+M+q+x≤1 at (6,4) and zero at (7,3). The unique hidden leaf H belongs to the chosen path component, and w=0 because a missing arm needs q≥1. Delete H to obtain S' of size n'=n−1, as in [3328][3328]. The original d-incidence loss ℓ is at most four: at most two active/cut targets by the original pinned diameter cap and at most one supported-isolate target per extreme of H's fan by strict arc clipping and the inner circle intersection. There are no pins here. The top three ranks are preserved (unit loses at most two pairs; d at most four, and each originally was rich; D remains). The minimum still holds; actual ordinary jumps, terminals, arms, legs, cuts and supported lists survive, as the hidden leaf has no unit contact with an inactive site. On S' all switches are in the unique nonbare component. There is only one tested switch on the retained four-path and none on the three-path. Thus M'≤M+1 at R=4 and M'=M=0 at R=3. These estimates for S' do not assert that its unit length remains rich.

In the lower middle use (2) on S' before any richness budget. At (6,4), f+M≤3, M≤1 and M'≤M+1, hence f+3M'≤8. Then μ'(d)−n'≤18−4−30+3+8=−5. At (7,3) the original budget forces n=19,q=e=i=M=0, a=16, j=3 and f=4; hence μ'(d)−n'≤18−3−35+3+4=−13. Restoring at most four pairs and one vertex makes neither bound positive.

In the upper middle apply (3),(4) on S', with w=i=0 as just checked and the ordinary roles unchanged. At (6,4), a'=14, B=5, n'≤18, so I₀≥4+e. Adding the deleted H gives
    μ(d)−n≤M'+e−(4+e)+ℓ−1≤M.
If M=1, (1) forces n=19 and e=q=0. There are precisely four true doubles (n−a=4), a proper subset of the six jump positions, with no pins or singles. The elementary forest saving in S' makes the bound zero. At (7,3), a'=15,n'=18,B=6,M'=e=0 and I₀≥6, so μ(d)−n≤−6+4−1<0. This completes the stated cases.

## Immutable references

[2081]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3293]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[3298]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[3307]: https://github.com/blakestone-x/math/blob/9b2b326eef2e5c7ca51b4967256e438a108e6b13/Erdos-132-convex-lattice/strict-lower-middle-original-pins-3307/theorem.md
[3319]: https://github.com/blakestone-x/math/blob/2883ba292f0b1da3fa8c5fe58a3c3bf506381980/Erdos-132-convex-lattice/upper-three-or-more-occupied-arms-3319/theorem.md
[3323]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[3326]: https://github.com/blakestone-x/math/blob/55a4636055e8398039132c5820bebb3ab6596555/Erdos-132-convex-lattice/weak-minimum-shorter-paths-through-19-3326/theorem.md
[3327]: https://github.com/blakestone-x/math/blob/44fea8de350f2a35b7e32f6266a82900d39a2ce2/Erdos-132-convex-lattice/weak-minimum-short-forests-through-19-3327/theorem.md
[3328]: https://github.com/blakestone-x/math/blob/bb63026bf1a1b1611655736dd78f9f5e59fae2ba/Erdos-132-convex-lattice/shorter-weak-minimum-hidden-leaves-through-19-3328/theorem.md
