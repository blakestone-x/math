# Two staggered regular hexagons: no additional off-circle site except the center

**Theorem.** Let a planar set X with at most nine distinct positive distances contain two distinct regular hexagons inscribed in the same circle, with relative phase strictly between 0 and π/6 (up to reflection and rotation). Every site of X lies on that circle or is its center. In particular if |X|=19, the [seventeen-circle classification](../n19-nine-circle17-1016/theorem.md) says X is a regular nineteen-gon or a regular eighteen-gon together with its center, neither a counterexample to Erdős–Pach #132.

This addresses the continuous two-coset alternative. It does not classify all planar sets with twelve cocircular sites.

## The complete one-parameter model

Normalize the common circle to radius 1, one hexagon to argument 0, and reflect if necessary so the phase of the other is 0<α≤π/6. If α=π/6 the twelve core vertices form a regular dodecagon. The regular dodecagon endpoint is a single-grid case and is not included in this off-circle saturation theorem.

Represent a point by (x,y) with physical coordinates (x,√3 y). The squared norm is x²+3y² and rotation through π/3 has matrix
[
R(x,y)=((x-3y)/2,(x+y)/2).
]
Put t=tan(α/2)/√3 and E=1+3t². With common coordinate scale E the two starting vertices are (E,0) and (1−3t²,2t), and both have squared norm E². Apply R to each six times. Every admissible t is inside (0,1/6): the upper endpoint tan(π/12)/√3=2/√3−1 is less than 1/6. The parametrization loses no point of the open phase interval.

The three internal angular separations are π/3, 2π/3 and π. The six cross separations are α, π/3±α, 2π/3±α and π−α, all different and none internal for 0<α<π/6. Chord length is strictly increasing in angular separation on [0,π], so all nine distinct allowed distances already occur in the core. This is why additional sites cannot introduce a new length. The checker obtains the nine squared-distance polynomials directly from all 66 pair distances.

## Exact saturation

Use three consecutive sites of the first hexagon as fixed noncollinear anchors. Each candidate is prescribed three old squared distances. Subtracting the circle equations determines its scaled coordinates as rational functions U(t)/δ(t), V(t)/δ(t); the remaining anchor equation must vanish. There are exactly 9³=729 assignments. The linear-system denominator is nonzero because the anchors are noncollinear. For each other core vertex a product of nine polynomial differences expresses membership of the candidate's squared distance in the old palette.

The checker works in Q[t]. It takes exact gcds of the first-anchor consistency equation and the old-distance membership equations. It removes roots only when they are forbidden by coordinate scale, determinant, old zero, or old-palette collision; or when the coordinate differences prove coincidence with the core or its center. Identically satisfied equations are treated as absent constraints. Any root exclusion by interval testing uses exact polynomial root counts over the larger rational interval of parameters (0,1/6).

The replay exhausts 19 assignments by coordinate identity, 257 at the initial consistency filter, and 447 by the other tests and covered coincidences. Six rows remain with a nonzero common parameter polynomial. Their rational coordinate functions are exactly the six vertices of the reflection of the second hexagon in the first hexagon's reference axis. The checker asserts these six coordinate identities over Q[t]. All six sites lie on the common circle; no real root selection and no claim that all six can coexist is needed. Thus every additional site at every admissible parameter is either already on the common circle or is the common center.

Run `python3 verify.py` with SymPy. The receipt is `replay.txt`. A completion with 19 points must have at least eighteen cocircular sites, so the earlier seventeen-circle theorem applies.
