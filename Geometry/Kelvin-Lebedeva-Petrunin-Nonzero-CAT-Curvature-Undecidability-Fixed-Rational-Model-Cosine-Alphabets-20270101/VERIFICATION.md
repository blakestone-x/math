# Verification and scope

Two independent nonauthor mathematical cold audits (fresh and formal) passed the full negative- and positive-curvature theorem, including rational code alphabets, bounded globally geodesic YES witnesses, small-diameter formulation, and fixed-curvature scaling. No external acceptance or absolute priority asserted. No Lean formalization or approximation theorem claimed.

## Reviewed proof components
- Pointed source input: LP arXiv:2612.45714v1 §§6–9 (latest direct submission history, only v1 Dec29). The source explicitly labels o and realizes the YES instance at the tip of its fixed CAT(0) cone; the list quotient retains the class of o. Their CAT(0) result is established source input, not a contribution.
- Exact complete transformed tables: radial hyperbolic and spherical rational parametrizations, double-angle formulas, cancellation of original radial square roots, finite input alphabet, exact radical triangle inequalities, zero-distance quotient.
- Forward: Berestovskii cone theorem, BH II.3.14, with the source CAT(1) link. The bounded negative cone ball is convex. The small positive cone ball has globally geodesic metric and all required local triangle comparisons.
- Converse: all half/full/tip distances force the prescribed radial midpoint. Hyperbolic cosh midpoint interpolation and spherical cos interpolation have respectively the opposite comparison signs, with positive sinh/sin coefficients. Strictness at any other radial point would contradict equality at the midpoint, first for each sampled endpoint and then along the other radial segment. Exact model distances imply exact original distance in a geodesic CAT(0) tangent cone.
- Exact finite-list reduction and normalized curvature scaling. Arbitrarily small diameter means a choice of fixed alphabet, not an unchanged alphabet for every bound.

## Arithmetic diagnostic
The provided JavaScript uses reduced BigInt rational arithmetic; no floating-point metric tests. For τ=1/64 each sign gives 1,076 valid source pair/radial-type evaluations, seven same-ray midpoint checks, and 578 distinct rational alphabet entries. All range checks passed. See checker-output.txt. The enumeration is a diagnostic and optional alphabet count, not the undecidability proof.

## Primary and older prior
- Lebedeva–Petrunin [2612.45714v1](https://arxiv.org/html/2612.45714v1), especially Lemma 8.1/Claim 8.2 and Theorem 9.1, fixed source squared alphabet D, pointed YES cone; Section 10 separately asks about curvature bounded below and compact CAT(0) realizations.
- Bridson–Haefliger, *Metric Spaces of Non-Positive Curvature*, I.5, II.3.14 (Berestovskii), II.3.18–19 (Nikolaev); classical cone and tangent theorems. Alexander–Kapovitch–Petrunin [author-hosted Foundations](https://www.math.toronto.edu/vtk/Alexandrov.pdf), §6E and Theorem 13.4/Corollary 13.5.
- Elder–McCammond [CAT(0) is an algorithmic property](https://web.math.ucsb.edu/~mccammon/papers/ndim.pdf), Theorem B, semialgebraic curvature recognition for prescribed finite piecewise constant-curvature complexes, distinct from embeddability of input finite metric spaces into any CAT target.
- Focused rolling-90-day and older searches for nonzero-curvature finite metric embedding undecidability and hyperbolic/spherical cone reductions did not locate an exact equivalent. Canonical full archive/category gate distinguishes prior CAT(0) results and the other worked flat-manifold convex-hull topic. Novelty is source-relative.

## Scope
No ordinary rational nonzero-curvature distances, compact witnesses, minimum alphabet, curvature-bounded-below result, or positive-distortion approximation result. The separate optional nonembeddability semidecidability extension is not included in the current proof packet.


Publication gate 2027-01-01: both exact-final nonauthor fidelity reviews passed; coordinator refreshed the rolling 90-day (2026-10-03 to 2027-01-01) and earlier prior gates, direct LP v1 and classical comparison sources, and latest canonical scope. Root exact rational diagnostic output matched every field for both signs; 8-page PDF compiled three times and visually inspected. Only typesetting font encoding, Section wording, reference font size and text height adjusted. No compact witness, ordinary rational distances, or external acceptance claim.
