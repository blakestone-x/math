# An order-free population criterion for weak-minimum diameter forests

**Theorem.** Let S be a finite planar set of n distinct points. Normalize its three largest attained distances to D>1>d, and assume its minimum is at least sqrt(D²−1/4)−sqrt(3)/2. Suppose its diameter graph is a forest with h≥4 nontrivial components, and that after suppressing the strictly intermediate leaves of diameter fans it has a retained path of order R≥3. If
    R+2h≥16  and  n≤R+2h+3,
then two distinct distances each occur on at most n unordered pairs. There is no hidden-leaf, cut, pin, mark, or absolute order restriction. This does not assert unrestricted Erdős #132. At n=19, R+2h≥16 already implies the population condition.

## Original geometry and population

Write μ for unordered multiplicity, p=D²−1, δ=1−d², σ=D−1, and ρ=μ(1)−n. The diameter is rare by the forest. Suppose ρ≥1 and μ(d)>n. The weak-minimum test of [3326][3326] excludes original selected seams. There are six induced original diameter edges: choose one from six components if h≥6; for h=5 choose the edges in path positions 1 and 4, and one from each other component; for h=4 choose positions 1, 4 and 7, and one from each other component. Those positions exist since the threshold gives R≥6 when h=5 and R≥8 when h=4. They are induced since suppression removes leaves only. Head exchange as in 3326 gives D≤sec(π/12)<26/25.

Use a for the active size, u for hidden leaves, t=a−u, B for bare components, and T=h−B−1 for other nonbare components besides the chosen path. Write q,g for occupied jumps and cut components, and c=2q+x for cut size (x≥0, zero if q=0). The numbers of missing switch, vacant-leg and occupied-arm marks are s,b,w, with M=s+b+w. Let i,e,j count pins, supported singles and ordinary doubles. Their union outside the active and cut sites is F, and E is its supported part. Numerically, n=a+c+e+j+i and a≥R+2(h−1)+T+u. The star count a★ is at most h−B.

For δ≥p apply [2081][2081] directly. For δ≤2p/3 combine original (4),(5) of [3202][3202] to get μ(d)−n≤n−t−c−2h−1, as in [3329][3329]. This covers the original hidden leaves, and by t≥R+2(h−1) and n≤R+2h+3 gives at most 4−2h<0. Below 2p/3<δ<p. By 3202 §3, there is at most one ordinary double per vacant jump and none at occupied jumps, so f=h−q−j≥0. Original (5) reads ρ=B−f−(g−q)−M−i−u. In particular f+M+i+u≤B−1, and retaining the actual c term when inserting j into n gives
    3≥N:=n−R−2h≥2u+M+2T+q+x+e+2i .                 (1)
Therefore w=0 or T=0, since an arm defect requires q≥1 and a nonzero T separately costs at least two.

## Local counts to be used at an actual hidden-free set

These counts may be used in that set whether or not its unit length is rich. In the lower middle band 2p/3<δ<p−2σ², so D+d>2, the raw strip and column account of [3293][3293], [3326][3326] and [3329][3329] gives
    μ(d)−n ≤ n−a−c−3h+a★−Λ+f+3(s+b)+2w+i,             (2)
where we may choose Λ=0 or count all R−4 strict-window rebates on a chosen path with R≥5. Specifically the actual strip costs c−q+w, nonpin exterior columns cost a+e−(2h−a★+Λ)+3(s+b)+w, pin exterior costs at most 2i, and the elementary internal F cost is |F| since its pairs are at most d. These are local angular/budget charges, not the finite-order conclusions: for nonzero Λ the windows are genuine four-edge portions of the chosen path; special marked and true-star comparisons need only their real neighboring cells and the same scale. If Λ=0 no such windows are invoked. The pin ray cap, as used in 3326 and 3329, uses actual origins and cut witnesses, h≥3 and D²<2d².

In the upper middle band p−2σ²≤δ<p use the local actual-word count in [3323][3323] and [3329][3329]. With w=0 or T=0 the strip plus occupied mixed-word exceptions cost at most c+w by [3319][3319], and the vacant and combined direct/outer switch bills cost at most b+s. The standard nonpin exterior columns cost at most a+k, k≤e (an extra full column needs a single). Alternatively reserve the Λ=R−4 strict-interior bases of the chosen path when R≥5, paying a−Λ+r+k where r counts restored occupied strict centers. Those counts concern genuine slot owners and passed units; in a short path no missing word is inferred. Each empty strict center has neither a double/exit nor an XZ/XYZ terminal owner. Independently subtract any true idle bare endpoints and, when R≥4, the chosen path's two terminal pivots, as in [3328][3328], [3329][3329]. With neither an actual single/double supported at the site nor an incident occupied jump, it has no standard exterior source: a cut exit needs the jump, a single/double needs that unit support, and normal XZ/XYZ fallback charges belong to true terminal leaves, not these sites. Direct and switch/arm exceptions have already been paid separately. These idle positions are disjoint from the strict centers. With κ=2 when R≥4 and 0 when R=3, the guaranteed idle count is
    I₀=max(0,2B+κ−2j−e−4q) ≥ 2B+κ−2(n−a)+e+2i .      (3)
This just counts distinct candidate sites and excludes at most two per double, one per single and four per occupied jump. One may use either or both idle/strict rebates, or omit either. These upper statements apply on the actual original set when u=0 and on the reduced set below when w=0.

We will use two further local consequences. First, a double/double d-edge can only join consecutive jumps across a true bare component ([3298][3298]); reciprocal opposite-shore nominations require two distinct actual shared terminal endpoints. Thus doubles in a proper subset of jump positions have a forest on their d-edges, since at most one occupies each position. If E has at most four sites and at most one single, its d-graph is also a forest: double triangles cannot exist on the h-cycle, h≥4, and a triangle with two doubles and the single is excluded because the two doubles use different selected endpoints of the common bare, so their opposite-shore nominations cannot share the single's unit support. An even cycle is impossible in a planar diameter graph, and all lengths in E are at most d. Second, if there is a vacant strict center opening the path through the local support host, the actual E graph is a forest at arbitrary size: the same-component adjacency, at most one bridge per true gap, and bare double shortcuts are exactly the local [3298][3298]/[3319][3319] argument applied in [3323][3323]. An occupied strict center in the applications below has the only actual single by (1) or by the hidden budget; its d-vertex in E is isolated since no ordinary double can nominate a strict nonterminal support. The absence of any actual other single suffices, with no additional claim on adjacent single pairs.

## No original hidden leaf

In the lower middle put Λ=0 in (2), use a≥R+3h−3−B, a★≤h−B, and f+M+i≤h−2. The result is μ(d)−n≤N−3−c≤0.

In the upper middle first take h≥6. From (3) and a≥R+2(h−1)+T, B=h−T−1, there are at least 2h+κ−6−2N+e+2i idle bases. Ignore any strict-window credits and use k≤e, at most 2i pin exterior pairs, and |F| internal pairs. The upper excess is at most
    μ(d)−n ≤ M−(2h+κ−6−2N).
For h≥7,R≥4 and h≥8,R=3 the parenthesis is at least four and M≤3. At h=6,R≥4 or h=7,R=3 it is at least two, so only M=3 can require an extra pair. In that case (1) forces N=3 and T=q=x=e=i=0. Consequently a=R+2(h−1) and exactly five doubles remain (n−a=5), in a proper subset of h≥6 positions. Their forest saves the required extra pair, with no pin pairs. The condition R+2h≥16 excludes h=6,R=3.

If h=4 or 5, then R≥6 and Λ=R−4≥2. Use the strict-window credit and no idle-end credit. For s≤1 the [3321][3321] one-good-mark lemma makes every strict center empty of singles. For s≥2, (1) gives e≤1; with at least two strict centers, the actual host opens through one of them, and any occupied strict center has an isolated single in E as above. So E costs at most |E|−r−L with L=1 if j>0, 0 otherwise. A pin (i≤1) leaves M≤1 and no missing arm, since i=1 uses two of the budget and an arm defect would use two more. At a vacancy the local radial proof of [3313][3313] forbids a pin-to-E tie unless both legs are absent. It also forbids seam insertions, and at a fully armed singleton occupied jump rules out any supported target. If i=1 and q>0, (1) gives q=1 and x=0, so this occupied jump is exactly a singleton and the literal local test applies. Thus no internal pin edge is present. Combining counts gives
    μ(d)−n ≤ M+k+i−Λ−L ≤ N−q−Λ−L.
If q≤1 then f≤h−2 gives j≥1, hence L=1; if q≥2 use L=0. Either way the bound is nonpositive.

## One original hidden leaf, all remaining bands

If u≥1, (1) forces u=1, T=i=0 and M+q+x+e≤1. The only nonbare component is the chosen path with one hidden leaf H, so a=R+2(h−1)+1 and w=0. Delete H as in [3328][3328]; write primes for the actual reduced order, counts and multiplicity (ordinary roles and populations otherwise unchanged). There are at most two original d-pairs from H to original actives/cuts by the pinned diameter bound used there, and at most one supported-isolate tie per extreme of H's fan (short-arc clip and the inner circle intersection). Thus the d-incidence loss ℓ≤4. If R≥6 and M=1, then e=0 and a double can use only indices 1,2,R−1,R on the path. Extremes differ by two in path index, and at most one can have an eligible index, so ℓ≤3 in that case. The three original ranks remain since D survives and at most two unit pairs and four third-rank pairs were deleted from the two originally rich ranks; a hidden leaf has no unit edge to an inactive site. The weak minimum, cuts and all ordinary roles are preserved. Only switch marks may change at the ends of the contracted fan run, giving M'≤M+2; for R=4 the sole switch gives M'≤M+1, and for R=3 there is no switch, so M'=M. We use the raw local counts on S' without any hypothesis of rich unit after deletion.

For the strict lower middle use (2) with Λ=max(0,R−4). Here a'=R+2(h−1), n'≤R+2h+2, and f+M≤h−3. For R≥4 the reduced chosen path is a nonstar and a★=0. Thus using f+3M'≤h−3+2M+6≤h+5 gives
    μ'(d)−n' ≤ −2h+9−Λ = 13−(R+2h) ≤ −3.
For R=3 use a★=1, Λ=0 and f+3M'=f+3M≤h−1 to get at most −2h+4. Restoring at most four pairs and one site leaves a nonpositive excess.

For the upper middle, (3) on S' gives I₀≥2h+κ−10+e because B=h−1 and n'−a'≤4. If R=3 then h≥7, M'=M≤1 and e≤1; use no strict-window or forest saving. The original excess after restoring H is at most M+e−I₀+ℓ−1≤0. If R=4 then h≥6 and M'≤M+1; the bound with no strict-window or forest saving is at most M. If M=1, e=q=0, and E consists of at least one and at most four doubles (indeed j≥2), spread over a proper subset of the h≥6 positions. Its forest saves the one remaining pair; otherwise the bound was nonpositive.

Finally let R≥5 and use Λ=R−4. There are at most four actual E sites, at most one single, and j≥h−q−(h−3)≥2. The small E graph is a forest by the triangle test above and has at least r+1 components (any occupied strict center contains the sole single and is isolated, and there are actual doubles). After paying |E|−r−1 and restoring H,
    μ(d)−n ≤ M'+e−Λ−I₀−1+ℓ−1
            ≤ M+ℓ−(R+2h−12).
Here κ=2. If M=0 this is nonpositive because ℓ≤4 and R+2h≥16. If M=1 and R≥6 use ℓ≤3. If M=1 and R=5, then h≥6 and R+2h≥17, so ℓ≤4 is enough. This closes all cases.

## Immutable references

[2081]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3293]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[3298]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[3313]: https://github.com/blakestone-x/math/blob/437d1222e0a74ae36d6d35e9b30e85bbc75893b7/Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313/theorem.md
[3319]: https://github.com/blakestone-x/math/blob/2883ba292f0b1da3fa8c5fe58a3c3bf506381980/Erdos-132-convex-lattice/upper-three-or-more-occupied-arms-3319/theorem.md
[3321]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[3323]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[3326]: https://github.com/blakestone-x/math/blob/55a4636055e8398039132c5820bebb3ab6596555/Erdos-132-convex-lattice/weak-minimum-shorter-paths-through-19-3326/theorem.md
[3327]: https://github.com/blakestone-x/math/blob/44fea8de350f2a35b7e32f6266a82900d39a2ce2/Erdos-132-convex-lattice/weak-minimum-short-forests-through-19-3327/theorem.md
[3328]: https://github.com/blakestone-x/math/blob/bb63026bf1a1b1611655736dd78f9f5e59fae2ba/Erdos-132-convex-lattice/shorter-weak-minimum-hidden-leaves-through-19-3328/theorem.md
[3329]: https://github.com/blakestone-x/math/blob/edbe5d2c75976c1c24e7fca2e546c04a832876b8/Erdos-132-convex-lattice/vacant-end-short-forests-through-19-3329/theorem.md
