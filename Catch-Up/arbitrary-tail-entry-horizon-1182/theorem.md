# Catch-Up: how early can one-pick play begin?

Consider the [Catch-Up game](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) with distinct positive integer counters. A turn begins with a mandatory pick and continues while the player is strictly behind. Equality ends a turn. At a turn boundary let the protected player lead by L≥0, with the opponent to act. A **one-pick policy** must ensure against every opposing choice that each turn from here catches in a single pick, and the protected player does not lose. The protected replies may be fully adaptive; there is no advance matching requirement.

**Results.**

1. On any support of 2k counters (k≥1), let x be the smallest counter, g the first gap and D the sum of the adjacent-pair gaps. A necessary condition is

       x ≥ 2k+g−2+((L−D) mod 2) ≥ 2k−1.                       (1)

2. In a game on {1,...,N}, if such a nonempty even-support endgame starts after T completed turns, including the opening turn, put R=N−T. Then

       5R²+2R ≤ 4N²+4N.

   Thus T ≥ N−(sqrt(20N²+20N+1)−1)/5 = (1−2/sqrt(5))N−O(1). This holds for any legal history reaching such a boundary, not just optimal histories.
3. After opening 1 and the single reply r≥2, the first player cannot enter such an endgame by the end of their next turn for any N≥13. The cutoff is sharp: N=12, r=12 works. This is an entry obstruction for the specified policy, **not** a loss in the game. In particular, it leaves unrestricted multiple-pick continuations open.

## A pivot for arbitrary supports

Write the available counters as b₁<...<b₂ₖ, with x=b₁ and g=b₂−b₁. Color the gaps [bᵢ,bᵢ₊₁) red for i odd and blue for i even. D is the total red length. The current lead F in any feasible position satisfies

    D ≤ F ≤ x.

The smallest counter must catch, proving the upper bound. If the opponent always takes the largest remaining counter, each pair of turns reduces the lead by that pair's gap. These gaps total at least D: every cut after an odd number of counters has to be crossed by some matched pair. This argument does not require the realized matching to have been fixed in advance. It is related to the [pair-reserve method](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/legacy-findings.md#cu-l031--prepaid-reserve-preservation-and-initialization-barrier), but supplies a necessary condition for adaptive policies.

While x and x+g remain, define

    G=ceil((F+D−x−g)/2),    H=floor((F−D)/2).

For a point v at or above x, let A(v),B(v) be the red and blue lengths up to v measured from x, continuing in blue beyond the last counter. A pivot is an available v with

    A(v) ≤ G+g−1,         B(v) > H.                           (2)

It must lie beyond the first two counters since H≥0. We show that such a pivot precludes a policy.

The opponent takes v. Let the protected reply u have intervening red and blue lengths a,b between u and v. Removing these two counters toggles the coloring on that interval and nowhere else, by parity of the number of counters to the left. Thus D'=D+b−a. If u<v then F'=F−a−b. In particular replying at either of the first two counters gives b=B(v)>H, hence F'<D'. Both first counters must therefore survive.

* If u<v, then G'=G−a, H'=H−b, and the new prefixes at u are A(v)−a, B(v)−b.
* If u>v, then F'=F+a+b, so G'=G+b, H'=H+a, and the new prefixes at u are A(v)+b, B(v)+a.

Thus (2) still holds at the deleted value u. It cannot lie above the new last counter: this would give D'≤G'+g−1, hence F'≥x+D'−g+1≥x+1, since D'≥g. If u lies in a red gap move left to its lower endpoint; in a blue gap move right to its upper endpoint. This preserves (2), giving a new available pivot beyond the untouched first two. Indefinite repetition is impossible on shrinking supports.

Now suppose (1) fails. Put ε=(F−D) mod 2 at the initial boundary, F=L. We have x≤2k+g−3+ε and D≥g+k−1. For k=1 the inequality already follows from L≥g+ε and x≥L, so take k≥2. Then H≤floor((k−2)/2) because F−D≤k−2+ε and F−D has parity ε. Hence the counter of one-based index 2H+3 exists. At this counter B≥H+1, and the first H+1 red gaps have total

    A ≤ D−(k−H−1) = D−k+H+1 ≤ G+g−1.

Indeed H−G=floor((x+g−ε)/2)−D ≤ k+g−2−D. We have produced a pivot, a contradiction. This proves (1).

## A budget for completed turns

Let fᵢ be the final pick of turn i, cᵢ the sum of the earlier picks in that turn, and ℓᵢ the new lead of its mover. Set ℓ₀=0. Each completed turn satisfies cᵢ≤ℓᵢ₋₁ and ℓᵢ≤fᵢ: if the starting deficit is positive all earlier picks together stay strictly below it, and from a tie the first pick ends the turn. Thus

    sum cᵢ ≤ sum ℓᵢ₋₁ ≤ sum fᵢ.

Let P be the set of earlier picks and Z the T turn-final picks. Put R=N−T, so |P|=R−2k. Let W be the sum of the largest T integers in the original interval and let a=floor((R−1)/2). Then

    W ≥ sum P + (W−sum Z) ≥ a(a+1)/2.

For the second inequality, if |P|≥a the earlier picks alone suffice. Otherwise 2k−2=R−|P|−2≥a, so by (1) all values 1 through a have been removed. Each such value i in P contributes i. Each such i in Z has displaced a distinct member of the top T set, costing at least R+1−i≥i in W−sum Z. The displacement count follows by matching the two set differences between Z and the top T set.

Since W=T(2N−T+1)/2 and a≥(R−2)/2, we get R(R−2)≤4T(2N−T+1), equivalent to the stated bound. No claim of asymptotic sharpness is made.

## The exact immediate-entry cutoff

After 1,r the deficit is r−1. Suppose the first player completes one turn using q counters X and leaves 2k≥2 counters. Then

    N=q+2k+2,    x≤q+3,    2k≤x+1,
    q(q+3)/2 ≤ sum X = r−1+L ≤ N−1+x ≤ 3q+8.

The lower estimate uses the q smallest possible values starting at 2. Thus q≤5. At q=5, 2k≤9 is even, hence N≤15. But the four picks before the last would total at least 2+3+4+5=14 and must total strictly less than r−1≤14. Therefore q≤4. If N≥13, the displayed bounds force k=4, q=4 and x=7. All six removed values are then exactly {1,...,6}, so r≤6, whereas the three earlier picks alone total at least 9. This is impossible.

At N=12, r=12, take 2,3,4,5. The first three total 9<11 and the full turn totals 14, leaving a lead of 3 on {6,...,11}. Pair consecutively. Before each opposing choice the lead is between 1 and 5, so either endpoint catches and its mate catches back. The lead changes by one in absolute increment and finishes nonnegative.

For completeness an odd residual of size at least three cannot help: an opponent always picking the largest makes each complete pair cost at least one, then takes the final counter, which is at least the original minimum x≥L. A singleton would require equality at that last pick. Neither a singleton nor an empty residual can be reached on this third turn when N≥13: there would be at least N−4 earlier picks summing to more than N−1.

## Reproduction

Run `python3 check.py` with assertions enabled and compare [replay.txt](replay.txt). Independently of (1), the [checker](check.py) enumerates the third-turn blocks at 5≤N≤30, considering nonempty even remainders. It takes the maximum last; this loses no block since moving the maximum last can only reduce the pre-catch sum. It filters by the elementary k≤L≤x and checks remaining policies by the literal universal opponent pick and existential immediate reply recursion. The only safe block at N=12 is the one exhibited. Separately it checks (1) on all supports of sizes 2,4,6,8 from {1,...,15} at integer leads D≤L≤x. These checks are not needed for the analytic proofs.
