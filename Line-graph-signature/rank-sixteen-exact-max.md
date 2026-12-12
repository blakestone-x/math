# The exact maximum line-graph signature at cyclomatic number 16

**Theorem.** The maximum line-graph adjacency signature of a finite connected simple root graph of cyclomatic number 16 is 8. The proof combines analytic reductions, finite exact acyclic-matching certificates, and a known attaining graph. No bound on the order of the original graph is imposed, and the general conjecture remains open. Branch scope can be checked at [the immutable batch-23 commit](https://github.com/blakestone-x/math/tree/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature); the exact lower ranks used are pinned at [the rank-14/rank-15 commit](https://github.com/blakestone-x/math/tree/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature).

## Lower bound, independent of all finite upper checks

The attaining graph is Paone's \(F_7\) with one additional \(C_4\) hung by a bridge. Start with a pentagon; seven times append a new quadrilateral and pentagon, with bridges from the old terminal pentagon to a vertex \(x_0\) of the new quadrilateral and from its adjacent vertex \(x_1\) to the incoming vertex \(y_0\) of the new pentagon. On each subsequent repetition use the neighbor \(y_1\) of the incoming vertex in the previous terminal pentagon. After seven steps, use the same port to attach one more quadrilateral by one bridge.

Each \((C_4,C_5)\) module adds nine vertices, eleven edges, and line-graph inertia \((6,0,5)\), with zero root response; see [Paone's amplifier, Proposition 5.1 and Theorem 6.2](https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/). The last square contributes four vertices, five edges, and line-graph inertia \((2,1,2)\) by the range-compatible rooted block in [Paone and Paone, Theorem 5.3](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/). Thus the connected simple graph has 72 vertices, 87 edges, cyclomatic number 16, and line-graph inertia \((47,1,39)\) in positive/zero/negative order. Its signature is 8. The adjacent `verify_rank16_witness.py` verifies the 87-by-87 inertia directly and exactly with rational congruence, independently of the attachment formulas.

## Exhaustive partition for the upper bound

1. [Forest bound and cubic expansion lemma](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/forest-bounds.md) applies to every finite connected simple root graph of cyclomatic number 16, not simply cubic roots. Original degree-two subdivisions and attached trees, and synthetic cubic-expansion edges, are allowed by that lemma. Seven qualifying acyclic matched edges in a cubic expansion \(C\) suffice for \(s(L(G))\le c-1-7=8\).
2. [Non-loop bridges and short-chain reduction](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-short-chains.md) treats any non-loop bridge. An even/even split uses the sharp smaller ranks at either side of \((2,14),(4,12),(6,10),(8,8)\). For all-odd splits, in each bridge-free block with internal rank \(p\) and \(t\) incident bridges one has \(p+t\) even from branch-rank parity and at most \(14\), since a branch toward the far side of a fixed non-loop bridge has odd rank at least 3. Completing \(t\) ports by loop leaves uses the lower-rank matching result, adding at least \((p+t-2)/2\) edges inside that block. The block-tree count sums to seven, and a cycle cannot use any bridge. A singleton with one loop has \(p+t=2\) and contributes zero. The argument is not applied to a bridgeless kernel.
3. Otherwise every bridge of \(C\), if any, goes to a loop leaf. Delete loop leaves, retain their degree-two ports, and contract each double pair into one degree-two unit. The connected simple bridgeless unit graph \(U\) has \(O\) ordinary vertices of degree three and \(R=15-O/2\) units of degree two, with order \(15+O/2\). Its acyclic matching lifts by using at most one endpoint per double pair and no loop vertices. \(O\) is even. \(O=0\) is the 15-cycle. For \(O\ge20\), apply [Fürst–Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076) (the \(n/4\) bound, **not** the weaker \(m/6\) Theorem 1): \(U\) has order at least 25, so none of the three small exceptional components is present.
4. For \(O>0\), suppress units to a loopless cubic seed and record chain lengths. If two units can be removed along any one chain without creating a double zero-length edge in a parallel bundle, the resulting simple unit graph has rank 14 and a six-edge matching. Restoring two subdivisions gives one extra acyclic matching edge, as established in the short-chain note. Otherwise at \(O=2,4,6\) the chain-length upper bounds contradict the required number of units; \(O=8,10,12\) were fully checked in the short-chain note. \(O=14\) is handled by [ordinary-free-edge smoothing and inverse reconstruction](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-ordinary-fourteen.md).
5. For \(O=16,18\), the [nonsimple and two-edge-cut theorem](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md) closes all remaining nonsimple seeds as well as all simple seeds with a two-edge cut. Thus we need only simple 3-edge-connected cubic seeds with exactly \(R=7,6\) distinct once-subdivided edges, respectively.
6. The [three-port analysis](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-three-port-reduction.md) removes every nontrivial three-edge cut except when it isolates a triangle with no mark on any of its six internal and incident edges. To see that the proof reaches both orders, each nontrivial side has odd size, and one side has size at most 7 or, for an 18-vertex 9+9 split, has at most three internal marked edges. This is precisely the range of the four exact profile checks, and the triangle rerun includes the three exterior links. Distinct triangles do not overlap in a residual seed: a diamond would have a two-edge cut.
7. Each square has no chord and four distinct outside endpoints. A chord would give a two-edge cut; two exterior spokes meeting one outside vertex give a five-vertex side of a three-edge cut or a smaller forbidden cut. Its outside is connected because each outside component must have at least three spokes, and there are only four. Hence the [four-port theorem](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-square-ports.md) removes all markings touching a square internally or occupying two opposite spokes. Three marked spokes always include an opposite pair. These exclusions apply to *every* square.
8. It therefore remains exactly to obtain a witness in the following finite **supersets** of the residual cases, at each ordinary order 16 or 18:
   - seed girth at least five, every marking of weight \(R\);
   - seed girth exactly four, every weight-\(R\) marking with no internal square mark and with no marked pair of opposite square spokes;
   - seed girth exactly three, with no overlapping triangles and every mark excluded from every triangle and its incident edges, in addition to the square rule.
   
   Extra graph types in the checks, such as simple seeds with unnecessary remaining separators, cannot affect coverage. No Hamiltonian, 2-factor, or Gallai–Edmonds theorem is needed in this final implication. The exhaustive exact checks in these supersets yielded:

| Ordinary order | Seed girth at least five | Seed girth exactly four | Seed girth exactly three | Total |
|---:|---:|---:|---:|---:|
| 16 | 16,959,096 | 8,065,450 | 2,887,283 | 27,911,829 |
| 18 | 134,684,550 | 162,387,500 | 88,053,643 | 385,125,693 |
| Total | 151,643,646 | 170,452,950 | 90,940,926 | 413,037,522 |

Every tested mask supplied a seven-edge matching whose endpoints induce a forest. The upper bound follows in all cases enumerated in the partition. The explicit lower bound then gives the sharp value, not just a bound for seeds of order at most 18.

## Replay

Use the adjacent `verify_girth5.cpp` and `verify_small_cycles_o18.cpp` (the latter supports both orders), and which subsets each checks are derived in the companion girth and local-cycle notes. Keep assertions enabled. The source asserts the seed and mark counts, plus all successful witness counts.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_girth5.cpp -o verify_girth5
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_small_cycles_o18.cpp -o verify_small_cycles_o18
for n in 16 18; do
  ./verify_girth5 "$n" 0
  ./verify_small_cycles_o18 "$n" 4
  ./verify_small_cycles_o18 "$n" 3
done
python3 verify_rank16_witness.py
```
