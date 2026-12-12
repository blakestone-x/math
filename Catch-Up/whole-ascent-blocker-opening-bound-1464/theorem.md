# Catch-Up: a blocker bound across the entire ascent

**Opening theorem.** On [1,N] let r be an integer in [1,N] with

    r ≥ (9/22)N + 6.

After opening 1 and reply r, the first player can avoid losing. Opening r instead cannot force a win: the second player can take 1 and continue the **same turn** with a nonlosing strategy. At N=560000 the first covered counter drops from 237183 in [batch 1451](https://github.com/blakestone-x/math/blob/2e9357d24e05aba9f34d604623fa4939dc311d7f/Catch-Up/suffix-blocker-opening-reply-bound-1451/theorem.md) to 229097. The slope improvement does not require a larger opening constant.

**Any remaining board.** Let S⊆[1,N] have h holes, let 1≤x≤N be the mover's deficit, and let l count holes strictly below x. The following are sufficient for nonloss:

    available x:  22x ≥ 9N + 144h − 50l + 97;
    any x:        22x ≥ 9N + 166h + 191.                          (1)

No reachability or turn-boundary assumption is required. These are one-sided tests, complementary to earlier guards with different hole terms. By the [actual rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean), a player keeps picking while behind, then passes on reaching or overtaking the other score, including a tie. At equality play starts with a pick if possible. An impossible catch loses; empty at equality draws. A completed handoff covered by (1) cannot force a win for the player handing over. If the initial total is odd it loses for that player. No draw is asserted for even totals; the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) is not settled.

**Actual early turns.** Count the opening as turn 1. For every turn j with 2≤j≤1+N/4000000, a winning handoff must have excess **strictly below 5N/12**. For the first response alone this holds whenever N≥2000000. Indeed h≤2√((j−1)N)+1 after turn j: before its final pick the score sum is at most twice the previous maximum, at most 2(j−1)N, and the h−1 distinct counters already taken sum to at least (h−1)h/2. For a response to opening a, the pre-final response picks sum to less than a, so h≤2+√(2N). These are the bounds in [1416](https://github.com/blakestone-x/math/commit/40ff27fee18b14bd62513cb63f3476b5b75b3c52). The excess is at most N, and the extra term (166h+191)/(22N) in the unrestricted test is bounded respectively by

    (332/2000 + 357/4000000)/22 < 1/132,
    (166/1000 + 523/2000000)/22 < 1/132.

Here 5/12−9/22=1/132.

## 1. Structural notation

Let x be available, b=N−x, g the holes above x, h=l+g, F=1+l+2g and K=floor(b/2)+F. Assume x>b/2+F for the chain argument, not necessarily (1).

From an exact available deficit t starting at x choose any available witness w>t. Delete t,w and seek a nonempty subset of the remaining board of minimum total D<w−t such that w−D is still available outside the subset. If one exists, delete the subset and ascend to t'=w−D>t. Stop if none exists. For q ascents, possibly truncated early, index by i=1,…,q, and let U_i,W_i be the resulting deficits and witnesses minus x, D_i=W_i−U_i the prefix totals.

We use [1380 §§2–3](https://github.com/blakestone-x/math/blob/86a915264caf3d3fa1d6e394fec9a5878371ec4e/Catch-Up/punctured-board-nonloss-1380/theorem.md) and [1387 §2](https://github.com/blakestone-x/math/blob/31de02afc69c58a73b35a5a0f835c86691f7cd5d/Catch-Up/layered-cost-opening-reply-bound-1387/theorem.md):

* All 2q labels U_i,W_i are distinct in [1,b], the U_i strictly increase, U_i≥(3i−F)/2, and D_i≤min(K,3(i−1+F)/2). The latter uses the cost **before** ascent i with zero-based step i−1. The prefixes remove at most q+g counters, all below x.
* At every stage among sums below x of two surviving counters below x, at most F−1 distinct sums are absent. Equal summands are allowed in this numerical statement, not as repeated picks.

For the **opening-one chain** take x=r−1 on [2,N] minus r, x≥4 and x>(b+3)/2. Use [1220 §§1–2](https://github.com/blakestone-x/math/commit/2d52f275beead8e18f2e43ce837fc3d6e5c58164). Now 2q≤b−1, U_i≥3i/2, all prefixes are singletons with 2≤D_i≤min(K,3i/2+3/2), where K=floor((b+1)/2), and all the stated sums survive.

## 2. Every large counter constrains its own time of deletion

**Lemma.** For any individual counter d used in ascending prefix j, not necessarily its full cost,

    arbitrary:     2j+d/3 ≤ b+F;
    opening one:   2j+d/3 ≤ b−1/3.                               (2)

For any earlier D_i>d, taking just d at step i would be a cheaper ascent to offset W_i−d>U_i if its target were present. Indeed d was still available, d<D_i<w−t at that step, and the target counter exceeds x>d. Thus W_i−d must be an original high hole offset or a previous witness: all earlier deficits are smaller and earlier prefix members are below x. Such blockers are distinct and disjoint from **all** deficit labels.

Among the j−1 earlier totals, at most d−1 can be at most d: each such prefix consumes a different counter in [1,d−1], since d itself is reserved for step j. Thus at least j−d earlier steps give blockers. No distinctness of the totals was used. Also every deficit through j is at most U_j≤b−d, and every blocker is at most b−d.

If 2d/3≤F then 2j≤b already gives the arbitrary bound. Otherwise every D_i>d has i>2d/3+1−F, so U_i>d−2F. All blockers therefore lie in the integer interval (d−2F,b−d], as do at least j−2d/3+F deficits since i>2d/3−F suffices. The interval is nonempty: D_j≥d gives j≥2d/3+1−F. Counting these two families gives

    j−d + j−2d/3+F ≤ b−2d+2F,

as claimed. The key additional restriction over suffix-only counting is the exclusion of all offsets **below** d−2F for these blockers.

For opening one, at most d−2 earlier totals are at most d, since these singleton prefixes use different counters in [2,d−1]. Every D_i>d gives U_i≥d−1 by integrality and the structural bounds. All blockers lie in [d−1,b−d], as do at least j−2(d−2)/3 deficits. The latter interval contains U_j because D_j≥d. Therefore

    j−d+1 + j−2(d−2)/3 ≤ b−2d+2,

giving (2).

## 3. A depletion inequality and an unconditional depth bound

Let M be an integer in [1,x−1], with M≤b+2F in the arbitrary case and M≤2b in the opening-one case. Let V be the number still present in [1,M] after q ascents. We prove

    arbitrary:    2q+M/6 < b+3F+2V−2;
    opening one:  2q+M/6 < b−1/3+2V.                           (3)

Let j be the last prefix using **any** counter d>M/2; take j=0 if none. Immediately after j (initially if j=0), at most V survivors lie in (M/2,M], since none can now be deleted. If any survivors ≤M/2 exist, add to each the largest such survivor. The sums are distinct and ≤M, and unless exceptional must belong to (M/2,M]. Thus there are at most V+F−1 such small survivors, or V for opening one. Every subsequent prefix uses at least one of them, so these bounds hold for q−j. Apply (2) and d>M/2. For j=0 use instead M/6<b+F or M/6<b−1/3 respectively, by the ranges on M. This proves (3).

In particular for any witnesses and any truncation,

    arbitrary:    48q < 23b+58F−24;
    opening one:  48q < 23b−17.                                (4)

Indeed take M=K. Then V≤K−q in general and V=K−1−q for opening one. Substitution into (3) gives 48q<12b+22K+36F−24 or 48q<12b+22K−28, respectively. This improves the leading depth coefficient 79/159 in [1412](https://github.com/blakestone-x/math/commit/9f58e4703fefa835948e662e89851ed6b5fff47f) and 1416. The game application needs the more precise (3), not just (4).

## 4. Terminal defense in actual play

The first test in (1) is

    13x ≥ 9b+144h−50l+97.                                     (5)

In particular x>b/2+F. We give the needed terminal argument from 1451 §§1–2,4 at this weaker slope. Suppose a forced loss. At loss with an available t, taking t leaves a winning opening w>t at a tie: otherwise taking w then t instead would hand over the same loss. After removing t,w the mover loses at deficit w, and every short prefix preserves this loss, so the ascent above can be continued to a stop.

At the stop put t=x+s, c=w−t and let C be the board after removing t,w. All costs and c are at most min(K,s+2F) by 1380. By the [reserve exchange](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) as detailed in 1451, the opponent's winning turn after w is taken first must use t last after a prefix Y with total y<c. Indeed a winning turn avoiding t with total z<w would allow taking t at its losing endpoint and handing over the loss obtained by prefixing z from (C,w). At z>w, taking t there leaves the same mover in a win since the turn also completes from (C,w). At z=w the pre-final prefix, nonempty because w is gone, gives an ascent. Put k=c−y. The deficits t−k and t+k both lose on C minus Y. A surviving subset of sum t with one member greater than k contradicts this: take that member last from the lower loss, handing over deficit k, whereas the same subset from the higher loss leaves a loss as a prefix. This is the [alternative sum defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean).

If t≤2x−2l−3 the l+1 nearest distinct midpoint pairs lie below x. Even the smallest member is at least t/2−1−l>min(K,s+2F) since x>b/2+3F+2l+2, so only l original holes can spoil them.

Otherwise set

    A=t−2x+2l+5,   B=min(x−1,t−2K−2l−5).

A surviving z in [A,B] completes a triple: the l+2 nearest distinct midpoint pairs for t−z lie strictly between K and x, so at most l are hit by original holes and one by z. The bounds B≥2A and B≥A+c follow as in 1451 from c≤b−s, 2K≤b+2F, 3x≥2b+2F+6l+15, all by (5).

Suppose no such z survives. At most F counters through B survive before Y. Indeed add the largest such survivor to each other one. Every sum is at most B: two members below A use 2A≤B, two at least A are both in Y, and a mixed pair uses A+y≤B. All these sums are absent by maximality, giving at most F−1 sums. Since x−1−q−h>F by (5), there is a first pre-Y survivor p above B and below x; in particular B<x−1. Then p>k,y. Put

    M=p−1,    C₀=h+F+1,    R=q+C₀−p.

At most F counters through M survive before Y, so p≤q+C₀ as at most q+h low counters are missing. At most R counters above p below x are missing even after Y, since no such counter can be in Y. Now M≤q+h+F≤b+2F, and (3) with V≤F gives

    12q+p < 6b+30F−11,
    13(2q+p) = 3(12q+p)+10(p−q) < 18b+100F+10h−23.             (6)

It remains to find a distinct pair summing to t−p in [p+1,x−1]. The R+1 closest pairs work provided

    2p+3+2R ≤ t−p ≤ 2x−3−2R.                                  (7)

For the left inequality it suffices that t≥2q+p+2C₀+3. Use t≥2x−2l−2, (6) and

    26x−18b ≥ 126F+36h+26l+68 = 288h−100l+194,

which is (5). For the right inequality use p≥t−2K−2l−4, t≥2x−2l−2 and 6x≥4b+6F+10l+2C₀+19 from (5). Since only R holes can interfere, a pair survives and with p gives the contradiction.

If x is missing under the second test in (1), h≥l+1 and x>2(l+1). Some pair (v,x−v) with 1≤v≤l+1 avoids the l low holes. Taking v leaves the same mover still behind at available deficit x−v with h+1 holes. The new low-hole count is at least one since v<x−v. Now 22(x−v)≥9N+144(h+1)+97−50 since v≤h, so the available test applies. This proves (1).

## 5. The opening constant

Here x=r−1 gives 13x≥9b+110. The structural opening-one assumptions hold, and the terminal costs and c are bounded by min((b+3)/2,s+3), with y≤K by [1412 §3](https://github.com/blakestone-x/math/commit/9f58e4703fefa835948e662e89851ed6b5fff47f).

If t≤2x−3 the nearest distinct pair has smaller member at least t/2−1>min((b+3)/2,s+3). Otherwise use A=t−2x+5 and B=min(x−1,t−2K−5), with B≥2A and B≥A+c by 3x≥2b+16. As in 1451 §5 a survivor in [A,B] gives two candidate pairs above K, avoiding coincidence with the survivor; the larger member is at least K+2>(b+3)/2. Otherwise exact closure gives at most one pre-Y survivor through B. We have x−2−q>1, hence p exists as before. In [2,p−1] all but at most one counter were deleted by ascents, giving p≤q+3 and R=q+3−p bounding the holes above p and below x. Thus M=p−1≤q+2≤2b and by (3) with V≤1,

    12q+p < 6b+11,
    13(2q+p) < 18b+63.

For (7) the lower bound follows from t≥2x−2 and 26x≥18b+220>18b+63+13·11, the upper from p≥t−b−5 and 6x≥4b+27. This finishes the loss contradiction after 1,r. Opening r and responding with 1 leaves the same board and deficit with the responder still moving, proving the opening claim.

## Reproduction

Run `python3 check.py` and compare `replay.txt`. The checks supplement the analytic proof; no computation is required. No priority or machine-formalization claim is made.
