# Four surplus sites in an order-free weak-minimum diameter forest

**Theorem.** Let S be a set of n distinct planar points, with its three largest attained distances normalized to D>1>d. Assume its minimum distance is at least sqrt(D²−1/4)−sqrt(3)/2. Suppose the diameter graph is a forest with h≥4 nontrivial components and, after suppressing the strictly intermediate leaves of diameter fans, it has a retained path on R≥3 vertices. If
    R+2h≥20   and   n≤R+2h+4,
then at least two distinct distances each occur on at most n unordered pairs. There is no absolute bound on n; hidden leaves, cuts, pins and missing marks are allowed. This extends the population slack of [3330][3330] from three to four in the stated range, including the possibility of two hidden leaves. It does not resolve unrestricted Erdős #132.

## Original budget and preserved local scale

Let μ count unordered pairs, p=D²−1, δ=1−d², σ=D−1, and ρ=μ(1)−n. D is rare by the forest. Assume ρ≥1 and μ(d)>n. As in [3330][3330], the weak minimum excludes selected seams, and six induced original diameters give D≤sec(π/12)<26/25. If h≥6 take one from each of six components. If h=5 take the first and fourth edges of the chosen path and one from each other component; if h=4 take the first, fourth and seventh edges and one from each other component. The threshold ensures those edges exist, and suppression merely deletes leaves, so these are induced original edges.

Write u for the hidden count, a for the active count, B for the bare components, T=h−B−1 for other nonbare components besides the chosen path, q,g for occupied jumps and cut components, and c=2q+x for the cut endpoints (x≥0 and x=0 if q=0). Let e,j,i count singles, ordinary doubles and pins, respectively. Their set is F, and E denotes its supported singles/doubles. Write M=s+b+w for missing switches, vacant legs and occupied arms. With y≥0 the actual active population is a=R+2(h−1)+T+u+y (when T=0, y=0). Then n=a+c+e+j+i. Let a★ be the count of actual nonbare stars, at most h−B.

If δ≥p apply the original arbitrary-forest theorem [2081][2081]. If δ≤2p/3, original (4),(5) of [3202][3202] give μ(d)−n≤n−(a−u)−c−2h−1 by the raw argument of [3330][3330], hence at most 5−2h<0. These bands include all hidden leaves. In the middle bands 2p/3<δ<p, [3202][3202] §3 gives at most one double per vacancy and none at an occupied jump. With f=h−q−j≥0, original (5) reads
    ρ=B−f−(g−q)−M−i−u.
In particular f+M+i+u≤B−1. Substituting the actual population and c=2q+x gives
    4≥N:=n−R−2h≥2u+M+2T+q+x+e+2i+y.                    (1)

## Local counts on an actual hidden-free set

We use the local accounts (2),(3) of [3330][3330] on a set with no hidden leaves and the same original weak minimum and actual scale D<26/25, not its global population conclusion. The letters in these accounts refer to the set actually counted, which may be the reduced set below. Put Λ=max(0,R−4) for the genuine strict centers of its chosen retained path. In the strict lower band δ<p−2σ², D+d>2, and
    μ(d)−n ≤ n−a−c−3h+a★−Λ+f+3(s+b)+2w+i.             (2)
This is the raw lower strip, column and internal count before imposing richness. The strict credits in Λ are genuine four-edge windows, and none is used at R=3 or 4. The true terminal/bare/star and local pin-cap hypotheses are those checked in [3329][3329] and 3330. All internal distances in F are at most d.

In the upper middle band p−2σ²≤δ<p, the strip plus occupied-word exceptions costs at most c+w in every use here. If w=0 or T=0 this is the actual [3319][3319] local strip and mixed-arm account. For an original hidden-free set with T,w both positive, (1) instead forces T=q=w=1 because the missing arm requires an occupied jump. The general local allowance c+2w−1 in [3319][3319] is then also c+w. Each reduced set below either has w=0, or retains a single absent arm with T=0. Separately, at most s+b direct-vacant and combined direct/outer-switch exceptions are paid. The standard nonpin exterior column bill is at most a−Λ+r+k, where r counts restored occupied strict centers and k≤e counts extra full columns. Empty strict centers have no ordinary or terminal sources. As in [3328][3328] and [3329][3329], count the separate idle bare endpoints and, for R≥4, the two terminal pivots of the chosen nonstar path. They have no ordinary source if they have neither a true supported single/double nor an incident occupied jump; a normal XZ/XYZ fallback belongs to a true terminal leaf instead. Define κ=2 if R≥4 and 0 if R=3, and use
    I₀=max(0,2B+κ−2j−e−4q) ≥ 2B+κ−2(n−a)+e+2i .       (3)
The subtracted positions are distinct from strict centers and previously paid exceptions; (3) counts at most two candidate sites used per double, one per single and four per occupied jump. The pin exterior charge is at most 2i as in 3330. Thus, with elementary internal count |F|, upper excess is at most
    M+r+k+2i−Λ−I₀.                                    (4)

We will also use one elementary internal saving. Any double/double d-pair joins consecutive jumps across a genuinely bare component by the reciprocal opposite-shore test of [3298][3298]. The DD graph is therefore a subgraph of the cyclic jump graph with no edge across the chosen nonbare component, even if every jump is selected. It is a forest, since there is at most one double per jump. Hence, if E consists solely of doubles and is nonempty, it pays at most |E|−1. If there is one single whose support is a strict center, that single does not tie any double (a double needs an opposite-shore terminal support). In that case E also pays at most |E|−1 if doubles exist. These local arguments do not need the large-order supported-host theorem or rich unit after removing leaves.

## No hidden leaves

In the lower middle apply (2) with a≥R+3h−3−B and a★≤h−B; use f+M+i≤h−2 and M≤4. This gives
    μ(d)−n ≤ N−2h+1−Λ+2M ≤ 13−2h−Λ.
For R≥4 the last expression is 17−(R+2h)≤−3. For R=3, h≥9, and the bound is also negative.

In the upper middle, (3) gives I₀≥2h+κ−6−2N+e+2i. When R≥4, Λ+I₀≥R+2h−8−2N+e+2i≥4+e+2i. Since r≤e, k≤e and M+e≤4 by (1), (4) is nonpositive. If R=3, then h≥9, Λ=r=0 and I₀≥2h−14+e+2i≥4+e+2i, again enough.

## Original sets with hidden leaves: preservation and degree budget

By (1), u=1 or 2. Delete all hidden leaves to obtain S', the true hidden-free active forest on its retained path components with all inactive sites kept. Write n'=n−u, a'=a−u and use primes for new marks and multiplicities as needed. A hidden leaf has no unit edge to any original inactive site: in its pivot's diameter arc, every inactive site lies in both extreme unit disks, and squared distance to it is strictly convex in the arc angle where it is at most one at both ends. Consequently every ordinary jump/end, available strip, arm/leg mark and every supported list remains genuine, and the same weak minimum holds.

Every original hidden leaf has a diameter mate. At such an endpoint the [1899][1899] pinned degree bound gives at most two original d-targets in A∪C (the union of actives and cut sites), all of which have real diameter witnesses or their unit cut mates as witnesses. The same bound at target length one gives at most two unit pairs touching the hidden leaf, since no inactive unit edge is present. For d-targets in F, the original clip on an intermediate leaf forces the isolate target to be unit to one of its fan extremes (otherwise both extreme distances are at most d and the intermediate distance is strictly below d). In particular no pin ties a hidden leaf. It cannot be unit to both extremes, since no selected seam occurs. For each given extreme, only the first intermediate leaf from that end can tie such an isolate: the other extreme is at distance at most d from the isolate, the first intermediate is strictly below one, hence at most d, and the strict clip between them makes each further intermediate strictly below d. Across one given extreme and this nearest intermediate leaf, at most one isolate is possible by the unique inner unit/d-circle intersection of [3328][3328]. Thus the bound is one isolate target per eligible fan extreme across the entire fan; in particular the removed d-pair count ℓ is at most 4u. For u=2 with R≥6 we will have all original isolates in E be doubles and the chosen path the only nonbare component. A double's support on that path can only have index 1,2,R−1,R. The two extremes of any one fan are two apart in path index and, for R≥6, at most one lies in that eligible list. There are at most two affected fans, so in this case ℓ≤4+2=6. These counts only overestimate pairs with both ends removed.

Both original rich ranks 1 and d remain in S', since at most four and eight pairs respectively were deleted and the original rich multiplicities exceeded n (in these scopes n≥R+2h≥20 by (1)); D remains on the retained forest. No intermediate length is manufactured by deletion. The actual occupied-arm marks remain intact whenever they originally were (we check the possible unchanged missing arm below). Removing intermediate leaves contracts repeated steps in a diameter word, changing only the examined switch diagonals at the two bordering turns of each affected fan run. Hence M'≤M+2u. If the chosen path is the only nonbare component then there are exactly R−3 actual switch tests after removal; the more specific inequality M'≤b+w+min(R−3,s+2u) is also available in that case. Nothing here assumes that 1 remains rich.

## Exactly one hidden leaf

Now (1) gives M+e+q+x+2T+2i+y≤2, so w>0 could only have w=q=1. We separate the possibility of this one originally absent arm in the accounting: the arm status is unchanged after deletion, and then T=0; the applicable raw upper strip bound is c+w, already included in M'. Thus all formulae above for the reduced set also apply in this case (where the switch-change bound is read as M'≤M+2, counting w along with the unchanged b). In all other reduced rows w=0. We have f+M+i≤h−3 and n'≤R+2h+3. Using (2) on S', a'≥R+3h−3−B and a★≤h−B gives
    μ'(d)−n' ≤ n'−R−5h+3−Λ+f+3M'+i ≤ 13−2h−Λ,
because f+3M'+i≤h−3+2M+6≤h+7. This is at most −3 for R≥4 by R+2h≥20 and for R=3 by h≥9. Restoring at most four pairs and one site is harmless.

In the upper middle, the actual a'=R+2(h−1)+T+y and n'≤R+2h+3 give I₀≥2h+κ−12+e+2i by (3), so Λ+I₀≥6+e+2i for R≥4 (threshold R+2h≥20) and for R=3 (h≥9 and Λ=κ=0). Restore at most four pairs and one site after applying (4). The original excess is at most M+r−1, since k≤e and M'≤M+2. Only M+r=2 requires more. Then e+M≤2 implies no pins, no cuts, no other nonbare component and no surplus y. If M=2, e=0 and F consists of doubles, at least one by f≤h−3. Their forest saves one. If M=1 and r=1, e=1 and the single has a strict support. It cannot tie any double; the pure DD graph is a forest, and again save one. If M=0, r=2 is impossible: S' has at most two missing switches, and the local one-good-mark test [3321][3321] requires both successive near flags missing at any occupied strict center. Two missing flags can have at most one such common center in the chosen path. This closes the upper band.

## Exactly two hidden leaves

Here (1) forces N=4 and T=M=q=x=e=i=y=0. Thus a'=R+2(h−1), n'=R+2h+2, j=4, and f=h−4. The only nonbare component is the chosen path, all original marks are present, all four inactive sites are ordinary doubles, and M'≤min(4,R−3).

In the strict lower band (2) gives μ'(d)−n'≤−2h+a★−Λ+3M'. For R≥6, a★=0, so this is at most 16−(R+2h)≤−4. We restore at most six pairs and two sites. For R=4 or 5, h≥8 and M'≤2, a★=0, so the loss bound ℓ≤8 also suffices. For R=3, h≥9, M'=0 and the reduced star count is one, likewise sufficient.

In the upper middle I₀≥2h+κ−10 on S' by (3); when R≥4, Λ+I₀≥R+2h−12≥8, and when R=3, I₀≥8. The four doubles always save at least one internal pair by the DD forest. With r=k=i=0 the original excess is therefore at most
    M'−Λ−I₀−1+ℓ−2.
If R≥6, bound M'≤4 and ℓ≤6. If R≤5, use M'≤2 and ℓ≤8. Both yield a nonpositive excess. This proves the theorem.

## Immutable references

[1899]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[2081]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3298]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[3319]: https://github.com/blakestone-x/math/blob/2883ba292f0b1da3fa8c5fe58a3c3bf506381980/Erdos-132-convex-lattice/upper-three-or-more-occupied-arms-3319/theorem.md
[3321]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[3328]: https://github.com/blakestone-x/math/blob/bb63026bf1a1b1611655736dd78f9f5e59fae2ba/Erdos-132-convex-lattice/shorter-weak-minimum-hidden-leaves-through-19-3328/theorem.md
[3329]: https://github.com/blakestone-x/math/blob/edbe5d2c75976c1c24e7fca2e546c04a832876b8/Erdos-132-convex-lattice/vacant-end-short-forests-through-19-3329/theorem.md
[3330]: https://github.com/blakestone-x/math/blob/490a8565bcb2b850133f6d842b5ca01c881a6e27/Erdos-132-convex-lattice/order-free-weak-minimum-population-criterion-3330/theorem.md
