
# Sharp cap two for the final rank-two eight-old singleton template

**Theorem (exact; sharp).** If the six concyclic anchors `{1,u,tu,t²u,tu²,t²u²}` realize eight distinct distances, a planar set containing them and determining at most eight distances has at most two points off their circle. The bound is attained even when the anchors have universal angular rank two. The witness is not multiplicatively independent modulo torsion.

Use the ratio chart, exact radius formulas, and complete 2,155-factor projection ledger of the [initial cap-ten proof](six-circle-last-singleton-geometry.md). The cap-ten replay there is unchanged. Each projected irreducible r-factor carries every possible noncentral pin identifier and all first-polynomial/remaining-guard branches that could support it.

## Exact modular clique bound

The 1,779 projections with just one possible pin identifier contribute at most one noncentral point and the center. For the others, the checker tries several residue charts using the exact reduction conditions below. For an irreducible h(r), choose a prime p and root r₀ of its monic reduction in F_p. Require leading coefficients to preserve the positive degree of each branch's q-polynomial in this chart. For a branch depending only on r, instead certify this for the nonconstant alternatives of one required guard row with no constant alternative that vanishes at h. Whenever this is not possible, skip the residue chart. These tests guarantee that any actual q realizing a noncentral point is integral over a place of Q[r]/h giving r₀, since its defining constraint can be made monic there. All actual coordinates above a given r use the same q, so their guards and pairwise equalities reduce at the same q-residue. Irreducible q-factors over F_p are enough even if the residue q itself lies in an extension.

Use gcd/lcm of guard alternatives in that residue chart and group possible pins by a common q-factor. Keep different identifiers distinct even if values coincide modulo p, and never reject an otherwise compatible pin because of a residue coincidence. Add the center as a separate vertex if its radius comparison can hold. For two profiles with differences (Delta E,Delta F) in the radius-pin numerators, compare the exact scaled joining radius to an old label v_l/W by the polynomial equation

    β(ΔE)² + α(ΔF)² − 16 αβ M v_l = 0.

For the center set its two numerators to zero. The center exists as a candidate when some (4α v_l-MW=0). Evaluate these edge conditions modulo the q-factor for a residue graph. Every actual configuration injects into this graph by its pin identifiers and the separate center, with each joining distance realizing a residue edge. Thus its clique number is an upper bound. If no suitable chart bounds the capacity by two, lift that projection in characteristic zero exactly instead.

There are 352 more projected r-factors with a certified residue-graph cap ≤2, and 24 deferred to exact number-field lifting. All 24 exact lifts have no noncentral fiber. This covers every possible projection and gives the universal upper bound two.

## Sharp witness with universal rank two

In the rotated representation `{1,t,t⁻¹,v,v⁻¹,v/t}` take

    t = (−√33+i√3)/6,     v = t(1−i√3)/2.

These give `r=(7−√33)/2` and `s=4−r`. In the field `Q[r]/(r²−7r+4)`, the pin `(1,2,5)` defines the noncentral outsider `w=1/2−i√3/6`. The other three anchor radius labels are respectively (5,4,1), and the first-radius and nonunit-norm conditions are verified exactly. The center has radius old label 4 and its joining radius to w is old label 1. Thus the eight-point enlargement determines no new color.

No old squared radius is 4 when the circle radius is one, and all eight old chords are nonzero and distinct. There is therefore no antipodal pair, giving all 17 directed differences already present in the formal exponent mask. The equality pattern is unchanged, so the universal angular rank is two. However v/t is a primitive sixth root of unity, so the parameters are actually dependent modulo torsion. No sharpness claim is made for the stricter actual-independent locus.

## Replay and consequence

    python verify_six_circle_rank_two_last_singleton_sharp.py

This complete SymPy replay exited with cap two, and the exact witness was separately verified. The hardened source asserts the projected partition (1,779 / 352 / 24), empty deferred noncentral counts, and the quadratic witness. The earlier cap-ten file is preserved.

Together with the other three verified rank-two eight-old templates, this proves that any eight-distance set with such a six-anchor core has at most two points off its circle. If it has at least 17 points, at least 15 are therefore concyclic. The previously established nine-circle theorem then forces a regular 17-gon. This addresses only the rank-two eight-old core case, not rank-two seven-old or lower universal rank.
