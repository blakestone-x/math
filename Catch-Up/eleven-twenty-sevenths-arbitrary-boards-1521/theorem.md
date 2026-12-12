# Catch-Up: two witness families with arbitrary holes

**Theorem.** Let S⊆[1,N] be the remaining counters and 1≤x≤N the mover's deficit. Write h=N−|S| for the number of holes, l and g for the numbers of holes strictly below and above x, and G for the number of holes strictly above x−h. No reachability or turn-boundary hypothesis is needed. Each applicable test suffices for the mover to avoid losing:

    x available:  27x ≥ 11N+113l+173g+116;
    any x:        27x ≥ 11N+140h+60G+229.                      (1)

The second test may be simplified to 27x≥11N+200h+229. Even with this simplification, both thresholds strictly improve the corresponding ones in [1464](../whole-ascent-blocker-opening-bound-1464/theorem.md): after normalizing, compare (11,113,173,116)/27 with (9,94,144,97)/22 and (11,200,229)/27 with (9,166,191)/22 coordinate by coordinate.

The method of [1519](../opening-one-11-27-1519/theorem.md) counted two disjoint families of original witnesses, not the blockers themselves. Here low survivors need not be closed under addition, and ascending prefixes can consume several counters or repeat earlier totals. A second use of minimality at a **previous witness** replaces exact closure in the new count.

## 1. Actual turns

Under the [actual rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean), pick while behind and pass upon tying or overtaking. At equality the mover starts with a pick if possible. Exhaustion short loses; empty at equality draws. A completed handoff meeting (1) cannot force a win for the player handing over; with odd total it loses for that player.

On [1,N] an opening r leaves h=G=1 and missing deficit r, so 27r≥11N+429 suffices by (1); for the opening itself use the sharper 27r≥11N+155 of 1519, also valid for the reply r to opening 1. The benefit of (1) is that it applies to **other replies including genuine multi-pick turns**. For example, at N=1000 open 100 and answer by taking 40 then 487. The excess x=427 is available, l=2 and g=1. We have 27x=11529≥11515, whereas the available test of 1464 misses it: 22x=9394<9429.

Here are uniform consequences. Count the opening as turn 1. The excess x of a completed turn that can force a win must satisfy each applicable strict upper bound:

| Upper bound | For the first response alone | For every turn j in the indicated range |
|---|---|---|
| 5N/12 | N≥640000 | 2≤j≤1+N/1300000 |
| 9N/22 | N≥20000000 | 2≤j≤1+N/40000000 |

For comparison, 1464 gave the 5N/12 row with N≥2000000 and 2≤j≤1+N/4000000. None of these restrictions determines minimax below the thresholds or proves the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

To verify the table, a turn's excess is at most N. The h−1 counters taken before its final pick have total at most 2(j−1)N: each turn can increase the maximum score by at most N and the mover was not ahead. Hence h≤2√((j−1)N)+1 by distinctness. For a first response the picks of the response before its final pick total less than the opening, giving h≤2+√(2N), as in [1416](https://github.com/blakestone-x/math/commit/40ff27fee18b14bd62513cb63f3476b5b75b3c52).

Write α for the upper-bound coefficient. In row order put

    (L,n,a,m,d) = (4,1300000,1140,640000,565),
                  (22,40000000,6300,20000000,3160).

Thus 27α−11=1/L, a²≤n and 2d²≤m. Suppose x≥αN. In the all-turn column N≥n and h/N≤2/a+1/n; for the first-response column h/N≤1/d+2/m. In both cases x−h>N/3. Since all holes together sum to at most (2j−1)N, we have G<6j−3, i.e. G≤6j−4. Consequently G/N≤8/n in the all-turn column and G/N≤8/m for the first response. The rational inequalities

    L[140(2/a+1/n)+709/n] < 1,    L[140(1/d+2/m)+709/m] < 1

give the unrestricted test in (1), excluding a forced win.

## 2. Structure inherited from earlier packets

Assume x is available. Set b=N−x, F=1+l+2g, K=floor(b/2)+F. For the structural argument require just x>b/2+F. Start at exact deficit t=x. Choose any remaining witness w>t, remove t,w and seek a nonempty subset of the residual board of minimum total D<w−t leaving w−D available outside the subset. Delete this subset and ascend to deficit w−D, or stop if none works. Allow arbitrary truncation after q ascents.

For step i=1,…,q denote the new deficit and witness minus x by U_i,W_i and the ascending subset and its total by Y_i,D_i, so D_i=W_i−U_i. We use [1380 §§2–3](https://github.com/blakestone-x/math/blob/86a915264caf3d3fa1d6e394fec9a5878371ec4e/Catch-Up/punctured-board-nonloss-1380/theorem.md), [1387 §2](https://github.com/blakestone-x/math/blob/31de02afc69c58a73b35a5a0f835c86691f7cd5d/Catch-Up/layered-cost-opening-reply-bound-1387/theorem.md) and 1464 §§1–2:

* The 2q labels U_i,W_i are distinct in [1,b], the U_i strictly increase and U_i≥(3i−F)/2. All D_i≤K<x.
* All nonsingleton ascending subsets **together contain at most g counters**, by the charging lemma of 1380. In particular at most q+g low counters are deleted by ascents.
* At every stage at most F−1 distinct sums below x of two surviving low counters are absent. Equal summands are allowed in this numerical fact, not as repeated picks.
* For every individual d∈Y_j, we have 6j+d≤3b+3F. Whenever i<j and D_i>d, the blocker W_i−d is an original high-hole offset or some previous witness W_a with a<i. Indeed d was still available and would give a cheaper ascent to W_i−d>U_i if this target were available. These blockers are distinct and disjoint from all U_i.

## 3. Depletion with exceptions

Let 1≤M<x, M≤b+2F be integral, and V count survivors in [1,M] after the q ascents. We claim

    21q+3M ≤ 11b+24V+31F−24.                                  (2)

Let j be the last step using any individual d>M/2, or zero if none exists. Immediately after j (initially for j=0) there are at most V survivors in (M/2,M] since these can no longer be deleted. If there are survivors through M/2, add the largest to each including itself. All but at most F−1 of the distinct sums must survive and hence lie in (M/2,M] by maximality. There are thus at most V+F−1 small survivors. Each later step consumes one or more of these, giving q−j≤V+F−1. If j=0 this already proves (2) by M≤b+2F and F≥1. Otherwise fix one such d∈Y_j.

We count disjoint sets of labels at most b−d. First count all j deficits through U_j≤W_j−d≤b−d.

**High-cost family.** At least j−d earlier steps have D_i>d: every step with D_i≤d uses a different member of [1,d−1], since d is reserved for j. Their blockers are at most b−d. If b−2d≥0 then at least j−(2(b−2d)+F)/3 of the j deficits lie in (b−2d,b−d], by the lower bound on U_i. This leaves at most d−j+(2(b−2d)+F)/3 slots there for blockers. Thus at least

    2j−2b/3−2d/3−F/3

blockers are at most b−2d. For b−2d<0 the lower bound is negative by 2j≤b and still holds. Count the corresponding original witnesses W_i≤b−d, all of cost D_i>d.

**Low-cost family.** Consider integers e∈[1,M−d]. Discard those with d+e surviving after q ascents (at most V). Discard any e for which either e or d+e is an original low hole, or was taken in a nonsingleton ascending subset. These two discard rules cost at most l and g respectively, **not twice those numbers**, since the pairs {e,d+e} are disjoint over the whole range 1≤e<d.

For every remaining e, d+e was taken as a singleton at step i<j. Indeed d+e>M/2, and j cannot be this singleton since d∈Y_j. The blocker W_i−d=U_i+e is a high-hole offset or a previous witness. Discard the high-hole case at cost at most g, since these blockers are distinct. In the remaining case let W_a=W_i−d, a<i. At step a the target x+U_i was still available: it survives to be the later deficit at i. If e were available then, its singleton would ascend to exactly that target, strictly more cheaply than D_a since U_i>U_a. The target exceeds x and e<x, so there is no collision. Thus e was already absent before a. It was neither an initial hole nor a nonsingleton deletion. Hence it was taken at a unique singleton step f<a, giving

    W_f = U_f+e < U_i+e = W_i−d ≤ b−d.

Different e give different f and witnesses. The costs e<d separate these witnesses from the high-cost family. The witnesses may overlap **blockers**, but the latter were not counted. At least M−d−V−l−2g low-cost witnesses have therefore been counted, with a negative bound harmless.

Together,

    b−d ≥ j + (2j−2b/3−2d/3−F/3) + (M−d−V−l−2g),
    9j+3M−2d ≤ 5b+3V+4F−3.

Add twice 6j+d≤3b+3F and use q−j≤V+F−1 to prove (2). In particular M=K gives V≤K−q and

    45q ≤ 11b+21K+31F−24.

This depth bound holds for all witnesses and truncations, but the game application uses (2).

## 4. Terminal arithmetic for available x

The first test of (1) is equivalent to

    16x ≥ 11b+173h−60l+116 = 11b+76F+21h+40+16l.               (3)

Put C₀=h+F+1. Direct substitution gives

    x>b/2+3F+2l+2,    x−1−b/2−h>F,
    3x≥2b+2F+6l+15,   6x≥4b+6F+10l+2C₀+19.

Suppose a forced loss. Use the terminal exchange of 1464 §4, recalled here for clarity. At available loss t, taking t leaves a winning opening w>t at equality (otherwise taking w then t instead hands over that same loss). After removing t,w the resulting board at deficit w is losing, as is the state after any prefix short of w, with reduced deficit. Thus follow winning witnesses to a stop, possible since deficits strictly increase; lack of any witness already contradicts loss.

At the stop write t=x+s, c=w−t and let C be the board after deleting t,w. The bounds of 1380 give c and every ascent cost at most min(K,s+2F); also c≤b−s. Taking w first leaves the opponent a win at deficit c on C union {t}. If a winning turn omits t and totals z, it leaves a loss at deficit z−c. For z<w, taking t there hands over the loss obtained by prefixing z from (C,w). For z>w, taking t there leaves the same mover behind by z−w but in a win, because the turn totaling z would also complete legally from (C,w) and leave the opponent a loss there. For z=w the nonempty pre-final prefix (w is gone) would give an ascent, contradicting the stop.

So the turn takes t last since c<t, after a prefix Y of total y<c. With k=c−y, the deficits t−k and t+k both lose on C minus Y, by that turn and by prefixing Y from (C,w). A surviving subset summing to t with one member greater than k contradicts these losses: play that member last from the lower deficit to hand over deficit k, a loss by using the same subset as a prefix from the higher deficit.

If t≤2x−2l−3, the l+1 closest distinct midpoint pairs summing to t lie below x, with smallest member at least t/2−1−l>min(K,s+2F) by the first guard above. Only l original low holes can spoil them. Otherwise t≥2x−2l−2. Put

    A=t−2x+2l+5,   B=min(x−1,t−2K−2l−5).

Then A≥3 and B≥max(2A,A+c), using 3x≥2b+2F+6l+15, 2K≤b+2F, c≤b−s and t≤x+b. A surviving z in [A,B] after Y completes a triple: for t−z the l+2 closest distinct midpoint pairs lie strictly between K and x. Original low holes can hit at most l of them and z at most one.

If no such z survives, at most F counters through B survived before Y. Add the largest such survivor to every other one. The sums are at most B: two below A use 2A≤B, two at least A are both in Y, and a mixed pair uses A+y≤B. By maximality all these sums are missing before Y, so at most F−1 are possible. Since x−1−q−h>F, a first pre-Y survivor p above B and below x exists. Thus B<x−1 and

    p≥t−2K−2l−4,    p>c≥k,    p>y.

Before Y at most q+h low counters are missing. At least p−1−F of them lie below p, so p≤q+C₀ and at most R=q+C₀−p are missing in [p+1,x−1], even after Y. Now M=p−1≤q+h+F≤b+2F and V≤F. By (2),

    21q+3p ≤ 11b+55F−21,
    8(2q+p) = 21q+3p+5(p−q) ≤ 11b+60F+5h−16.

For the R+1 closest distinct pairs summing to t−p to lie in [p+1,x−1] it suffices that

    2p+3+2R ≤ t−p ≤ 2x−3−2R.

The left inequality is t≥2q+p+2C₀+3, by t≥2x−2l−2 and (3), since

    60F+5h−16+8(2C₀+2l+5) = 76F+21h+40+16l.

For the right inequality use p≥t−2K−2l−4, 2q≤b and t≥2x−2l−2. The difference 2x−3−2R−(t−p) is at least 6x−4b−6F−10l−2C₀−19≥0. At most R disjoint pairs can be spoiled. A surviving pair together with p>k gives the contradiction.

## 5. Availability-free transfer

Under the second test of (1) we have x>2h. If x is present, g≤G and the first test holds. Otherwise h≥1. Among the h disjoint pairs {v,x−v}, 1≤v≤h, none contains x and at most h−1 are spoiled. Taking the small member of an intact pair leaves the **same mover** behind by x−v with this new deficit available. The new hole count is h+1. The newly removed v is below x−v; every hole strictly above the new deficit is an original hole strictly above x−h. Thus the new high count is at most G, including the missing x. Finally,

    27(x−v) ≥ 11N+113(h+1)+60G+116.

This implies the available test at that subturn and completes the proof.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The finite checks include all tied cheapest subsets in the tested chains, missing-deficit transfers, and a small supplemental minimax check; no computation is needed for the proof. No priority or formal-verification claim is made.
