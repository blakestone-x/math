
# The exact seven-circle exclusion for Erdős–Pach #132

**Theorem (computer-assisted).** Let S be a planar point set determining at most eight distinct distances. If |S|≥17, no circle contains exactly seven points of S. Consequently, a 17-point counterexample to Erdős–Pach #132 has at most six points on each circle, by the previously verified eight-circle exclusion. This does not solve #132.

## Complete division of cases

Take seven distinct angular anchors on the circle. The universal group is defined by imposing all equalities of actual directed angular differences among these anchors. Its rank is at most one by the weighted Ruzsa bound in `seven-universal-ranks.md`. In rank zero the generated cyclic order is at most 64, from the reduced-incidence determinant expansion. The same manuscript contains the complete cyclic enumeration and exact geometry replays. Every rank-zero core admits fewer than ten outside points: at most one in the eight-chord case, at most seven in the six- and seven-chord cases, and the no-ten certificate for the five low-color masks.

In rank one the weighted quotient analysis and the 1,467 Smith normal forms in that manuscript leave exactly 46 one-parameter angular templates. Use the list enumerated in `verify_seven_rankone_generic.py`. There are 30 templates with eight old chords, 14 with seven, and two with six. A template represents all unit angular steps that give seven distinct anchors and its full number of distinct old chords, including finite-order steps and algebraic exceptional steps. Generic elimination alone is not used to discard any specialization.

| Old chord count | Templates | Exact off-circle upper bound |
| --- | --- | --- |
| 8 | 30 | 1 |
| 7, torsion-free | 4 | 2 |
| 7, order-two torsion | 2 | 2 |
| 7, order-three torsion | 4 | 2 |
| 7, order-five torsion | 4 | 1 |
| 6, order-four torsion | 1 | 8 |
| 6, torsion-free | 1 | 9 |

Thus an arbitrary seven-anchor core in S has at most nine points of S off its circle. If the circle contained exactly seven points of S, this forces |S|≤16. For a 17-point counterexample the eight-circle theorem rules out circles with eight or more points, so a circle with seven anchors would have had exactly seven points, contradicting the theorem above.

## Last torsion seven-chord templates

For order three there are four templates: quotient occupancies (3,3,1), (3,2,2), (3,1,3), and (2,3,2), with complete or partial triangle cosets as specified in the structural theorem. The order-five masks each have two projected cosets, with occupancies (5,2) or (4,3); both inequivalent phase spacings in each occupancy pattern are included by the canonical mask enumerator.

There can be only one new color. A noncentral point uses it on at most two of the seven anchor incidences, so at least five incidences are old. Five designated triples cover every five-element set of anchor indices: choose the four triples from a fixed four-set, and the complementary triple. For every ordered old-label assignment to each designated triple, use exact Laurent Cramer coordinates. If the first norm residual vanishes identically, at least two nonold radii are formally different, by the checked generic exclusion; equality of those two, or of one with an old color, gives a nonzero special-parameter polynomial. Otherwise the first norm residual itself is the special-parameter polynomial. The deterministic split-prime screen is a necessary test only; all retained irreducible factors are checked exactly over Q(ζ_h), as described in `seven-rankone-finite-followon.md`.

Check all seven radii in each factor field, require distinct and nonzero old chords, and count a candidate only at its first viable designated triple. Group candidates by compatibility with their one common new squared radius. The center is allowed when its radius agrees, and can be the sole point even if there are no surviving noncentral factors. The four order-three masks have (factor count, candidate count, capacity) equal to (18,33,1), (12,12,1), (21,42,2), and (4,4,1), respectively. Every order-five mask has zero noncentral factors and therefore at most the center. A successive checker never needs to use outsider pair distances in these cases.

## Reproduction index

The rank-zero enumeration and direct geometry use the exact replay in `seven-universal-ranks.md`. The positive-rank angular classification uses `verify_seven_rankone_singleton_structure.py`; the generic and finite projection setup is `verify_seven_rankone_generic.py` and `seven-rankone-finite-followon.md`. The exact geometric replay files, all Python/SymPy, are:

    python verify_seven_rankone_eight_old_geometry.py 1
    python verify_seven_rankone_eight_old_geometry.py 2 4
    python verify_seven_rankone_eight_old_geometry.py 3 5
    python verify_seven_rankone_seven_old_singleton.py
    python verify_seven_rankone_seven_old_antipodal.py
    python verify_seven_rankone_seven_old_torsion.py 3
    python verify_seven_rankone_seven_old_torsion.py 5
    python verify_seven_rankone_six_old_square.py
    python verify_seven_rankone_six_old_ap.py

The respective companion proofs are `seven-eight-chord-complete.md`, `seven-singleton-seven-chord-closure.md`, `seven-rankone-generic.md` (order-two final section), this note (orders three and five), `seven-six-chord-square-closure.md`, and `seven-six-chord-ap-closure.md`. Each finite count is a geometric upper bound, not an existence claim.
