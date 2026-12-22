# Complete arbitrary labeled nonnegative-target reachability in doubling game

Companion to doubling-game-all-positive-target-reachability-1515.md (mixed-parity SCC and labeled upgrade §8), whose core already independently cold-audited. Primary Schürenberg–Freudenberg arXiv:2612.34504v1 fair-only characterization. This note handles every target with zero counts as well, including forced two-field cases. No shortest-complexity claim.

## 1. Exact classification

Let k≥3, initial positive integer tuple d, arbitrary nonnegative integer target tuple t of same total. Set G=gcd(d), divide both tuples by G once the target is known divisible by G. The exact necessary and sufficient conditions are:
1. Every target count is divisible by G.
2. The odd part of gcd(t) equals the odd part of G (gcd ignores zero entries; the total is positive).
3. The number of odd counts in normalized target is at most that in normalized initial.
4. If every normalized target count is odd (so all k positive), the target tuple equals initial tuple.
5. If the target has a zero, it has at least one **positive even** normalized count.

First four conditions were proved necessary and sufficient for positive targets in 1515 + §8, and remain necessary for arbitrary targets by invariant reasoning. Condition 5 is necessary because the initial tuple is positive, so a target with zero must be reached after at least one move; the final move produces a positive even count (the doubled recipient), and no further moves follow. We now prove sufficiency for targets with zeros.

Normalize so initial gcd1, total M≥k, initial odd count o≥1. By conditions, target has odd gcd part one, odd count ≤o, and a positive even count. Work backwards from target, filling zeros. Throughout this proof, an inverse split is a formal predecessor construction: if a state has even count 2b>0 and a zero, replace them by b,b at their respective labels. The actual legal forward move between these two equal positive counts restores the prescribed even and zero counts. We record these forward moves; we do NOT assume inverse splits are legal forward moves. Likewise whenever we change the positive subset by reversible moves, the reverse path is explicitly available. At the end the initial state will reach the positive predecessor, after which we execute the recorded forward paths in reverse order of the backwards construction.

## 2. First make the target gcd1

If the target already has an odd count, its gcd is odd and odd part one, hence gcd1. Otherwise all positive counts are even and gcd=2^a, a≥1. Choose a positive coordinate of minimum 2-adic valuation a. Reverse halve this count and add its half to a zero if one is available; otherwise add its half to any other coordinate. (There is some other coordinate because k≥3.) This is a formal legal-forward predecessor as above even when the receiving coordinate is positive: reverse state has counts b and old-other+b; the latter pays b to the former, restoring old values.

The minimum 2-adic valuation drops exactly by one: both affected coordinates have valuation a−1, all other nonzero counts retain valuation≥a. Repeat until gcd1; the odd gcd part remains one because each recorded move preserves it. At the final split there are exactly two odd fields and all others are even. The initial normalized total M is even here, so o is even and at least two; the new odd count is within the budget. If a zero remains, the number of positive fields is at least three: until all zeros disappear each split fills a zero, so if there were only two positives after the final split this would mean the original target had one positive and a=1. In that event its only positive count was M=2, impossible since M≥k≥3. Thus if zeros remain the gcd-one predecessor is mixed parity (exactly two odds, at least one positive even). If no zeros remain, it is positive and mixed (k≥3).

If target originally mixed parity positive subset, skip this valuation stage. We now have a gcd-one state with at least one odd count and at least one positive even count, with odd count≤o. It may have only two positive fields (next section), or already all k.

## 3. Expand a mixed two-positive-field subset

Suppose exactly two fields remain positive, one odd and one even, gcd1. Their total M is odd. Mutual moves form a cycle by source Lemma 4.4, so we may move backwards within this cycle. We claim that unless M=3 this cycle contains a positive even count divisible by four.

If some state of the cycle has even count smaller than its odd count, the next move doubles the even count, producing a multiple of four. If no such state exists, at every state the odd count p is smaller than the even count M−p; parity precludes equality. Each forward move therefore doubles the odd count and changes the odd count to M−2p. Because the states are periodic, the affine map p↦M−2p has a periodic point; but its j-fold iterate is M/3+(-2)^j(p−M/3), so its only periodic point is p=M/3. The pair counts are M/3 and 2M/3, hence gcd1 gives M=3. This proves the claim.

For M>3, choose the cycle state with its positive even count divisible by four, and inverse split that count into a zero field. It becomes two positive even fields, filling one zero, preserving odd count one and gcd1 (the odd gcd part remains one). Now at least three positive counts form a mixed-parity subset. For M=3, since M≥k≥3, necessarily k=3 and initial normalized counts all one. The positive pair is 1,2; inverse split 2 into the zero yields exactly the all-one initial tuple, completing the backward construction.

## 4. Expand a mixed subset with at least three positive counts

Let m≥3 be the number of currently positive fields, t the number of odd fields, so 1≤t<m and gcd1. If all k fields positive, finish this phase. Otherwise define slack S=M−(2m−t), a nonnegative even integer since each odd count is≥1, each positive even count≥2, and M≡t mod 2.

If S≥2, use the labeled mixed-parity strong-component theorem 1515 on the m positive fields (ignoring remaining zero fields) to reach some tuple of that subset having a positive even count 4 and an odd count 1. Such a tuple exists: start with all parity minima (even2, odd1), raise one even to4 using two slack tokens, and place all remaining even slack on a third distinct field, preserving parity. At least three fields are present, so we can reserve the chosen even4 and odd1. This arranged state has gcd1 via its odd1, and the same number t of odds. All moves connecting it to the current subset can be realized reversibly, so record a forward path from arranged state to current state. Now inverse split its even4 into a zero field; both resulting counts are even2, so m increases by one, t unchanged, gcd1. A mixed subset remains (one odd and at least two even counts).

If S=0, all positive odds are1 and evens2. Inverse split any even2 into a zero field, giving two odd1 counts, increasing m by one and t by two. The initial normalized mass satisfies M≥2k−o. Since M=2m−t at this stage, o≥t+2(k−m)≥t+2, so the new odd count respects the budget. The new state still has gcd1. If this consumes the last positive even, then t=m−1 before the split and M=m+1; as M≥k≥m+1, it follows that m+1=k, and the resulting tuple is all ones. It is exactly the normalized initial tuple because that tuple is positive of total k. We are done. Otherwise a mixed subset remains, and we continue.

Each step increases the number of positive fields, so the process terminates, either at the identical all-one initial tuple or a positive mixed-parity tuple of gcd1 and at most o odd fields.

## 5. Complete forward reachability

By the full labeled positive-target theorem 1515 §8, the initial normalized tuple reaches the final positive mixed predecessor, as its odd count is within budget and gcd1. If the predecessor is the all-one tuple it already equals initial. Execute all recorded paths in forward direction: each inverse split is reversed by a legal move, each inverse valuation by its legal move, and each arranged-state connection by its recorded forward reversible path. This reaches the exact given labeled target. Rescale by G. All five conditions are sufficient, completing the classification for k≥3.

## 6. One or two fields

For k=1 the only reachable state is initial.

For k=2 divide initial by G as above, leaving coprime positive counts x,M−x. Target divisibility by G and equal total required. Before equality, first labeled coordinate follows forced doubling modulo M, x_j=[2^j x]_M.
- If M=2^a, x odd, the positive orbit consists precisely of the a states 0≤j<a, ending at equality x_{a−1}=M/2. Thereafter either equal field may pay the other, so both zero-end states (0,M),(M,0) are reachable, and no further moves are possible.
- Otherwise M=2^a S with S>1 odd, no residue is zero or M/2 (gcd with S remains one); there is no equality or zero reachable. The orbit consists of j in 0≤j<a+ord_S(2), since after a steps the residue is a multiple of 2^a and its quotient is periodic modulo S with that order.

Thus complete finite modular criterion for all labeled nonnegative targets at k=2; formula of 1510 for minimum spread follows immediately. The k≥3 classification is a closed arithmetic test, rather than an orbit search. This substantially extends original source's Theorem 2 and solves its §6 “other targets” question in full generality, while not settling shortest sequence or two-player variants.

## Exact independent finite replay
V8 exact integer BFS on all labeled weak compositions in each total, all positive gcd-one starts, and all labeled target states (including zeros), completed PASS at 15:22 UTC. Result: k3,N≤70: 46,120 starts/72,847,309 comparisons; k4,N≤25: 12,081/25,709,603; k5,N≤17: 6,131/25,609,426. Total 64,332 positive gcd-one starts, 124,166,338 comparisons. Reproducible dependency-free Node.js source doubling-game-labeled-reachability-checker-1524.js. The exact universal theorem is analytic, not founded on this finite replay.
