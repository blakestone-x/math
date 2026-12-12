# Catch-Up: sharp prefix depth for the two nonloss tests of batch 1521

A certificate for a player who is behind can also be used **partway through that same turn**. How many picks might one have to look ahead to find such a certificate? For the two particular inequalities in [batch 1521](../eleven-twenty-sevenths-arbitrary-boards-1521/theorem.md), the worst minimum number is

    √(32N/313) + O(1),

even if we only consider legally reachable handoffs from [1,N]. This is a limit on this certificate search, **not** on optimal play, other nonloss proofs or the number of picks needed to win. It changes no universal opening slope and does not settle the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## 1. Certificate and theorem

Fix N throughout, including after every pick. Write H⊆[1,N] for the holes (removed counters), h=|H| and 1≤x≤N for the current deficit. Write g for the number of holes strictly above x and G for the number strictly above x−h. The two direct tests of 1521 certify nonloss when either

    x not in H and 27x ≥ 11N + 113h + 60g + 116,                 (A)
                   27x ≥ 11N + 140h + 60G + 229.                (B)

Take a set P of q distinct remaining counters of sum s<x, possibly empty. By the [rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) every ordering is a legal prefix of the same turn: all partial sums are strictly below x. A **successful prefix** means that (A) or (B) holds at H union P and deficit y=x−s. In particular (A) there requires y still available and

    27x ≥ 11N + 113(h+q) + 60g′ + 116 + 27s,                    (1)

where g′ counts the modified holes strictly above y. Its nonloss strategy is legal for the same mover, so success certifies nonloss at the original state.

Define the depth as the least q of a successful prefix, leaving it undefined if none exists. Let L(N) be the maximum **defined** depth over positive-deficit handoffs reachable from the initially tied consecutive game; take zero for an empty collection. The empty prefix counts as depth zero.

**Theorem.** If the depth is k≥1 on any board, reachable or not, put

    T=k(k+1)/2,     δ=floor((113(k−1)+60)/87),
    C=313T+113δ+116.

Then

    h ≥ k²+δ,    16N ≥ C.                                       (2)

For infinitely many k both bounds are sharp with the integer rounding N≥ceil(C/16): for **every** such N there is a reachable handoff of depth k with exactly k²+δ holes. Moreover for every positive integer N,

    √(32N/313) − 97 < L(N) < √(32N/313).                        (3)

## 2. A cheap search and a small reachable example

Suppose neither direct test works. Test (B) cannot begin to work after a prefix: the deficit decreases, h increases and the count above the new deficit minus the new hole count cannot decrease. If x was initially available, (A) cannot start working either, since the high count cannot decrease. Thus a successful prefix must start with **missing x** and use (A) at its end.

For every such prefix q≥1, failure of (B) and (1) give

    27s < 87h + 113(1−q) ≤ 87h,    16x ≥ 113(h+q)+116,

using G≤h and N≥x. Hence 2s<x. The prefix cannot consume y and all its picks are below y. Therefore g′ is simply the number of original holes above x−s. For fixed q the right side of (1) increases with s. One need only check the smallest attainable q-counter sum leaving x−s available within this range. For q≤2, scan singleton sums and sums of two distinct survivors. Failure is inconclusive.

For instance on [1,1000] the legal turns

    [463], [462,3], [460], [459], [458], [457], [464]

leave scores 1845 and 1381 and holes {3,457,458,459,460,462,463,464}. At x=464 the left side 12528 misses (B)'s 12769. The least singleton leaving the new deficit available is 8, also requiring 12769. Instead take 1 and 2: deficit 461 survives, the modified board has ten holes and three above 461, and (1) requires just 12507. The depth is exactly two.

For arbitrary q, `prefix_depth` in `check.py` computes the exact minimum, or reports no certificate. It uses minimum-cardinality subset sums through

    min(floor((87h−1)/27), floor((x−1)/2),
        floor((27x−11N−113(h+1)−116)/27)).

These bounds follow above or directly from (1). For each surviving counter through this limit update sums in descending order so that no counter is reused. For a given sum only the smallest cardinality matters in (1). Increment the high-hole count as the target decreases. Given the holes, this takes O((h+1)²) elementary operations and O(h+1) integer cells with constant-time membership (for example, flags on the two short scanned ranges). It is not a minimax solver.

## 3. Necessary holes for a shortest certificate

Fix a successful prefix P of minimum positive size k and sum s. In fact

    2(s+δ) < (174/27)h + (226/87)k < (113/16)(h+k) ≤ x,           (4)

by §2 and δ<113k/87. Thus all low and high ranges below will be separated.

**Proper sums force high holes.** There are at least T+1 distinct subset sums of P including zero. Insert its members in increasing order. At insertion i, the new member plus the old total, and that sum minus each of the i−1 earlier members, give i distinct sums strictly larger than the old total. In particular s≥T. For every proper subset sum z<s, the counter x−z must be missing. Otherwise that smaller prefix works by (1): it uses fewer picks, costs less and has no larger high count. By (4) it cannot consume the target. This forces at least T original holes in [x−s+1,x], hence g′≥T.

**Contraction forces low holes.** Every positive subset sum z not itself a member of P must be a hole. Otherwise replace the subset giving z by the one counter z, reducing the number of picks without changing s or g′. This forces at least T−k holes in [1,s]. The two counts total 2T−k=k².

**Near misses force additional holes.** For each i=1,…,δ at least one of

    s+i,    x−s−i

is a hole. Otherwise the singleton s+i leaves the second counter available, with no collision by (4). Its high count exceeds g′ by at most i−1 because x−s is available. Relative to P, its right side in (1) changes by at most

    −113(k−1)+27i+60(i−1) ≤ 0.

That would contradict minimality (for k=1, δ=0). By (4) all these pairs are disjoint and avoid both previous ranges. This proves the h bound. Finally (1) gives

    16N ≥ 27x−11N ≥ 113(h+k)+87T+116 ≥ C,

proving (2).

## 4. Matching legal handoffs

Take integers 0≤a≤15 and b≥0, not both zero, and set

    k=1+40a+696b,     δ=52a+904b.

Then 87δ−113(k−1)=4a∈[0,60], so this δ agrees with the floor in the theorem. We have k≥41 and k≡1 mod 8. For **any** integer N≥ceil(C/16), take

    x=ceil((11N+C)/27),    h=k²+δ.

Thus x≤N and C≤27x−11N≤C+26. Remove exactly the three runs of counters

    [k+1,T],    [x−T+1,x],    [x−T−δ,x−T−1].                  (5)

Their lengths sum to h. There is ample separation: 16x≥C≥113h, while T+δ≤h, so x−h>T and 2(T+δ)<x. In particular x−T is present.

**Reachability.** Reserve x for the last pick. The three remaining lengths T−k, T−1 and δ are all multiples of four. Within each consecutive quadruple assign the two outer counters to one player and the two inner counters to the other. This gives the players equal assigned totals. Let the initial mover pick an assigned counter, then continue picking assigned counters while behind and pass whenever tied or ahead. The player behind cannot run out of assigned counters: the other player's score is at most the common assigned total. At a tie before completion both players have unused assignments, so the required switch is also legal. The last assigned pick reaches equality from behind, so the move passes. Let the next player take x at that tie. This ends the turn with exactly the holes (5) and deficit x handed over. Nothing requires optimality of the preceding choices.

**Exact depth.** Here G=T+δ: all high holes are strictly above x−h since h>T+δ, and all low holes lie below that cutoff. The threshold of (B), after subtracting 11N, exceeds C by

    27(T−k)+87δ−113(k−1) > 26,

so (B) fails initially and throughout every prefix. Test (A) requires prefix sum at least T because all smaller sums leave a missing deficit. At sum T the only possible set is {1,…,k}, since these are precisely the survivors through T and sum to T. This set works by (1) with g′=T and threshold 11N+C. Sums T+1 through T+δ again leave missing deficits. At sums at least T+δ+1 the new high count is at least T+δ, and even using just one pick the cost above C is at least

    −113(k−1)+87δ+27 ≥ 27.

Thus **only** the set {1,…,k} works, and its k picks can occur in any order. For k=41 one gets δ=52, h=1733 and C=275485; the smallest N is 17218, with x=N.

**Asymptotic conclusion.** We have

    (313/2)k² < C < (313/2)(k+1)²,

using δ<113k/87 for the upper bound. Write R=√(32N/313). By (2) every positive depth is less than R. If R≥42 choose the largest k of our family at most R−1. This family starts at 41 and has consecutive gaps at most 96 (the gap between blocks is 696−40·15). Thus k>R−97, and the upper bound on C gives 16N≥C, so the construction applies. For R<42 the lower bound follows from L(N)≥0. This proves (3).

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The checks compare the bounded search to literal subset enumeration on finite samples, reconstruct legal histories and check the integer parameter ranges. The theorem does not depend on computation. No priority or formal-verification claim is made.
