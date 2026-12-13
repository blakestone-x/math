# Fathom proof batch 2227

The [theorem](../Erdos-132-convex-lattice/spaced-regular-diameter-path-forest-rarity-2227/theorem.md) establishes two rare distances when the diameter endpoints arise from an odd regular polygon by deleting at least four vertices separated by at least five diameter-traversal steps, with arbitrary other sites. The proof separately treats the actual second distance above or equal to the corresponding chord rank. The result does not apply to arbitrary caterpillars.

## Independent audit

# Independent internal mathematical audit: spaced regular path forests (2227)

**Verdict: PASS on the following exact files.** This is a nonauthor internal mathematical review by the rank-matching referee, not formal verification or external peer review.

```
fb7cb32cea41fffb845ece1aba122204668febc24b134910606f441b122ddf64  replay.txt
5adf741bb1a6483d88beab4434b1f900e60dcc70b59a8b2cacd1ee9de66a94e2  theorem.md
7cd9c312be8a8441c663c111dea340296eefc1434792a395b4d93676ca7ac8c8  verify.py
```

SHA-256 of the three raw file contents concatenated in the order shown: ee7e3ac6c8465b4cad3222266e77725117c438e15c100b48438bf05992cbe633.

## Independent reconstruction

1. The traversal map is multiplication by (H−1)/2 with inverse −2. The forbidden small strides preclude adjacent angular holes, a common survivor flanked by holes, and any lost–lost D or L pair. There are H−3h distinct seams and H−4h windows. The construction cited in 2100 applies with run sizes at least four.
2. For M>L, deleting the extras with no M-partner preserves both top pair sets. The reduced 1867 inequalities with no active marks give N₂≥A−3q+i+1 and q≥i+1. An inactive–inactive cut exposes both ends strictly. A counted hull double is clean, and no counted nonvertex double can be an endpoint of any cut. Since a cut separates the two ends of either occupied gap, the half-lens test excludes that gap as the support gap of any counted double. Both gaps at each occupied simultaneous jump are distinct nonseams and are used only once. Thus ε≥H−3h−q+i+1≥h+i+1>2i. Every such seam is the radius-r copy of a retained pivot, giving m≤1−r on the full set.
3. At d≤M−3m/4 the 2106 bounds apply to active incidences and the M-supported layer, including supports among extras. A putative minimum neighbor of a selected seam sharing just one support would violate M²−d²>4m sin a. Otherwise its displacement points toward the origin with cosine ≥3/4 while its witness normal projects outward with cosine >.8, incompatible with the positive projection forced by that witness. For each connected component on I the incident B sites are within (i+1)m; the corresponding normals have pairwise chord below 1.2 and unwrap into an arc of width <2 asin(.6). Its center can be perturbed to orient every I-to-B edge outward while assigning each internal I-edge exactly once. At most three outgoing rays fit in an open semicircle at minimum separation 60°. The resulting inequality is μ(m)≤n+2i−ε<n, including the boundary d=M−3m/4.
4. At d>M−3m/4, maximizing pairs in the full M-body really have two tight outer constraints at each endpoint: otherwise the antipodal maximum on a smooth arc would put an excluded outer center inside a convex body. Distinct exceptional corners are separated by at most WJ<L by hole spacing. A cut therefore forces W+r≥M. The resulting bounds on 1−r and 2−M give d>L, d>rD and M²−d²<D²−M². I checked the actual accounts of 2171 §§2–4: every window diagonal L and every inner tie (bounded by the geometric seam distance rD by its §3 monotonicity) is strictly below d, including endpoint and shared-bisector cases. With those two payments gone, only the two inward slots per window remain. Nothing in the separate terminal, jump or single budgets needs this unspent third unit. Replacing 3V by 2V in that sum gives 2n−ℓ, without assuming a stronger generic version of 2171.
5. For M=L I checked the distinct comparisons W+r>B and E²>f_{cos 4a}(W)>J²; the latter uses sin 4a>sin 3a. When d<B, absence of either eligible outer B partner on every regular double requires holes exactly six steps apart, hence j≤h+k₆ and i≤k₆−1. Some exceptional double is forced. Its surviving offset-four contacts put d>J and the margin is at least 2(h−k₆)+1. No assumption that B is realized is needed here.
6. When B<d<G, the two monotone exceptional tests allow both sides of β=a and at most 4h outer-single pairs. The ordinary endpoints of the exceptional arcs differ from their own hole by traversal stride three, hence are never at any hole. Distinct exceptional doubles are within WJ<E. All arc endpoints are therefore pairwise within B, and two successive short-arc disk tests extend this to the entire union of arcs. The only possible longer extra pair joins an exceptional position to the radius-r copy of its specific hole. The charge s+y is safe even with many holes. At d=B this exceptional pairing is impossible since W+r lies strictly between B and L. Then 2k≥H+2 forces E, and the stricter core separation W+Q_B<E leaves at most k+2i+2y≤n−1 pairs at the actual fourth rank, not necessarily E.

I reproduced the supplied exact scalar guards and all 27,028 ordered-gap test cases. Supplementary independent numerical stress checks of the length and cut inequalities passed at 80-digit precision on 12,750 (H,M) samples, including H=21 and 10^10+1. These checks are not the basis of the all-orders implications.

The scope is the specified spaced deletions with h≥4; no generic path-forest or unrestricted-conjecture conclusion is implied.

