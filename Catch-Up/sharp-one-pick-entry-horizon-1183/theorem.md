# The sharp leading constant for entry into one-pick Catch-Up play

In [Catch-Up](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) on {1,...,N}, let τ(N) be the fewest completed turns in **some legal history starting with 1** that leave a nonempty even support at an opponent-turn boundary where the player who just moved can guarantee nonloss with every subsequent turn catching on a single pick. The replies may be adaptive. Count the opening turn. Both players' choices in the history are existential; after the boundary the guarantee is against every opposing choice.

**Theorem.** Put α=1−2/√5. For every N≥1000,

    N−(sqrt(20N²+20N+1)−1)/5 ≤ τ(N) < αN+7.

In particular τ(N)=αN+O(1). The lower bound is the [arbitrary-tail obstruction](../arbitrary-tail-entry-horizon-1182/theorem.md). We construct the upper bound. It shows the leading constant is sharp, not that either player can force entry on this schedule. It does not settle unrestricted optimal play.

## Packing preparation sums

For positive integers n,m with m≤n<2m or n≥3m−1, put

    P(n,m) = (n(n+1)−m(m+1))/(2m).

**Lemma.** One can partition 1,...,n into m nonempty indexed bins with sums

    sᵢ ≤ P(n,m)+i+3/2          (1≤i≤m).                       (1)

We prove this recursively. For n=m use singletons. For n=3m−1 distribute 0,...,3m−1 in triples (j,m+j,3m−1−j) for j=0,...,m−1, discard 0 and put each triple in bin j+1. Each sum is 4m−1+j, as required.

For m≤t<2m, write t=m+r. If r>0 let

    b=ceil(r(r+1)/(2m)),      a=r+b=ceil(P(t,m)).

Then 1≤b≤floor(m/2), and b≤ceil(r/2) gives a≥3b−1. Put the singletons a+1,...,t into the first m−b bins, and recursively pack 1,...,a into the last b bins. The singleton excess over P(t,m)+i is less than 1. In the last b bins put η=a−P(t,m). Summing the target progression a+1,...,a+m and subtracting the first m−b singleton sums gives

    P(a,b) = t−ηm/b.

So for i=m−b+j the recursive bound is

    P(a,b)+j+3/2 = P(t,m)+i+3/2−η(m/b−1) ≤ P(t,m)+i+3/2.

The rounding error does not accumulate. The step decreases m.

For n≥3m write n=t+qm with m≤t<2m and q≥2. First perform the preceding packing of 1,...,t. Add the remaining q consecutive rows of m values to the bins, one value per bin per row. Their average total per bin is P(n,m)−P(t,m). For even q, pair rows in reverse order to add exactly their average.

For odd q use the first three rows together, then pair the others. The three rows can add their average up to a discrepancy of ±1/2, with nonpositive discrepancy on the last floor(m/2) bins. Here is an explicit arrangement. Use zero-based row coordinates in bin j+1, so the three entries are t+1+j, t+m+1+y and t+2m+1+z. Set h=floor(m/2) and y=(j+h) mod m.

* If m=2h+1, set z=3h−j−y. The first h+1 values of z are the even indices in decreasing order and the rest the odd indices in decreasing order. The coordinate sum is exactly 3h.
* If m=2h, set z=2h−1−2j for j<h and z=4h−2−2j otherwise. These are the odd then even indices in decreasing order. The coordinate sums are 3h−1 and 3h−2 respectively, differing by ±1/2 from their average.

This proves (1): a positive discrepancy can affect only a singleton bin, whose previous excess was less than 1. The recursive bins, if any, number at most floor(m/2) and are last. This completes the lemma.

## Constructing a legal history

Let m be the least integer ≥αN+1 congruent to N modulo 4. Set C=(N−m)/2, so C is even. Write ρ=2+√5 and H=5+2√5=1/α. Then

    H/2 ≤ ρm−C = (Hm−N)/2 < 5H/2,       4m < C < ρm.

For the second bound, m≥106 and (ρ−4)m>5H/2. Thus n=C−1 has q=3 in the last step of the lemma, with t=C−1−3m. Use exactly that construction and remove 1 from its bin; let pᵢ denote the remaining sums. Pair bin i with fᵢ=2C+i. Write δᵢ=fᵢ−pᵢ. We claim

    2 ≤ δᵢ < C/2.                                             (2)

Indeed,

    2C−P(C−1,m) = ((ρm−C)(C+(√5−2)m)+C+m)/(2m) > 7/2,

so (1) gives the lower bound. For the other direction, the three added rows alone contribute at least 3t+3(3m+1)/2−1/2. Even subtracting 1 gives pᵢ≥3C−(9/2)m−3. Hence δᵢ≤(11/2)m−C+3<C/2 by C>4m and m≥106.

Reorder the bin/finisher pairs by nondecreasing δᵢ and relabel in this order. The following is a legal history:

1. Open with 1.
2. The next player takes f₁ alone.
3. For i=1,...,m, take all of bin i in any order, followed by fᵢ₊₁ if i<m, or C if i=m.

To verify every turn, the deficit before bin i is fᵢ−uᵢ with u₁=1. Inductively 1≤uᵢ<δᵢ. The entire bin totals fᵢ−δᵢ, strictly below the deficit, so no prefix catches. The remaining deficit is uᵢ₊₁=δᵢ−uᵢ in [1,δᵢ−1]. This is less than C/2, so the designated last pick always catches strictly. For i<m we have uᵢ₊₁<δᵢ₊₁ by the ordering. In the final turn the last pick C therefore leaves lead L=C−uₘ₊₁, strictly between C/2 and C.

The history uses exactly 1,...,C and 2C+1,...,2C+m without repetition. The remaining interval C+1,...,2C has 2k=C counters with minimum x=C+1. Consequently k≤L≤x and x≥2k−1+((L−k) mod 2). The [one-pick depth theorem](../global-adaptive-depth-1181/theorem.md) gives a nonlosing policy for the last mover. We used m+2<αN+7 completed turns, as claimed.

## Reproduction

Run `python3 check.py` with assertions enabled and compare [replay.txt](replay.txt). The [checker](check.py) uses integer arithmetic for all ceilings and square roots. It tests 14,688 parameter pairs for the packing lemma and replays every turn for all N from 1000 to 2000 and six larger examples through 620628, checking disjoint support, every pre-catch sum, strict final catches and the tail theorem's hypotheses. These finite checks supplement the all-N proof.
