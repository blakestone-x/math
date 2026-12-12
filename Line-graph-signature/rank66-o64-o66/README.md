# Rank 66, ordinary orders 64 and 66: zero reached excess

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six on \(O=64\) or 66 ordinary vertices, with \(R=65-O/2\) distinct links subdivided once. In the zero reached-excess case the decorated graph has an acyclic matching of at least 32 edges. The positive-excess case follows separately by the universal marked-cycle transfer and the [constructive rank-64 theorem](../rank-sixty-four-exact-max.md).

Use the conventions and local ordinary repairs of [rank 64 at O64/O66](../rank64-o64-o66/README.md) and the [rank-60 order-64/66 packet](https://github.com/blakestone-x/math/blob/a6e2bd2de504a3bbfd0fb84a1c2eb1c35ccdcc99/Line-graph-signature/rank60-o64-o66/README.md). In particular, if a marked link outside every ordinary two-cut meets a second marked link, the adjacent-mark surgery and the rank-64 theorem transfer 31 acyclic matching edges and restore one more. In the absence of this surgery all the inherited local mark-packing proofs apply: they only concern which links are in ordinary two-cuts, not the total number of marks.

Choose a maximum matching with the largest number \(t\) of exposed ordinary vertices. Write \(S\) for that independent exposed set. In zero reached excess, deficiency equals \(d=t\) and every subdivision unit is matched. The simple triangle-free matched-pair quotient is \(K-S\) with ordinary–ordinary (OO) matched links contracted. A feedback set in the ordinary graph projects to a quotient feedback set of at most the same cost, with both ends of an OO dimer counted once. An induced quotient forest lifts to an acyclic matching. The quotient has
\[
 h=(O+R-t)/2,\qquad h-32=O/4+1/2-t/2.
\]
The ordinary budget is therefore unchanged. The deficiency parity and \(3d\le R\) (or \(d\le1\) from the empty separator) give nonperfect rows \(t=1,3,5,7,9,11\) at O64 and \(t=2,4,6,8,10\) at O66. The only perfect row is O66.

## Exact nonperfect ledger

The [ledger](zero-ledger.js) exhausts tuples \((o,b,s)\) for the connected components of \(K-S\) with coordinate sums \(O-t,3t,R\). Here \(o,b,s\) count ordinaries, ordinary cut links, and units matched within the component. The ordinary rank is \(r=1+(o-b)/2\), and the quotient order and size are \(n=(o+s)/2\) and \(m=(2o+s-b)/2\). The ordinary cut/mark restrictions and quotient factors are exactly the rank-64 ones, with only the old literal factors through a90 and a91. The ledger next refines by the same Nebeský ordinary cotree estimates, including ordinary block tokens and the proper Kelly–Liu bound. It neither enumerates ordinary graphs nor assigns marks to ordinary graphs.

| O | t | Initial tuples | Before cotree refinement | After cotree refinement |
|---:|---:|---:|---:|---:|
| 64 | 1 | 1 | 1 | 1 |
| 64 | 3 | 12,325 | 670 | 271 |
| 64 | 5 | 272,790 | 1,254 | 205 |
| 64 | 7 | 3,070,402 | 747 | 11 |
| 64 | 9 | 18,948,564 | 29 | 0 |
| 64 | 11 | 72,173,720 | 0 | 0 |
| 66 | 2 | 2,475 | 250 | 167 |
| 66 | 4 | 106,906 | 1,100 | 444 |
| 66 | 6 | 1,694,695 | 1,118 | 179 |
| 66 | 8 | 14,066,330 | 251 | 5 |
| 66 | 10 | 71,104,255 | 5 | 0 |
| **Total** | | **181,452,463** | **5,425** | **1,283** |

Every final numerical deficit is exactly one quotient pair. For 1,271 of these, the sum of the active ordinary feedback caps exceeds \(h-32\) by one, and the following selected repair saves one. The other twelve are the six permutations each of the two O66 t2 allocations
\[
 (14,2,2)+(22,2,12)+(28,2,18),
 \qquad (14,2,4)+(22,2,12)+(28,2,16).
\]
They need two ordinary savings. The independent deep-OO repairs in the full 14- and 22-two-shores give both.

**Direct and generic repairs.** A fully retained 14-, 18-, 22-, or 26-two-shore, or a 15- or 19-three-shore, is deep-eligible: when its half-rounded rank cap is active, the proved rank-60/rank-64 deep-dimer repair saves one projected pair. The 26-two-shore repair applies without a prescribed unit count by the rank-64 mark-packing argument. The 19-three-shore repair is also independent of the unit count.

Without a whole eligible component, select a component with active cotree cap. If its actual cotree deficiency is below the estimated bound, parity gives the one required saving. Otherwise use one of the exact listed profiles for a minimum-part maximizing Nebeský partition. As in rank 64, its parts are odd and individually upper-embeddable (a profitable local refinement would improve the global maximum), and its macro graph is simple and connected. Every generic selected profile either is a tree with a deep-eligible part or is a unicycle with fewer than three ineligible parts. Eligibility here means one can prescribe a port at that part within its cap (a six-ring, 12-four-shore, or 14/18/22-two-shore) and save in a distinct deep-eligible part. Thus some eligible part lies on the simple macro cycle. Deleting its cut owner breaks the cycle and the distinct deep repair saves one; the remaining forest connections glue without cycles. The source logs the 68 selected ordinary cotree profile lists as well as the chosen repair for every numerical residual.

**Portable special repairs.** The four rows using a non-generic profile are the single \((63,3,33)\) at O64 t1, the single \((64,6,32)\) at O66 t2, and the two O66 t2 splits
\[
 (52,2,22)+(12,4,10),\qquad (52,2,24)+(12,4,8).
\]
For the two single components, the complete rank-60 ordinary macro arguments never use the number of retained units. In the 52+12 splits the 12-four-shore costs at most three, independently of its unit count. For the 52-two-shore, all old macro repairs carry as at rank 64: the only profile originally using a retained-unit hypothesis was the two 26-two-shores, and their unrestricted deep repair now removes it. Thus all four rows have the required saving.

## Order 66 perfect matching

There are 49 pairs and permitted loss seventeen. The possible maximizing ordinary partitions and all prescribed-port/deep-dimer choices in the [rank-60 perfect-matching proof](https://github.com/blakestone-x/math/blob/a6e2bd2de504a3bbfd0fb84a1c2eb1c35ccdcc99/Line-graph-signature/rank60-o64-o66/README.md#o66-perfect-matching) depend only on the ordinary graph and the local mark packing after the adjacent-transfer exclusion. Its three-, four- and five-part repairs therefore apply unchanged and give loss at most seventeen. Hence at least 32 pairs survive, as required.

**Replay.** Run `node zero-ledger.js | diff -u <(cat zero-replay-{1,2,3}.txt) -` in Bash. The ordered receipt chunks are [part 1](zero-replay-1.txt), [part 2](zero-replay-2.txt), and [part 3](zero-replay-3.txt). The source asserts the recomputed row table and four deterministic section fingerprints. Comparing stdout with the replay checks each selected repair, cotree profile, and strategy record exactly.
