# Lean verification of the finite-expression obstruction and exact sequence

`TripodHull.lean` models each point in a metric tripod by a branch label and
nonnegative real radius. Zero may carry any branch label; the two main
statements are invariant in the sense needed at zero.

* `origin_not_finite_hull`: for every finite binary expression from the
  three designated points, with arbitrary real interpolation parameters in
  (0,1), it is impossible that all three output radii are zero.
* `axis_recurrence`: for every natural n, some legal finite expression
  has exact first-factor branch a and radius 2/(3(n+1)), and second/third
  factor radii zero.

The core uses the sum of the three signed radial concave functions.
An interior operation between distinct originals gives strictly positive
sum, while the sum is zero at each original. Induction propagates
strict positivity through all subsequent interior operations. This
is an alternative, equivalent proof to the manuscript's leaf-weight
telescoping argument. Parameters 0 and 1 in a geometric binary
expression can be eliminated by keeping the selected child.

The formal model includes the explicit coordinatewise interpolation
rule, nonnegative radii, strict signed concavity for distinct originals,
and the complete rational construction and induction. The mathematical
identification with the intrinsic orthant metric, convergence as
n tends to infinity, and induced BHV subcomplex embedding remain prose.
No claim is made that the full metric-space theorem is formalized.

The pinned script expects Lean 4.30.0-rc1, commit
714601baf118066cbf3f282361339c6d06665b2a, and compiled Mathlib dependencies
at the exact commits in build.sh. Set TRIPOD_DEPS to a directory
containing the dependency checkouts with compiled olean modules and
LEAN_BIN to the Lean executable; then run ./build.sh. It uses a fresh
temporary build directory and separate importing Check.lean that
rechecks the two main statements and checks the axioms used by all
21 proof declarations. No untrusted numerical procedures are used.

Author's fresh pinned replay and a separate worker's independent fresh
copy/source replay both passed the exact same source hashes. Each run
reported all 21 declarations in the standalone importer (plus four
module reports), using only propext, Classical.choice, and Quot.sound.
Both completed without warnings, errors, admissions, or additional
axioms. The independent replay was not external peer review.
