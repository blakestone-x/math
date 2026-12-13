# Review record for the unit compact-interior bound

**13 December 2026 · internal adversarial review**

## Independent reconstruction

A clean-room implementation rebuilt the 13-cell continuum bridge using a
separate 100-digit directed interval type and an explicit `2 x 2` Schur
recurrence. It replayed all 26 endpoint matrices, verified the inserted mesh
nodes, independently recomputed the tangent sign classifications and checked
the exact low/high synthesis. The smallest directed determinant lower bound
over the primary run was about `6.6079e13`; all pivots and determinants were
strictly positive.

## Hostile audit

The objection review separately checked:

- the normalization `lambda(k)=inf R_k(w)/int_J w^2`;
- all thirteen closed parameter cells and both junctions;
- the direction of the tangent minorant for `t^2`;
- Loewner concavity of the uneliminated complementarity lift, including cells
  where `C(t)` changes sign;
- wall masses, wall interpolation factors, optimizer-envelope directions and
  the distinction between a continuum remainder certificate and a Ritz test;
- exact branch counts, fixed meshes within each parameter cell and harmless
  mesh changes at shared endpoints;
- the low-range strict inequality and the optimized high-tail matrix;
- monotonicity and strict square-root rounding in both 512-band endpoint
  programs, including the prefactor `1/(12*512)`.

All checks passed. The audit found one nonmathematical defect: fourteen listed
endpoints define thirteen cells, although an earlier sentence said twelve.
The released source and this record use thirteen throughout.

## Scope of the verdict

The verdict is conditional on the inherited analytic lemmas named in the
main README. It establishes neither sharpness nor originality, and it is not
external peer review or formal verification. The correction endpoint has the
additional insertion/limit dependencies listed there.

