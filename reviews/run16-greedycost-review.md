# Independent review of the tenth-gap collision costs

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking mathematical or implementation defect in the [cost package](../Greedy-Bh/tenth/cost/README.md). The claim is about the maximum, over the open tenth gap, of the minimum uncancelled multiplicity at each skipped integer. The exceptional list, sharp onset 4,124 and eventual cost and sign distributions agree with the proof and the computations checked below.

## Replay and separate checks

I assembled the prior term packages in a separate checkout, copied the supplement there and ran the [quick replay](../Greedy-Bh/tenth/cost/replay.py) with assertions enabled. All four transcripts matched byte for byte. These cover the damage tests, all 66 earlier batch input digests, 20,024 fixed targets, every admitted-point multiplicity through 23,323, the point witnesses, batch input identities, classification and sign ledger. The accepted-value check includes 50,606 multiplicities. It establishes admissibility at the supplied values. Minimality uses the earlier results.

I separately ran the scalar C++ path for batches 1, 9, 10, 12, 16 and 55. These cover 164 orders including 2, 5, 21, 421, 4,123 and 4,153. The combined work was 7,850,410 shared boxes, 110,820,488 integer boxes and 21,172 direct calls. The six transcripts and exact escape lists matched. I did not perform a second run of all 55 searches or all prior minimality searches. For the complete batch set I checked the accounting and read the shared, scalar and packed algorithms. The complete [ledger](../Greedy-Bh/tenth/cost/coverage.txt) sums to 107,635,939 shared boxes, 3,740,733,488 integer boxes, 422,401 singleton tests and 1,300 escapes.

For an independent point test I used the original weights and each proposed point, with a different recurrence. At residual $s$, current weight $a$ and next lower weight $b$, I took all integer $k$ from $\max(-n,\lceil(s-pb)/a\rceil)$ through $\min(p,\lfloor(s+nb)/a\rfloor)$. I then charged $\max(k,0)$ and $\max(-k,0)$ to the two budgets before testing the residual against the smaller weights. This checked all 17,030 proposed offsets and all 1,300 escapes, including exclusion of multiplicity one and verification of the proposed cost. I separately checked both three-copy points at multiplicities one, two and three. The point proposals use the supplied weights and offset construction, while my signed feasibility test does not use the authors' signed recursion.

## Collision criterion and small orders

A collision among distinct multisets must have unequal counts of the new integer $x$. Otherwise, after cancelling $x$, padding by zero would violate the previous $B_h$ property. Place the extra $m$ copies on the right. The signed vector of old positive weights has dot product $mx$, positive budget $h$ and negative budget $h-m$. Conversely split the signs, add the $m$ copies and pad both sides with zeros. This also proves the upper test cutoff $mx\le h\gamma_9$. The restriction to positive old weights loses no information.

I built each old sumset $A_j$ by shifting integer bitsets by zero and the previous weights. Testing $mx\in A_h-A_{h-m}$ throughout the gap and at the proposed endpoint gave the following counts. In every row the only unhit point of the extended interval was the accepted endpoint.

| $h$ | Ninth | Tenth | Cost 1 | Cost 2 | Cost 3 |
|---:|---:|---:|---:|---:|---:|
| 1 | 9 | 10 | 0 | 0 | 0 |
| 2 | 80 | 96 | 15 | 0 | 0 |
| 3 | 572 | 744 | 171 | 0 | 0 |
| 4 | 2,603 | 4,967 | 2,363 | 0 | 0 |
| 5 | 12,905 | 27,316 | 14,408 | 1 | 1 |

The calculator's zero at order 1 represents an empty gap. The order contributes to none of the three positive-cost counts. At order 5 the only cost-three point is 21,506. At order 21 the search's first escape, 3,041,326,314, costs two, while 3,048,576,791 costs three. The priority of the explicit triple orders in the ledger is essential. Uniqueness of the two three-copy skips uses the [prefix result](../Greedy-Bh/tenth/README.md), the [finite proof](../Greedy-Bh/tenth/finite/proof.pdf) and the [uniform tail](../Greedy-Bh/tenth/tail/proof.pdf).

## One-copy upper bounds

The partition is disjoint and exhaustive. There are 3,338 inherited one-copy orders, 17,030 direct lower witnesses outside the five residue classes, and 2,954 new search orders. Of the latter, 1,654 have no escape. This gives $3338+1654=4992$ orders of cost one, $17030+1300-2=18328$ of cost two and two of cost three. A failed offset proposal never establishes an upper bound.

I checked the specific use of [the earlier verifier](../Greedy-Bh/tenth/finite/verify.cpp). In mode 0 with label 1 its shift loop ends at $m=1$. All contact shifts also use $m=1$, with only the primary translation on that label. The contact test implies the nine inequalities for the same digits whenever no one-copy collision occurs. The earlier weighted lower bound excludes any such survivor below the fixed target. A fixed-mode singleton must pass a fixed rule or the checker fails. Thus the prior batches 5 through 8 genuinely supply one-copy upper bounds. Their row counts are 284, 500, 666 and 1,888. For the infinite tail the prior theorem supplies both coverage and explicit witnesses escaping one copy on every other class. The [ninth-gap theorem](../Greedy-Bh/ninth/finite/README.md) supplies its own cost rule from 359.

For the [new search](../Greedy-Bh/tenth/cost/cover.cpp) the descending Euclidean digits cover every gap candidate. Every accepted shift satisfies the checked kernel identity. The top coefficient stays nonnegative because $q\ge1$ and its offset is at least $-1$. The positive cost is monotone in $q$, which justifies using the upper bound and reusing a learned shift on smaller positive top digits. Discarding a trial rule cannot certify coverage on its own. The corner test on the eighth digit can remove only the maximal $q$ when it already puts the candidate above the endpoint.

The joint budget adjustment uses the masks where the relevant corner sign holds for every row. Summing the same row's shifts before the minimum preserves the excess bound. An ordinary cut uses the common outer envelope, whereas a tightened cut needs the lower guarantee on that coordinate's actual contribution. Both tests keep the real endpoint. On integer descent a saving of $t$ suffices, so retaining distance at most $t-1$ is correct. Real splits overlap on the cutting plane and the integer descendants include the endpoints via the correct ceiling and floor. If a singleton lacks a reusable shift, every remaining eligible top digit is tested until an escape is found. The guarded 16-bit additions are bounded by 26,600 and the horizontal sums use 32-bit lanes. Signed division slack at singletons preserves all possible coefficients even for negative residuals.

## Period, onset and density

I reconstructed all 1,207 corrections from the witness lists, inherited covers and recorded search outcomes and compared every entry with [changes.txt](../Greedy-Bh/tenth/cost/changes.txt). I checked all 23,323 finite cumulative counts against the calculator. The count adjustment for cost one is $1156-49-2=1105$ once all corrections apply. The five classes have cyclic gaps $4,6,4,6,10$. The unique longest gap rules out any translating symmetry other than zero modulo 30. Hence the least eventual period is 30 and the densities are $1/6,5/6,0$. Order 4,123 is off the five classes and costs one. Its translate at 4,153 costs two. Iterating any hypothetical period from 4,123 would eventually give the wrong tail value. The same boundary disagrees with the ninth cost, so permanent agreement starts sharply at 4,124.

I compared neighboring tenth values directly through step 23,323. There are 683 sign exceptions, last at 11,394, which increases despite the eventual decrease rule. I tested the repeating joint word against every proper divisor of 36,000. The least period is 36,000, with 6,000 increasing one-to-two steps, 6,000 decreasing two-to-one steps and 23,984 increasing and 16 decreasing two-to-two steps. The conditional share is $6000/6016=375/376$. The sign discrepancy at 11,394 proves the stated sharp joint onset.

No blocking issue remains. The new finite and inherited searches are computational proof proposals. The review gives exact point checks and selected independent replays, without formal verification or a priority assessment.
