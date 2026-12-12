# Escaping pure exact blocks: gap certificates and sharp mirror budgets

## A mixed certificate

In the [Catch-Up game](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) write (S,d) for the remaining positive counters and the mover's positive deficit. A turn continues while its player is strictly behind and stops on equality or an overtake. Exhaustion at a tie draws. Use the following two rules to certify nonloss:

1. **Exact.** Choose a block X summing to d. Prove nonloss at (S minus (X union {w}), w) for every remaining w above max X.
2. **Gap.** Choose a block X summing to d+δ, with 0<δ<max X and δ smaller than every remaining counter. Prove nonloss at (S minus (X union {w}), w−δ) for **every** remaining w.

The exact rule is the prior [exchange criterion](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumResiduals.lean): if the position lost, taking X would give a winning opening w on the tied residual. If w were smaller than max X, taking all of X except its maximum, then w, then that maximum would give the opponent the very same losing position, a contradiction. For the gap rule, take the maximum last. All earlier prefixes are below d; the resulting lead is δ. If counters remain, the opponent must catch on one pick, giving precisely the child deficit w−δ. If none remain, the mover wins. No smaller-witness pruning is justified in the gap rule.

**Theorem 1.** For every integer m≥5 the position

    S = {2,3,m−1} union {m+1,...,m+6},     d = m−1

has a 61-node mixed certificate but no pure exact-block proof of any size. Its actual value is draw for m=5,6 and win for m≥7. At m=5 this is the full interval game after opening 1 and reply 5 at N=11. For larger m it is a sparse family, not a full-interval conclusion.

Indeed, the only exact first block is {m−1}, except that {2,3} is also exact at m=6. After {m−1} the witness m+1 cannot be met: 2+3<m+1 and all other counters exceed m+1. After {2,3} at m=6 the witness 5 likewise has no exact block.

For the mixed proof take {m−1} exactly. Let the witness be m+i, 1≤i≤6.

* For i=1,2 take {2,3,m+3−i} by the gap rule. The lead g=8−2i is less than every remaining counter.
* For i≥3 take {2,m+i−2} exactly; set g=0.

For each required next witness m+j take m+u together with the remaining low counter 3 if present. The following rows give all j:u pairs:

    i=1    3:4  4:3  5:3  6:3
    i=2    3:4  4:3  5:3  6:3
    i=3    2:4  4:2  5:6  6:5
    i=4    3:1  5:6  6:5
    i=5    4:6  6:4
    i=6    5:3

The deficit before this block is m+j−g. Writing s=0 or 3 for the low complement, the lead after it is h=u+s−j+g. In each case s<m+j−g and the remaining counters m+a<m+b satisfy

    0 < h < m+a,    h ≥ b−a.

Thus the gap rule applies; after either reply the final counter meets or exceeds the deficit. Taking it uses an exact or gap leaf. The tree has 1+6+18+36 nodes. These are symbolic checks: the two strict upper inequalities involving m are weakest at m=5.

The certificate proves nonloss, not a draw. For m=5,6 the accompanying independent atomic recursion checks both sides. For m≥7 the mover can instead take 2,3,m−1, reaching a lead of 5, then pair the remaining six counters consecutively as below. The lead stays positive and ends at least 2.

## The exact budget for a fixed pairing

At an opponent-turn boundary suppose the protected player leads by L≥0 with 2k distinct counters a₁<...<a₂ₖ left, k≥1. A fixed-pair policy partitions them into pairs in advance. It requires the opponent to catch on one pick, and the protected player to catch on one pick of its mate, on every branch. Equality ends a turn and counts as catching. This is a restriction on the strategy, not on the opponent.

**Theorem 2.** Put D₀ = sum over i of (a₂ᵢ−a₂ᵢ₋₁). Some such policy guarantees nonloss if and only if

    D₀ ≤ L ≤ a₂−D₀.

Adjacent pairing suffices whenever any pairing does. For any specified pairing (xᵢ,yᵢ) with xᵢ<yᵢ, put gᵢ=yᵢ−xᵢ and D=sum gᵢ. Its exact criterion is

    D ≤ L ≤ minᵢ yᵢ−D.                                     (1)

This sharpens the pair-only sufficient envelope recorded in [Cowgill's CU-L031](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/legacy-findings.md#cu-l031--prepaid-reserve-preservation-and-initialization-barrier), which uses the smaller endpoints in the upper bound. The mate argument itself is prior work.

**Proof.** Under (1), before an unused pair i is chosen, the lead lies between L−(D−gᵢ) and L+(D−gᵢ), hence between gᵢ and xᵢ. Either opposing pick therefore catches, and its mate catches back. The lead changes by ±gᵢ, proving the bounds inductively and giving final lead at least L−D. Conversely, choosing the larger member of every pair forces L≥D. Choosing the smaller member of every other pair before i makes the lead L+D−gᵢ, which the smaller member xᵢ must meet. This forces L+D≤yᵢ for every i.

If the smallest two counters a<b are not paired, their partners have values u<v with b<u. Replacing these two pairs by (a,b),(u,v) lowers D by 2(u−b), while the minimum upper endpoint decreases by at most u−b. Neither bound in (1) worsens. Fix that pair and repeat with the smallest two still unpaired counters; already fixed pairs do not affect the comparison. This proves Theorem 2.

For instance, on {4,5,6,7} at L=3, adjacent pairs meet (1) at equality although the smaller-endpoint test fails. At L=4 no fixed pairing works; adaptive replies are not covered by the theorem.

## Arbitrarily long sparse tails

For every k≥1 and m≥max(k+3,2k), take

    S = {k+1,m−1} union {m+1,...,m+2k},     d = m−1.

Only {m−1} is exact, and the required witness m+1 has no exact child block. Yet taking k+1 then m−1 gives L=k+1 on the tail. Here D₀=k, and L+D₀=2k+1<m+2, so adjacent pairing gives a strict win. All opponent catches in this construction are strict because the upper bound is strict, and the protected lead stays positive; hence it also unfolds into a gap-rule certificate. None of this classifies the general initial game.

## Verification

Run `python3 check.py` with assertions enabled; compare [replay.txt](replay.txt). The [checker](check.py) regenerates all symbolic witness sets, checks the table and final two-counter inequalities, and evaluates the game at m=5 through 8 by direct minimax. At nonempty support each x<d continues at d−x, whereas x≥d switches player and negates the child value at x−d; an empty support has value 0 at a tie and −1 otherwise. Separately the checker enumerates all fixed pairings on all 2-, 4-, 6- and 8-element subsets of {1,...,10}, and all leads from 0 to 11, testing the policy against every opposing choice recursively. The general proofs above do not rely on extrapolating these finite checks.
