# Catch-Up: a 4/7 band of safe replies by singleton ascent and witness cancellation

**Theorem.** On {1,…,N}, after opening 1 and reply r (2 ≤ r ≤ N), the first player can avoid losing whenever

    r ≥ (3/7)N + 5.

This is for actual multi-pick play, without a parity condition. For example, at N=700 the bound starts at 305, including 45 replies strictly below half. One can take the union with [batch 1190](https://github.com/blakestone-x/math/blob/8dfdb10890a11488387d47935b212ed45843ecbb/Catch-Up/half-band-safe-replies-1190/theorem.md), which gives the better endpoint N/2+3 at small N. The theorem gives nonloss, not necessarily a draw, and does not settle the [Left to Solve conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

Use the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). At (S,t) the mover, behind by t, picks at least one counter and keeps picking until the total reaches or exceeds t. Play passes with the excess as new deficit, including on equality. Exhaustion while short loses; empty at a tie draws. Write L and W for forced loss and win for the mover. From L, any prefix of total strictly below the deficit preserves L; a completed turn leaves the opponent W. From W some completed turn leaves L. These follow by finite backward induction.

The [exact-sum obstruction](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumLossObstruction.lean), [reserve shadow](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [alternative midpoint defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean) are due to the Catch-Up Research Authors; see their [endpoint guide](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/lower-ray-endpoints.md). We strengthen [batch 1196](https://github.com/blakestone-x/math/blob/49198be2254185ff901560c23aaad3b458f462de/Catch-Up/witness-cancellation-1196/theorem.md), which used witness cancellation to prove nonloss at r ≥ (15/32)N + 5. The decisive extra step is the singleton lemma at the end of §2. For completeness we rederive the inherited ascent and terminal exchange here. Two issues arise below half: a reserve need not be last, and even the largest pair below the starting deficit can be too small. We show that every cheapest ascent uses just one counter, bound the terminal gap **before** invoking the reserve, then use a protected interval and a three-counter defense. No priority or formal-verification claim is made.

## 1. The ascending chain

Put x=r−1, b=N−x. Thus x ≥ 3b/4 + 7. Suppose that the initial state ({2,…,N} minus r, x) is L. At each step i we have an L state with deficit t_i still available; t_0=x. Taking t_i leaves W at equality. A winning opening there must be a counter w_i>t_i: if smaller, taking w_i then t_i instead from the original loss would leave the opponent that same L, a contradiction.

Suppress subscripts and put C=S minus {t,w}, c=w−t. Then (C,w) is L. Look for a subset Y of C of total y satisfying

    0 < y < c,    w−y in C minus Y.

If possible, choose one minimizing y. By the prefix property (C minus Y,w−y) is L, giving the next deficit t_(i+1)=w−y>t. Delete t,w,Y and repeat. Otherwise stop. This must terminate at some index q since the deficits increase. No condition c<t has been used.

Write d_i=y on an ascent and d_q=c at termination. We have t_i≥x+i, strengthened to t_i≥x+i+1 for i>0 since x+1=r is absent. The deficits and witnesses are all distinct since each step deletes both.

## 2. Singleton ascent and witness cancellation

We prove by induction that every ascent uses **one counter** and that

    t_i ≥ x+3i/2,      d_i ≤ min(3i/2+3, b−3i/2) ≤ H := (b+3)/2 < x.        (1)

The two lines in the minimum average to H. Assume the claims at earlier indices. Call a previous witness live at i if w_j>t_i, and let a_i count these. For every integer 2≤p<min(d_i,x), a singleton p fails by minimality or termination. Missing p must belong to an earlier prefix, so at most i such p are missing. Otherwise w_i−p>t_i≥x is missing; it is distinct from p and cannot be an earlier deficit or prefix element. At i=0 only r can block, giving min(d_0,x)≤3 and hence d_0≤3. At i>0, r<t_i, so only live witnesses can block. Distinct p require distinct blockers, giving

    min(d_i,x) ≤ 2 + i + a_i       (i>0).                         (2)

For an earlier ascent j<i a stronger fact holds: a witness blocking p<d_j must exceed the **resulting** deficit t_(j+1)=w_j−d_j, so even r cannot block, including at j=0. Thus

    d_j ≤ 2 + j + B_j,

where B_j counts witnesses with index below j and value greater than t_(j+1). Here d_j<x by induction.

If there is a live witness at i, take j to be its earliest index. Every witness counted by B_j must lie strictly between t_(j+1) and t_i: none remains live by earliest choice, and none can equal any deficit. Hence

    d_j > t_i−t_(j+1) ≥ i−j−1 + B_j.

The second inequality counts the gaps between the increasing deficits, which must also accommodate these B_j distinct counters. By integrality the blocker count cancels, giving i−j≤j+2. Thus a_i≤i−j≤i/2+1, also true if there is no live witness.

For i>0 the interval [x,t_i) contains i earlier deficits, i−a_i expired witnesses, and r, all distinct, giving t_i≥x+2i−a_i+1≥x+3i/2. This holds at zero as well. Hence d_i≤w_i−t_i≤b−3i/2. Combining with (2) or the base bound gives min(d_i,x)≤H<x, removing the truncation and proving (1).

**Why the induction closes.** If this is an ascent, suppose the minimizing prefix Y contains at least two counters. Pick p in Y and write u=t_(i+1). The singleton p is available and p<d_i<x, so

    w_i−p = u + sum(Y minus {p}) > u

is missing by minimality. It exceeds r and all previous deficits and prefix elements; it must be a previous witness w_j. But at step j, all of Y minus {p} and u were still available after removing t_j,w_j, since they survive until step i. That nonempty subset would have ascended to u, costing w_j−u strictly less than w_j−t_(j+1)=d_j because u>t_(j+1). This contradicts minimality at j. Thus each ascending prefix is indeed a singleton. This does **not** restrict the actual winning turn at the terminal step.

## 3. The terminal defense

Now write t=t_q=x+s. At termination c=d_q≤H<x≤t. Taking w first from (S,t) gives W on C union {t} at deficit c. Let Z be a winning completed turn there, of total z.

If Z omits t, its endpoint ((C minus Z) union {t}, z−c) is L. For z<w, taking t there hands over (C minus Z,w−z), itself L by the prefix property at (C,w). For z>w, taking t there keeps the mover behind by z−w on C minus Z, a W because Z also completes legally from (C,w) (its pre-final sum is below c). Both contradict the endpoint loss. For z=w, the pre-final prefix has positive total y<c since w is absent, and the final counter w−y would have allowed ascent, also impossible.

Thus t is used and, since t>c, is last. Let Y be the terminal prefix of sum y<c, k=c−y and D=C minus Y. We have L both at (D,t−k) by the winning turn and at (D,t+k) by the prefix property. This is impossible if D contains any distinct counters summing to t with one greater than k: use that counter last to complete legally from the lower loss, handing over deficit k, whereas from the higher loss the same subset is a prefix leaving L.

We find such a subset below x. In [2,x−1] the only deletions are from the q+1 prefixes including the terminal one. In particular every integer of (H,x) survives by (1), and k≤min(H,b−s).

## 4. Protected pairs and triples

If t≤2x−3, take the closest distinct pair about t/2, whose smaller member is floor((t−1)/2). Both members are below x and at least (t−2)/2. We show that the smaller exceeds every prefix cost and k.

* If s≥b+6−x, then (t−2)/2≥(b+4)/2>H.
* Otherwise s≤b+5−x, so x−s≥2x−b−5≥b/2+9>8. Hence all costs and k are at most 3q/2+3≤s+3<(t−2)/2 by (1).

If t≥2x−2, we instead have

    t ≥ 3b/2+12 ≥ 3H+6,       t ≤ x+b < 3x−6.

Write t=3n+e with e in {0,1,2}. Depending on e, take respectively

    (n−1,n,n+1),    (n−1,n,n+2),    (n−1,n+1,n+2).

These are distinct and sum to t. The smallest is at least floor(H)+1 and the largest is below x, so all three survive and exceed k.

Thus in every case the terminal defense exists, contradicting the supposed loss. This proves the theorem.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The exact arithmetic and game checks supplement the argument; no computation is required for the theorem.
