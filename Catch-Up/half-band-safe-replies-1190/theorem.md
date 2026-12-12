# Catch-Up: a half-band of safe replies by minimum-prefix ascent

Let the opening on {1,…,N} be 1, and let the reply be r, with 2 ≤ r ≤ N. The first player now faces the set {2,…,N} minus r at deficit r−1.

**Theorem.** The first player can avoid losing from that position whenever

    r ≥ N/2 + 3.

This sharpens the earlier [linear safe band](../linear-safe-reply-band-1188/theorem.md). Thus the upper half of the replies, up to constant rounding and endpoint costs, is safe. There is no parity assumption, restriction on the number of picks in a turn, or hypothesis on smaller games. For example, at N=100 this covers every r from 53 through 100. This is nonloss, not necessarily draw, and does not resolve the [full conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## Setting and prior ingredients

Use the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) for the game of Isaksen, Ismail, Brams and Nealen. At (S,d) the mover takes at least one positive counter and continues until the sum taken reaches or exceeds the deficit d. Then play changes hands with the excess as the new deficit, including on equality. Exhausting S while short loses; the empty state draws exactly at zero. Write L and W for forced loss and win for the mover. Each prefix of total below d preserves L when played from L, and a completed turn from L leaves W for the opponent. A W has some completed turn leaving L. All these facts follow by finite backward induction.

The Catch-Up Research Authors' [exact-sum obstruction](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumLossObstruction.lean), [reserve shadow](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [alternative midpoint defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean) supply the exchanges below. Their [lower-ray guide](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/lower-ray-endpoints.md) describes fixed offsets. In this repository, batch 1153 treats the top six replies, and [batch 1173](../all-size-exact-block-obstruction-1173/theorem.md) obstructs the pure exact-block rule beyond them. Here the equality exception to the reserve shadow instead drives a strictly increasing chain; a bound on the combined cost of its deleted prefixes keeps midpoint defenses available. This uses actual multi-pick play and not the pure rule. No priority or machine-formalization claim is made.

## Turning the exceptional equality into ascent

Suppose (S,t) is L, with t in S and N/2 < t ≤ N, all counters at most N. Taking t hands the opponent W at equality. A winning opening there must be some w>t: if w<t, taking w and then t from the original position would hand the opponent the very same L. Write

    C = S minus {t,w},    c = w−t,    0 < c < t.

We have L(C,w), by choice of w. But taking w first from (S,t) also gives W(C union {t}, c). Consider a winning completed turn Z from this last state, with total z.

* **Z omits t.** Its endpoint is L((C minus Z) union {t}, z−c). If z<w, taking t there crosses and hands over L(C minus Z,w−z), by the prefix property applied to L(C,w). If z>w, taking t leaves the same player behind by z−w, in W(C minus Z,z−w): Z was a legal completed turn also at deficit w, since its pre-final sum was below c. Either case contradicts the endpoint loss. Thus z=w. Write Z as a prefix Y of total y<c followed by u=w−y>t. Because w is absent, Y is nonempty. From L(C,w) the prefix gives **L(C minus Y,u)**, with u still available. This is a new instance with strictly larger exact deficit. The step deletes t,w and Y.
* **Z includes t.** Since t>c, it is last. Its prefix Y has total y<c. Put k=c−y>0 and D=C minus Y. The winning turn gives L(D,t−k); the prefix applied to L(C,w) gives L(D,t+k). This is impossible if D contains a pair summing to t with larger member greater than k. From the lower deficit take the smaller and then the larger, legally handing over deficit k. The higher loss says this residual position is L by the prefix property, a contradiction.

So if a suitable pair always survives in the second case, a loss forces strict ascent forever, impossible on a finite set.

**Simple protected-interval corollary.** A loss is impossible already on any support in {1,…,N} containing the starting deficit x>N/2 and the entire strip [N−x+1,x−1], provided 3x≥2N+3. Indeed, every prefix Y above has total below N−x or equal to zero, and all removed t,w are at least x. Distinct pairs from the strip realize all sums from 2(N−x)+3 through 2x−3, covering [x,N] under the hypothesis. Both members exceed every possible k. The next argument uses more of the initial interval to enlarge this band.

## Choosing a cheap ascent

Put x=r−1, b=N−x, a=x−b. The hypothesis says a≥4. At a loss (S,t), choose the witness w as before. **Before** analyzing the winning turn at deficit c, look for any subset Y of C whose sum y satisfies

    0 < y < c,    w−y in C minus Y.

If one exists, choose one minimizing y. Then L(C minus Y,w−y) follows immediately from L(C,w), so ascend to this loss. This need not be the prefix of an actual winning turn at deficit c. If no such subset exists, the case omitting t is impossible by the preceding analysis; a winning turn must include t. Call this the terminal step, with prefix Y as in the second case. A terminal step must eventually occur because the exact deficit strictly increases.

Index steps from i=0; let q be the terminal index. At step i let dᵢ be the chosen prefix sum on an ascent, or c on the terminal step. Let mᵢ count individual counters used by all earlier prefixes. Then

    dᵢ ≤ mᵢ + i + 3 ≤ 8i/3 + 3.                             (1)

Indeed, for every integer p from 2 to dᵢ−1 the singleton p fails as a smaller ascent. Here p<c≤b<x and w−p>t. If p is missing it must belong to a previous prefix. If it is present, w−p must be missing: it could only be the initial r or one of the i previous witnesses, since previous deficits are below t and previous prefixes contain only counters below x. Distinct p give distinct w−p. This proves the first bound (trivially also for dᵢ≤2). For the second, induct on i. The mᵢ distinct counters are at least 2, so

    mᵢ(mᵢ+3) ≤ 2 sum(dⱼ, j<i) ≤ (8i²+10i)/3 ≤ (5i/3)(5i/3+3).

This proves (1), including its base case.

## What would it cost to destroy every midpoint pair?

At the terminal step write t=x+s, so q≤s≤b, and k=c−y as before. If q=0, (1) gives c≤3. The pair (2,x−2) is distinct since x≥5, and x−2>b≥k. If the prefix removes 2 then y=2, c=3, x≥7, and the pair (3,x−3) works instead. This resolves q=0.

Assume q≥1. For the rest of the proof use scalar parameters

    S=s+1 ≥ 2,    B=b+1,    A=a−3 ≥ 1,
    M=min(A+2S,(A+B+S)/2)=min(a+2s−1,(t−1)/2).

The disjoint pairs (j,t−j) for S≤j≤floor(M) have both members below x: indeed t−j≤x−1. Also t−j>N−t≥k. The initial 1 and r, the exact deficits and the witnesses cannot hit any pair. Thus if none survives, the q+1 prefixes (including the terminal one) must collectively remove at least one member of every pair.

By (1), no prefix of index less than

    I = max(0, ceil(3(S−3)/8))

can hit a pair: it would have total less than S. For any h≥1 prefixes of indices at least I, the sum of their totals is at most

    h(B−I−h) − 1.                                             (2)

Indeed, for h earlier ascents, each prefix total is its witness minus its resulting deficit. The h witnesses are distinct and at most N, and the h resulting deficits are distinct and at least x+I+1. Subtracting the sums of the appropriate consecutive integers bounds the total by h(b−I−h). If the terminal prefix is included, its total is at most b−s−1. Thus the bound becomes

    (h−1)(b−I−h+1) + b−s−1 ≤ h(B−I−h)−1

because h−1≤q−I≤s−I. This proves (2).

The price to hit all the pairs is at least

    P = sum(j, S≤j≤floor(M)) ≥ (M²−S²+S−1/4)/2,                (3)

by summing integers, since M is integral or half-integral. We compare this with the available budget.

* **M=A+2S.** By (1), even all q+1≤S prefixes cost at most 4S²/3+5S/3. But (3) gives strictly more since A≥1.
* **M=(A+B+S)/2 and 2S≤B.** At most S−I prefixes can contribute. Assuming that they hit all pairs, at least one contributes. The right side of (2) is increasing up to S−I, so the price is at most

      (S−I)(B−S)−1 ≤ (5S+9)(B−S)/8−1.

  Yet eight times the lower bound (3) minus eight times this last upper bound, using A≥1 and D=B−2S≥0, is at least

      D²+(S−7)D+S+8 ≥ D²−5D+10 > 0.

* **M=(A+B+S)/2 and 2S>B.** Each prefix can hit only one pair since its total is below B. Hitting all h=floor(M)−S+1 pairs needs h distinct contributing prefixes. By (2),

      hS + h(h−1)/2 ≤ h(B−I−h),

  so 2S+3h≤2(B−I)+1. But h≥(A+B−S+1)/2, whence S+3A+1+4I≤B. The left side is at least (5S−1)/2 since A≥1 and 4I≥3(S−3)/2, contradicting 2S>B.

In all cases a pair survives. This contradicts the terminal step and proves the theorem.

## Reproduction

Run `python3 check.py` with assertions enabled and compare [replay.txt](replay.txt). These exact checks of the pricing inequalities and independent single-pick minimax regressions supplement the proof, which requires no computation.
