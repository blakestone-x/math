# Catch-Up: through the halfway point by counting live witnesses and defending with triples

**Theorem.** On {1,…,N}, after opening 1 and reply r (2 ≤ r ≤ N), the first player can avoid losing whenever

    r ≥ (31/63)N + 8.

This is for actual multi-pick play, without a parity condition. For example, at N=6300 the bound starts at 3108, including 42 replies strictly below half. One can take the union with [batch 1192](../sharp-integer-half-band-1192/theorem.md), which gives the better endpoint 2r ≥ N+5 at small N. The theorem gives nonloss, not necessarily a draw, and does not settle the [Left to Solve conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

Use the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). At (S,t) the mover, behind by t, picks at least one counter and keeps picking until the total reaches or exceeds t. Play passes with the excess as new deficit, including on equality. Exhaustion while short loses; empty at a tie draws. Write L and W for forced loss and win for the mover. From L, any prefix of total strictly below the deficit preserves L; a completed turn leaves the opponent W. From W some completed turn leaves L. These follow by finite backward induction.

The [exact-sum obstruction](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumLossObstruction.lean), [reserve shadow](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [alternative midpoint defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean) are due to the Catch-Up Research Authors; see their [endpoint guide](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/lower-ray-endpoints.md). We extend the minimum-prefix ascent of batch 1190. Two issues arise below half: a reserve need not be last, and even the largest pair below the starting deficit can be too small. We bound the terminal gap **before** invoking the reserve, then use a protected interval and a three-counter defense. No priority or formal-verification claim is made.

## 1. The ascending chain

Put x=r−1, b=N−x. Thus x ≥ (31b+441)/32. Suppose that the initial state ({2,…,N} minus r, x) is L. At each step i we have an L state with deficit t_i still available; t_0=x. Taking t_i leaves W at equality. A winning opening there must be a counter w_i>t_i: if smaller, taking w_i then t_i instead from the original loss would leave the opponent that same L, a contradiction.

Suppress subscripts and put C=S minus {t,w}, c=w−t. Then (C,w) is L. Look for a subset Y of C of total y satisfying

    0 < y < c,    w−y in C minus Y.

If possible, choose one minimizing y. By the prefix property (C minus Y,w−y) is L, giving the next deficit t_(i+1)=w−y>t. Delete t,w,Y and repeat. Otherwise stop. This must terminate at some index q since the deficits increase. No condition c<t has been used.

Write d_i=y on an ascent and d_q=c at termination. We have t_i≥x+i, strengthened to t_i≥x+i+1 for i>0 since x+1=r is absent. Further, 2(q+1)≤b: the q+1 deficits and q+1 witnesses are distinct elements of [x,N] excluding r.

## 2. Only live witnesses can block a cheap ascent

We claim

    d_i ≤ min(11i/5+8, b−i) ≤ H := 11b/16 + 5/2 < x.          (1)

The second cap d_i≤b−i is immediate. The two lines intersect at i=5(b−8)/16, giving the stated upper bound. To prove the first cap inductively, let m_i count individual counters deleted in previous prefixes. By distinctness and the earlier bounds,

    m_i(m_i+3) ≤ 2 sum_{j<i} d_j ≤ (11i²+69i)/5,
    m_i ≤ 149i/100 + 19/6.

The latter follows by substitution into m(m+3). For 2≤p<min(d_i,x), a singleton p cannot give an ascent by minimality or termination. Missing p must be in an earlier prefix. Otherwise w_i−p>t_i≥x must be missing; it is distinct from p and cannot be an earlier deficit or prefix element. At i=0 only r can block, giving min(d_0,x)≤3. At i>0, r<t_i, so blockage requires a previous witness w_j>t_i. Such a witness satisfies

    t_i < w_j = t_(j+1)+d_j ≤ t_i−(i−j−1)+11j/5+8,

so j>5(i−9)/16. Among 0,…,i−1 there are at most (11i+45)/16 such indices. Distinct p require distinct blockers, so

    min(d_i,x) ≤ 2 + m_i + (11i+45)/16 ≤ 11i/5+8.

Together with d_i≤b−i and H<x this removes the truncation at x and proves (1).

## 3. The terminal defense

Now write t=t_q=x+s. At termination c=d_q≤H<x≤t. Taking w first from (S,t) gives W on C union {t} at deficit c. Let Z be a winning completed turn there, of total z.

If Z omits t, its endpoint ((C minus Z) union {t}, z−c) is L. For z<w, taking t there hands over (C minus Z,w−z), itself L by the prefix property at (C,w). For z>w, taking t there keeps the mover behind by z−w on C minus Z, a W because Z also completes legally from (C,w) (its pre-final sum is below c). Both contradict the endpoint loss. For z=w, the pre-final prefix has positive total y<c since w is absent, and the final counter w−y would have allowed ascent, also impossible.

Thus t is used and, since t>c, is last. Let Y be the terminal prefix of sum y<c, k=c−y and D=C minus Y. We have L both at (D,t−k) by the winning turn and at (D,t+k) by the prefix property. This is impossible if D contains any distinct counters summing to t with one greater than k: use that counter last to complete legally from the lower loss, handing over deficit k, whereas from the higher loss the same subset is a prefix leaving L.

We find such a subset below x. In [2,x−1] the only deletions are from the q+1 prefixes including the terminal one. In particular every integer of (H,x) survives by (1), and k≤min(H,b−s).

## 4. Pair defense for t≤2x−3

If s<b/4, take the closest distinct pair about t/2, smaller member floor((t−1)/2). Both members are below x and at least (t−2)/2. When q=0, d_0≤3. Otherwise q≤s−1 and all prefix costs and k are at most 11s/5+29/5, strictly below (t−2)/2 because x>17s/5+68/5. This proves survival in either case.

Suppose s≥b/4; then q≥1 and q+1≤s. Set

    J=min(x−b+2s−1, floor((t−1)/2)).

The pairs (j,t−j) for s+1≤j≤J are disjoint, both members below x and the larger greater than b−s. The interval is nonempty since x−b+2s−1≥15s/8+12 and t≤2x−3. Blocking every pair costs at least P=[J(J+1)−s(s+1)]/2.

If J=x−b+2s−1, the lower bound J≥15s/8+12 gives P>(11s²+69s)/10, more than the sum of even the first s bounds in (1).

Otherwise J=floor((t−1)/2). Only prefixes indexed at least I=max(0,ceil(5(s−7)/11)) can contribute by (1). Any h such prefixes have total at most

    h(b−I−h).                                               (2)

Indeed h earlier ascents cost the sum of h distinct witnesses at most N minus h distinct resulting deficits at least x+I+2, giving at most h(b−I−h−1). With the terminal prefix included, the h−1 earlier costs are at most (h−1)(b−I−h), and the last costs at most b−s−1, with h≤s−I.

* For 2s≤b, the right side of (2) increases up to h=s−I. Thus total contributing cost is at most (6s+35)(b−s)/11. Yet 8P≥t(t−2)−4s(s+1) exceeds eight times this bound. To see it, put u=31b/32 and use t≥u+s+13. The quadratic part of the difference is
  (u+s)²−4s²−48s(b−s)/11,
  decreasing for b/4≤s≤b/2 and positive at b/2. The remaining part 24u+20s+143−280(b−s)/11 is positive already at s=b/4 and increases.
* For 2s>b, each prefix costs at most b and can hit at most one pair. Choosing one prefix per blocked pair would require h=J−s≥(x−s−2)/2 prefixes and hence h(2s+h+1)/2≤h(b−I−h). This gives 2s+3h+1+2I≤2b. But the left side is at least 3x/2+s/2−2+10(s−7)/11, strictly greater than 2b since s>b/2 and x≥31b/32+13.

Thus a defending pair exists.

## 5. Deletion count and triple defense for t≥2x−2

Let m count all individual prefix deletions including the terminal prefix. We claim

    m ≤ 5b/8 + 3.                                           (3)

Set l=floor(5b/22). The first l prefixes, or all of them if fewer, cost at most (11l²+69l)/10. If q≥l, the remaining ascent costs are at most (q−l)(b−q) by subtracting the distinct resulting deficits from the distinct witnesses as in (2). This is at most (b/2−l)b/2 since q≤b/2. Allow b for the terminal prefix. Therefore

    m(m+3)/2 ≤ (11l²+69l)/10 + (b/2−l)b/2 + b
             ≤ 17b²/88 + 113b/44 + 11/10.

The last inequality completes the square about 5b/22, using floor error below one. Substitution of m=5b/8+3 exceeds the bound, proving (3).

Now s≥x−2 and k≤b−s<t/3. Let L=max(2,t−2x+3). Let p be the least surviving integer of [L,x−1], setting p=x if none survives. Thus at least p−L counters were deleted. If p≤s/2, then p<x and

    2 floor(H)+3 ≤ x+s/2 ≤ t−p ≤ 2x−3,

using s≥x−2 and x≥31b/32+13. Every sum in that range is realized by two distinct members of [floor(H)+1,x−1] (pair consecutive integers for odd sums and integers two apart for even sums). Both survive, and both exceed p since p≤b/2<H. With p they defend.

If p>s/2 and p<t/3, consider all pairs (v,t−p−v) with p<v<(t−p)/2. They are disjoint, both entries greater than p and below x since 2p>s. Any surviving pair completes a defending triple with p; its maximum is at least t/3>k. Otherwise at least (t−3p−2)/2 additional counters were deleted. Counting with p−L gives m≥t/3−L−1. This last inequality holds also if p≥t/3 by p−L alone. Consequently

    m ≥ t/3−L−1 ≥ 2x−2t/3−5 ≥ (4x−2b)/3−5 > 5b/8+3,

contradicting (3). This finishes the triple defense and the proof.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The exact arithmetic and game checks supplement the argument; no computation is required for the theorem.
