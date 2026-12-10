# The one-fixed reversing case at (12,10)

For $g=\sigma R$, a one-fixed solution consists of four two-element orbits and a common fixed word. Use the same 4096 full fixed words and the list of internally compatible exchanged pairs used for the five- and three-fixed proofs. Build the orbit compatibility graph by retaining both cross Hamming distances and both cross edit distances equal to ten. The centralizer of $\sigma$ permutes this graph. For each orbit vertex in the lexicographically smallest representative of its centralizer orbit, build the sorted list of all its compatible neighbors. For any other vertex the neighbor list is obtained by transporting its representative's list.

Order orbit vertices by their oriented pair of left half-word indices. The least vertex $a$ in a putative four-orbit clique may be required to be the least centralizer image of that vertex. Enumerate $b>a$ among its neighbors, then $c,d>b$ from the common neighbor set of $a,b$, requiring $c<d$ and that $c,d$ be adjacent. Prune as soon as the retained orbits have no common fixed neighbor. The fourth-orbit test keeps only vertices participating in a four-clique, then tests whether at least one compatible fixed word remains. This proves completeness without assuming symmetry beyond $g$.

Independent of the earlier fixed-first three-, five- and seven-fixed tests, the companion full verifier can also test every other fixed count by enumerating orbit cliques first and then testing for fixed cliques of sizes $7,5,3,1$ in the common fixed neighborhood. The nine-fixed case reduces to the known $E_4(6,5)=8$, with a separate small exhaustive check available.

| Involution | Orbits | Canonical orbit vertices | Final four-orbit cliques tested* | Compatible fixed extensions |
|---|---:|---:|---:|---:|
| Identity | 449,700 | 18,750 | 21 | 0 |
| One transposition | 483,944 | 121,013 | 52 | 0 |
| Two transpositions | 523,284 | 65,425 | 14 | 0 |

* Counts after requiring a common fixed neighbor for the first three vertices; they are traversal counts, not numbers modulo isomorphism. With the preceding [three-fixed](plotkin-boundary-three-fixed-809.md), [five-fixed](plotkin-boundary-five-fixed-807.md), and [seven-/nine-fixed](plotkin-boundary-rigidity-806.md) exclusions, every possible involution fails. A hypothetical code must therefore have 48 distinct images under the action of all 24 global permutations and optional reversal; existence remains open.

Build `one.cpp` with `g++ -O3 -std=c++17 -fopenmp one.cpp -o one`; run `OMP_NUM_THREADS=2 ./one 0`, and similarly for 1,2.

[Checker](one.cpp) · [Replay](one-fixed-809.out).
