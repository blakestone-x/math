# Lean: exact rational flat-torus ordinary-hull counterexample

Source: Vorobeva–Lebedeva, *Convex hulls in polyhedral spaces*, arXiv:2612.48072v1, and the parent manuscript `Geometry/VorobevaLebedeva-FlatOrdinaryClosure-OrthogonalLatticeExactCriterion-SharpThreePoint-20261231` (commit fec80d77), §5. The source manuscript is included for precise comparison.

## The actual claim

The formal space is the quotient of the real Euclidean coordinate plane by the explicit lattice of shifts `(m+n/2,n)` for integers m,n; the quotient has its actual inherited quotient topology. Strong convexity is defined by containing every projected Euclidean straight minimizing lift: a lift is minimizing when its squared Euclidean length is at most that of every integer deck shift. The ordinary hull is the intersection of all such strong sets containing the sources; the closed strong hull is the intersection of closed strong sets containing them. This is the minimizing-lift formulation used in the source. The separate equivalence with all intrinsic geodesics for an abstract quotient metric is not formalized here; no abstract metric-space instance or general orthogonal-lattice criterion is asserted.

The exact source point representatives are `a=(0,0)`, `b=(1/3,3/8)`, `c=(2/3,3/16)`. **`FlatTorus.exact_rational_example`** proves all of:

- The ordinary hull equals exactly the open horizontal strip 0<y<3/8 together with the source's two boundary points (modulo the lattice).
- Its topological closure is exactly the closed strip 0≤y≤3/8 modulo the lattice.
- This closure is not strongly convex.
- Its closed strong hull is the whole quotient.
- All original source pairs have unique minimizing straight lifts (the final pair is c to the representative a+(1,0)).

`distinct_sources` proves the three quotient points are distinct. `rational_flat_counterexample` separately exhibits the exact endpoint q=(1/2,3/8) of the manuscript, an equally short off-strip lift qoff=(0,-5/8), and a midpoint of the minimizing segment a→qoff excluded from the actual ordinary hull closure.

## Proof mechanism

The distance comparison is over **all integer shifts**, not a truncated computational search. The half-integer horizontal shift threshold and all vertical shifts of absolute level at least two are handled algebraically. Opposite boundary points in the ordinary strip cannot tie at a half-period, whereas closure acquires this tie. The ordinary hull is built from a horizontal level circle through the half-way point of a→b and c; every dyadic level approaching either boundary becomes a full circle by midpoint propagation and the two tied horizontal half-circle minimizers. Vertical interpolation fills every interior level, and convergence in the actual quotient topology gives the boundary circles. A direct open-complement calculation proves the closed strip is closed; the continuous periodic sine separator independently excludes the off-strip midpoint. Every closed strong superset then contains the closed strip, and the tied vertical segment furnishes all remaining levels, completing the full closed hull.

## Reproduce

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN and run `bash build.sh` with Mathlib import dependencies built. The script builds all seven modules into a brand-new temporary directory, matches source axiom reports to a separate fresh import, checks exactly standard axioms, rejects warnings/errors, and verifies source hashes. No temporary compiled files are included.
