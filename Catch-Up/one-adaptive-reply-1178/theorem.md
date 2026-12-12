# The exact value of one adaptive reply before pairing

At an opponent-turn boundary in [Catch-Up](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two), let the protected player lead by L≥0 with the 2k consecutive positive integers

    x, x+1, ..., x+2k−1,       k≥1

remaining. Require the opponent's first pick to catch and the protected player's response to catch immediately in return. **After seeing that first pick** the responder may choose any reply and any fixed pairing of the remainder. Every subsequent opponent pick must catch and its mate must catch back, with equality legal. The goal is nonloss, not necessarily a win.

**Theorem.** For integer L, put s=L−k. Such a strategy exists if and only if

    s ≥ 0,      x ≥ max(k+s, 2k+s−3, 2k−1+(s mod 2)).          (1)

A fixed pairing from the outset would require s≥0 and x≥2k+s−1. In particular at s=2 and k≥3 one adaptive reply cuts the sharp minimum x from 2k+1 to 2k−1. This is a strategy classification for the specified residual positions, not a classification of arbitrary adaptive strategies or a proof of the interval draw conjecture.

## Fixed-pair criterion and deletions

Use the [sharp fixed-pair bound](../mixed-gap-and-mirror-law-1175/theorem.md).
For reference, with distinct remaining values b₁<...<b₂ₕ, h>0, put D=sum(b₂ᵢ−b₂ᵢ₋₁). A fixed pairing works at lead F exactly when D≤F≤b₂−D. To see this, for a given pairing let d be the sum of gaps and y the smallest upper endpoint. Its criterion is d≤F≤y−d. Necessity follows by the opponent choosing larger endpoints throughout, or taking smaller endpoints of all other pairs before testing a particular pair's lower endpoint. Sufficiency follows since before an unused pair with gap g and lower endpoint z the lead remains between F−(d−g)≥g and F+(d−g)≤z. Pairing the two smallest values a<b together, and their former partners u<v together if these were different pairs, reduces d by 2(u−b) and lowers y by at most u−b. Iteration gives the adjacent optimum. This uses the mate method of [CU-L031](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/legacy-findings.md#cu-l031--prepaid-reserve-preservation-and-initialization-barrier), with the sharp endpoint condition.

Use zero-based indices p for the opponent and q for the response. The new lead is F=k+s+q−p. For k≥2 the adjacent gap sum on the remainder is

    D=k−1+[min(p,q) is odd]+[max(p,q) is even].               (2)

Each deletion contributes one extra unit exactly when it lies inside a new adjacent pair: the number of survivors before that deletion must be odd. If both deletions lie in the same gap, both contributions count. The second-smallest survivor b₂ is between x+1 and x+3.

## Necessity

The first pick x must catch, so x≥L. If the opponent always takes the largest remaining value, each round loses the protected player at least one unit; hence L≥k. For k=1 those two conditions suffice and imply (1), so take k≥2. On p=0 any response gives F≥k+s+1 and D≥k−1. Therefore x+3≥F+D≥2k+s.

It remains to show x≥2k−1+(s mod 2). For s≥4 this follows from x≥2k+s−3. For s=0,1,2,3 put p=2 if s≤1 and p=4 if s≥2. This pick exists unless k=2 and s≥2, when x≥L already suffices.

* If s=0 or 1, then q=0 gives F≤k−1 but D=k, and q=1 gives F≤k but D=k+1. Thus q≥3, b₂=x+1 and F+D≥(k+s+1)+(k−1)=2k+s.
* If s=2 or 3, then q=0 gives F≤k−1 but D=k, and q=1 gives F≤k but D=k+1. Again b₂=x+1. At q=2 we have F=k+s−2 and D=k. At q=3 both F and D increase by one from those values. At q≥5 we have F≥k+s+1 and D≥k−1. Thus F+D≥2k+s−2.

In either case b₂≥F+D yields the remaining bound.

## Sufficiency

For s=0,1 already use fixed adjacent pairs. Otherwise, for every p choose

    p=0:           q=1;
    1≤p<s:         q=0;
    p≥s:           q=p−s+(s mod 2).

The first catch is automatic by x≥L. For k≥2 check the reply and tail by D≤F and F+D≤b₂:

* At p=0, D=k−1, F=k+s+1 and b₂=x+3≥2k+s.
* At 1≤p<s, D≤k, F=k+s−p≥k+1 and b₂≥x+2≥2k+s−1.
* At p≥s the indices are distinct of the same parity, so D=k and F=k+(s mod 2). Now b₂≥x+1≥2k+(s mod 2).

In particular F≥0 in every case, so the response catches. This proves (1).

Run `python3 check.py` with assertions enabled and compare [replay.txt](replay.txt). The checker exhausts all first choices and legal responses using direct deletion and the fixed-pair criterion, not formula (2), for 1≤k≤12, 1≤x≤4k+4 and 0≤L≤x+2. It also checks each specified constructive response. The all-parameter conclusion is analytic.
