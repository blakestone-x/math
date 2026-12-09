# Degree-four configurations: finite extension pools from crossing supports

This is a reduction for the 17-point case of [Erdős–Pach problem 132](https://www.erdosproblems.com/132), not a proof of that case. The preceding [degree-five exclusion](diameter-degree-five.md) leaves maximum diameter degree at most four. Here we analyze the case of equality.

For a degree-four diameter vertex, choose its four short-arc neighbors and the endpoints of a true crossing diameter. The resulting seven-point support, including the vertex itself, is in strict convex position. The [structural note](diameter-degree-four-structure.md) proves the existence of this support, classifies fourteen angular regimes up to reflection, and gives the possible odd-cycle trunks when the diameter has multiplicity at most ten.

Fix the support. Classifying incidences to the seven reference points gives a finite necessary pool for all additional points without prescribing the novel distance values. The only apparent moving locus was an axis in the equal-angle-gap case (four anchors in an arithmetic progression). The [exact axial check](diameter-degree-four-ap4-axis.md) eliminates that locus. The maximum numbers of generated positions, before distance and multiplicity filtering, are 1,652, 2,135, 576 and 588 for 3, 4, 5 and 6 distinct anchor chord lengths, respectively. The bounds count constructions and may count the same point multiple times.

The [structural replay](diameter-degree-four-structure-replay.txt) checks the combinatorial pattern counts. The [axial replay](diameter-degree-four-ap4-axis-replay.txt) checks 583 exact incidence assignments with elimination over number fields. These results make each *fixed-support* extension a finite test; the initial supports themselves are not yet classified.

The [double-contact all-old exclusion](diameter-degree-four-d6-double-contact-old.md) further shows that a six-chord support with both extreme diameter contacts must already realize its single novel distance in one of the six remaining arc incidences. This closes that support subcase only.

The [all-contact six-chord proof](diameter-degree-four-d6-all-old.md) extends the double-contact exclusion: every six-chord true crossing already reveals the entire palette. The [duplicate-near exclusion](diameter-degree-four-d6-duplicate-near-novel.md) removes another double-contact subcase. For equal angular gaps, the [symmetric all-novel branch](diameter-degree-four-ap4-all-novel-radial.md) can extend to seventeen only if its common radial label equals the largest old short chord label. None of these results classifies all supports.

The [symmetric six-chord support theorem](diameter-degree-four-d6-symmetric.md) analyzes both reversed extreme-incidence equalities. It leaves a unique algebraic seven-point realization but proves that no eighth point can be added to it with the same eight-distance palette. Thus an actual 17-point six-chord crossing must break at least one of those symmetries.

For the remaining possibly asymmetric six-chord supports, the [novel-profile ledger](diameter-degree-four-d6-novel-profiles.md) gives 5,770 necessary incidence profiles with three continuous tangent-half-angle variables. The witnesses and their sole novel label are rational functions of those variables once the profile is fixed. This is an algebraic search reduction, not an exclusion of those profiles.

For equal angular gaps, the [near-old test](diameter-degree-four-ap4-symmetric-double-contact-near-old.md) and the [complete symmetric double-contact theorem](diameter-degree-four-ap4-symmetric-double-contact-complete.md) exclude every symmetric crossing with both far extreme contacts. The theorem does not exclude asymmetric crossings or symmetric ones without both far contacts.

For six chords, the [single-interior-reveal exclusion](diameter-degree-four-d6-one-interior-reveal.md) handles the corresponding asymmetric double-contact slice: exactly one novel incidence, to one of the two middle anchors, cannot extend to seventeen points.
