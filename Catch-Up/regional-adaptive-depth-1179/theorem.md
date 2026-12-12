# How many adaptive Catch-Up replies are necessary before locking a pairing?

At an opponent-turn boundary in [Catch-Up](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two), let the protected player lead by an integer L≥0 with the consecutive positive counters x,...,x+2k−1 left (k≥1). Require every opposing turn to catch on one pick and every protected reply to catch back on one pick. Equality counts as catching. The protected player may respond adaptively for at most d rounds and must then lock in a fixed pairing of the remaining counters, answering every subsequent pick by its mate. The pairing and lock time may depend on the history. An empty remainder needs no pairing.

**Theorem.** Put s=L−k and ε=s mod 2, with ε in {0,1}. Throughout the region

    k ≤ L ≤ x,           x ≥ 2k−1+ε,

the exact least worst-case number of adaptive rounds needed to guarantee nonloss is

    d* = max(0, ceil((L+k−x−1)/2)).

In particular, at x=L=2k the minimum is floor(k/2). This gives an unbounded hierarchy in this strategy model. The theorem does not cover arbitrary multiple-pick play or settle the full interval draw conjecture. We do **not** assume the displayed parity threshold is necessary outside the region.

## Fixed pairing and lower bound

By the [fixed-pair criterion](../mixed-gap-and-mirror-law-1175/theorem.md), for any 2n remaining counters b₁<...<b₂ₙ (n≥1), put D=sum(b₂ᵢ−b₂ᵢ₋₁). A fixed pairing works at lead F exactly when

    D ≤ F ≤ b₂−D.                                             (1)

Indeed, for a given pairing let d₀ be its gap sum and y the smallest upper endpoint. The criterion is d₀≤F≤y−d₀: choosing larger endpoints always forces the lower bound; taking all other pairs' smaller endpoints before testing any pair forces the upper one. Conversely, before a pair with gap g and lower endpoint z is taken, the lead stays between F−(d₀−g)≥g and F+(d₀−g)≤z, giving both catches. Pairing the two smallest counters a<b together, and their former partners u<v together if these were different pairs, lowers d₀ by 2(u−b) and lowers y by at most u−b. Repeating among the unfixed pairs proves (1) by adjacent pairing. The underlying mate argument is credited to [CU-L031](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/legacy-findings.md#cu-l031--prepaid-reserve-preservation-and-initialization-barrier).

If L>x the smallest opposing pick fails to catch; if L<k the opponent can always take the largest counter, costing the protected player at least one unit every round. Now suppose k≤L≤x and the opponent keeps taking the smallest counter. If the pairing locks after j<k rounds, the lead is at least L+j. The remaining adjacent gap sum is at least k−j, and the second-smallest remaining value is at most x+2j+1. By (1), L+k≤x+2j+1, so j≥d*. If all k rounds are adaptive the same lower bound holds because d*≤floor(k/2). This lower bound needs no parity hypothesis.

## A shrinking budget

During the strategy let F be the current lead and b₁<...<b₂ₙ the remaining counters. Maintain D≤F≤b₁. Initially D=k. Write

    E=F+D,     G=ceil((E−b₂)/2),     R=floor((F−D)/2).

If G≤0, lock by (1). If only two counters remain, F≤b₁ implies G≤0. Otherwise suppose G>0.

Color each gap [bᵢ,bᵢ₊₁) red for i odd, blue for i even, so D is the total red length. Index picks from zero: p means the opponent takes bₚ₊₁, q means the protected player takes b_q₊₁. When q<p, let A and B be the red and blue lengths between these two values. Deletion toggles the red region between the two picks and nowhere else: membership is parity of the number of counters to the left. The lead falls by A+B, hence

    D'=D−A+B,     E'=E−2A,     F'−D'=F−D−2B.                (2)

This holds also when one pick is at an endpoint, counting outside the survivors' span as non-red. When p=0 and q=1, the lead instead increases by b₂−b₁, D falls by the same amount and E is unchanged. In either case E has its original parity ε, also the parity of F−D.

Use the following response, and lock immediately whenever (1) holds:

    p ≥ 2G:      q = p−2G;
    1 ≤ p < 2G:  q = 0;
    p = 0:       q = 1.

We claim the first case always permits immediate locking. Thus at a live decision after j previous adaptive rounds, all j rounds removed the then-smallest counter and one other counter. In particular b₁≥x+j and b₂≥x+j+1. At most j original integers are missing strictly inside the surviving span. Write r and h for the number of missing integers in red and blue gaps respectively (each gap of length v contributes v−1). Then

    r+h ≤ j,     D = k−j+r,
    R−G = floor((b₂−ε)/2)−D ≥ k−D = j−r ≥ h.                (3)

Here b₂≥x+j+1 and x≥2k−1+ε give the inequality. We now verify the claim and maintain the induction.

If p≥2G, the intervening 2G gaps contain G red and G blue gaps. Therefore A≥G and B≤G+h≤R. By (2), F'≥D' and E'≤b₂, which is at most the next second-smallest value. This permits the immediate lock.

If 1≤p<2G, there is at least one red gap and at most G−1 blue gaps in the interval from the first counter to the opponent's pick. Again B≤R. Now F'≥D', F'≤F≤b₁ and E'≤E−2. Thus G drops by at least one. If p=0, q=1 yields F'≤b₂ and F'≥D', with E unchanged but the next second-smallest value at least b₂+2. Again G drops by at least one. Both branches deleted the smallest counter as required.

At every step F≤b₁ ensures the opponent catches, while F'≥D' ensures that the reply catches. Starting from G=ceil((L+k−x−1)/2), the strategy therefore locks within d* adaptive rounds. This proves sharpness.

## Finite check and remaining question

Run `python3 check.py` with assertions enabled; compare [replay.txt](replay.txt). For 1≤k≤8, k≤x≤2k+3 and k≤L≤x the [checker](check.py) computes minimum worst-case depth by recursively maximizing over opposing picks and minimizing over legal replies, with (1) as depth-zero test. It rejects leads below the adjacent gap sum: an opponent always taking the largest realizes a positive cost for every resulting pair, totaling at least the minimum gap sum D by uncrossing. Once a candidate reply costs no more than the current worst or attains the minimum possible positive depth one, other replies to that pick need not be searched. A separate recursion tests the stated strategy. Outside the theorem's region, all tested triples in this range fail even with fully adaptive one-pick responses. Whether this last obstruction holds generally remains a separate question.
