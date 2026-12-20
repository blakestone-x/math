# Square-order cycle forests can require almost every vertex to be revealed

**Theorem.** Let \(t\ge4\) and \(n=t^2\). Among finite disjoint unions of simple cycles on \(n\) vertices with ordinary burning time \(t\), the maximum least persistent reveal width attaining time \(t\) is
\[
                     n-2t+2.
\]
This is exact under both [persistent reveal rules](../sharp-burning-scales-4149/theorem.md): either all newly revealed vertices fill slots, or only newly revealed unburned vertices do.

For a second exact result, if \(t\) is a multiple of four, start with \(t/2\) cycles all of length \(2t\), whose least widths are of order \(t\) by [4168](../dense-equal-cycles-4168/theorem.md). Change half the lengths to \(2t-2\) and the other half to \(2t+2\). Ordinary burning time stays \(t\), and the least width becomes \(n/2-t/2+1\) under either rule. Thus a change of two vertices per component can turn square-root width into linear width in the total number of vertices.

## Largest tile and exact worst case

A source lit with \(j-1\) rounds left has final capacity at most \(2j-1\). The sum of these capacities for \(j=1,\dots,t\) is exactly \(n\). Thus achieving time \(t\) requires every round's full capacity, without overlaps or omissions. It induces an exact partition of the lengths \(1,3,\dots,2t-1\) into groups summing to the cycle orders. Conversely, for any such partition, cyclically tile each component by its group's lengths and ignite each tile's midpoint in its prescribed round. Its eventual ball is exactly the tile, and earlier fire in another tile never burns that midpoint. This also works for a tile that is an entire odd cycle.

Let \(S\) be the total order of the cycles that can receive the largest tile \(2t-1\) in some such partition. The possible first ignition vertices are exactly the vertices of these cycles, since tilings can rotate freely. In both reveal rules, a width \(k\le n-S\) lets the adversary fill the first disclosure entirely outside these cycles, so time \(t\) is impossible. For
\[
 k\ge\max\{n-S+1,\lceil n/2\rceil\},
\]
there is a valid first ignition on every initial disclosure. Choose one and fix a compatible rotated tiling. By the second disclosure all remaining unburned vertices have been revealed: with two full disclosures there are \(2k\ge n\) distinct revealed vertices, and a short disclosure reveals every remaining eligible vertex. Then use the fixed tiling. This proves the general bounds and gives the exact width \(n-S+1\) whenever \(n-S+1\ge\lceil n/2\rceil\).

Every \(t\)-burnable cycle forest has \(S\ge2t-1\), and \(n-2t+2\ge\lceil n/2\rceil\). For equality take \(C_4\) and the cycles of sizes \(5,7,\dots,2t-1\), each once. Their total order is \(t^2\). Tile \(C_4\) by \(1+3\) and every other cycle by its own length. Only \(C_{2t-1}\) can receive the largest tile, so \(S=2t-1\).

## Exact instability and a single large-cycle variant

When \(4\mid t\), pair odd indices \(j\) with \(t-j\) and even indices \(j\) with \(t+2-j\). These are fixed-point-free involutions within their respective parity classes, giving \(t/4\) pairs of each parity and exact component tile sums \(2t-2\) and \(2t+2\), respectively. The first index \(t\) belongs to a long pair and the second index \(t-1\) to a short pair. Let \(A=t(t-1)/2\) be the total short-cycle order and \(B=t(t+1)/2\) the total long-cycle order. For \(k\le A\) the adversary forces the first source into a short cycle, losing at least one vertex from its capacity, or forces an omission.

At \(k=A+1\), select any revealed vertex in a long cycle in round one. If the second disclosure is full, \(2k>B\) forces a revealed vertex in a short cycle, untouched by the first fire; select it. If any disclosure in rounds two and three is short, all still unburned vertices are known and one may finish the tiling from that same round. Otherwise by round three there are \(3k\ge n\) disclosures, also giving full information. Assign the pair of index \(t\) to the used long cycle, the pair of index \(t-1\) to the used short cycle if it has already been selected, and the remaining pairs arbitrarily among cycles of the right length. Rotate each used cycle's paired layout to respect its chosen centre. This yields exactly \(A+1\) for both rules.

For every even \(t\ge6\), another family has \(t/2-1\) cycles of length \(2t-2\) and one of length \(3t-2\), with the same order \(n\). Pair \(j,t-j\) for \(1\le j<t/2\) into the short cycles and put the remaining pair \(t/2,t\) in the long cycle. Only the long cycle can receive the first tile, so \(S=3t-2\). Since \(n-3t+3\ge\lceil n/2\rceil\), the exact width is \(n-3t+3\) in both rules. In this case the required fraction of vertices per reveal tends to one.

## Status

The result concerns square-order forests of cycles with ordinary time \(t\) and persistent reveals, not all graphs or fresh-menu-only play. [Bonato, Marbach, Marcoux and Mishura](https://arxiv.org/abs/2505.10727) introduced liminal burning. Their general disconnected examples involving cliques do not give this cycle-forest extremum. Targeted searches found no identical theorem; no priority claim is made. An independent internal audit reconstructed both exact perturbation examples, the two-round disclosure argument, and the sharp extremal construction. The proof is analytic; a finite arithmetic replay was an optional check, not a proof dependency. No external peer review.

**Nonsquare extension.** The [companion proof](nonsquare.md) determines the exact worst-case width at every nonsquare order with \(\lceil\sqrt n\rceil\ge6\).
