# Catch-Up: a single split-hole test for large deficits

On any S⊆[1,N], let the mover trail by x, 1≤x≤N. Let l and g count missing counters strictly below and strictly above x. Write ε(x)=(N−x) mod 2, taking values 0 or 1.

**Theorem.** If the counter x is available, a sufficient condition for nonloss is

    7x ≥ 3N + 16l + 12g + 22 − 3ε(x).                       (1)

Dropping the parity discount gives the simpler sufficient test 7x≥3N+16l+12g+22. The parity term is just integer rounding, unrelated to the parity of the score total. No other guard is needed.

**Missing x.** If x is absent, take the smallest p with 1≤p<x/2 such that both p and x−p belong to S, if one exists. Let a count original holes strictly between x−p and x. The following test suffices:

    7(x−p) ≥ 3N + 16l + 12g + 50 − 4a − 3ε(x−p).             (2)

The smallest feasible p maximizes the slack among all such one-pick transfers. A sufficient condition not requiring a search when x is absent is 7x≥3N+23l+12g+57.

These tests apply also in mid-turn. Under the [actual game rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean), a player picks until reaching or exceeding the other score, at which time play switches even on equality. At a tie the mover starts by taking a counter if possible. Impossible catch loses; empty at a tie draws. Nonloss means the mover can secure a draw or win, not necessarily a win. A completed turn handing over a covered deficit cannot force a win. Failure of the test does not certify a loss.

## Scope and comparison

[Batch 1387](https://github.com/blakestone-x/math/blob/31de02afc69c58a73b35a5a0f835c86691f7cd5d/Catch-Up/layered-cost-opening-reply-bound-1387/theorem.md) has the better asymptotic slope. Use the union of its uniform tests and these split tests, retaining its special opening results. For example, on [1,100] with holes 75,80,85,90,95, deficit 55 passes (1) even without rounding: 385≥382. The uniform available bound in batch 1387 starts at 62. On [1,500] with holes 235,300,320,340,360,380, a missing deficit 235 can be reduced to 234 by taking 1. The new counts are l′=1,g′=6 and 1638≥1610, whereas the unrestricted bound in batch 1387 does not cover 235. These examples concern arbitrary boards, not reachability from the initial interval.

There is also an infinite family separating the uniform tests. Take N=100m, x=55m and any 5m holes above x, m≥1. Then 385m≥360m+22, whereas 8406·55m<3602·100m+1201(100m+28). In the other direction, on an intact board at N=10⁶, x=428520 passes the available bound in batch 1387 but fails (1). This does not settle the [initial game conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## 1. The loss reduction used here

Put b=N−x, F=1+l+2g, K=b/2+F and B=floor(K). Condition (1) is exactly

    2x ≥ 3B + 5l + 8.                                       (3)

In particular x>K. We use the ascent and reserve exchange of [batch 1380, §§2–4](https://github.com/blakestone-x/math/blob/86a915264caf3d3fa1d6e394fec9a5878371ec4e/Catch-Up/punctured-board-nonloss-1380/theorem.md), not its terminal inequalities. Those sections only need x>K and availability. Here are the precise conclusions and their justification.

Suppose the position is a forced loss L. A below-deficit prefix from L leaves the same mover in L; a completed turn from L gives the opponent a forced win W. From W some completed turn gives L. If the remaining total is insufficient, a short prefix just leaves the same impossible catch.

At an available exact deficit t in L, taking t gives W at equality. Its winning opening w must exceed t, since otherwise taking w then t from the original loss would hand over the same L. On C obtained by removing t,w there is thus L at deficit w. If possible choose a nonempty subset of C of minimum total d<w−t leaving u=w−d available outside it. This prefix at deficit w leaves L with exact deficit u>t. Delete it and ascend. Stop if none exists. Denote the number of ascents by q and the terminal exact deficit by t=x+s, so q≤s. The terminal cost is c=w−t.

For clarity, the cost bound used here is that **every ascending prefix total and c are at most B**. We recall its proof. Index steps from zero, with deficits t_i and costs d_i (including d_q=c). Assume earlier costs were below x. In a nonsingleton ascending prefix yielding u, every member p charges the original high hole u+p: omitting p would have made a cheaper ascent. The target exceeds all earlier deficits and prefix elements; if it were an earlier witness, taking p alone then would have ascended to u at smaller cost. No charge repeats, since a later charge v+p′=u+p with v>u would allow replacing p by the smaller p′ in the earlier prefix, ascending directly to v. Thus i earlier prefixes use at most i+g counters.

Write a_i for the number of earlier witnesses above t_i. Testing each singleton 1≤p<min(d_i,x) gives min(d_i,x)≤i+F+a_i: the missing p cost at most l+i+g, and missing targets w_i−p>t_i at most g+a_i. If any earlier witness is above t_i take its earliest index j. At j the same bound sharpens to d_j≤j+F+A where A counts witnesses before j above t_(j+1), since a high blocker must exceed the resulting deficit. By earliest choice those A lie strictly between t_(j+1) and t_i. Therefore

    d_j > t_i−t_(j+1) ≥ i−j−1+A,

so i≤2j+F and a_i≤(i+F)/2, also true if none is above. Counting earlier deficits and expired witnesses gives t_i≥x+2i−a_i. Thus min(d_i,x) is at most both 3i/2+3F/2 and b−3i/2+F/2. Averaging yields K<x and closes the induction. All costs are integral.

At the stop, taking w first gives W on C union {t} at deficit c≤B<x. If a winning turn omits t and totals z, its endpoint is L at deficit z−c. When z<w, taking t there hands over the loss obtained by prefixing the same turn at (C,w). When z>w, taking t there leaves the mover still behind by z−w in W, since the same turn was a legal completion at (C,w): its pre-final sum was below c. Both are impossible. When z=w the pre-final prefix is nonempty because w is absent and would have given an ascent. Hence the winning turn uses t last, since t>c. Write Y for its actual prefix of total y<c and k=c−y>0. On C minus Y both deficits t−k and t+k lose, by that winning turn and the prefix property at (C,w), respectively.

It follows that **no surviving subset can sum to t with a member greater than k**: use that counter last from the lower loss, handing over deficit k, while from the higher loss the same subset is a prefix leaving L. Below x the only deletions besides the original l holes come from q ascending prefixes and Y. These q+1 prefixes each cost at most B, and k≤B. There is no restriction on the number of picks in a prefix.

## 2. Midpoint pairs, charging one hit per prefix

First let t≤2x−2l−3. If t≥2B+2l+3, the l+1 pairs (j,t−j) with j=floor((t−1)/2)−i for 0≤i≤l have both members strictly between B and x. They are disjoint, so one survives.

If instead t≤2B+2l+2, take every pair (j,t−j) with

    floor(B/2)<j≤min(floor((t−1)/2),t−B−1).

All members lie below x provided j>s=t−x. This holds: s≤2B+2l+2−x≤(B−l−4)/2 by (3). The larger member exceeds B, hence exceeds k. The smaller exceeds B/2, so a prefix of total at most B cannot hit two such disjoint pairs.

There are at least s+l+2 pairs. Indeed subtracting floor(B/2) from the second cap t−B−1 gives at least s+x−3B/2−1≥s+l+2 by (3). For the first cap it gives at least t/2−1−B/2; this is at least s+l+2 since

    x−s ≥ 2x−2B−2l−2 ≥ B+3l+6.

At most l are hit by original holes and at most q+1≤s+1 by prefixes, so a defending pair survives. This is why a separate upper bound on high holes is unnecessary.

## 3. Dense triples

**Lemma.** Remove at most l integers from [1,n], n≥4l+2. Every integer in [3l+6,3n−3l−3] is the sum of three distinct survivors.

Let p≤l+1 be the smallest survivor. There are at most l−p+1 holes in [p+1,n]. For a target T between 3l+6 and 2n−2l the remaining sum T−p satisfies

    2p+3+2(l−p+1) ≤ T−p ≤ 2n−1−2(l−p+1).

Thus the l−p+2 closest distinct midpoint pairs for this sum lie in [p+1,n]. One survives, and neither member equals p. Reflection through n+1 gives the upper range starting at n+2l+3. The two ranges meet or are consecutive because n≥4l+2. Empty target ranges are harmless.

Now t≥2x−2l−2. The strip (B,x) contains n=x−B−1 consecutive integers before removal of the l possible original holes. No prefix reaches this strip. The branch itself forces the width needed by the lemma: since t≤x+b and b≤2B+1−2F,

    2B+1−2F ≥ b ≥ x−2l−2 ≥ (3B+l+4)/2.

Thus B≥l+2+4F≥5l+6, and (3) gives n≥4l+2. The translated target T=t−3B satisfies

    3l+6 ≤ T ≤ 3n−3l−3.

The lower bound follows from t≥2x−2l−2 and (3); the upper from t≤x+b and 2x−b≥B+5l+7+2F≥3l+6. Apply the lemma and translate back. Each of the three counters exceeds B≥k. This contradicts the two losses and proves (1).

## 4. Missing deficits

With x absent and p as in (2), picking p leaves the mover still strictly behind by x−p, available and distinct from p. The new counts are l′=l−a+1 and g′=g+a+1. Applying (1) gives precisely (2), with no turn change. For two feasible picks p<p′, the increase in a is at most p′−p, and the rounding discount can increase by at most 3. Thus the slack changes by at most −7(p′−p)+4(p′−p)+3≤0. Only the smallest feasible p needs testing.

Finally 7x≥3N+23l+12g+57 implies x>2(l+1). Of the l+1 disjoint pairs (p,x−p) with 1≤p≤l+1 one avoids all l low holes. Its smaller member satisfies (2) even without using the a or parity savings.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. No computation is required for the theorem. No priority or machine-verification claim is made.
