# Catch-Up: ten cost bands restrict winning openings and multi-pick replies

Put

    λ = 1801/4203 = 3/7 − 2/29421.

Play [ordinary Catch-Up](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) on [1,N]. The opener takes one counter. After that a player keeps picking until at least tied, then passes the move, including at equality. Nonloss means the mover can force a win or draw.

**Theorem 1 (opening reduction).** For every integer r≥λN+4 in [1,N]:

* After opening 1 and reply r, the first player can avoid losing.
* Opening r cannot force a win. The second player can start by taking 1 and continue the same turn with a nonlosing strategy.

In particular if N(N+1)/2 is odd, every such opening r loses and every such reply to opening 1 loses. The new slope correction from 3/7 is more than five times the correction 1/80000 in [batch 1220](https://github.com/blakestone-x/math/commit/2d52f275beead8e18f2e43ce837fc3d6e5c58164), at the same additive constant. For example at N=560000 the first covered reply drops from 239997 to 239966.

**Theorem 2 (arbitrary histories).** On S⊆[1,N] with h=N−|S| missing counters, let the mover trail by x, 1≤x≤N. Either sufficient condition gives nonloss:

    x in S:      8406x ≥ 3602N + 1201(20h+28);
    unrestricted:    x ≥ λN + h + 1201(20h+48)/8406.

These are uniform over the locations of the missing counters, whether or not the position is reachable. Here and below an empty set draws at zero and loses at positive deficit, and a player unable to catch up even with all remaining counters loses.

**First-response consequence.** Against any opening a, a completed first response that forces a win must have excess x satisfying

    x < λN + H + 1201(20H+48)/8406,
    H = 2 + floor((sqrt(8a−7)−1)/2).

Indeed the pre-final picks are distinct positive integers totaling less than a, so there are at most H−2 of them. Counting both the opening and the last pick gives at most H holes. If x=0 the inequality is automatic. Otherwise 1≤x≤N and Theorem 2 applies to the same player who opened a. This controls actual multi-pick responses even though their length is not bounded by a constant. In particular for N≥30,000,000,000 the bound is strictly below (3/7−1/30000)N uniformly over a: H≤2+sqrt(2N), the additive cost is at most 4sqrt(2N)+15, and this is less than (2/29421−1/30000)N at the stated endpoint and thereafter by division by N.

These are restrictions on forcing a **win**, not claims that a covered turn must lose when draws are possible. They do not settle the [initial-segment draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## 1. The inherited ascent

We use the cheapest-ascent and terminal exchanges of [batch 1380](https://github.com/blakestone-x/math/blob/86a915264caf3d3fa1d6e394fec9a5878371ec4e/Catch-Up/punctured-board-nonloss-1380/theorem.md) and the opening-one specialization of batch 1220. We recall the notation and bounds used so the refinements can be checked against those proofs. Their common ingredients include the Catch-Up Research Authors' [reserve](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/PairEntranceShadow.lean) and [midpoint](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/AlternativeSumDefense.lean) exchanges.

Suppose the mover loses with deficit x still available. Set b=N−x, and write l,g for the numbers of original holes below and above x, respectively. Put F=1+h+g, K=b/2+F. The available case of Theorem 2 is equivalent to

    x ≥ (3/4−1/4804)b + 5h + 7.                              (A)

In particular x>K. At a loss with exact deficit t still available, take t. The winning opening w on the tied board must exceed t: if w<t, taking w then t instead would hand over the very same loss. Delete t,w, obtaining a loss at deficit w on the residual board C. Choose a nonempty subset of C of minimum total d<w−t for which u=w−d is still available outside the subset. Removing that prefix gives another loss with exact deficit u>t. Stop if no subset exists, using c=w−t as the final cost. Deficits increase, so this terminates.

Index the q ascents from i=1 through q. Write U_i for the resulting deficit minus x, W_i for its witness minus x, and D_i=W_i−U_i for the prefix total. All 2q labels U_i,W_i are distinct in [1,b]. Put a_i equal to the number of W_j>U_i with j≤i. The following are the bounds of batch 1380 §§2–4, which use only x>K here:

* All costs (including c) are at most K. The total number of counters in nonsingleton ascending prefixes is at most g. Each such counter p charges a different original high hole x+U_i+p.
* U_i≥2i−a_i≥3i/2−F/2. Whenever i≤k and W_i>U_k, k≤2(i−1)+F. This is the earliest-live-witness bound there, with indices shifted from zero to one.
* At termination write t=x+s. The actual winning turn in the reserve exchange uses t last after a prefix Y of total y<c≤b−s. It forces losses on the same residual board at both deficits t−k and t+k, where k=c−y. Hence no surviving subset can sum to t with a member greater than k: play that member last from the lower loss and use the same subset as a prefix from the higher loss. Every prefix cost and k are at most min(K,s+2F).

For the opening-one specialization x=r−1, the original holes are 1 and r. Instead use batch 1220 §1, valid for x>(b+3)/2 and x≥4. The labels belong to [2,b], every ascending prefix is a singleton in [2,K₀] with K₀=floor((b+1)/2), U_i≥2i−a_i+1≥3i/2, and i≤k with W_i>U_k implies k≤2i. We will use this sharper version separately.

## 2. Robust additive closure

After any number of ascents call the surviving counters below x the low survivors. Among integers less than x which are sums of two low survivors, **at most F−1 fail to survive**, allowing equal summands.

Original low holes account for l exceptions. Earlier nonsingleton prefixes account for at most g. Suppose a deleted singleton D_i=p+z with surviving p≤z. Using z alone at step i would have ascended to x+U_i+p. By minimality this target was unavailable. It cannot have been an earlier deficit or prefix element, and if an earlier witness, p alone would have ascended from that witness to x+U_i at lower cost than its actual ascent. Thus it is an original high hole.

Charge one such representation per exceptional singleton. If the same hole were charged later via p′≤z′ at j>i, then U_i+p=U_j+p′, so p′<p≤z. The distinct counters z,p′ would have been a cheaper prefix at i ascending to x+U_j. They survived and the target was then available. This contradiction proves injectivity, giving at most g further exceptions and hence l+2g=F−1 in all. Repeated summands in the first representation cause no illegality: the singleton tests occur at separate steps.

Consequently if P consists of low survivors ≤m and am<x, there are at least

    a|P|−(a−1)F

low survivors in [1,am]. Start with P and repeatedly add P to the surviving sums from the preceding stage. Integer sumsets have size at least the sum of the two sizes minus one when both sets are nonempty, and at most F−1 values are lost per stage. If |P|≤F, P itself already suffices. In the opening-one specialization all sums below x survive by batch 1220 §2; the same argument uses F=1 for this sumset estimate only.

## 3. A common deficiency budget

For the arbitrary board set G=b−2q and E_i=U_i−3i/2+F/2≥0. The costs need not be distinct, but all prefixes are disjoint, so their total is at least q(q+1)/2. The top 2q integers in [1,b] therefore give

    2 sum U_i + sum D_i ≤ q(2b−2q+1),    sum E_i ≤ q(G+F/2).

Let B_i=min(q,2i+F) and let J_i=B_i−#{k: U_k<W_i}. This is nonnegative by expiration. For each k, indices i>k automatically have W_i>U_k; among i≤k at most (k+F)/2+1 indices have B_i≥k. Double-counting the unused incidences gives

    sum J_i ≤ sum_k ((k+F)/2+1−a_k) ≤ sum E_k + q.

Since the U's increase, W_i is above the first B_i−J_i of them. Thus

    D_i ≥ (3/2) min(i,q−i) − Z_i,    Z_i=E_i+(3/2)J_i,
    sum Z_i ≤ (5/2)q(G+3F).                                     (1)

For the opening-one specialization use instead G=b−1−2q, E_i=U_i−3i/2 and B_i=min(q,2i). As in batch 1220 §3, the cost sum is at least q(q+3)/2, giving sum E_i≤qG, and the number of candidates at k is at most floor(k/2)+1, giving sum J_i≤sum E_i. Thus (1) holds with budget (5/2)qG.

## 4. Ten disjoint bands, not ten independent budgets

We claim

    arbitrary:     q < 600(b+3F)/1201;
    opening one:   q < 600b/1201.                                (2)

Suppose the respective inequality fails. Then q>0 and either G+3F≤q/600 or, in the specialized case, G+1≤q/600. For each integer a from 3 to 12 put

    I=floor(aq/(a+1)),    m=floor(q/a),    μ=1/(a+1)−1/600.

After I ascents let P be the survivors in [1,m]. Since am≤q≤b/2<x, §2 applies. The surviving count through K is at most K−I, since all I prefixes remove at least one distinct counter each there. Hence

    a|P|−(a−1)F ≤ q+G/2+F−I,
    |P| ≤ q/(a(a+1)) + (G/2+1)/a + F.

Among 1,…,m at most l original holes and g counters from nonsingleton prefixes are unavailable for counting singleton deletions. Therefore the number of indices i≤I with D_i≤q/a is at least

    m−|P|−h ≥ q/(a+1)−G/(2a)−3F ≥ μq.

Here 1+1/a+F+h≤3F. In the opening-one case use [2,m] instead, the sharper closure, and K₀−1≤q+G/2. Then a|P|−(a−1)≤q+G/2−I, so there are at least m−1−|P|≥q/(a+1)−G/(2a)−3≥μq−3 such indices.

View each index i as supplying an interval from D_i/q to 3 min(i,q−i)/(2q), empty if reversed. Its length is at most Z_i/q. For real v in

    [1/a, min(1/(a−1), 3μ/2)],

the indices counted above all start at or before v. Since i≤I implies q−i≥q/(a+1), at most 2vq/3 of them can end before v, by counting i<2vq/3. Thus the number of covering intervals is at least q(μ−2v/3), minus 3 in the opening-one case. These ten v-bands are disjoint up to endpoints, so integrating counts does **not** spend any interval length twice.

With A=1/a and B=min(1/(a−1),3μ/2) the exact integral sum is

    sum_{a=3}^{12} (B−A)(μ−(A+B)/3) = 239471/56160000 > 1/240.

The total band length is at most 1/2−1/12=5/12. Hence sum Z_i/q exceeds q/240 in the general case, or q/240−5/4 in the specialized case. But (1) gives at most q/240 or q/240−5/2 respectively. This contradiction proves (2).

## 5. Terminal defense on arbitrary boards

Under (A), if t≤2x−2l−3, the l+1 closest distinct midpoint pairs work just as in batch 1380 §5. Explicitly their smaller members are floor((t−1)/2)−i for 0≤i≤l. Their larger members are below x. We check that even the smallest member, at least (t−2)/2−l, exceeds every cost and k.

* If g≤b/5 then x>b/2+3F+2+2l by (A), and twice min(K,s+2F) is at most b/2+s+3F.
* If g>b/5 use the singleton test from batch 1380 §3 before witness cancellation: at step j (starting at zero) every cost is at most j+F+a_j≤2s+F, with a_0=0, since j≤q≤s. Every cost is also at most b. Twice their common bound min(b,2s+F) is at most 3b/2+s+F/2 by weighted averaging, and x>3b/2+F/2+2+2l follows from (A) and 4g>4b/5.

At most l pairs are spoiled by original low holes.

Otherwise t≥2x−2l−2. Consider

    L=t−2x+2l+5,    R=min(x−1,t−2K−2l−5).

A surviving p in [L,R] would complete a defending triple: t−p has l+2 disjoint closest distinct midpoint pairs strictly between K and x. At most l are hit by original low holes and one more by p itself. These pairs are otherwise protected, and every member exceeds k.

We have R>y: indeed y<b−s≤b−x+2l+2, while R≥min(x−1,2x−b−2F−4l−7). The required inequalities 2x>b+2l+3 and 3x>2b+2F+6l+9 follow from (A). Also L≥3 and

    R−L+1 ≥ 2x−b−2F−4l−9 > q+h+F.

For the last inequality use (2), 600/1201=1/2−1/2402 and 4.5F+4l+h+9≤10h+14. The interval therefore contains more than F pre-terminal low survivors: original holes and ascending prefixes remove at most l+q+g=q+h.

If none survives the terminal prefix Y, all these pre-terminal survivors belong to Y. Let z be the largest. Adding z to each of the others gives distinct sums above z but at most y<R<x. They all lie in [L,R] and were absent even before Y by maximality of z. This gives at least F additive exceptions, contradicting §2. Thus a defending triple exists.

This proves the available case. If x is absent under the unrestricted bound, x>2h and the h disjoint pairs (p,x−p), 1≤p≤h, avoid x. Some pair survives the other h−1 holes. Pick p, still behind by the available x−p. The available bound holds there with h+1 holes, proving Theorem 2.

## 6. Opening one

For r≥λN+4 we have x=r−1≥(3/4−1/4804)b+5. Apply the opening-one specialization above. For clarity the terminal comparisons from batch 1220 §4 are given here at the new slope. All costs are at most H=(b+3)/2 and at most s+3. Ascending costs and the terminal prefix total are at most K₀=floor((b+1)/2).

* If t≤2x−3, the closest distinct midpoint pair lies below x. If s≥b+4−x its smaller member is at least (b+2)/2>K₀, its larger at least K₀+2>H. Otherwise x−s≥2x−b−3>8 for b≥3, so the smaller member is greater than s+3. For b≤2 a witness requires b=2, where x≥7 and the smaller member is at least 3>c.
* If t≥2x−2 and t≥3K₀+6, put n=floor(t/3). Use (n−1,n,n+1), (n−1,n,n+2), or (n−1,n+1,n+2) according as the residue is 0,1,2. All entries exceed K₀, the largest exceeds H, and all lie below x since x+b<3x−6.
* In the remaining strip let L=max(2,t−2x+3), R=min(K₀,t−2K₀−3). A survivor p there completes a triple using two distinct members of [K₀+1,x−1] summing to t−p; the larger exceeds H. Now R≥t−b−6, L≤t−2x+4, so R−L≥2x−b−10≥600b/1201>q. Also R≥2x−b−8>b−x+1≥y. Thus at least two pre-terminal survivors lie there. If all belonged to Y, adding the largest two would give a still larger pre-terminal survivor in the same interval by exact additive closure, impossible.

This proves nonloss after 1,r. After opening r instead, taking 1 leaves precisely that same board and deficit r−1 without passing the move. This proves Theorem 1.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The proof does not need computation. No priority or formalization claim is made.
