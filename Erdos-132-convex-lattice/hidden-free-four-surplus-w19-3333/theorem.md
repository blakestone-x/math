# Four surplus sites at R+2h=19 with no hidden leaves

**Theorem.** Let S consist of n distinct planar points, with its three largest attained distances normalized to D>1>d. Assume the minimum distance is at least sqrt(D²−1/4)−sqrt(3)/2, the diameter graph is a forest with h≥4 nontrivial components and no hidden leaves, and a retained path component has R≥4 vertices. If
    R+2h≥19 and n≤R+2h+4,
two distinct distances occur on at most n unordered pairs. Missing marks, cuts and pins are allowed. At the new boundary R+2h=19, this adds the n=23 cases (h,R)=(4,11),(5,9),(6,7),(7,5); n≤22 was already covered by [3330][three]. This is not unrestricted Erdős #132.

## Original ledger and the scale

The case R+2h≥20 is [3331][four]. Write W=R+2h=19, N=n−W≤4, p=D²−1, δ=1−d² and σ=D−1. The diameter is rare, so suppose 1 and d are both rich. The original weak minimum excludes selected seams. The six-induced-edge argument of [3331][four] still applies: for h=4 take edges 1,4,7 of the chosen path and one from each other component; for h=5 take edges 1 and 4 and one from each other component; for h≥6 take one from each of six components. All stipulated edges exist and are induced. Thus D≤sec(π/12)<26/25.

The extreme deficit cases δ≥p and δ≤2p/3 are exactly the original ones of [3331][four]; in the latter its bound 5−2h<0 is unchanged. In the remaining middle bands put B for bare components, T=h−B−1, q for occupied jumps, c=2q+x for the cut count, e,j,i for supported singles, ordinary doubles and pins, f=h−q−j for the remaining vacancies, M=s+b+w for missing switches, vacant legs and occupied arms. Write the active count a=R+2(h−1)+T+y, y≥0. The original unit-richness and population inequalities (1) of [3331][four] give f+M+i≤B−1 and
    N≥ M+2T+q+x+e+2i+y.                         (1)
All counts are original. The lower-middle calculation in [3331][four] uses only these inequalities and the local scale, giving excess at most 13−2h−(R−4)=17−W=−2.

## The only positive upper ledger has a forest rebate

In the upper middle p−2σ²≤δ<p, use the genuine Λ=R−4 strict centers and the idle base bound (3) of [3331][four] with κ=2. Its occupied-strip condition is still valid: if both T and w are positive, then a missing arm requires q≥1, so (1) forces T=q=w=1 and the general local allowance c+2w−1 equals c+w. In all other cases the standard c+w allowance applies.

As n−a=N+2−T−y and B=h−T−1, the idle count I₀ satisfies
    Λ+I₀≥Λ+2B+2−2(n−a)+e+2i
         ≥ W−8−2N+e+2i≥3+e+2i.
The raw upper charge of [3331][four] is M+r+k+2i−Λ−I₀, where r counts restored occupied strict centers and k≤e counts extra full columns. Before any internal saving this is at most M+r−3. As r≤e, (1) gives M+r≤4. Only equality needs a saving; it forces N=4, e=r and T=q=x=i=y=0. In particular j=6−r, since n−a=N+2.

When r>0, each occupied strict center requires its two consecutive near switches actually missing by [3321][marks]. Distinct centers use distinct consecutive pairs. A set of s missing indices contains at most s−1 consecutive pairs, since the switch indices are linearly ordered along this path and the adjacency graph on a subset is a forest. Thus M≥s≥r+1. Equality M+r=4 then forces r≤1. Here T=0 so no ambiguity with other paths' switches arises. In either remaining case the doubled sites are nonempty. The local opposite-shore rule in [3331][four] makes their d-contact graph a forest on vacancy positions, with the chosen nonbare component breaking the cyclic host even if every vacancy is filled. If r=1, the sole single has strict support; no ordinary double can nominate that nonterminal support, so the single is isolated inside F. There are no pins. Consequently all internal d-pairs cost at most |F|−1, saving the pair needed to close the upper excess.

[three]: https://github.com/blakestone-x/math/blob/490a8565bcb2b850133f6d842b5ca01c881a6e27/Erdos-132-convex-lattice/order-free-weak-minimum-population-criterion-3330/theorem.md
[four]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
