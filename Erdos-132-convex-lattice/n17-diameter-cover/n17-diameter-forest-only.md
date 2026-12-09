# A 17-point Erdős–Pach counterexample must have a diameter forest

**Theorem.** Let \(S\) be a planar set of 17 distinct points. If at most one of its distances occurs on at most 17 unordered pairs, its diameter graph is acyclic.

The [17-point diameter-cover reduction](README.md) gives exactly eight distances; seven nondiameters occur at least 18 times each, and the diameter occurs on at most ten pairs. It also rules out a diameter vertex cover of order three. Every diameter endpoint is strictly extreme, and edges with disjoint endpoints cross properly. These properties rule out even cycles and imply that the vertices of a diameter triangle would cover all diameter edges, as explained in the [seven-cycle synthesis](c7-complete-17-point-exclusion.md). Thus the only possible cycle lengths are five, seven and nine. The five- and seven-cycle cases were already excluded by the [five-cycle proof](c5-complete-17-point-exclusion.md) and [seven-cycle proof](c7-complete-17-point-exclusion.md).

For a diameter nine-cycle the number of distinct positive turn deficits is at most five, by [strict offset maxima](diameter-odd-trunk-offset-maxima.md). The [regular nonagon](nine-circle-regular/README.md), [two-deficit nonregular family](c9-repeated-deficit-generic.md), [three-deficit families](c9-three-deficit-no-singleton/README.md), and [five-deficit family](c9-five-deficit-ratio-terminal/README.md) have been excluded at seventeen points. Exactly four distinct deficits gives six possible sorted multiplicity patterns:

| Multiplicities | Exclusion |
| --- | --- |
| \(6,1,1,1\) | [Nine-point core](c9-four-deficit-six-singletons/README.md) |
| \(5,2,1,1\) | [Nine-point core](c9-four-deficit-five-two-complete/README.md) |
| \(4,3,1,1\) | [Nine-point core](c9-four-deficit-four-three-complete/README.md) |
| \(4,2,2,1\) | At 17 points: [nonpalindromic](c9-four-two-two-nonpalindromic-ratio-terminal/README.md) and [palindromic](c9-four-two-two-palindromic-ratio-terminal/README.md) |
| \(3,3,2,1\) | [At 17 points](c9-four-deficit-three-three-two-ratio-complete/README.md) |
| \(3,2,2,2\) | [Nine-point core](c9-three-two-two-two-complete/README.md) |

This exhausts the cyclic branch. It does not settle the existence of a 17-point counterexample with a diameter forest and is not a solution of Erdős–Pach #132.
