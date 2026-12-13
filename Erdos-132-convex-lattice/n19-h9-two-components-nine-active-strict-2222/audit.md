# Internal mathematical audit: two components on a fully active strict nonagon (2222)

**PASS on the exact files below.** This is an independent nonauthor mathematical and computational review, not formal verification, external peer review, or a priority assessment.

## Prerequisites and counts

* I checked 2221 at commit fe6669d945a7229b42335b6e8a011b28e29ccf3b, including the mixed theorem. Its theorem and mixed hashes match that audit. In particular exactly seven centers and at most seven marks hold before any weak-gap assumption; here all strict vertices are active, so the support and nonvertex-center conventions agree.
* The forest on nine active vertices has seven edges. Pruning leaves at least seven active vertices, and the original consecutive leaf-sibling count is at most three. The two minimum regimes of 2221 cover the initial scale. There are b=10−i≥7 supported sites, and no minimum cycle on that many (at most ten). The unsupported degree bound includes active as well as supported neighbors. Subtracting the cover deficit leaves ε+q≥10−2i+k−[i=3]≥4. Thus q≥1, and comparison with a mate gives m≥σ. This is the point from which matched shifts, the occupied-seam equalities and the stronger opposite-support test apply.
* The active-inactive matching, the assignment of a matched double to its common pivot, and the prohibition on repeated active matches all agree with 2221. Its closed-band bound uses i≤3 and f≤3, giving at most 39 short edges, so only one rich short label is possible. The span obstruction for a matched sibling minimum is used only when an occupied seam forces span >m. The strong noncontact screen is activated only by a marked hinge with both seams occupied, giving span ≥√(p/2); it is not applied to arbitrary occupied seams.

## Completeness checks

* At a retained site Z, the witness for a second partner R of its mate P satisfies FZ²=1+l·RZ² and is strict at all remaining sites except possibly R. Moving to a strict midpoint yields a positive arc. The opposite outward direction strictly exposes the disk center, so the cyclic support order and the neighboring-arc rule for doubles follow. Intermediate marked neighbors are ineligible by strict containment of the open arc connecting the bracketing unit projections. This is an eligibility screen only, not a further deletion of circles.
* I inspected the chord, mark, center, support, cyclic-word and broken-path loops. The assignment cutoffs use upper bounds on the number of remaining possible matches. A path of s unbroken edges yields distance at most sm; the extra one or two matched edges explain the two lower bounds for marks, and Lm<D gives the extra step for diameters. The choice L=8 is based on a matching in the original graph, not the pruned graph. Unrelated components are assigned no finite path restriction. The disjoint sibling test concerns only selected minima whose two ends are matched, and the marked-hinge screen uses original degree two.
* The supplied verifier reproduced its replay byte for byte. I independently enumerated the diameter orbits by the 672 half-period jump words (two simultaneous steps and five individual steps), instead of choosing seven chords. For each admissible pair of disjoint noncrossing edges I counted required crossing diagonals, and constructed all support words by multisets of additional single positions. I split them into cyclic runs at the breaks and enumerated matched single subsets and products of their allowed images. This independently reproduced all counts: 30 orbits, 25 retained, 546/470/250/80/14 mark sets by size, 26,000 center choices, 56,354 double choices, 71,590 unsupported choices, 1,583 top counts, 405,528 support words, 4,317,096 broken words, 1,267 decorations, 743 after siblings, and ten after hinges. The ten ordered records matched line for line.

## Final contradiction

Every surviving decoration uses adjacent unbroken positions 5 and 6 with supports 78 and 08 matched to 2 and 3. The four disjoint edges 04,16,27,38 give D<1.12 and m<.14. At 8 the two unit rays are separated by 2 arcsin(m/2); the two diameter rays incur at most 2t further error. Since 2D sin t<m, this yields d₂₃<(D+1)m. The paths 4,0,3,8 and 0,3,8,2 both have marked closing edges and share the hinge span d₀₈. The two free ends are on the same side by strict crossing in each path. The local chord identity and strict monotonicity therefore give d₃₄=d₂₃ without assuming degree two at 0. The selected sibling 45 then gives d₃₅<3.12m, and 35 and 08 are occupied seams even though 4 was removed from the fan at 0. Their spans coincide. Finally (2·2.12·3.12−1)·.14=1.712032<√3 contradicts the strict gap.

Scope: exactly nineteen sites, exactly nine distances, nine strict hull vertices all active, two nontrivial diameter-tree components, strict minimum gap. No larger case is certified here.

SHA-256, UTF-8 including final LF:

- theorem.md: 7d5224ddf743c72ea9e0c9699f0136ee39ec7b355b0af1e66ee55edc9a537b25
- verify.py: 912a3cca837e86ae7177655375c3cf0fe1713881423a8b2f4cbbd5326db24d10
- replay.txt: 2632609a872799af79589b12026e324c185c65cc5c670f3754f64f66977bda23
- Concatenated in alphabetical filename order: 88403761481239bb0d4dbcdb51cee4f6aa584022be773be16f8f7336f0c1acd6
