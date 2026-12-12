# Shifted AP4 reflections cannot occur at seventeen points

**Proposition.** In a planar diameter-one set with at most eight distances and a degree-four AP4 diameter star, suppose a true crossing is reflected through an interior anchor ray (not the central bisector). Then the set has at most eight points. In particular, combining this with the [central reflection exclusion](reflected-complete.md) and its [incomplete-palette companion](reflected-incomplete-extension.md), a seventeen-point AP4 true crossing shares at most two anchor distance labels between its two near-to-far lists.

The [shifted phase reduction](ap4-shifted-phases.md) gives 60 real phase rows, counted across assignments. Work in the shifted frame with four anchors at \(-4u,-2u,0,2u\) and \(P=(h,-1/2),Q=(h,1/2)\), where \(u<\pi/24\). The standalone checker recalculates the phase eliminants, isolates all the real possibilities in \(0<t<33/500\), and recovers the possible \(h\) values. It then rotates the reference coordinates by \(u\) so the four anchors have the convenient central coordinates \(-3u,-u,u,3u\); this rotation changes none of the metric tests.

Every exact phase equality is checked in either the rational field of the corresponding irreducible phase factor or that field's quadratic-pair arithmetic used to encode the selected square root for \(h\). Interval inequalities and sign-specific equality resolution follow the [reflected incomplete verifier](reflected-incomplete-extension.md). Exact rational root isolating intervals of width at most \(10^{-42}\) are outwardly rounded to the grid \(2^{-150}\mathbb Z\). The tests retain 26 geometric support descriptions, with repetition allowed; they require the original selected old incidence equations, positive \(h\), radius below one, the specified outer rays, all reference distances at most one, strictly increasing five shared-frame incidences, and noncollinearity of reference triples.

## No moving exception in the finite extension pool

Use the four old squared labels \(S_1,S_2,S_3,1\). Any extra point with at least two old incidences lies at a two-circle intersection; with exactly one old incidence it lies at a line–circle intersection using an equal pair among the remaining six incidences. An extra point with no old incidence either has an equal triple (and is a circumcenter) or has equality pattern \(2+2+2+1\) among the four possible novel values. This last case is reconstructed by intersecting two of the three pair bisectors, unless all three coincide.

The coincident case is impossible **for a shifted reflection**, without any separate axial packet. The common bisector would reflect its three disjoint reference pairs. If it did not contain \(O\), no pair could consist of two unit anchors; then all three nonanchors \(O,P,Q\) must be paired with three anchors, which would reflect the unit segment \(PQ\) to a shorter anchor chord. If it contained \(O\), the center would be the unpaired singleton, the four anchors would pair among themselves by radius, and \(P,Q\) would be paired with one another. The only axis pairing all four anchors is their central short-arc bisector, which is different from the shifted reflection axis of \(P,Q\). These two distinct lines through \(O\) cannot both reflect the same nonzero \(P\) to \(Q\).

The checker exhausts the four finite reconstruction types, rejecting already counted reference points only by exact tests. As in the earlier incomplete verifier, it merges overlapping interval enclosures into disjoint palette groups and considers every eight-slot palette consistent with those groups and the references. Slots can repeat a group, so ambiguity about equality of close values never causes an exclusion. Then the four-anchor identities reconstruct at most one additional point per exact label tuple, and its distances to \(O,P,Q\) are also required to lie in the chosen interval palette. This final count is a bound on points, rather than a count of reconstruction paths.

| Retained support descriptions | Candidate paths passing first palette check | Disjoint groups | Eight-slot choices tested | Extra point cap |
|---:|---:|---:|---:|---:|
| 16 | 0 | — | — | 0 |
| 1 | 18 | 8 | 1 | 1 |
| 9 | 23 | 8 | 8 | 1 |

Thus every valid shifted support allows at most one extra point above its seven reference points. We make no claim that the bound is sharp. Together with the central proof, the three-shared-label structural dichotomy now excludes all AP4 true crossings with at least three shared arc labels in the seventeen-point problem. Neither fewer-shared-label crossings nor the entire AP4 star regime are excluded.

**Replay.** `python ap4-shifted-extension.py | diff -u ap4-shifted-extension-replay.txt -`, Python 3 with SymPy 1.14.
