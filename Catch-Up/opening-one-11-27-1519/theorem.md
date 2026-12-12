# Catch-Up: packing two families of ascent witnesses

**Opening theorem.** On [1,N], for every integer r satisfying

    ceil((11N+155)/27) ≤ r ≤ N,

the first player can avoid losing after opening 1 and receiving reply r. Opening r instead cannot force a win: the responder can take 1 and continue the **same turn** with a nonlosing strategy. The range is empty for N≤9 and starts with r=10 at N=10. If N(N+1)/2 is odd, the player choosing r loses under best counterplay, since a tie at exhaustion is impossible. For an even total no draw is asserted. This does not settle the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

The leading coefficient drops from 9/22 in [batch 1464](../whole-ascent-blocker-opening-bound-1464/theorem.md) to 11/27, a decrease of 1/594 (ratio 242/243). The additive constant also decreases, from 6 to 155/27. At N=560000 the first covered counter falls from 229097 to 228154, adding 943 counters in each application.

## 1. Inherited opening chain

Put x=r−1, b=N−x. Work first under just x≥4, x>(b+3)/2 and b≥1. On [2,N] minus {r}, begin at available exact deficit x. From current available deficit t choose any remaining witness w>t, remove t,w and look for a nonempty subset of minimum possible total D<w−t leaving w−D available outside the subset. If none exists, stop. Otherwise delete this subset and ascend to deficit w−D. Truncation is also allowed.

For q ascents write U_i,W_i for the new deficit and witness minus x, and D_i=W_i−U_i, with indices i=1,…,q. Use the opening-one facts in 1464 §§1–2 (including the structural facts of [1220](https://github.com/blakestone-x/math/commit/2d52f275beead8e18f2e43ce837fc3d6e5c58164)):

* All 2q labels U_i,W_i are distinct in [2,b]; the U_i increase and U_i≥3i/2.
* Every ascending subset is a singleton with cost D_i in [2,K], K=floor((b+1)/2). The D_i are distinct. Only these picks remove counters below x during ascent.
* Surviving counters below x are closed under addition whenever the sum is below x. Equal summands are allowed in this numerical fact, not as repeated picks.
* For each d=D_j we have 6j+d≤3b−1. For every i<j with D_i>d, the blocker W_i−d is the offset of an earlier witness. Indeed d was still available at step i, so the cheaper ascent to W_i−d>U_i must be blocked; the original missing offset 1 is too small. In particular these blockers are distinct and disjoint from all deficits U_i.

## 2. Depletion by two families of witnesses

For any integer M with 1≤M<x and M≤2b, let V count the counters still present in [1,M] after q ascents. We claim

    21q+3M ≤ 11b+24V−2.                                      (1)

Let j be the last index with D_j>M/2, or zero if none exists. Immediately after step j (initially if j=0), all survivors in (M/2,M] will stay, so they number at most V. If there are survivors at most M/2, add the largest of them to each, including itself. Closure and maximality put the distinct sums in (M/2,M]. Thus there are at most V such small survivors too. Every subsequent ascent consumes one of the latter, giving q−j≤V. For j=0 this proves (1) since 3M≤6b. Otherwise set d=D_j.

We count three disjoint sets of labels at most b−d. The first consists of the j deficits through U_j, since U_j=W_j−d.

**High-cost witnesses.** At least j−d+1 earlier steps have D_i>d: at most d−2 use a counter in [2,d−1]. Their blockers W_i−d are at most b−d. If b−2d≥0, at least j−2(b−2d)/3 of the first j deficits lie in (b−2d,b−d], by U_i≥3i/2. This leaves at most d−j+2(b−2d)/3 slots there for blockers. Consequently at least

    j−d+1 − (d−j+2(b−2d)/3) = 2j−2b/3−2d/3+1

blockers are at most b−2d. If b−2d<0 the displayed lower bound is nonpositive by 2j≤b−1, so it still holds. Count the corresponding **original witnesses** W_i≤b−d, not the blockers. Their costs exceed d.

**Low-cost witnesses.** Consider each integer e in [2,M−d] for which d+e is missing after the q ascents. There are at least M−d−1−V such e (a negative bound is harmless). Both e and d+e were initially present, since 2≤e<d and d+e≤M<x. The cost d+e must have been taken at a step i<j, because it exceeds M/2 and is not d. Immediately after i, d still survives. If e also survived, closure would restore the missing sum d+e, impossible. Thus e was taken at a unique step h<i, different from step i since D_i=d+e. Its witness satisfies

    W_h = U_h+e < U_i+e = W_i−d ≤ b−d.

Different e give different h and different witnesses. These low-cost witnesses have D_h=e<d, so cannot be any of the high-cost witnesses. None is a deficit. They might coincide with **blockers**, which is why we counted the original witnesses above.

Counting slots now gives

    b−d ≥ j + (2j−2b/3−2d/3+1) + (M−d−1−V),
    9j+3M−2d ≤ 5b+3V.

Adding twice 6j+d≤3b−1 and using q−j≤V proves (1).

In particular, at M=K we have V=K−1−q. Hence every chain, even with arbitrary witnesses or early truncation, satisfies

    45q ≤ 11b+21K−26.

The resulting leading depth coefficient 43/90 improves 23/48 in 1464 by 1/720. We will need the stronger, M-dependent (1).

## 3. Transfer to actual play

The opening guard is equivalent to

    16x ≥ 11b+128.                                           (2)

This implies x≥4, x>b/2+13/2, 3x≥2b+16 and 6x≥4b+27. Under the [actual rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) a mover keeps picking while behind and passes upon tying or overtaking. At equality a turn starts with a pick if possible. Exhaustion short loses, and exhaustion at equality draws.

Suppose the position after 1,r is a loss for the mover. We recall the terminal exchange of 1464 §§4–5 and [1412 §3](https://github.com/blakestone-x/math/commit/9f58e4703fefa835948e662e89851ed6b5fff47f). At loss with exact t available, taking t leaves a winning opening w at equality for the opponent. Necessarily w>t: otherwise taking w and then t instead would hand over the same loss. Removing t,w leaves a loss at deficit w, which persists after every prefix of total below w, with deficit reduced accordingly. Thus choose such witnesses and continue the chain to a stop. If no witness is possible the loss is already contradicted (in particular for b=1).

At the stop put t=x+s, c=w−t, and let C be the board after removing t,w. The inherited opening cost bounds give c and all ascent costs at most min((b+3)/2,s+3); also c≤b−s. In particular c<t. Taking w first from the exact loss instead gives a winning opponent turn at deficit c on C union {t}. A winning turn omitting t and totaling z would leave a loss at deficit z−c. For z<w, taking t there hands over the loss obtained by prefixing z from (C,w). For z>w, taking t leaves the same mover still behind by z−w but in a win, since the turn totaling z also completes legally from (C,w) and leaves the opponent a loss there. For z=w the pre-final prefix is nonempty (w is gone), totals less than c and leaves its final counter available, contradicting the stop.

Thus the turn takes t last after a prefix Y of total y<c, so y≤K. Put k=c−y>0. Both t−k and t+k are losing deficits on C minus Y, by the winning turn and by prefixing Y from (C,w). A surviving subset of sum t with a member greater than k is impossible: taking that member last from the lower loss hands over deficit k, which is a loss by playing the same subset as a prefix from the higher loss. We find just such a subset.

If t≤2x−3 the nearest distinct midpoint pair summing to t lies below x. Its smaller member is at least t/2−1>min((b+3)/2,s+3), since twice this minimum is at most (b+3)/2+s+3 and x>b/2+13/2. Both therefore survive.

Otherwise t≥2x−2. Set

    A=t−2x+5,    B=min(x−1,t−2K−5).

Here A≥3, B≥2A and B≥A+c. Indeed use t≤x+b, 2K≤b+1 and c≤b−s: the two candidates for B minus 2A are at least 3x−2b−11 and 3x−2b−16; minus A+c they are at least 2x−b−6 and 3x−2b−13, respectively. Any survivor z in [A,B] after Y completes a triple. For t−z in [2K+5,2x−5], the two closest distinct midpoint pairs lie strictly between K and x, so survive. They are disjoint, one avoids z, and the larger member is at least K+2>(b+3)/2.

If no such z survives, at most one counter through B survived before Y. Otherwise add the largest such survivor to another: two below A use 2A≤B, two at least A are both in Y and sum to at most y, and a mixed pair uses A+y≤B. The sum must then survive before Y by closure, contradicting maximality. Since x−2−q>1 by (2) and 2q≤b−1, there is a first pre-Y survivor p above B and below x. Thus B<x−1 and

    p≥t−2K−4≥t−b−5,    p>c≥k,    p>y.

Set M=p−1. At most one pre-Y survivor lies through M, so at least p−3 of the q deletions occurred below p. Hence p≤q+3, M≤q+2≤2b, and at most R=q+3−p counters in [p+1,x−1] are missing even after Y. Applying (1) with V≤1 gives

    21q+3p ≤ 11b+25,
    8(2q+p) = 21q+3p+5(p−q) ≤ 11b+40.

The R+1 closest distinct pairs summing to t−p lie in [p+1,x−1] provided

    2p+3+2R ≤ t−p ≤ 2x−3−2R.

The left inequality is t≥2q+p+9, which follows from t≥2x−2 and (2). For the right inequality,

    2x−3−2R−(t−p) = 2x+3p−2q−9−t
                   ≥ 2x+2t−4b−23 ≥ 6x−4b−27 ≥ 0.

Only R disjoint pairs can be spoiled, so one survives and with p>k gives the final contradiction. This proves nonloss after 1,r. Opening r instead and taking 1 as the response leaves precisely this board and deficit, with the responder still moving, proving both assertions.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The finite checks supplement the analytic proof; no computation is needed. No priority or formal-verification claim is made.
