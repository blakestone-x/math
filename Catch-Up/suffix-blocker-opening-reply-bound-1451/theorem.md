# Catch-Up: the last large singleton blocks a whole interval

Set

    λ = 36/85 = 3/7 − 3/595.

**Theorem.** On the ordinary board [1,N], every integer r in [1,N] with r≥λN+6 has both properties:

1. After opening 1 and reply r, the first player can avoid losing.
2. Opening r cannot force a win. The second player can take 1 and continue the same turn with a nonlosing strategy.

More generally on any S⊆[1,N] with h=N−|S| holes, at a deficit 1≤x≤N either applicable test below suffices for nonloss:

    x available:    x ≥ λN + 49(11h+8)/85;
    unrestricted:   x ≥ λN + h + 49(11h+19)/85.                  (1)

The correction from 3/7 is over nine times that in [1412](https://github.com/blakestone-x/math/commit/9f58e4703fefa835948e662e89851ed6b5fff47f) and [1416](https://github.com/blakestone-x/math/commit/40ff27fee18b14bd62513cb63f3476b5b75b3c52), at the price of larger additive terms. Keep the union of these tests and [1393](https://github.com/blakestone-x/math/commit/2564121cb2b7165fbd49eaa626c822458a38abe8). At N=560000 the first covered opening drops from 239717 to 237183.

Under the [game rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean), a player takes counters until reaching or overtaking the other score, passing even at equality. At a tie the mover must start if possible. Exhaustion short loses; empty at a tie draws. A covered handoff cannot force a win for the player handing over. If the original score total is odd then no draw is possible and such a handoff loses. No outcome is asserted for an uncovered move. This does not resolve the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

**Actual early turns.** Count the opening as turn 1. Every completed turn j with 2≤j≤1+N/50000000 that forces a win has excess less than (3/7−1/400)N. For the first response alone this holds whenever N≥20000000. Indeed, by 1416 the number of holes is at most 2√((j−1)N)+1: before the last pick the score sum is at most twice the previous maximum, at most 2(j−1)N, and the h−1 distinct counters already taken sum to at least (h−1)h/2. For a first response to opening a the pre-final picks sum to less than a, so h≤2+√(2N). The extra term in (1) is less than 8h+11. The claims follow from

    16/√50000000 + 19/50000000 < 3/595 − 1/400,
    8√2/√20000000 + 27/20000000 < 3/595 − 1/400.

## 1. What we use from the ascent

Work first at an available x. Write b=N−x, and let l,g count original holes below and above x. Set F=1+l+2g and K=floor(b/2)+F. The first guard in (1) is

    x ≥ 36b/49 + 11h + 8.                                      (2)

In particular x>b/2+F. Use the cheapest ascents of [1380 §§2–4](https://github.com/blakestone-x/math/blob/86a915264caf3d3fa1d6e394fec9a5878371ec4e/Catch-Up/punctured-board-nonloss-1380/theorem.md) and additive exceptions of [1387 §§1–2](https://github.com/blakestone-x/math/blob/31de02afc69c58a73b35a5a0f835c86691f7cd5d/Catch-Up/layered-cost-opening-reply-bound-1387/theorem.md). These parts need only that last strict inequality and availability. We recall the loss argument, which uses the Catch-Up Research Authors' [reserve exchange](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [alternative sum defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean).

Suppose the mover loses. A prefix totaling less than the deficit preserves loss. At an available loss deficit t, taking t leaves a winning opening w>t at equality: if w<t then taking w and then t instead would leave the opponent the same loss. Removing t,w gives a loss at deficit w on the residual board C. If possible, delete a nonempty subset of C of minimum total d<w−t leaving u=w−d still available outside it; ascend to loss at deficit u>t. Otherwise stop. Index the q ascents by i=1,…,q. Let U_i and W_i be their resulting deficits and witnesses minus x, D_i=W_i−U_i the costs. At the stop put t=x+s, c=w−t.

* The 2q labels U_i,W_i are distinct in [1,b], the U_i increase, U_i≥3i/2−F/2, and all costs and c are bounded by min(K,s+2F). The q prefixes use at most q+g counters in total, all below x. Among sums below x of two surviving low counters (below x), at most F−1 distinct sums are absent at any stage, even allowing equal summands in this additive statement.
* At the stop, taking w first from the exact loss gives a win at deficit c on C union {t}. A winning turn omitting t with total z<w would allow taking t at its losing endpoint to hand over the loss obtained by prefixing z from (C,w). If z>w, taking t there leaves the same mover a win, since the turn legally completes from (C,w) as well. If z=w its pre-final prefix is nonempty since w was removed, and would supply an ascent. Thus the turn uses t last, after a prefix Y of total y<c. Put k=c−y>0. Both t−k and t+k lose on C minus Y, by that winning turn and the prefix property at (C,w).
* A surviving subset of sum t with a member greater than k refutes this: play the member last from the lower loss, handing over deficit k, whereas the same subset leaves a loss as a prefix from the higher loss. Below x, before Y, at most q+h counters are missing.

## 2. A nearly empty initial interval

For t≤2x−2l−3 the l+1 closest distinct pairs about t/2 lie below x. Their smallest entry is at least t/2−1−l, greater than min(K,s+2F), since x>b/2+3F+2l+2 by (2). Thus no prefix, including Y, touches them and at most l original holes interfere.

Otherwise t≥2x−2l−2. Put

    A=t−2x+2l+5,   B=min(x−1,t−2K−2l−5).

Here A≥3. Any survivor z in [A,B] after Y completes a defending triple: the l+2 closest distinct pairs for t−z lie strictly between K and x, so at most l are hit by original holes and one by z. Suppose no such survivor exists.

We have B≥2A and B≥A+c. Indeed y<c≤b−s and A=s−x+2l+5. For the first cap x−1 use s≤b and 3x≥2b+4l+11. For the second cap use 2K≤b+2F and 3x≥2b+2F+6l+15. Both follow from (2).

**At most F low counters through B survive before Y.** If there are any, let z be the largest. For every other such survivor v, the sum z+v is at most B. If both are below A this follows from 2A≤B. If both are at least A they both belong to Y, and in the mixed case use A+y≤B. The sums are absent even before Y by maximality, so there are at most F−1 of them.

There are more than F low survivors before Y since x−1−q−h>F by (2) and q≤b/2. Thus B<x−1. Let p be the first survivor above B and below x. Put

    M=p−1,    C₀=h+F+1.

Then p>y and p>k since B≥A+c. At most F counters through M survive before Y. Therefore p≤q+C₀, and at most q+C₀−p counters of [p+1,x−1] are absent, even after Y.

## 3. One last singleton supplies many blockers

Take the suffix of indices with b−3i/2+F/2≤2M/3, of length L. Since M≤q+h+F≤b/2+h+F, the threshold index (6b+3F−4M)/9 is positive when 4M<6b+3F. If 4M≥6b+3F, use instead the observation below. In the positive-threshold case

    9L ≥ 9q−6b−3F+4M.                                         (3)

Every suffix prefix costs at most 2M/3. Just before the suffix at most F counters of (2M/3,M] survive, since none will be removed by it.

* At most 2F−1 survivors are at most M/3: if any exist, add to each the largest survivor at most 2M/3. The sums are distinct, at most M, and unless exceptional must exceed 2M/3.
* For the survivors P in (M/3,M/2], the sumset P+P has at least 2|P|−1 elements by adding the smallest and largest in turn, and lies in (2M/3,M]. Thus |P|≤F.

Consequently the number n of suffix singleton costs above M/2 is at least L−3F+1: every other prefix uses a different counter at most M/2.

If n>0, let d be the **last** such singleton. The n selected costs are distinct. For every selected D_i>d the counter d was available at step i, but the target W_i−d in offset coordinates must have been absent. Otherwise d alone would have given a cheaper ascent: its target exceeds U_i and its actual counter exceeds x>d. Hence W_i−d is either an original high hole offset or a previous witness, never a deficit label. These blockers are distinct and disjoint from all n selected U_i.

At most d−floor(M/2) selected costs are at most d. The n deficits and at least n−d+floor(M/2) blockers all lie in

    [3(q−L+1)/2−F/2, b−d].

Indeed the last selected deficit is at most b−d, and each blocker exceeds its own deficit. Cancelling d in the interval count gives

    2n ≤ b−3(q−L)/2+F/2−M/2.

Allow an extra h/2 on the right to cover n=0 as well, since M≤q+h+F and 2q≤b. Thus

    L ≤ 2b−3q−M+13F+h−4.

Combining with (3) yields

    36q+13M ≤ 24b+120F+9h−36.                                (4)

If instead 4M≥6b+3F then M≤b/2+h+F gives b≤h+F/4. In that case (4) follows directly from q≤b/2, M≤b/2+h+F, h<F and F≥1.

Multiplying (4) by three, replacing M by p−1 and adding ten times p−q≤C₀ gives

    49(2q+p) ≤ 72b+370F+37h−59.                               (5)

## 4. The second pair can use the remaining holes

Set R=q+C₀−p. The R+1 nearest distinct midpoint pairs summing to t−p lie in [p+1,x−1] provided

    2p+3+2R ≤ t−p ≤ 2x−3−2R.                                 (6)

For the first inequality it suffices that t≥2q+p+2C₀+3. Use t≥2x−2l−2, (5), and

    98x−72b ≥ 468F+135h+98l+284 = 1071h−370l+752

by (2). For the second, p≥t−2K−2l−4 and t≥2x−2l−2 reduce it to the sufficient inequality

    6x ≥ 4b+6F+10l+2C₀+19,

again from (2). At most R of the pairs are hit, so p and a whole pair give a defending triple. This contradiction proves the available case.

If x is absent under the unrestricted guard, x>2h. Among the h disjoint pairs (v,x−v) for 1≤v≤h some pair avoids the h−1 other holes. Taking v continues the same turn at available deficit x−v with h+1 holes, satisfying the available guard.

## 5. Opening 1 and opening r

For the special board after 1,r we have x=r−1≥(36b+425)/49 by the stated opening guard. Use the sharper facts in 1412 §1: the low interval starts at 2, all ascending prefixes are singletons, K=floor((b+1)/2) bounds ascending costs and y, while c and all costs are at most min((b+3)/2,s+3). We have 2q≤b−1, U_i≥3i/2 and exact additive closure. These apply since x≥4 and x>(b+3)/2. All integers strictly between K and x survive.

If t≤2x−3 the closest distinct pair has smaller member at least t/2−1>min((b+3)/2,s+3), as x>(b+3)/2+5. Otherwise repeat §2 with A=t−2x+5, B=min(x−1,t−2K−5). A triple from [A,B] now uses two candidate pairs above K, avoiding the chosen counter; the larger member of either pair is at least K+2>(b+3)/2. The same inequalities B≥2A and B≥A+c follow from 3x≥2b+16. Exact closure gives at most one pre-Y survivor through B. Since x−2−q>1, p exists; among [2,p−1] all but at most one were removed by the q ascents, so p≤q+3. There are at most q+3−p holes above p below x.

In the setting of §3 there is at most one survivor of (2M/3,M] before the suffix, hence at most two survivors at most M/2, and n≥L−2. Use 9L≥9q−6b+4M when 4M<6b; otherwise M≤q+2 and q≤(b−1)/2 imply b≤1, impossible since the missing r=x+1 forces b≥2 for a witness. The blocker count becomes 2n≤b−3(q−L)/2−M/2, also valid at n=0 by M≤q+2 and 2q≤b−1. Hence

    L ≤ 2b−3q−M+8,   36q+13M ≤ 24b+72,
    49(2q+p) ≤ 72b+285.

Repeat (6) with R=q+3−p. The lower bound follows from t≥2x−2 and 98x≥72b+850>72b+285+49·11. For the upper use p≥t−2K−4≥t−b−5 and 6x≥4b+27. This again contradicts forced loss. Opening r instead and taking 1 in response gives the very same board and deficit with the responder still moving.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The checks supplement the proof, which needs no computation. No priority or machine-formalization claim is made.
