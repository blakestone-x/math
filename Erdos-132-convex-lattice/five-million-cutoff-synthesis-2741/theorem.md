# Two rare distances at five million points

**Theorem.** For every integer \(n\ge5{,}000{,}000\), any set \(P\) of \(n\) distinct points in the Euclidean plane has two different positive distances each realized on at least one and at most \(n\) unordered pairs.

This replaces the earlier [ten-million sufficient threshold](https://github.com/blakestone-x/math/blob/f42d7b8add31540fd93628a62adc4009fa30bf80/Erdos-132-convex-lattice/ten-million-cutoff-synthesis-2731/theorem.md). It is not the full all-orders Erdős–Pach assertion and is not a theorem about a growing number of rare distances. For that last question, compare [Dwij Mehta's qualitative divergence preprint](https://aixiv.online/abs/2612.02370), which does not give a numerical threshold, and [Cinna Davis's power-rate write-up](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). No priority or external peer-review claim is made.

## Proof

A diametral pair is the unique pair of supporting extrema in the direction of its segment: projecting a third point onto or beyond the same extreme supporting line would put it at distance greater than the diameter from the opposite end. For a noncollinear set the unordered pair of supporting extrema changes only at hull-edge normal events as the direction runs over a half-turn. The number of distinct events on this period is at most the number of hull edges, so there are at most that many diametral pairs. Each diametral pair is uniquely exposed on an open arc of directions and the statement counts the open intervals on one circle of directions modulo a half-turn. For a collinear set there is just one diametral pair. In particular the diameter is rare, with at most \(n\) occurrences.

Assume the theorem fails. Since more than three distinct planar points cannot be equidistant, at least two positive distances occur. Every distance except the diameter consequently occurs at least \(n+1\) times. Writing \(L\) for the number of realized positive distances, we have
\[
             (L-1)(n+1)+1\le\binom n2,\qquad L\le n/2.
\]
The second-largest distance, in particular, occurs more than \(n\) times.

Let \(U\) be the sites incident to a pair realizing either of the two largest distances, \(g=|U|/n\), and \(H\) the maximum number of sites of \(U\) on a circle of positive radius. The [support-sensitive seed][seed] on the original set says \(g>2/3\) and
\[
       H/n>\min\{.024,\ .009+.1125(g-2/3)\}.
\]
This lower envelope is nondecreasing in \(g\). The [density-dependent terminal][terminal], for the same original \(n,P,U,H\), then applies on each interval as follows, with exact terminating decimals:

| Original supported fraction \(g\) | Seed guarantees \(H/n>\) | Terminal requires \(H/n\ge\) |
|---|---:|---:|
| \((2/3,.68)\) | .009 | .009 |
| \([.68,.70)\) | .0105 | .010 |
| \([.70,.72)\) | .01275 | .012 |
| \([.72,1]\) | .015 | .015 |

In particular, all endpoint cases meet the requirements, and the intervals exhaust \(g>2/3\). The terminal supplies two distinct realized distances with multiplicity at most \(n\), a contradiction. \(\square\)

## Proof inputs

- Seed theorem SHA-256: `bf2afaccc38f74ffac6e701ae857b9e492e2422be699fe6cb02ff56c00db95d2`.
- Terminal theorem SHA-256: `21f4905f13d462953c015e0edf4db2538c80ab174c13174e41b5fdd081857a50`.

The proof inputs have their own independent internal audits, full proofs and replay instructions. The synthesis is the displayed analytic implication, not an enumeration of point sets.

[seed]: https://github.com/blakestone-x/math/blob/96cc9d76f148c3814f133dfb4e3114b77be044d7/Erdos-132-convex-lattice/support-sensitive-seed-2736/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
