# Rank 16: a seven-pair 2-factor criterion

This extends the earlier Hamiltonian and local-port cases. In a remaining rank-16 cubic expansion, the simple central unit graph \(U\) has order 23 or 24, with respectively 16 or 18 ordinary degree-three vertices. Its degree-two units are isolated from one another along every chain, since the remaining seed is simple and short (each seed edge carries at most one unit). We use two previously proved reductions: [every nontrivial three-edge cut left in the seed can only isolate an undecorated triangle](rank-sixteen-simple-three-edge-reduction.md), and [a seed square containing an internal unit is already settled](rank-sixteen-square-ports.md). The matching threshold in \(U\) is seven.

**Theorem.** A remaining unit graph of girth at least five with a 2-factor of lengths \(L_1,\ldots,L_k\) satisfying \(\sum_i\lfloor L_i/3\rfloor\ge7\) has an acyclic matching of at least seven edges. This condition allows many non-Hamiltonian graphs. It does not prove that an arbitrary remaining unit graph has such a 2-factor or satisfies the girth requirement. The unrestricted rank-16 value is not determined.

## Capacity constraints on the factor cycles

The off-factor edges are chords, forming a matching of size 8 or 9. Every ordinary vertex is a chord endpoint and no unit is. A factor cycle has at least three ordinary vertices: each unit lies between ordinary vertices, and a cycle with two ordinary vertices after suppression would require parallel seed links. If a factor cycle has exactly three or four ordinary vertices, girth at least five forces it to contain a unit. Its projected triangle or square is then one of the decorated cycles previously excluded. Thus every factor cycle has at least five ordinary vertices, and the absence of consecutive units gives the additional bound \(\lceil L_i/2\rceil\). At most three factor cycles can occur.

If there is more than one factor cycle, at least four chords leave each factor cycle. In fact the seed cut represented by those chords has size at least three by 3-edge-connectivity. Both sides contain ordinary vertices from factor cycles of length at least five, and thus at least five ordinary vertices. A three-edge cut could not have an undecorated triangle side. Earlier reductions therefore permit assuming its size is at least four.

## Weighted matching patterns and local charges

For a factor cycle of length \(L=3k+r\), select \(k\) disjoint neighboring pairs with an unselected gap of at least one vertex between consecutive pairs around the cycle. If \(r=0\), use the three residue phases. If \(r=1\), use every rotation of the pattern with its one extra omitted vertex in the first gap. If \(r=2\), either put both extras into one gap (style 0) or into two consecutive gaps (style 1), and use every rotation. Choose independently on different factor cycles. Repeated patterns, if any, are counted with multiplicity. The replay fixes the style per partition; it does not tune patterns against an unknown graph.

If there is only one factor cycle, use the prior [exact order-23 Hamiltonian certificate](rank-sixteen-hamiltonian-23.md) or the [analytic order-24 one](rank-sixteen-ordinary-eighteen-subclasses.md). If the total number of pairs is eight (order 24), all factor lengths are divisible by three. Contracting the selected factor edges gives a chord graph of maximum degree two, without loops or parallel pairs by girth. There are nine chords, each selected in at most \(2/3\) of the phases. If some chord joins different factor cycles, or joins different residues on the same cycle, its fraction is strictly smaller, so some phase retains at most five chords. At most one cycle remains after contraction, and dropping one chosen pair suffices. Otherwise all chords are internal to their own factor cycle and equal-residue, so some phase retains at most six; all contracted cycles are even (alternating retained residues) and have length at least four, again at most one.

For total seven pairs, let \(m\) be the number of retained chords in a particular pattern, and \(t\) the number of alternating six-cycles whose three factor edges are all chosen pairs. If a chosen matching's induced graph has a cycle, contraction gives either a cycle with at least four chords, or a triangle that lifts to a counted alternating six-cycle. Hence \(m+t\ge4\). If there are \(P\) pattern occurrences and every pattern is cyclic, then
\[
3\sum(m+t)\ge12P.
\]
For a fixed chord \(e\), count \(q_e\), its pattern occurrences. Bound \(W_e\), the sum of weights of alternating six-cycles through it, exactly as in the Hamiltonian certificate. Choose one factor neighbor at either end of \(e\), then a directed adjacent factor pair at the remote endpoints of the two other chords, using six distinct vertices. For each of the four fixed neighbor choices there is at most one actual cycle, since chords form a matching. Enumerate zero or one candidate from each group, allowing common copies of the same chord, rejecting conflicting endpoints and any triangle or four-cycle in the full factor plus the accumulated chord set. Further chords cannot remove these cycles. A candidate's weight is the number of pattern occurrences containing its three factor edges. This is a local constant-size calculation, even when the candidate uses multiple factor cycles. It is exhaustive for actual families of positive-weight alternating six-cycles. Summing over chords counts each short cycle three times, so
\[
3\sum(m+t)\le\sum_e(3q_e+W_e).
\]

Within any fixed factor, rotational symmetry means chord charge depends only on cyclic distance. Between two factors it is constant by independent rotation. For each pair of factors take the largest allowable charge. Maximize the sum of these charges over integral chord counts between factor pairs (self-pairs included), using: total 8 or 9; endpoint count on factor \(i\) between \(\max(5,\lceil L_i/2\rceil)\) and \(L_i\); at least four cross-factor endpoints per factor. A chord internal to a factor consumes two endpoints there. This is a finite upper-bound relaxation: it need not realize a matching at the chosen endpoints, so cannot underestimate the charge. The exact branch-and-bound is on at most six integer counts and discards a branch only using the remaining endpoint capacities or a descending-charge upper bound.

## Bulk exact outcomes

The table lists all feasible base-seven multi-cycle partitions except four exceptional rows treated below. Style 1 is used for residue-two cycles unless noted; style 0 is used in \(11+13\). The nominal four-cycle-count rows \(5+6+6+6\) and \(5+6+6+7\) are impossible because there would be at least 20 ordinary vertices.

| Order | Cycle lengths | \(P\) | Charge upper bound | \(12P\) |
| ---: | --- | ---: | ---: | ---: |
| 23 | 5+6+12 | 45 | 441 | 540 |
| 23 | 5+9+9 | 45 | 420 | 540 |
| 23 | 6+6+11 | 99 | 1068 | 1188 |
| 23 | 6+7+10 | 210 | 2094 | 2520 |
| 23 | 6+8+9 | 72 | 792 | 864 |
| 23 | 6+17 | 51 | 551 | 612 |
| 23 | 7+7+9 | 147 | 1488 | 1764 |
| 23 | 7+16 | 112 | 1247 | 1344 |
| 23 | 9+14 | 42 | 469 | 504 |
| 23 | 10+13 | 130 | 1414 | 1560 |
| 24 | 5+6+13 | 195 | 1968 | 2340 |
| 24 | 5+7+12 | 105 | 1170 | 1260 |
| 24 | 5+9+10 | 150 | 1520 | 1800 |
| 24 | 5+19 | 95 | 1130 | 1140 |
| 24 | 6+7+11 | 231 | 2626 | 2772 |
| 24 | 6+8+10 | 240 | 2824 | 2880 |
| 24 | 7+7+10 | 490 | 5076 | 5880 |
| 24 | 7+8+9 | 168 | 1960 | 2016 |
| 24 | 7+17 | 119 | 1342 | 1428 |
| 24 | 10+14 | 140 | 1672 | 1680 |
| 24 | 11+13 | 143 | 1646 | 1716 |

## The four exceptional partitions

The checker also computes charge caps by distance for these partitions. Denote by \((x,a,b,h)\) the cross chords, the short-factor internal chords, the long-factor internal chords, and the number of long heavy chords, respectively. Heavy means joining equal residues modulo three for lengths 18, 15 and 12; for long length 16 it means cyclic distance six. The only chord-count tuples for which the generic charge upper bound can reach the threshold are:
- \(5+18:\ (5,0,3,3)\).
- \(8+15:\ (4,1,3,3),(5,0,3,2),(5,0,3,3)\).
- \(11+12:\ (4,1,3,3),(6,0,2,2)\).
- \(8+16:\ (5,0,4,4)\).

For \(8+16\) recompute the local charges under the forced restriction: no short internal chord and every long internal chord has distance six. With the style-0 short pattern, the resulting upper bound is \(1512<1536\) over 128 weighted patterns. The compatible-family search now rejects any proposed internal chord of another distance, both as a charged chord and as a candidate short-cycle chord.

For the five order-23 tuples with all long chords heavy, the following smaller phase test handles the case. Enumerate actual cross-port positions in the short cycle, the short internal chord when present, and residues modulo three of the long ends of the cross chords. The complement of the ordinary positions has no consecutive vertices, by the no-adjacent-units condition. Enumerate also the three counts of long heavy chords by residue, enforcing two endpoints per heavy chord and the available residue capacity in that long cycle. For each state, seek a short-cycle rotation (style 0, harmlessly identical to style 1 at length five) and a long-cycle omitted residue for which either \(m\le2\), or \(m=3\) and no alternating triangle can occur in the contracted graph. A long-only triangle is impossible because equal-residue chords force a contracted cycle to alternate the retained residues, and there is at most one short internal chord. A mixed triangle necessarily uses two cross chords and one internal chord. With a long internal chord, the two short ports must form a selected pair; with a short internal chord, the two partners of that chord's endpoints in the short selected pairs must be surviving cross ports. The verifier conservatively rules out both necessary configurations when it uses \(m=3\). The five exact state totals, in the order \(5+18\), \(8+15\) with \(x=4,5\), then \(11+12\) with \(x=4,6\), are
\[
1,482,\quad15,840,\quad13,056,\quad9,240,\quad10,560.
\]
Every tested state has a safe phase.

The remaining tuple \(8+15\) with \(x=5,a=0,b=3,h=2\) has two long equal-residue chords and one other. Use eight rotations of the style-0 short pattern and three long phases. Then \(\sum m=5\cdot8+2\cdot16+8=80\): a cross chord is present in eight patterns, a heavy long chord in sixteen, and the other in eight. Every mixed alternating six-cycle uses one retained long internal chord. In each fixed long phase that chord specifies at most one such cycle (its two cycle-pair partners specify the cross chords), and that cycle then occurs in at most two short rotations. Without a long-only six-cycle this gives \(\sum t\le2(2+2+1)=10\). A long-only six-cycle must use all three long chords and can occur only in the one phase of the nonheavy chord. It contributes eight; it consumes all three possible mixed incidences in its own phase, so the mixed contribution is at most \(2(5-3)=4\). Either way \(\sum(m+t)\le92<96=4P\), giving a safe pattern.

## Reproduction and limits

Run `node verify_seven_pair_factors.js` without dependencies. It verifies all bulk rows, distance-specific exceptional caps and allocations, the conditioned \(8+16\) row, and the exact same-residue state totals. The proof is a finite charge calculation plus local compatibility checks, not a cubic seed enumeration. It makes no claim for girth below five, for graphs with no 2-factor, or for graphs whose every available 2-factor has only six pairs by this pattern rule.
