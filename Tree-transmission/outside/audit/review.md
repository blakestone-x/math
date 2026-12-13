# Referee report on Two leaves at the center

**12 December 2026 · PASS after correction of equation (6)**

I found an error in the first draft's attachment shift. The revised manuscript corrects that identity and both sign cases. The extremal shape, sharp cutoff at order 21, rank formula and finite exception table stand. I reviewed the revised TeX with SHA-256 `f8a06867d22a0b89a05ddfb6d5767f093853eb08c78c32b756163013b8441be3`. This is an internal mathematical review. External review and formal verification remain pending.

## Correction and downstream inequalities

Take a group of $t$ moved vertices with mean coefficient $U$. With the paper's labels, the fixed coefficients sum to $-tU$, so their contribution to the inward change is $t[2(S+\chi v)+tU]$. The moved vertices contribute $tU[2(s+\chi)-(n-t)]$. Since $2s=n-1-2a$, division by $2t$ gives

$$S+\chi v-\big(a-(2t-1)/2-\chi\big)U.$$

The initial draft omitted $tU/2$ from the normalized fixed contribution. A concrete test uses $n=112$ and two leaves at zero-based site 58 of the 110-vertex spine. Then $S=330$, $U=-70$, $a=7/2$. The actual unnormalized gain is 1880. The old formula predicted 2160.

Only the pairs between the group and the original spine site have nonzero distance second difference. Hence the sum of the two changes is $2t(w_a+U)$. Each change is nonpositive at a maximum because resorting can only improve the changed scalar product. Thus $w_a\le-U$.

- With $U\le0$, using $v\ge U$ when $\chi=1$ gives the corrected lower bound $S-(a-(2t-1)/2-2\chi)U$. The multiplier of $-U$ is at least $1/2$ because $\chi=1$ requires $t=1$. Equality of both $S$ and $U$ with zero is impossible by (7) at $a=3$ and the strict lower bound on $S$ at larger $a$.
- With $U>0$, the gain is at least $S-aU$. The rank bound follows by counting $2x-3$ inner positions up to absolute coordinate $x-2$, as well as $x-1$, breaking ties toward the center. This gives $w_x\ge4x-n-3$ and $S\ge s(2a-6)$. Counting positions at most the greatest possible moved height gives (7). Squaring at $a=n/8$ gives a negative upper bound for $U$ throughout $3\le a\le n/8$. Accordingly $n/8<a<(n+3)/4$, $U<32$ and $S/a>(n-5)(2-48/n)/4>32$ for $n\ge112$.

The author's breadth-first distance test passed all 2,768 moves. My separate parent-array test passed 31,559 move and second-difference comparisons at orders 112, 113, 150 and 151.

## Branch charges

1. Summing signed values over outward edge increments gives the sign-total formula, and the centroid bound on each branch makes those increments nonnegative. An optimal sign assignment can always give the root a negative sign. The path threshold ties in the two lists supply the missing signs even at $2k=n$. At odd order and even $k$, one negative at height $c$ can be replaced by the extra zero. The common branch cost normalization is therefore exactly the loss $\Delta_k$. My symbolic calculation checks both identities (2) and the entire polynomial (3).
2. Deletion saves the root price minus the incoming increment times the branch total. The nearest nonpositive descendant has strictly positive ancestors, so detachment improves every affected ancestor term, leaving the detached branch internally unchanged. In the remaining case, each merged chain has positive total. Sorting leaves a positive total and changes no ancestor size or total. Prepending negatives until a tie or size $m$ proves nonnegativity, using the pointwise minimum on the full chain.
3. For a small branch and $p\ge5$, the first three extensions save at least $9(n-2s)-32\ge3(n-10)$. For $1\le p\le4$ the equalized chain has $v\le(n+11)/3$. The two-square lower bound per positive is at least 112 at $n=112$, increasing faster than $n-10$ thereafter. This covers $a\ge3$ or $k\le12$. Otherwise $a\le2$ and $k-2a\ge9$ give the factor 20. The two ranges split at $v=n/6+2$ both suffice. For nonpositive total, if the children cost less than three shares then none is positive and their sizes sum to at most two. The root supplies the extra share.
4. In (3) the coefficient of $\ell$ is at least $w-1$. For $w\ge4$ and $\ell\ge7$ both endpoints of the concave lower bound suffice. For $\ell=2j+e\le6$, the terms independent of $\ell$ dominate $J(Z)$ by grouping $b+r$ and $a+t$ and summing their squares. The tangent to $J$ at $M-1$ has slope $M$, giving the stated linear lower bound. If $h>j+e$, at most $j$ negative extensions are needed to reach $m$, starting at total at least $2h$. Positive labels cover the indicated suffix of the first $M$ positions. The excess over the pointwise minimum pays $(h-e)M$, enough even in the odd case. At $M\ge28$, $n\le4M+3$ implies $(M^2-1)/2\ge3(n-10)$.
5. When no merge already pays three shares, each has a singleton side and raises the whole branch height by at most one. At deletion at most one child can be large, and at detachment at least one piece is small. Following the surviving route charges its own deficit plus all discarded sizes, capped at three. The two largest centroid branches leave all others small. Their longest routes through the centroid form a path missing at least three vertices for diameter at most $n-4$. This proves (1), including the trivial $k=1$ case.

## Diameter, ranks and finite range

A diameter of $n-3$ leaves either two individual leaves or a single length-two branch. Requiring the attachments to stay at least their heights from the endpoints is sufficient, including the distance between two leaves. The inward-move test excludes all intermediate locations. For the remaining cases I checked the following comparisons.

- For $B_n$, taking only the spine or placing both leaves in the lower selection gives the two stated upper estimates for the deficit. Any common spine entries cancel and can be replaced by disjoint unused entries with nonnegative net gain. Decreasing integrands give (5) and the lower bound from (1). Their separation is at least $n^2-39n+30-(8/3)n^{3/2}>0$ from 112 on.
- The three last-site replacements reproduce the claimed constant deficits from $k=7$. I checked the full replacement multisets independently through order 442. For one last and one central site, unfolding leaves a unit-arm tripod, so the earlier nonpath bound applies. On folding back, the common shift leaves only changes $-(n-4)$ and $2$ at vertices 0 and 1. The endpoint difference is at most seven. Convexity on the spine and the first two inward increments leave vertex 0 among the top four. The combined gap exceeds (5) by at least $(8/3)n^{3/2}-26n+36>0$.
- The 19 central comparisons use the exact increase $2h$ in the difference of linear parts under $n\mapsto n+2$. The two radii at opposite signs together lose at most $|z|$ per radius in the spine terms. Including both leaf changes gives the bound $8h\sqrt{n+16}<(n-16)h$ from 112 on. For a length-two branch the linear loss is $(n-2)(n-7)$, exceeding $4(n-4)\sqrt{2n+16}$ in this range.
- The prior fourth-place bounds apply beyond the finite rank check. The distant-placement lower bound exceeds (5) by $n((4/3)\sqrt n-28)+16>0$ from order 441. Counting the path, the strictly ordered initial segment and the fork gives $3+J$ after including the winner, less one when the fork duplicates a segment score. Offset $J$ is the only possible unit-arm tie with the outside winner.

Both C++17 programs reproduced the archived output. The height recurrence implements the two tallest-branch constraint at a centroid, with maximum needed deficit four. The second program uses size partitions and permits every root sign. With two large branches the required combined height deficit is $(3-r)_+$ for $r$ remaining vertices. For the child-forest split, failing to find a child at least as large as the required deficit leaves only singletons and size-two chains. The separate low-size recurrence includes those. The 3,016 entries through orders 17–111 agree. Changing the first gap at 17 by one causes rejection.

Both Python transcripts reproduced exactly. The direct census checks orders 5 and 6 as well as the 55 remaining constrained gaps at orders 7–16. I regenerated 109,234 placements for 5–111 from edge increments and computed scores by summing the gaps between successive sorted transmissions. This confirms all small winners and ranks, the two outside ties at 9 and 13, the 14-point margin at 20 and uniqueness from 21 through the finite range. The unit-arm ties through order 441 are exactly orders 14, 27 and 86. No assertion about all later ties follows. Tectonic rebuilt the corrected nine-page manuscript with identical extracted text.

[Independent symbolic and tree check](independent.py) · [Expected results](independent.txt). Run with Python 3.10 or later and SymPy from this directory.

```sh
python3 -B independent.py | diff -u independent.txt -
```
