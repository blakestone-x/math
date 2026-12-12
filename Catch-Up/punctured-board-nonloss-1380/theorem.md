# Catch-Up: a uniform nonloss region for arbitrary punctured intervals

Let S be any subset of {1,…,N}; call the h=N−|S| missing counters **holes**. Write (S,x) for the ordinary [Catch-Up](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) state where the mover trails by x. The mover keeps picking until reaching or overtaking the other score, at which point the move passes, even on equality. At equality a move takes at least one counter if possible. A player unable to catch up even by taking everything loses; empty at a tie draws. Nonloss means the mover can force a draw or win.

**Theorem.** Let 1≤x≤N. No assumption on how the holes arose is needed.

1. If x is **available** (the counter x belongs to S), then (S,x) is nonlosing whenever
   `7x ≥ 3N + 24(h+1)`.
2. Even without availability, (S,x) is nonlosing whenever
   `7x ≥ 3N + 31h + 48`.

**Actual-play consequence.** Start tied on [1,N]. After j individual picks in total, including all picks within turns, h=j. A completed turn that hands over a positive deficit x satisfying the applicable inequality **cannot force a win for the player handing over**. The recipient can avoid losing. This includes a single opening pick (then x is missing) and legal turns with several picks. The excess never exceeds N because the pre-final score is at most tied and the last counter is at most N. The bounds also apply directly to a player still behind in mid-turn. They do not say that every smaller deficit loses, that a large deficit guarantees a win, or that the [initial game](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) draws.

For example, on [1,70] open 10; the opponent takes 5 and then 50, legally continuing after 5. The next deficit is 45 and 45 is still available. Since 315≥306, that two-pick response cannot force a win. This is neither an opening-one lower-ray position nor a high translated unit-pair endgame. On [1,224] open 112 and answer with 224. The deficit 112 is missing, but 784≥782, so the second bound applies.

## 1. What changes when arbitrary counters are absent

We use the exact-sum, [reserve](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [midpoint](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean) exchanges of the Catch-Up Research Authors and the cheapest-ascent argument of [batch 1197](https://github.com/blakestone-x/math/commit/fe0ac1b07a21d4653102d20a4f31e47874926af1). The opening-one bounds, including [batch 1220](https://github.com/blakestone-x/math/commit/2d52f275beead8e18f2e43ce837fc3d6e5c58164), are better on that particular ray. Here **a cheapest ascent can genuinely use several counters**: on [1,60] with holes 3, 49 and 50 at deficit 47, choose witness 51. Both smaller singleton costs 1 and 2 fail; {1,2} uniquely gives the minimum cost 3 and new deficit 48. This is a combinatorial step, not a claim that the state loses or that 51 is a winning witness. Our new accounting charges each member of a nonsingleton ascending prefix to a different original high hole, even across different steps.

Put b=N−x. Let l be the number of original holes below x, g the number above x, so l+g=h under availability. Define

    F = 1+h+g,    K = b/2+F.

The first hypothesis is x≥3b/4+6h+6, in particular x>K.

## 2. Loss, ascent, and charging a hole only once

Write L and W for forced loss and forced win for the mover. From L, any prefix totaling less than the deficit preserves L, and any completed turn gives the opponent W. From W some completed turn leaves L. These assertions follow from finite minimax; taking a short prefix in an already impossible catch simply leaves another impossible catch.

Assume (S,x) is L. At step i, starting at i=0, let t=t_i be the current loss deficit, still available, with t_0=x. Taking t gives W at a tie. A winning opening there must be a witness w=w_i>t: if it were smaller, playing w then t from the original loss would hand over the very same L. Thus after deleting t,w and writing C for what remains we have L(C,w).

Seek a subset Y of C with total y satisfying

    0<y<w−t,    u=w−y in C minus Y.

If one exists choose minimum y, set d_i=y and ascend to L(C minus Y,u) using the prefix property, with t_(i+1)=u>t. If none exists, stop and put d_i=w−t. The terminal index q is finite since the deficits increase. An ascending prefix need not be part of a winning play at the smaller gap w−t.

**Charging lemma.** Suppose ascending costs so far are all below x. For each ascending prefix Y containing at least two counters, every p in Y charges the original high hole u+p, where u is the resulting deficit. No charge is repeated.

Indeed Y minus {p} is a nonempty cheaper prefix. The target u+p lies strictly between u and w, above the remaining prefix elements. Minimality says it is absent. It exceeds past deficits and prefix elements. If it were an earlier witness w_j, the then-available singleton p would have ascended at j to u, strictly above t_(j+1), contradicting minimality there. Thus u+p is an original high hole.

Within one step the charges are distinct. If a later step with resulting deficit v>u charged the same hole via p′, then u+p=v+p′, so p′<p. In the earlier Y replace p by p′. The replacement was available then and was not used in Y, and the new target v was also available then and exceeds every prefix element. The cost is positive and strictly smaller, impossible. In particular the total number of counters in all nonsingleton ascending prefixes is at most g. Hence i previous ascents have removed at most i+g prefix counters in all.

## 3. Cost and span bounds

We prove inductively, including the stop,

    t_i ≥ x+3i/2−F/2,    d_i ≤ min(3i/2+3F/2, b−3i/2+F/2) ≤ K.        (1)

Assume previous costs are below x; thus the charging lemma applies to previous ascents. Let a_i count previous witnesses still above t_i. For each 1≤p<min(d_i,x), singleton p cannot be a cheaper ascent. Either p is missing or w_i−p>t_i is missing, since the two are on opposite sides of x. The former costs at most l+i+g blockers, the latter at most g+a_i. Hence

    min(d_i,x) ≤ i+F+a_i.

If any earlier witness is still above t_i, choose the earliest such index j. The earlier singleton test there actually gives d_j≤j+F+B, where B counts witnesses before j above t_(j+1): a high blocker at that step must exceed the resulting deficit. By the choice of j all B lie strictly between t_(j+1) and t_i. Counting distinct integers occupied by intervening deficits and these witnesses gives

    d_j=w_j−t_(j+1)>t_i−t_(j+1)≥i−j−1+B.

Thus i≤2j+F, so a_i≤i−j≤(i+F)/2, also true if none survives. The interval [x,t_i) contains i earlier deficits and i−a_i expired witnesses, all distinct, so t_i≥x+2i−a_i. This gives the first bound and d_i≤N−t_i. Combining the two cost estimates and averaging proves min(d_i,x)≤K<x, removing the truncation. If this is an ascent the charging lemma now applies through this step, closing the induction.

## 4. An actual winning turn would need to defeat every midpoint

At the stop write t=x+s=t_q, w=w_q, c=w−t=d_q≤K<x. From L at deficit t, taking w first gives the opponent W on C union {t} at deficit c. Let Z be a winning turn there with total z.

If Z omits t, its endpoint ((C minus Z) union {t},z−c) is L. If z<w, taking t there hands over L(C minus Z,w−z) by the prefix property at (C,w). If z>w, taking t there leaves the same mover behind by z−w in W: Z legally completes from (C,w) because its pre-final sum was below c. Both contradict the endpoint loss. At z=w the pre-final prefix is nonempty since w is absent, and would have given an ascent, also impossible.

Consequently Z uses t last, as t>c. Write Y for its actual prefix of sum y<c, k=c−y, and D=C minus Y. We have both L(D,t−k) by the winning turn and L(D,t+k) by the prefix property at (C,w). A subset of D summing to t with one element greater than k refutes this: play that element last from the lower loss, legally handing over deficit k, whereas the same subset is a prefix from the higher loss leaving L.

## 5. Pairs and triples robust to missing counters

By (1), every prefix cost, including y, and also k are at most

    M=min(K, s+2F),

since 3q/2≤s+F/2. Hence every counter strictly between M and x survives in D except for the original l low holes.

**Pairs.** If t≤2x−2l−3 use the l+1 pairs (j,t−j) with j=floor((t−1)/2)−i, 0≤i≤l. Their members are all distinct and below x. Also

    2M ≤ K+s+2F = b/2+s+3F < t−2−2l,

because x≥3b/4+6h+6 > b/2+3F+2+2l. Thus even the smallest j≥(t−2)/2−l exceeds M. At least one whole pair survives.

**Triples.** Otherwise t≥2x−2l−2. Put n=floor(t/3), e=t−3n. Use the l+1 triples

    (n−l−1−i, n−l+2i, n+2l+1−i+e),    0≤i≤l.

They sum to t, and the three coordinate ranges are disjoint, each injective. The smallest entry n−2l−1 exceeds K because

    t ≥ 2x−2l−2 ≥ 3K+6l+6,

where the latter follows from 2x≥3b/2+12h+12 and 3F+8l+8=11l+6g+11. The largest entry is at most n+2l+3<x since t≤x+b and 2x−b>6l+9. Again at least one whole triple survives.

Either subset contradicts the two losses, proving part 1.

## 6. A missing deficit

For part 2 only x absent needs consideration. Then h≥1 and x>2h. The h pairs (p,x−p) for 1≤p≤h are mutually disjoint and avoid x, so the other h−1 holes leave one pair intact. Take its small member p, remaining behind by x−p, still available. This board has h+1 holes, and

    7(x−p) ≥ 3N+31h+48−7h = 3N+24(h+2).

Part 1 applies to the same mover, proving part 2.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. For independent whole-turn minimax, run `g++ -std=c++17 -O3 turns.cpp -o turns && ./turns` and compare `turns.txt`. Sorting each strictly below-gap prefix loses no branch because all its counters are positive; the final counter is unrestricted. The checks supplement the proof, which does not require computation. No priority or machine-formalization claim is made.
