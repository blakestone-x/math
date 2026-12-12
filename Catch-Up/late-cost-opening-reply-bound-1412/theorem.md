# Catch-Up: the last ascent costs cannot pack into a short interval

On [1,N] set

    λ = 119/278 = 3/7 − 1/1946.

**Theorem.** For each integer r in [1,N] with r≥λN+4:

1. After opening 1 and reply r, the first player can avoid losing.
2. Opening r cannot force a win. The second player can start with 1 and continue the **same turn** with a nonlosing strategy.

If N(N+1)/2 is odd, both the reply r to 1 and the opening r lose for the player choosing r. When that total is even, a forced win for the player choosing r is excluded but no draw is asserted. This does not settle the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

The correction from 3/7 is more than seven times the correction 2/29421 in [batch 1387](https://github.com/blakestone-x/math/blob/31de02afc69c58a73b35a5a0f835c86691f7cd5d/Catch-Up/layered-cost-opening-reply-bound-1387/theorem.md), with the same additive constant. The new ingredient is a bound for every cheapest-ascent chain, even with arbitrary witnesses and early truncation. In the final part of a nearly full chain, most costs must exceed half the cost ceiling. The costs and witnesses must each be distinct, and their two packing requirements are incompatible.

## 1. Notation and inherited facts

Write x=r−1 and b=N−x. In the structural argument take x>(b+3)/2 and x≥4. Start with exact deficit x available on [2,N] minus {r}. From an available deficit t choose any remaining witness w>t. Delete t,w; among nonempty subsets of the residual board of total d<w−t leaving u=w−d still available outside the subset, choose one of minimum total if possible. Delete the subset and ascend to deficit u>t. Stop if no subset works. We can also truncate after any number q of ascents.

Use the opening-one facts of batch 1387 §§1–2 and [batch 1220 §§1–2](https://github.com/blakestone-x/math/commit/2d52f275beead8e18f2e43ce837fc3d6e5c58164). Index ascents i=1,…,q. Denote the resulting deficit minus x by U_i and its witness minus x by W_i. Then:

* All 2q labels U_i,W_i are distinct in [2,b]. The U_i increase, with U_i≥3i/2.
* Every deleted ascending subset is a singleton D_i=W_i−U_i in [2,K], K=floor((b+1)/2). The D_i are distinct.
* At every stage the low survivors in [2,x−1] are closed under addition as long as the sum is below x. **Equal summands are allowed** in this numerical closure statement, not as repeated picks.

These facts do not require optimal witnesses. In particular K<x. Put

    G=b−1−2q≥0,    H=floor(G/2),    K=q+1+H.

Exactly H integers of [2,K] remain after the q ascents.

## 2. The late-cost obstruction

**Depth theorem.** Every such chain satisfies q<79b/159.

Take the suffix of indices i with b−3i/2≤2K/3. Write L for its length. Counting the integers starting at ceil((6b−4K)/9) gives

    9L ≥ 9q−6b+4K = q−6G+4H−2.                              (1)

This remains true for an empty suffix; the starting index is positive because K≤b. For these indices D_i≤b−3i/2≤2K/3. Thus any survivor in (2K/3,K] just before the suffix must survive through the end of the q ascents. There are at most H.

Consider the survivors in [2,K/2] just before the suffix.

* For those p≤K/3 there are at most H. If any exist, take z the largest survivor ≤2K/3. Each z+p is a survivor by closure, exceeds 2K/3 by maximality of z, and is at most K. These sums are distinct.
* For the set A of those with K/3<p≤K/2, every sum in A+A is a survivor in (2K/3,K]. There are at least 2|A|−1 distinct sums: add the smallest element to all of A and the largest to all but the smallest (the empty case is trivial). Thus |A|≤(H+1)/2.

We do not require these two families of sums to be disjoint. Consequently the number n of suffix indices with D_i>K/2 satisfies

    n ≥ L−(3H+1)/2.                                          (2)

For n>0, average over just these n indices. The distinct witnesses have mean at most b−(n−1)/2. Their U_i have mean at least 3(q−L)/2+3(n+1)/4 because the earliest possible indices are q−L+1,…,q−L+n. Their distinct integral costs above K/2 have mean at least K/2+n/2, including the odd K case. As W_i=U_i+D_i,

    7n ≤ 4b−6q−2K−1+6L = 4G+1−2H+6L.                         (3)

The last bound trivially holds for n=0. Combining (2) and (3) yields

    L ≤ 4G + (17/2)H + 9/2.

Now (1) gives

    q ≤ 42G + (145/2)H + 85/2 ≤ (313/4)G + 85/2 < 79(G+1).

Since G+1=b−2q, this is exactly the depth theorem. The argument uses one late suffix and does not assume that 1387's ten bands are independent.

## 3. Consequence for actual turns

For r≥λN+4 we have x≥119b/159+5 because x≥λ(x+b)+3. This implies both hypotheses on x above. Under [the actual rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean), a mover picks until reaching or overtaking the other score, then passes the move even at equality. At a tie one starts by picking if possible. Exhaustion short loses, and empty at equality draws.

Suppose the claimed reply position is a forced loss. Use the loss and reserve exchange in batch 1387 §1 (original [reserve shadow](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [midpoint defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean)). We recall it to distinguish the cheapest prefixes from actual winning turns.

At exact loss deficit t, taking t gives the opponent a win at equality. A winning opening w must exceed t, since otherwise taking w and then t instead would hand over that same loss. Removing t,w leaves a loss at deficit w on the residual board C. Any ascending prefix in §1 preserves this loss, so continue to a stop. At that stop t=x+s and c=w−t. By the same inherited cost bounds, c and all earlier costs are at most both (b+3)/2 and s+3. In particular c<t.

Taking w first instead from the exact loss gives the opponent a win at deficit c on C union {t}. If a winning completed turn omitted t and totaled z, its endpoint would be a loss. At z<w, taking t there would hand over the loss obtained by playing the same prefix at (C,w). At z>w, taking t there leaves the same player behind by z−w with a win, since the turn also completes legally from (C,w): its pre-final sum was below c. At z=w the nonempty pre-final prefix would have allowed ascent. All three are impossible. Hence the winning turn takes t last, after a prefix Y of total y<c; y≤K. Put k=c−y>0. Both deficits t−k and t+k lose on C minus Y, by that turn and the prefix property at (C,w). A surviving subset of sum t with a member greater than k contradicts this: take it last from the lower loss, handing over deficit k, while from the higher loss the same subset leaves a loss as a prefix.

Here is the terminal check of batch 1387 §6 with the new slope. In [2,x−1] only the q singleton costs and the actual prefix Y were removed.

* If t≤2x−3, take the closest distinct pair about t/2. If s≥b+4−x the smaller is at least (b+2)/2>K and the larger at least K+2>(b+3)/2. Otherwise x−s≥2x−b−3>8 for b≥3, so even the smaller exceeds s+3. For b≤2 a witness requires b=2, where x≥7 and the smaller member is at least 3>c.
* If t≥2x−2 and t≥3K+6, put m=floor(t/3). According as the residue is 0,1,2 use (m−1,m,m+1), (m−1,m,m+2) or (m−1,m+1,m+2). All entries exceed K, the largest exceeds (b+3)/2 and all are below x since x+b<3x−6.
* In the remaining strip put A=max(2,t−2x+3), B=min(K,t−2K−3). A survivor p there completes a triple using two distinct members of [K+1,x−1] summing to t−p, the larger above (b+3)/2. We have B≥t−b−6 and A≤t−2x+4. Thus

      B−A ≥ 2x−b−10 ≥ 79b/159 > q.

  Also B≥2x−b−8>b−x+1≥y. Hence at least two pre-terminal survivors lie in [A,B]. If all were in Y then adding the two largest would give a larger pre-terminal survivor in that interval by additive closure, since their sum is at most y<B. This is impossible.

Therefore a defending subset always survives. This proves nonloss after 1,r. After opening r instead, taking 1 leaves the same deficit r−1 and same board without changing mover. This proves the second assertion.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The checks supplement the proof; no computation is needed. No priority or formal-verification claim is made.
