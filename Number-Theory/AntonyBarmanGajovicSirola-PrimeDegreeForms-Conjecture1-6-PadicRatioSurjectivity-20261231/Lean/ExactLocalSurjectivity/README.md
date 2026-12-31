# Prime-degree forms: exact local p-adic ratio surjectivity

The kernel-checked theorem `PrimeForms.source_local_padic_surjectivity`
uses an actual multivariate homogeneous polynomial on `Padic p`, its
directional-derivative radical, and its actual value ratios on
`PadicInt.subring p`. For every prime degree q, an isotropic vector outside
the radical implies every p-adic number is such a ratio. The proof uses an
actual slice of intermediate multiplicity, Mathlib's Hensel lemma (including
p dividing that multiplicity), and exact coprime-power ratio closure.
`source_monomial_image` gives both inclusions for the scaled slice value image.

The order bridge `source_reduced_form` constructs split linear maps and a
homogeneous polynomial in exactly n minus the radical dimension variables,
with zero radical and identical evaluations after projection. The theorem
`source_order_lower` proves this is minimal among linear factorizations;
`source_order_scalar_extension` proves its invariance under arbitrary
characteristic-zero field extension. `source_global_from_isotropy` derives
exact local ratio surjectivity from the explicit classical isotropy premise
on forms in the essential number of variables. No additional axiom is added.
The external Ax–Kochen and Wooley existence bounds and the final density
inference from rational-integral approximations are not formalized here.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh` with
Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built
Mathlib imports. The script verifies source hashes and compiles missing
pinned external Mathlib modules in a temporary import overlay; it never
uses precompiled PrimeForms modules. A supplied MATHLIB_OVERLAY may reuse
already-built external dependencies. It compiles every source module and
rechecks all theorem axiom reports from a fresh import.
