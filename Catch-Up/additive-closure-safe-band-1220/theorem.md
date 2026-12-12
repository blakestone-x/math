# Catch-Up: additive closure and a uniform gap from perfect ascent matchings

**Safe-reply theorem.** On {1,…,N}, after opening 1 and reply r (2≤r≤N), the first player can avoid losing whenever

    r ≥ 3N/7 + 4 − N/80000.

This strengthens [batch 1197](https://github.com/blakestone-x/math/commit/fe0ac1b07a21d4653102d20a4f31e47874926af1), whose bound was 3N/7+5. At N=700, the first covered reply drops from 305 to 304; at N=560000, from 240005 to 239997. The slope change is small. The main structural result is that **even allowing arbitrary witnesses**, a cheapest-ascent chain leaves a positive fraction of the available high labels unmatched in the limit. Neither result assumes parity. This is actual multi-pick nonloss, not a solution of the [full draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two), and not a priority or Lean-verification claim.

## 1. Chain facts and notation

Use the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). A mover at deficit t picks positive counters until reaching or exceeding t, taking at least one. Play then passes at the excess, including on equality. Exhaustion while short loses, and empty at equality draws. In a forced loss L, a prefix of total below t preserves L; a completed turn leaves the opponent a forced win W. From W some completed turn leaves L.

Put x=r−1, b=N−x. Our hypothesis implies

    x ≥ (3/4−1/25000)b + 5.

Indeed (4/7+1/80000)x ≥ (3/7−1/80000)b+3. The structural argument below needs only x>(b+3)/2 and x≥4.

Start at t_0=x on {2,…,N} minus r. At step i with t_i available, choose **any** remaining w_i>t_i. Remove t_i,w_i, leaving C. Seek a subset Y of C of total y with

    0<y<w_i−t_i,      w_i−y in C minus Y.

If none exists, stop. Otherwise choose minimum y, delete Y and ascend to t_(i+1)=w_i−y. We may also truncate a chain at any time. Denote its number of ascents by q. Batch 1197 §2 gives the following facts, which we recall to make clear that none uses optimal play:

* Each ascending Y is a singleton. Its cost d_i=y, or at a stop with witness d_i=w_i−t_i, satisfies d_i≤3i/2+3. Also t_i≥x+3i/2. Thus d_i≤H=(b+3)/2. On an ascent d_i≤b−3(i+1)/2, so the average with 3i/2+3 gives d_i≤b/2+3/4. Hence all ascending costs are at most K=floor((b+1)/2).
* If w_j>t_i with j<i, then i≤2j+2. With a_i the number of these still-live witnesses, t_i−x≥2i−a_i+1 for i>0.

Here is the induction. Assuming earlier singleton ascents of cost below x, test each singleton p with 2≤p<min(d_i,x). It is either missing from an earlier prefix, or w_i−p>t_i is missing. At i=0 only r can block, giving d_0≤3. For i>0, r<t_i so the latter blockers are live witnesses, giving min(d_i,x)≤2+i+a_i. For the earliest live j, repeat the test at j: its high blockers must exceed the resulting t_(j+1), so cannot include r. If B counts witnesses earlier than j above t_(j+1), we get d_j≤2+j+B. All B lie below t_i by earliest choice, so

    d_j>t_i−t_(j+1)≥i−j−1+B.

Thus i≤2j+2, which then holds for every live j, and a_i≤i/2+1. The interval [x,t_i) contains i earlier deficits, i−a_i expired witnesses and r for i>0. This proves the span bounds, and combining d_i≤b−3i/2 with the singleton test yields min(d_i,x)≤H<x, removing the truncation. If an ascending Y contained two or more counters, pick p in Y. Then w_i−p>t_(i+1)>r must have been an earlier witness w_j. But at j, using Y minus p would have ascended to t_(i+1)>t_(j+1) at strictly smaller cost. This proves the singleton assertion.

## 2. Surviving low counters are closed under addition

After any number of ascents, if p and z survive in [2,x−1] and p+z<x, then p+z survives too. **The summands need not be distinct.**

Indeed if p+z were deleted it would have been a singleton d_i=p+z. The cheaper singleton p would have ascended to t_(i+1)+z unless that target was missing. It is above r and the earlier deficits and prefix elements, so it must have been an earlier witness w_j. But z alone would then have ascended at step j to the still-available t_(i+1)>t_(j+1), contradicting minimality. This uses p and z in separate hypothetical turns, not together. In particular, all multiples of a surviving low counter below x survive.

## 3. A matching with nearly all high labels used is impossible

**Depth theorem.** For any q ascents as above let G=b−1−2q. Then

    G > q/3072 − 1,      equivalently q < 3072b/6145.

Use one-based labels U_i=t_i−x, W_i=w_(i−1)−x, D_i=W_i−U_i, for 1≤i≤q. The U and W are 2q distinct integers in [2,b], so G≥0. The D are distinct integers in [2,K]. Write E_i=U_i−3i/2≥0. The largest possible sum of the 2q high labels and the smallest possible sum of the q costs give

    2 sum U_i + sum D_i ≤ q(2b−2q+1),      sum D_i ≥ q(q+3)/2,
    sum E_i ≤ qG.

Let F_i=min(q,2i)−#{k: 1≤k≤q, U_k<W_i}. This is nonnegative by witness expiration in §1. For each k the only possible live witnesses among indices i≤k have 2i≥k. There are floor(k/2)+1 such candidates. Indices i>k automatically have W_i>U_k. Double-counting the missing incidences therefore gives

    sum F_i = sum_k (floor(k/2)+1−a_k) ≤ sum E_k,

using U_k≥2k−a_k+1. The U's increase, so W_i is above the first min(q,2i)−F_i of them. Consequently

    D_i ≥ (3/2) min(i,q−i) − Z_i,      Z_i=E_i+(3/2)F_i,
    sum Z_i ≤ (5/2)qG.                                             (1)

Suppose G≤q/3072−1, so q≥3072. Set I=floor(4q/5), h=floor(q/4). After I ascents let P be the survivors in [2,h]. All sums of four members of P, repetitions allowed, lie among the K−1−I survivors in [2,K], since 4h≤q≤K<x. For finite integer sets the fourfold sumset has size at least 4|P|−3: repeatedly apply |A+B|≥|A|+|B|−1 for nonempty sets, obtained by first running through A with min B and then through B with max A. The empty case of the fourfold bound is automatic. Since K≤q+1+G/2 we get

    4|P|−3 ≤ K−1−I ≤ q/5 + G/2 + 1.

Thus at least q/5−G/8−3 of the first I differences are ≤h, by subtracting |P| from h−1. Take the first m of these, where m is their number capped at floor(q/5); this preserves the same lower bound. The j-th chosen index i satisfies min(i,q−i)≥j, because i≤I and j≤m. By (1),

    (5/2)qG ≥ sum_{j=1}^m max(0,3j/2−q/4)
             ≥ (3/4)(m−q/6)²
             ≥ (3/4)((1/30−1/24576)q−3)².

The middle estimate integrates the increasing positive part from 0 to m, and the last parenthesis is positive. But the final expression exceeds (5/2)q(q/3072−1): on subtraction the quadratic, linear and constant coefficients are all positive. This contradicts the assumed gap and proves the depth theorem.

## 4. Applying the gap to actual play

We recall the [reserve exchange](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [midpoint defense](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean) of the Catch-Up Research Authors, in the form used by batch 1197. Suppose the initial position is L. At a loss with exact t available, playing t gives W at equality. Its winning opening w must exceed t: otherwise taking w then t from the original loss would hand over the same L. Thus (C,w) is L, and every ascending prefix in §1 gives another loss. Eventually the ascent stops with witness w. Put t=x+s=t_q and c=w−t≤H<t.

Taking w first from the exact loss gives W at deficit c on C union {t}. A winning turn cannot omit t. Indeed if it does and has total z, its endpoint must be L. If z<w, taking t there hands over the loss obtained by using that turn as a prefix at (C,w). If z>w, taking t there keeps the mover behind by z−w in W because the turn also completed legally from (C,w). If z=w, its nonempty pre-final prefix would have allowed ascent. Thus t is taken last. Its prefix Y has total y<c, and setting k=c−y, D=C minus Y yields losses at both (D,t−k) and (D,t+k). A subset of D of sum t with one element greater than k contradicts this: take that element last to complete from the lower loss, while the same subset is a prefix from the higher loss.

In [2,x−1] the only deletions are the q singleton costs and Y. All are ≤K since y<c≤H and floor(H)=K+1. We seek a defending subset.

**Pairs.** For t≤2x−3 take j=floor((t−1)/2) and t−j, both below x. If s≥b+4−x, then j≥(b+2)/2>K, and t−j≥K+2>H. Otherwise x−s≥2x−b−3>8 for b≥3. Then j≥(t−2)/2>s+3≥3q/2+3, exceeding all costs and k. For b≤2 one has q=0, c≤2 and x≥6; b=1 has no witness, and b=2 gives x≥7 so j≥3.

**Triples.** If t≥2x−2 and t≥3K+6, put n=floor(t/3). For residues 0,1,2 respectively use (n−1,n,n+1), (n−1,n,n+2), (n−1,n+1,n+2). All are above K and below x since x+b<3x−6. The largest exceeds k.

It remains to consider 2x−2≤t≤3K+5. Put

    L=max(2,t−2x+3),      R=min(K,t−2K−3).

We have R≥t−2K−5≥t−b−6 and L≤t−2x+4. Hence R−L≥2x−b−10≥(1/2−1/12500)b>0. Every surviving p in [L,R] would complete a defending triple: t−p lies between 2K+3 and 2x−3, so is a sum of two distinct members of [K+1,x−1] (choose the closest distinct pair). Their larger member is at least K+2>k.

If none survives, at most one member of [L,R] could have survived **before** Y. Indeed y≤b−s−1≤b−x+1<R by R≥2x−b−8 and the lower bound on x. If a pre-prefix survivor p≤R/2 existed there, so would the distinct multiple floor(R/p)p by §2. Their sum exceeds R, so Y cannot remove both. Two pre-prefix survivors above R/2 likewise cost too much. Therefore q≥R−L≥(1/2−1/12500)b. This is impossible by §3 since 1/2−1/12500>3072/6145.

Thus every terminal case contradicts the loss, proving the theorem.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The proof requires no computation. The checker separately exercises the arithmetic, arbitrary-witness chains, and exact game regressions.
