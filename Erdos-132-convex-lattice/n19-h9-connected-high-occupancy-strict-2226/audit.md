# Internal audit: high occupancy on a connected strict-gap nonagon (2226)

**PASS on the exact three files below.** I independently reviewed this extension, having previously audited the distinct input 2218. This is internal mathematical and computational review, not external peer review, formal verification or a priority claim.

## Scope and contacts

The assumptions are all essential to this review: nineteen sites, nine lengths, nine strict hull vertices, one nontrivial diameter component which is a tree, a counterexample to the two-rare-length assertion and strict gap m<w in second-distance units. The conclusion is at most five nonvertex doubles and at most two unsupported nonvertices, not an exclusion of all such trees.

I checked the relevant published statements in 2218, 1421, 1319, 1867, 1964, 2106 and the local claim of 1838. The palette, scale, unique short distance and occupied turn identity apply at original ranks, not to a smaller example. In particular 1838 explicitly permits extra diameters, including a tested diagonal itself, and requires three actual doubles with precisely the indicated contacts among six letters. The ten nonvertices are mutually low, are all within one of those letters and supply the needed witnesses. In the triple reading the second tested diagonal is a diameter; equality of the two retained hinge lengths, not the test on that diagonal, gives the second low chord. The two ordinary readings exclude the actual ordinary legs, and the reversed terminal reading excludes the retained terminal hinge. I checked all these readings in both directions against the cyclic order, including wrap.

Deleting fan intermediates leaves the ordinary jumps intact. Only the first and last subturns next to a change of pivot can participate in actual unlike-step marks. Thus each split changes only the incident hinge candidates; one cannot count a retained low chord as an automatic loss when its candidate changes. An inactive strict vertex with two active unit supports must use an ordinary gap by the original jump word. The two ordinary transitions already occupied in the indicated rows leave no room for it: the opposite unit intersection is not an additional transition. Hence the four- versus five-active-mark thresholds used here are justified.

## Palette checks

* For equal turns I recovered the two-, three- and four-step chords by a single planar rotation. The projected chords are tq and the square root of m²+tq². In a four-run the two difference-four chords cannot both be ordinary-leg marks. The seven displayed lengths all occur and are strictly ordered, using the split at π/7 for z<tL. If W<L, the only remaining positions for the ordered B(W),W above z are tL,B(L), giving a strict positive squared discrepancy (1+t)m². If W=L, the adjoining turn bound gives D<1.16 and forces the first two low levels to have ratio greater than two.
* In a central split the unaffected turns on both sides equal λ, so strict monotonicity forces two equal half-turns. The extra chord joins a leaf to a nonleaf sharing its mate, so 2106 gives q>w. I checked the identity for p/D² and the two bounds on v=m/D by substitution in 2cv−v²; the lower comparison uses 2c²<1+c. The two successive bounds on y² imply B(L)>z and tD>B(L), while t<1−y² makes tD<L. The eight lengths in (5) are actual and distinct.
* For alternating turns the two-step rotation has angle λ+ρ. The selected even sites lie on the radius determined by the ρ chord. The diameter identity puts each pivot radially opposite the midpoint of its mates. The outside-turn condition or the full nine-letter word gives 6δ<π. The three-step odd or even chord bounds force δ<π/7. The inequality mA<q² reduces to q>m sin δ by sine subtraction. This makes the seven displayed lengths strict. The eighth is low by the difference-four exclusion in the first case or the ordinary-leg exclusion in the second; no ordering of the two turns is needed in that second case.

## Independent finite check

The supplied checker replayed byte for byte. Separately I generated edge subsets of the cyclic gaps, recovered the used centers, and tested the necessary six-letter readings directly by all cyclic rotations and reversals of six-subsets. I obtained the same 41 oriented words, 22 four-runs and seven residual types up to reversal. For the remaining words I expanded all 93 distributions of split leaves, counting the word and active count as part of each distribution. With both ordinary bits and one bit per actual hinge, 2,062 masks meet the active-count floor before the low-chord tests. Only 33 survive the stated ordinary and unchanged-hinge exclusions. Four are central splits, two contradict strict shortening at an otherwise equal marked pair, twenty force the seven-letter alternating test and seven force its nine-letter form. This permits both ordinary marks in the one-ordinary selection row. I also checked the decimal guards by rational arithmetic with alternating Taylor bounds. These are checks of necessary conditions, not assertions of geometric realizability.

SHA-256, UTF-8 including final LF:

- theorem.md: 4b47a1660034b7f0e4bff5198a95a7f9de24ecec065c0d0582b19b1398a52423
- verify.py: 6fcaa6d58e79fa4af37459f7a79fb74ffe84a0ea85db9bdb6e5afe7838d1ece5
- replay.txt: 5531095d333cf227cbe5e5701ab0165eea787c1636e1498be9b8fb1ebf30990e
- Concatenated in alphabetical filename order: 342fd6d398529ff58cfadbba28edf938021bf964c71183f163340195f6ac14ac
