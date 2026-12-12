# Ten consecutive points of a circular angular progression

**Theorem.** Let the ten circle sites have angular parameters 0, θ, …, 9θ modulo 2π. Suppose their positive pairwise distances have nine distinct values and that the order of θ in the angle group is at least 20 or infinite. A planar set containing these sites and determining at most nine positive distances has at most eleven sites, sharply. Its only possible addition is the original circle center.

The order hypothesis makes 0, ±θ, …, ±9θ distinct and excludes the order-19 full grid. The argument permits a progression wrapping around the circle. This extends the checker in the closed-semicircle packet by running the exact root count over the entire possible angular parameter interval, not by rotating a general progression into a semicircle.

## Candidate equations over Q(t)

Reflecting as needed permits 0<θ<π because orders 1 and 2 are excluded. Put t=2cosθ and w=exp(iθ). The real basis (1,w) has squared norm a²+t ab+b², and multiplication by w maps coordinates (a,b) to (−b,a+t b). Thus all ten sites are polynomial in t. The nine squared chords from w⁰ have distinct positive values and exhaust the palette.

As w⁰,w¹,w² are distinct circle points, they are noncollinear. Assign all 9³ possible squared distances to those three anchors; subtracting the first squared equation from the other two uniquely solves for rational coordinates X(t)/δ(t),Y(t)/δ(t). For each other anchor test the product of its nine squared-distance membership equations. The checker takes exact greatest common divisors of all such polynomials and the first consistency polynomial. It skips coordinate identities lying on the circle or center, and for the remaining branches removes only factors for nonphysical denominators or palette degeneracies, or factors producing those same two classified alternatives. Squarefree parts are taken before stripping. None of these removals can discard an off-circle point distinct from the center at a valid phase.

An exact real-root count on the full interval [−2,2] finds no other phase, and no generic off-circle branch survives. The 729 assignments account for 23 circle/center identities, 64 initial exclusions, and 642 remaining exact checks. See the included replay. The source is the closed-semicircle checker with the wider interval.

## No new circular angle

Write d=θ in the angle group and D={−9d,…,9d}. An additional circle angle x must be in D from its chord to 0. If x is not in the core, x=kd for −9≤k≤−1. Take i=k+10 in {1,…,9}. Then x−id=−10d, not in D since the order is at least 20. This creates a tenth length, a contradiction. A center can be added whenever the radius is an old chord; for instance θ=2π/24 and the fourth chord is the radius. Thus eleven is attained.

Run 'python3 verify.py' with SymPy. No numerical phase sampling or numerical roots are used.
