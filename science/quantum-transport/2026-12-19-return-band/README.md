# A second change of pairing raises power at equal heat

[Construction and proof](unrestricted.md) · [Earlier heat benchmark](../2026-12-19-matched-heat/README.md) · [Why ten patterns suffice](../2026-12-19-current-projection/README.md)

**Proposed computer-assisted bounds.** At hot and cold temperatures 2 and 1, one mode per terminal and two balanced probes, an ideal reciprocal design produces 0.370380718954 at heat input 1.520925068455, for efficiency 0.2435233. The one-mode direct maximum is 0.316346711370. The increase exceeds **17.080628%**, improving the [earlier construction](../2026-12-19-matched-heat/matched.md). There are no leaks, load costs or bandwidth constraints.

At the specified bias and probe states, the construction strictly beats every single cut in the stated order, even allowing omissions and fractional transmissions. The new ingredient is returning to the contact pairing at high energy. All reciprocal routings at these states are within 0.00000069 of this witness on the upside. A separate bound excludes 20% gain throughout the stated five-parameter box. The global optimum remains open.

## Verification

Keep the sibling matched-heat folder with [the rational interval routines](../2026-12-19-matched-heat/heat_intervals.py). Run from this folder in Python 3.11 or later with assertions enabled.

~~~sh
python3 -B dual_check.py
python3 -B independent.py
~~~

The first command needs only the standard library. It checks the two-cut witness, the single-cut bound, the pointwise optimum bound and all 32 parameter vertices plus a uniform interpolation allowance. The second uses NumPy and SciPy for an independent floating-point replay with adaptive quadrature. It does not certify either endpoint.

A preliminary numerical search used 16,384 Sobol states (seed 616), a smoothed dual on 18 panels with nine Gauss points each, then 161 outer starts including the earlier design. Only 85.8% of the initial inner optimizations reported convergence. A restricted search stalled near 0.370364. The bounds here are independent of the search and its stopping criteria. The next mathematical test is to bound states outside this box, especially nearly coincident reservoirs. The tiny return-band gain and the required contact accuracy make this a poor first hardware target.

AI-assisted research draft for independent review.
