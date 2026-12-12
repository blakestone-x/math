# Catch-Up: a linear band of safe replies by strict ascent

Let the opening on {1,…,N} be 1, and let the reply be r, with 2 ≤ r ≤ N. The first player now faces the set {2,…,N} minus r at deficit r−1.

**Theorem.** The first player can avoid losing from that position whenever

    r ≥ (1−1/√5)N + 2 + 1/√5.

Thus the upper 1/√5 fraction of replies, up to constant rounding and endpoint costs, is safe. There is no parity assumption, restriction on the number of picks in a turn, or hypothesis on smaller games. For example, at N=100 this covers every r from 58 through 100. This is nonloss, not necessarily draw, and does not resolve the [full conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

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

## Paying for missing pairs

Put x=r−1, b=N−x, a=x−b, B=b+1, A=a−3, and α=√5−2. The theorem's hypothesis is exactly A≥αB. In particular x>N/2 and A>0.

After q ascending steps let the current deficit be t=x+s. The successive deficits strictly increase by integers, so q≤s≤b. Write wᵢ for the witnesses of those steps and tᵢ₊₁ for the resulting deficits. Their deleted prefixes have totals wᵢ−tᵢ₊₁. For **any h** of the previous steps the combined prefix total is at most

    [N+(N−1)+⋯+(N−h+1)] − [(x+1)+⋯+(x+h)] = h(b−h),

because the witnesses are distinct and the resulting deficits are distinct. At the current step assume the second case occurs. Its prefix has total at most b−s−1. Charge the missing initial 1 to that prefix as well, so this group's total is at most b−s. Consequently **any h** groups among the q previous prefixes and this augmented current one have total at most h(B−h). Indeed, with the current group the bound is (h−1)(b−h+1)+b−s ≤ h(B−h), since h−1≤q≤s. Without it the previous estimate suffices.

Set

    S = s+1,   M = min(A+2S, (A+B+S)/2)
                 = min(a+2s−1, (t−1)/2).

Consider the distinct disjoint pairs (j,t−j) for S≤j≤floor(M). Both members are below x, since t−j≤x−1, and t−j> b−s=N−t≥k. Thus the missing initial r and all deleted exact deficits and witnesses cannot hit these pairs. If none survives, the groups must pay at least one member of every pair, at a cost of at least the sum of their smaller members. Here M≥S since S≤B and A>0.

**If S≤B/2**, there are q+1≤S groups, so their total is at most S(B−S). But

    sum(j, S≤j≤floor(M)) > (M²−S²)/2 ≥ S(B−S).

The strict inequality follows by summing the integers, since M is integral or half-integral and S≥1. For the weak inequality it suffices to check each candidate for M:

1. For A+2S the required polynomial is A²+(4A−2B)S+5S²≥0. Its discriminant is 4(B²−4AB−A²)≤0 by A≥αB.
2. For (A+B+S)/2 it is (A+B)²+(2A−6B)S+5S²≥0. The expression increases with A. At A=αB it decreases up to S=B/2 on this range, and there equals (1/4−α)B²>0.

**If S>B/2**, then M=(A+B+S)/2. Each group has total at most B−1 and can hit at most one pair since each member is at least S. Hitting all h=floor(M)−S+1 pairs requires h distinct groups, so

    hS + h(h−1)/2 ≤ h(B−h),   i.e.   2S+3h ≤ 2B+1.

But h≥(A+B−S+1)/2, implying S+3A+1≤B, impossible since S>B/2 and α>1/6.

This proves that a pair always survives. The ascending chain cannot continue beyond N, proving the theorem.

## Reproduction

Run `python3 check.py` with assertions enabled and compare [replay.txt](replay.txt). The checks use exact integer arithmetic for the square-root threshold, test the prefix-cost inequalities, and independently evaluate small games by single-pick minimax. They are regression checks, not needed for the all-size proof.
