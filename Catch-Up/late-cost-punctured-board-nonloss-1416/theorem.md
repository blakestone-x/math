# Catch-Up: late costs with holes and an early-turn bound

Set λ=119/278=3/7−1/1946. Let S⊆[1,N] be any remaining board, h=N−|S| its number of holes, x the current mover's deficit with 1≤x≤N. A sufficient condition for nonloss is

    x in S:        x ≥ λN + 159(5h+7)/278;
    unrestricted:  x ≥ λN + h + 159(5h+12)/278.                  (1)

These bounds have the same improved leading coefficient as the companion *Catch-Up: the last ascent costs cannot pack into a short interval*. Here the proof permits original holes, nonsingleton ascents, repeated cost totals and failures of additive closure. The [split-hole test](https://github.com/blakestone-x/math/blob/2564121cb2b7165fbd49eaa626c822458a38abe8/Catch-Up/split-hole-nonloss-1393/theorem.md) remains complementary. Use the better applicable test for each position.

**A reachable-state consequence.** Start tied on [1,N] with the opening counted as turn 1. For j≥2 define

    H_j = floor((1+sqrt(16(j−1)N−7))/2).

No completed j-th turn that hands over excess

    x ≥ λN + H_j + 159(5H_j+12)/278                              (2)

can force a win for the player handing over. This is uniform over every earlier legal history, even when a turn consumes many counters. In particular, for N≥10⁹ and 2≤j≤1+N/10⁹ every winning handoff must have excess **less than (3/7−1/4000)N**.

Indeed by the [game rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) each completed turn increases the maximum score by the excess at the last pick, at most N. Just before the j-th turn's final pick, the score sum is below twice the current maximum unless this turn started at a tie, in which case the sum could equal twice the maximum. In either case the sum is at most 2(j−1)N−1: the maximum after j−1 turns can equal (j−1)N only if each earlier excess equals N. That is impossible for two or more earlier turns because counter N can be taken only once. If j=2 the first pick has positive score and the responder starts behind, so strict inequality holds even when the opener took N. The h−1 counters taken before the final pick have total at least (h−1)h/2, hence h≤H_j. Apply (1) to the recipient: the excess is at most N. For the numerical assertion, H_j≤2sqrt((j−1)N)+1, and the additive term in (2) is below 8sqrt((j−1)N)+11. Now 8/sqrt(10⁹)+11/10⁹<1/1946−1/4000.

For a first response to the specific opening a one may instead use H=2+floor((sqrt(8a−7)−1)/2), counting the distinct pre-final response picks of sum <a. The same numerical cutoff then holds for the first response alone for N≥500,000,000, since the additive term is below 4sqrt(2N)+15. These are nonloss tests for the recipient, not draw classifications or a solution of the [initial-game conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## 1. Inherited facts

For the available case put b=N−x, l,g the numbers of original holes below and above x, F=1+l+2g, K=floor(b/2)+F. Then (1) is

    x ≥ (119/159)b+5h+7,                                        (3)

so x>b/2+F. Use [batch 1380 §§2–4](https://github.com/blakestone-x/math/blob/86a915264caf3d3fa1d6e394fec9a5878371ec4e/Catch-Up/punctured-board-nonloss-1380/theorem.md) and [batch 1387 §§1–2](https://github.com/blakestone-x/math/blob/31de02afc69c58a73b35a5a0f835c86691f7cd5d/Catch-Up/layered-cost-opening-reply-bound-1387/theorem.md); their chain and additive-exception statements need only this last inequality and availability.

In a forced loss at an available exact deficit t, taking t leaves the opponent a winning opening w>t. After removing t,w we have a loss at deficit w. Delete a prefix of minimum positive total d<w−t that leaves u=w−d still available, ascending to loss at deficit u; stop if none exists. The following are the inherited facts for any q ascents. Write U_i for the resulting deficits minus x and W_i for their witnesses minus x, 1≤i≤q.

* The 2q labels are distinct integers in [1,b]. We have U_i≥3i/2−F/2 and each ascending prefix has total D_i=W_i−U_i≤K. Nonsingleton ascending prefixes together use at most g counters.
* At any stage, among sums below x of two low survivors (remaining counters below x), at most F−1 distinct sums are absent, allowing equal summands.
* At the stop, t=x+s, q≤s. The actual reserve exchange gives a prefix Y of total y<c≤b−s where c=w−t≤K. On the same final board, t−k and t+k both lose, k=c−y. A surviving distinct-counter subset summing to t with a member above k rules this out: play that member last to complete from the lower loss, while the same subset leaves deficit k from the higher loss as a prefix. Before Y, the only deletions below x besides original holes are the ascending prefixes. All prefix totals and k are bounded by min(b/2+F,s+2F).

## 2. The robust late-cost bound

We prove

    q < (79b+188F)/159.                                         (4)

This is immediate when b<F since q≤b/2; otherwise assume b≥F. Put G=b−2q and E=K−q=floor(G/2)+F. After the q ascents at most E counters of [1,K] survive, since every prefix uses at least one there.

Take the suffix of indices i with b−3i/2+F/2≤2K/3. Its length L satisfies

    9L ≥ q−6G−3F+4E,

by counting indices starting at ceil((6b+3F−4K)/9), positive since b≥F. If L=0 this already implies q<79G+188F, equivalent to (4). Suppose L>0. Every prefix here has total at most 2K/3. Hence among counters present just before this suffix, at most E lie in (2K/3,K].

Consider survivors immediately before the suffix.

* There are at most E+F−1 survivors p≤K/3. Indeed, if any exist, add to each the largest survivor z≤2K/3. The results are distinct and at most K<x. Unless exceptional they must exceed 2K/3, by maximality of z.
* For the survivors A in (K/3,K/2], all sums in A+A lie in (2K/3,K]. There are at least 2|A|−1 distinct sums (add the least and greatest elements in turn), so 2|A|−1≤E+F−1.

Every suffix prefix other than a singleton greater than K/2 uses at least one of these small counters: two larger ones already exceed K. Thus n, the number of suffix singleton costs greater than K/2, satisfies

    n ≥ L−3(E+F)/2+1.

These n costs are distinct even if prefix totals in general repeat. For n>0 the mean of the witnesses W_i over the selected indices is at most b−(n−1)/2, while the U_i have mean at least 3(q−L)/2+3(n+1)/4−F/2 and the costs have mean at least K/2+n/2. Consequently

    7n ≤ 4G−2E+2F−1+6L.

This also holds for n=0 since L≥1 and E=floor(G/2)+F. Combining,

    L ≤ 4G+(17/2)E+(25/2)F−8,
    q ≤ 42G+(145/2)E+(231/2)F−72 ≤ (313/4)G+188F−72.

This proves (4).

## 3. Applying the new slope

We repeat the necessary numerical checks for batch 1387 §5 at (3). If t≤2x−2l−3 consider the l+1 closest distinct midpoint pairs, whose smaller entries are floor((t−1)/2)−i for 0≤i≤l. All lie below x. Their smallest member exceeds all prefix costs and k:

* If g≤b/5, twice min(b/2+F,s+2F) is at most b/2+s+3F and x>b/2+3F+2+2l by (3).
* If g>b/5, the singleton test before witness cancellation in batch 1380 §3 gives every cost at most 2s+F, since at step j starting at 0 the number of live witnesses is at most j≤q≤s. All costs are also at most b. Twice min(b,2s+F) is at most 3b/2+s+F/2 and x>3b/2+F/2+2+2l by (3) and 4g>4b/5.

Only l original low holes can spoil pairs, so one survives.

Otherwise t≥2x−2l−2. Put

    A=t−2x+2l+5,    B=min(x−1,t−2K−2l−5).

Any survivor p in [A,B] gives a defending triple. The l+2 closest distinct pairs summing to t−p lie strictly between K and x, protected from prefixes; at most l are hit by original holes and one by p. Moreover B>y since B≥min(x−1,2x−b−2F−4l−7) and y<b−x+2l+2, using 3x>2b+2F+6l+9 and 2x>b+2l+3 from (3). Finally

    B−A+1 ≥ 2x−b−2F−4l−9 > q+h+F.

For the last inequality use (3), (4) and (3+188/159)F+4l+h+9≤10h+14. Thus before Y there are more than F survivors in this interval. If all were used in Y, adding the largest to each of the others gives at least F distinct sums above that largest but at most y<B, all absent before Y. This contradicts the additive-exception bound. It proves the available case.

Under (1) with x missing, x>2h. Some pair (p,x−p), 1≤p≤h, avoids the other h−1 holes. Picking p preserves the same mover, now behind by the available x−p and with h+1 holes. The available case applies and completes the proof.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. No computation is required for the proof. No priority or machine-verification claim is made.
