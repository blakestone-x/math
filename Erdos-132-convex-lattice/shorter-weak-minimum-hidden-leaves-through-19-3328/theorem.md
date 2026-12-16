# Two short 19-site diameter-forest families with hidden leaves

**Theorem.** Let S be a set of n≤19 distinct planar sites with three largest attained distances D>1>d after normalization, and minimum distance at least sqrt(D²−1/4)−sqrt(3)/2. Suppose its diameter graph is a forest with h nontrivial components and a retained path of order R (vertices counted after suppressing strictly intermediate fan leaves). If (h,R)=(5,6) or (6,5), then two distinct distances each occur on at most n unordered pairs. Hidden leaves, cuts, pins and missing marks are not restricted. This removes the no-hidden-leaf assumption in these two cases of [3327][3327]; it does not prove unrestricted Erdős #132.

The diameter D is rare by the forest condition. Assume μ(1)>n and μ(d)>n, where μ counts unordered pairs. Write p=D²−1, δ=1−d², σ=D−1. The original weak minimum excludes selected seams and the six genuine induced diameter edges give D≤sec(π/12)<26/25, with the actual choices in [3327][3327]. If the original diameter forest has no hidden leaves, 3327 applies. For δ≥p, [2081][2081] applies directly to all original hidden leaves. At δ≤2p/3, [3202][3202] (4),(5) on the original set give μ(d)−n≤n−t−c−2h−1, where t is the number of retained actives and c the cut population, just as in 3327. Since t≥R+2(h−1), this is negative in both ranges of (h,R). It remains to consider 2p/3<δ<p and at least one original hidden leaf.

## Exact original population

Use 3327's counts: u hidden leaves, B bare components, T=h−B−1 other nonbare components besides the chosen path, q occupied jumps, g cut components, c=2q+x cut sites (x≥0 and x=0 if q=0), i pins, j ordinary doubles, e singles, f=h−q−j empty vacancies, M=s+b+w absent switch marks, vacant legs and occupied arms respectively. At most one ordinary double exists per vacant jump by [3202][3202] §3. Identity (5) there gives 1≤μ(1)−n=B−f−(g−q)−M−i−u. In particular f+M+i+u≤B−1. Combining the original population n=a+c+j+e+i and a≥R+2(h−1)+T+u gives
    n−R−2h ≥ 2u+M+2T+q+x+e+2i.
Here u≥1 and n−R−2h≤3 or ≤2. Thus u=1, T=i=0, B=h−1, and e+M+q+x≤1 for (5,6) or 0 for (6,5). All components except the chosen path are bare. The active count is exactly a=R+2(h−1)+1. There are no missing occupied arms (one would require both M≥1 and q≥1).

The complete relaxed rows (n,q,M,e,f,j) for (5,6) are
    (18,0,0,0,2,3), (19,0,0,0,1,4), (19,0,1,0,1,4),
    (19,0,0,1,2,3), (19,1,0,0,2,2).
For (6,5) the only row is (19,0,0,0,3,3). In every row x=0. These follow by using the displayed population and f≤B−M−2; no row is asserted to be realizable.

## Delete the unique hidden leaf and retain the ranks

Write H for the hidden leaf and P,Q for its fan extremes. In the original set, [1899][1899] at the diameter endpoint H gives at most two d-neighbors among the actives and cut endpoints jointly: every active has an original diameter mate as an exposing witness at scale D, and every cut site has its unit cut mate as an exposing witness at scale ≤D. Every other site is a supported isolate. As in [3325][3325], a supported isolate tying H must be unit to one of P,Q by strict clipping along the original diameter arc, and at most one such tie is possible per extreme by the inner intersection of its unit circle with the d-circle at H. These are original pair counts, not lower-order inferences. Thus at most four d-pairs are lost. If R=6 and e=0, only ordinary doubles can be the isolate targets. Their eligible supports along the long path are positions 1,2,5,6. The two extremes of a fan differ by two in path index, so at most one of them can be eligible, and in those rows at most three d-pairs are lost. We make no analogous one-end assertion for R=5.

Delete H to obtain S' with n'=n−1 and a'=a−1. The three top ranks and the weak minimum are unchanged as in 3325: D still occurs, at most two unit pairs touching H were lost (actual active switch rule; no inactive unit by strict clipping at radius one), and at most four third-rank pairs were lost. The two rich original multiplicities ensure both 1 and d still occur. Cut populations, arms, vacant legs, originals of all doubles and singles, and their supports and gaps are unchanged. Contracting the two same-direction steps about H changes the tested switch diagonal at at most two bordering turns; let M'≤M+2 be the number of missing switches and vacant legs in S'. There are still no missing arms. We apply only raw local counts on this actual hidden-free S', never assume that unit richness survived.

## Strict lower middle on S'

At 2p/3<δ<p−2σ² the local [3293][3293] strip and exterior counts as in [3326][3326] give, before imposing its richness ledger,
    μ'(d)−n' ≤ n'−2R−5h+6−c+f+3M'.
For clarity the inputs are actual no selected seam, D<26/25, D+d>2, pin-free and hidden-free with genuine switch/vacancy roles; there are R−4 actual four-step interior windows and the appropriate adjacent terminal cells. Summing the raw strip c−q, exterior a'+e−(2h+R−4)+3M' and internal e+j yields the stated inequality using n'=a'+c+e+j, j=h−q−f and a'=R+2(h−1). For (5,6), n'≤18 and f+3M≤4, so the right side is at most 18−12−25+6+4+6=−3. For (6,5) it is at most 18−10−30+6+3+6=−7. Restoring at most four pairs when restoring one site proves μ(d)≤n.

## Upper middle on S': count all guaranteed idle ends

At p−2σ²≤δ<p use the local strip/word/column charges of [3323][3323], [3326][3326] on S'. The original geometric hypotheses hold; the only possible absent flags are genuine switches or vacant legs. Standard exterior nonpin columns cost at most a'−(R−4)+r+k, where r counts restored bases for occupied strict centers and k≤e is the possible extra full-column count. The strip cost is at most c, and missing flags (including a jointly paid direct/outer switch exception) separately cost at most M'. These use only actual units in the original slot predicates on S', not an order bound or a positive unit ledger there.

In addition, an actual bare endpoint or a terminal pivot of the chosen nonstar path is idle if it supports no single or ordinary double and is incident to no occupied jump, using the local idle rule of [3314][3314]. Indeed after the separate direct/outer switch and missing-leg payments, the standard XZ or XYZ fallback owner is a true terminal leaf, not such a pivot or bare endpoint; a double needs a unit support at the owner and a cut exit needs an occupied gap there. These are exactly the local owner checks of [3295][3295] used in 3323. In particular loss of a switch elsewhere does not create a new source at an idle end. These idle bases are disjoint from all strict-center bases and from the missing-flag bill. There are 2B+2 candidate sites (both bare endpoints and the two actual terminal pivots). The j doubles support at most 2j such sites, any singles remove at most e, and each occupied jump excludes at most four. We may therefore subtract
    I₀ = max(0,2B+2−2j−e−4q)
from the stated nonpin columns.

There is at most one single. If a strict center is occupied, it carries that sole single. A strict support cannot be an opposite-shore terminal nominee of any double, so the single is isolated inside E. The entire supported d-graph on E, of order at most four, is a forest. To see this, all double/double edges run only between adjacent vacancies around a true common bare by the local reciprocal opposite-shore test in [3298][3298]; they are subedges of an h-cycle, with h≥5, so yield no triangle. A triangle with a single needs its unique support to belong to both opposite shores for two tying doubles. Such doubles use distinct endpoints of the same bare edge in their chosen shores, hence require different endpoints on their opposite shores, so no single can join both. These are the actual four-terminal tests, not a whole support-forest theorem on S'. No even cycle occurs in a planar diameter graph at d, as used in 3298; a nonempty E has only distances at most d. Thus |E|−r−1 is a valid bound for internal d-pairs, using j≥2 so that a component remains after paying the r isolated singles.

Adding the disjoint charges and restoring the H pairs gives, with ℓ the original number of incident d-pairs lost,
    μ(d)−n ≤ M'+k−(R−4)−I₀−1+ℓ−1
            ≤ M+e+ℓ−(R−4)−I₀.
For R=6 the latter may be written M+e+ℓ−2−I₀. The five rows above have I₀≥4,2,2,3,2 respectively, and ℓ≤3,3,3,4,3 respectively. Each bound is nonpositive. For R=5, I₀≥12−6=6 and ℓ≤4, giving at most 4−1−6<0. Therefore d and D are rare in all remaining cases.

## Immutable references

[1899]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[2081]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3293]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[3295]: https://github.com/blakestone-x/math/blob/e4671b9d047539ac043439ebb384dd815d5b528c/Erdos-132-convex-lattice/upper-middle-one-missing-occupied-arm-3295/theorem.md
[3298]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[3314]: https://github.com/blakestone-x/math/blob/b87a42ebd57f64957a04a311a697cf009227e466/Erdos-132-convex-lattice/upper-mixed-order-eight-closure-3314/theorem.md
[3323]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[3325]: https://github.com/blakestone-x/math/blob/e434385f0faa906ede706da75751dfba21456d41/Erdos-132-convex-lattice/nineteen-weak-minimum-long-path-hidden-leaves-3325/theorem.md
[3326]: https://github.com/blakestone-x/math/blob/55a4636055e8398039132c5820bebb3ab6596555/Erdos-132-convex-lattice/weak-minimum-shorter-paths-through-19-3326/theorem.md
[3327]: https://github.com/blakestone-x/math/blob/44fea8de350f2a35b7e32f6266a82900d39a2ce2/Erdos-132-convex-lattice/weak-minimum-short-forests-through-19-3327/theorem.md
