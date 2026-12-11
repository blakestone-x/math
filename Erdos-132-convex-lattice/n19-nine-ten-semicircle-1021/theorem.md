# Ten points on a closed semicircle

**Theorem.** If a planar set with at most nine positive distances contains ten distinct points on a closed semicircle of a circle, every other point lies on that circle or at its center. In particular no nineteen-point Erdős–Pach counterexample has such a ten-site subset.

The semicircle condition is essential to this proof. No conclusion is drawn about all ten circular sites distributed around a circle.

## Exactly nine separations, and equal spacing

Normalize the circle to radius one. Choose nonwrapping angles in an interval of length at most π and subtract the smallest angle. Positive angular separations lie in (0,π], on which chord length is strictly increasing. The nine differences from the first point are distinct, and at most nine distances are allowed. Thus the set of positive angular differences is exactly the set of nine positive chosen angles.

Let θ be the smallest positive angle. For every larger chosen angle its difference from θ is again a chosen angle; for θ itself it is zero. Consequently all angles are integer multiples of θ, and if a multiple is present then every preceding nonnegative multiple is present. There are ten angles, so they are 0,θ,…,9θ for 0<θ≤π/9. This argument includes an antipodal pair at the semicircle endpoint. All nine lengths are already used by the ten-point core.

## Exact single-parameter saturation

Put t=2cosθ and w=exp(iθ). Represent planar points in the real basis (1,w). The squared norm of (a,b) is a²+t ab+b² and multiplication by w sends (a,b) to (−b,a+t b). Thus the core powers w⁰,…,w⁹ have polynomial coordinates over Q[t]. Their nine squared lengths are the nine chords from w⁰. They are positive and distinct throughout the permitted physical range.

Choose w⁰,w¹,w² as three noncollinear anchors. An added point has three old distances to them, yielding exactly 9³=729 assigned triples. Subtracting the squared-distance equations determines rational coordinates X(t)/δ(t), Y(t)/δ(t), with nonzero determinant at every physical parameter. The first squared-distance equation supplies a consistency polynomial. For each other core point use the product of its nine possible squared-distance differences to enforce membership in the old palette.

The checker works in Q[t]. It accepts a circle or center coordinate identity immediately. Otherwise it takes exact polynomial gcds of the consistency and all membership equations. It removes factors only for denominator poles, zero or equal old lengths, or coincidence with the circle or center. For the last two allowed coincidences, the explicit polynomials are the homogeneous squared norm of (X,Y) minus δ², and the common gcd of X and Y. The consistency and final gcd are squarefree before factor removal. These operations cannot remove a physically valid extra point off the circle and distinct from its center.

Any nonconstant surviving factor is tested by exact real-root counting on the larger rational interval [15/8,2]. This contains all allowed t, since cosθ≥1−θ²/2 and π<22/7 give 2cos(π/9)>15/8. The checker accounts for 23 coordinate identities, 64 initial consistency exclusions, and 642 further exact checks. There are no generic off-circle additions and no surviving exceptional parameter roots in that interval.

An extension with nineteen points therefore has at least eighteen cocircular sites. The [seventeen-circle theorem](../n19-nine-circle17-1016/theorem.md) identifies it as a regular nineteen-gon or a regular eighteen-gon with center, neither a counterexample.

Run `python3 verify.py` with SymPy and compare `replay.txt`. No phase sampling or numerical root finding is used.
