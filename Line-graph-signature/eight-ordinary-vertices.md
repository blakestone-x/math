# Eight ordinary vertices in bridgeless cubic expansions

The [double-pair obstruction](double-pair-obstruction.md) and [six-vertex extension](double-pair-six-vertex-extension.md) bound the line-graph adjacency signature when a bridgeless cubic expansion has few vertices outside double pairs. Here the same conjectured inequalities are proved with **at most eight ordinary vertices** (vertices outside all double pairs):
\[
s(L(G))\le7\quad(c(G)=14),\qquad
s(L(G))\le8\quad(c(G)=15).
\]
The root graph is finite, connected and simple, with arbitrary subdivisions and pendant trees. This is a restricted theorem, not either unrestricted rank. Counts \(0,2,4,6\) are already covered by the cited proofs; the new certificate is at \(O=8\).

## What the verifier needs to prove

For a cubic expansion \(C\) let \(N=2c-2\). An ordinary vertex is not among either endpoint of any double pair. Choose any equation subset \(E\) of double pairs of \(C\) and remove both endpoints of every pair in \(E\). Let \(h\) be the size of a matching of originally single edges in the remainder whose endpoints induce a forest in the *simple skeleton*. The double-pair lemma gives
\[
s(L(G))+c-1\le N-(|E|+h)
\]
for the corresponding branch of the pin-and-equation relaxation. Thus the target loss is six at both ranks: then \(s(L(G))\le c-7\). Subsets with at least six pairs need no witness. For every \(E\) with \(|E|\le5\) the verifier constructs a witness of size at least \(6-|E|\).

## Seed generation and orbit counting

Contract each double pair to a degree-two unit and then suppress chains of these units. At \(O=8\) the resulting seed is a loopless connected bridgeless cubic multigraph on eight labeled vertices. The number \(D\) of double units before suppression is \(D=c-1-O/2\), hence \(9\) and \(10\) respectively. The checker enumerates all symmetric zero-diagonal integer edge-multiplicity arrays with row sums three. Each candidate is tested for connectivity after deleting every one of its edges, and only a lexicographically minimum labeling is kept from each vertex-permutation class.

This gives **16 seeds**, with an independent count as follows, by the number \(d\) of double pairs internal to the seed itself. These are not the double units of the final kernel.

| \(d\) | Count | Construction |
| ---: | ---: | --- |
| 0 | 5 | The five connected simple cubic graphs of order eight. None has a bridge: each side of a bridge would have odd order and at least five vertices. See [Brinkmann, Goedgebeur and McKay](https://dmtcs.episciences.org/articles/551/download). |
| 1 | 4 | Insert one double unit into a six-vertex seed. The available classes are the edge of \(K_{3,3}\), the two edge orbits of the prism, and one copy of the unique doubled bundle in the one-double seed. There cannot be two remaining doubled bundles when only one unit is reinserted. |
| 2 | 4 | From \(K_4\), insert two units on the same edge, on adjacent edges, or on disjoint edges. From the doubled square, insert one on each of its two doubled bundles. |
| 3 | 2 | Triple-edge seed with lengths \((0,1,2)\) or \((1,1,1)\). |
| 4 | 1 | Doubled four-unit cycle. |

For a fixed seed, assign a nonnegative chain length to each edge with total \(D\), where length denotes the number of double units inserted on that edge. In a parallel bundle at most one length is zero; otherwise the advertised ordinary endpoints would themselves form a double pair in \(C\). Order the lengths in each bundle nondecreasingly, so permutations of parallel copies are immaterial. Every automorphism of the seed's multiplicity array permutes these bundles, preserving multiplicities. The checker enumerates these automorphisms and keeps the lexicographically least chain-length vector in the orbit.

This orbit reduction does not identify any inequivalent loss problem: an isomorphism transports every chain to one of the same length in the target kernel. If it exchanges chain endpoints it reverses the order of its units and of its two ports. Each mask \(E\) is transported by this unit bijection, which preserves \(|E|\), originally single edges, and the induced simple skeleton. Testing all subsets of size at most five in a representative handles every orientation and every mask in its orbit.

## Witness search for one mask

Take every internal surviving single link (one whose two ends belong to double units of a chain). They are disjoint in the original cubic kernel, even when two such links touch the same double unit: they use its different original endpoints. Count these links as the base matching. Their endpoints alone induce a disjoint union of paths. If the target needs more edges, select additional links by depth-first search over ordinary vertices. Each selection is either an available ordinary-to-double terminal link, or a zero-length ordinary-to-ordinary edge using both ordinary vertices. Choose exactly the number needed, and never reuse an ordinary vertex.

For any proposed selection, the only way a cycle can travel between ordinary vertices is through a zero-length edge joining two selected ordinary vertices, or through a positive chain that is complete in the induced skeleton. A positive chain is complete precisely if it contains no deleted unit and its two terminal links were selected. Every incomplete segment is a path that meets the selected ordinary vertices at at most one end. Cycle detection on the resulting ordinary multigraph, with one edge for each such zero-length edge or complete chain, therefore certifies a forest in the full induced skeleton. A single additional matching edge cannot create a cycle: one terminal link selects only one ordinary vertex, and one ordinary-to-ordinary matching edge selects two vertices with a unique zero-length edge and no selected terminal links. These facts justify the shortcuts in the checker.

This construction needs only *sufficient* witnesses. In particular it never declares success from a missing edge or an assumed equality of signatures. One can also keep all internal surviving links without sacrificing the strength of the earlier method: if an earlier witness breaks a complete chain by dropping an internal link, instead unmatch one terminal link of that chain and restore the omitted internal link. This removes an ordinary vertex from the selected set, still breaks connectivity between the two terminals, and preserves the matching size.

## Recorded exact replay

| Rank | Ordinary vertices | Seeds | Chain-length orbits | Masks per orbit | Total masks | Unresolved |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 14 | 8 | 16 | 202,581 | 382 | 77,385,942 | 0 |
| 15 | 8 | 16 | 434,922 | 638 | 277,480,236 | 0 |

The mask count per orbit is \(\sum_{j=0}^5\binom Dj\). Every retained length orbit was tested in full at both ranks and independently replayed. The checker uses integer arithmetic and finite matching/forest tests, not numerical eigenvalues.

```sh
g++ -O3 -std=c++17 verify_eight_ordinary.cpp -o verify_eight_ordinary
./verify_eight_ordinary 8 14
./verify_eight_ordinary 8 15
```

Append a seed index \(0,\ldots,15\) to replay only that seed. The program emits separate orbit and tested-mask totals on each `done` row, plus an aggregate `summary`. The full (O=8) replays check the exact stated totals and fail on an unresolved case. The theorem covers cyclic seeds such as the cube; it is not restricted to instances caught by the bridge/forest bounds. Larger bridgeless kernels and bridged kernels not covered by previous results remain outside this certificate.
