# Rank 16: bridge reduction and the short-chain certificate

The extremal signature at cycle rank 16 is at least 8 by [the Paone–Paone construction](https://doi.org/10.5281/zenodo.21706797). This note gives the matching upper bound for the classes below. It does **not** determine the unrestricted maximum.

Let \(C\) be a cubic expansion of the branch kernel of a finite connected simple root graph. Write \(O\) for the number of ordinary degree-three vertices in the simple unit compression of a loop-only expansion: delete loop leaves and contract each double pair to a single unit. Each port that supported a deleted loop leaf is likewise a unit. As in the [rank-15 proof](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/exact-rank-fifteen.md), the cycle rank \(c\) satisfies \(c-1=O/2+R\), where \(R\) is the total number of units, and the unit graph has order \(c-1+O/2\). Suppressing its units leaves a bridgeless cubic seed when \(O>0\); a chain length is the number of units on one seed edge. An acyclic matching of seven edges in the unit graph lifts to an acyclic qualifying matching in \(C\) and gives \(s(L(G))\le16-1-7=8\).

## Any non-loop bridge is already covered

An even/even bridge split has ranks \((2,14),(4,12),(6,10),(8,8)\). The [separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) applies with the exact smaller-rank maxima and gives 8. This is true also for a synthetic bridge in an expansion, by reverting the split to a one-vertex separation.

Suppose instead every bridge splits odd/odd and there is a non-loop bridge. Remove all bridges. For any resulting block, let \(p\) be the block rank and \(t\) its incident bridge count. Exactly as in the [unrestricted rank-14 proof](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/exact-rank-fourteen.md), \(p+t\) is even; it is at most \(16-2=14\) because the incident branch toward the opposite side of a fixed non-loop bridge contains at least three cycles. The other branches each have at least one. A rank-zero block would be an isolated vertex with three incident bridges and would violate parity. Completing the block ports with loop leaves gives a cubic graph of even rank \(r=p+t\). A singleton loop block has \(r=2\) and needs no matching edge. For \(r\le12\), the previously verified block-matching table gives \((r-2)/2\) matching edges in each completed block; for \(r=14\), the [loop-only result at rank 14](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/rank14-loop-only.md) gives six. These matchings use no artificial loop leaves. Combining them across the bridge tree induces no cycle, because bridge edges cannot belong to any cycle of the selected subgraph. The matching size is at least
\[
\sum_B (p_B+t_B-2)/2=(16+2(b-1)-2b)/2=7.
\]
If \(C\) has no bridges, the only block has \(t=0\); the preceding non-loop-bridge argument is not applied, and the loop-only analysis below covers this case. Thus the only remaining expansions have exclusively loop-leaf bridges, including the bridgeless case.

## Loop-only expansions: deleting two units

For \(O=0\), the unit graph is a cycle of length 15 and contains a seven-edge acyclic matching. For \(O\ge20\), it has order at least 25 and the [Fürst–Rautenbach matching bound](https://arxiv.org/abs/1710.10076) gives seven directly.

For any other \(O\), suppose some chain can be shortened by two units without creating two zero-length members of a parallel bundle. The resulting unit graph is precisely one of rank 14 in the previous loop-only matching result, and so has an acyclic matching of size six. In any simple graph, subdividing a single edge \(uv\) twice increases the attainable acyclic matching size by at least one. If \(uv\) was matched, replace it by the two outer edges of the new three-edge path. Otherwise choose the central edge, preserving the old matching. On the selected endpoints this either subdivides an existing forest edge, adds a pendant path, or adds a separate edge. Thus the restored unit graph has a seven-edge matching.

In particular, if the paired shortening is impossible, every chain has length at most two, and a length-two chain must have a zero-length companion in its parallel bundle. For \(O>2\), a connected cubic seed cannot have any triple edge. For its single-edge bundles each length is at most one, and every doubled bundle has total length at most two, so the total number of units is at most the number \(3O/2\) of seed edges. At \(O=4,6\), this contradicts \(R=15-O/2\). The two-vertex seed is instead a triple edge: at most one chain is zero, and having no removable pair implies the total is at most four, again impossible since \(R=14\).

## Exact short-chain scan

The remaining patterns at \(O=8,10,12\) were all tested with the joint unit-graph matching checker. The generator suppresses to the same canonical cubic seed catalog as before and imposes: at most one zero per parallel bundle; length at most one on single edges; in a doubled bundle its sorted lengths can only be \((0,1),(0,2),(1,1)\). Chain lengths are quotiented by the automorphisms of the multiplicity-labeled seed, allowing reversal of any transported chain. Checking the uncolored graph suffices for all choices of which units arose from a double pair or loop port. The incremental matching routine checks that adding an edge never gives two links into the same connected component of the current induced forest; the exact fallback explores all choices if the greedy constructions fail. A fixed stride independently rebuilds the selected induced graph to verify the forest criterion.

| Ordinary seed order | Seeds | Short-chain length orbits | Missing seven-edge matching | Literal audits |
| ---: | ---: | ---: | ---: | ---: |
| 8 | 16 | 172 | 0 | 16 |
| 10 | 66 | 73,545 | 0 | 66 |
| 12 | 365 | 4,924,426 | 0 | 1,360 |

Thus **only loop-only cubic expansions of seed order \(14,16,18\) with the displayed short-chain restriction remain outside this proof**. All other expansions satisfy the conjectured upper bound 8. This is not a claim that any pattern in those three orders is a counterexample.

## Replay

Use the [checker](verify_rank16_short_chains.cpp) and [recorded output](rank16-short-replay.txt).
```sh
g++ -O3 -std=c++17 verify_rank16_short_chains.cpp -o verify_rank16_short_chains
for o in 8 10 12; do ./verify_rank16_short_chains "$o" 16; done
```
The first argument is seed order, the second is the total original cycle rank (16 activates the short-chain filter). For a faster distributed order-twelve replay, use the previously published twelve-seed cache format:
```sh
./verify_rank16_short_chains 12 16 -2 > seed12.txt
./verify_rank16_short_chains 12 16 FIRST LAST 0 seed12.txt
```
Here `FIRST LAST` is an inclusive interval of seed indices from 0 through 364. The complete recorded scan uses each seed once.
