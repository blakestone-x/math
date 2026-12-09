# No diameter seven-cycle in a 17-point Erdős–Pach counterexample

**Theorem.** Let \(S\) be a planar set of 17 distinct points. If at most one of its distances is realized on at most 17 unordered pairs, then the diameter graph of \(S\) cannot contain a seven-cycle.

The [17-point diameter-cover reduction](README.md) implies that there are exactly eight distances, seven of which occur at least 18 times each; the diameter is the one rare distance and occurs at most ten times. The same result gives diameter vertex-cover number at least four. Its degree-five obstruction and the [degree-four closure](degree-four-closure.md) give maximum diameter degree at most three.

Consider the number \(d\) of distinct turn deficits of a hypothetical diameter seven-cycle. The [offset-maxima lemma](diameter-odd-trunk-offset-maxima.md) gives \(d+2\) as a lower bound on its number of distinct lengths, so \(1\le d\le6\). These six possibilities are exhausted:

| Turn deficits | Exclusion at seventeen points |
| --- | --- |
| One or two | [At most two deficits force a regular heptagon](diameter-odd-trunk-two-deficits.md), and [its diameter-normalized extension has at most 15 points](diameter-regular-seven.md). |
| Three | The [six ranked words](c7-three-deficit-word-reduction.md) split into [three capped by eight points](c7-three-deficit-eight-label-exclusion.md) and [three capped by fourteen under maximum degree three](c7-three-deficit-seven-label-exclusion.md). |
| Four | [Every multiplicity pattern is impossible at seventeen points](c7-four-deficits-closure.md). |
| Five | [The final exact interval and distance-gap certificate](c7-five-deficit-ratio-complete/README.md) excludes all 20 necessary profiles left by the exact prior filters. It uses the 17-point distance frequencies, not the seven core points alone. |
| Six | [The seven core points themselves would already require more than eight distances](c7-six-deficit-complete/README.md). |

This excludes every diameter seven-cycle in the stated residual. It does **not** exclude all seven-cycles in arbitrary eight-distance sets.

For context, the only cyclic cases then remaining have a five- or nine-cycle. Indeed an even diameter cycle is impossible: remove the two endpoints of any of its edges and the remaining even-length vertex path alternates across the edge's supporting line by proper diameter crossings. This divides its other vertices equally on both sides, forcing that edge to connect opposite vertices of the cycle in convex circular order. Each vertex has only one possible opposite vertex, not the required two. A diameter triangle would give a cover of three because any diameter edge disjoint from it would have to cross all three sides properly, which a line cannot do. The diameter multiplicity bound rules out cycles of length greater than ten. The acyclic branch and the five- and nine-cycle branches therefore remain, and this is not a solution of Erdős–Pach #132.
