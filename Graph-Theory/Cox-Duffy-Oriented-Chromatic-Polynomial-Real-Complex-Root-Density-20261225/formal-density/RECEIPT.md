# Actual Lean verification: full Cox–Duffy complex root-density theorem

Exact source `/agent_notes/Cox-Duffy-Complex-Root-Density-Full-Strict-Inverse-Lean419-20261225.lean` 15171 bytes SHA256 847b94f029e0eb737e6d7f3997637a015c50d0e5d1b332c0b0a64375b9454dc3.
Imports previously frozen exact 21077B CoxDuffyOrientedColoring.lean SHA ceade0b59bb2c054c22265f2467d60e0bcb864de1c33134006f900d5acf4f3d3, source /agent_notes/Cox-Duffy-Two-Parameter-Oriented-Coloring-Count-Sixteen-Vertex-Root-Lean419-20261225.lean.
Mathematical manuscript /agent_notes/Cox-Duffy-Oriented-Chromatic-Polynomial-Complex-and-Real-Root-Density-Full-Section3-Resolution-Review-20261225.tex.

## Complete checked complex density
`CoxDuffyDensity.complex_density : Dense rootSet`. The root set is precisely the union over natural m,n of zeros of the actual complexification of gadgetPolynomial m n and one universal-source shift sourcePolynomial m n 1. Those actual real polynomials count genuine oriented graph colorings at all sufficiently large natural colors in the frozen base module; this module also proves the single-source graph count at every k+1 with k≥4 (`one_source_matches`) and exact complex evaluation equations. The complete complex root-density assertion is therefore formalized with no analytic placeholders. Since the graph construction has explicit rank certificates, acyclicity follows; a separate formal treewidth definition/decomposition has not been checked. The previously frozen module already proves the 16-vertex interval root.

Alternative to paper's Rouché proof (not available in Mathlib): use principal complex logarithms A,B,C, whose input is actually in the slit plane for every nonreal z; all three strict derivatives are formally computed. Define Φ(z,p,q)=(A(z)+pB(z)−qC(z),p,q). At real p=t, q=0 its complex strict Fréchet derivative is explicitly given and proved surjective by solving the triangular first coordinate using the checked nonvanishing derivative. Mathlib strict inverse-function openness gives map neighborhoods equality, hence every sufficiently close target triple has a preimage in an arbitrarily chosen small ball. Quantified integer rounding (ceil mt, floor winding, 1/m) in all three complex coordinates produces targets arbitrarily close. A strictly nonreal preimage is guaranteed by radius min(ε,|Im z|). Multiplication by m and exact complex exponentiation use integer periods, and yield the actual gadget bracket zero (no numerical approximation). Both open half planes follow. A small explicit perturbation of the target off real axis and boundary line, with a single source shift when Re z<5/2, gives actual dense root set in ℂ. No unproved Rouché or analytic continuation premise.

This is the entire complex density conclusion, including the actual finite-color polynomial semantics via both formal modules, not a nearby algebra-only statement. Treewidth ≤3 certificate and actual real-root density remain outside this module, and priority/external review are separate. Generic uniqueness of the polynomial from counts at infinitely many integers is classical and not separately formalized.

## Build
Official Lean4.19.0 release commit 6caaee842e94, Mathlib git c44e0c8ee63ca166450922a373c7409c5d26b00b. Actual local OLEAN build plus separate process import exit0, no warnings, 14 #check and 6 #print axioms, all standard [propext, Classical.choice, Quot.sound]. No placeholders/new axioms. Not public CI.
First build CoxDuffyOrientedColoring.lean as in its receipt. Selective pinned cache additional imports: `lake exe cache get Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv` (on current cache this required only one extra file). Save this source as CoxDuffyComplexDensity.lean; compile `lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean -o CoxDuffyComplexDensity.olean CoxDuffyComplexDensity.lean'`. Independently import with same LEAN_PATH:
```lean
import CoxDuffyComplexDensity
#check CoxDuffyDensity.complex_density
#check CoxDuffyDensity.rootSet
#check CoxDuffyDensity.one_source_matches
#check CoxDuffyDensity.local_roots
#check CoxDuffyDensity.exp_target_root
#check CoxDuffyDensity.round_params
#check CoxDuffyDensity.Phi_open
#check CoxDuffyDensity.Phi_deriv
#check CoxDuffyDensity.dPhi_surj
#print axioms CoxDuffyDensity.complex_density
#print axioms CoxDuffyDensity.local_roots
#print axioms CoxDuffyDensity.Phi_open
#print axioms CoxDuffyDensity.round_params
#print axioms CoxDuffyDensity.exp_target_root
#print axioms CoxDuffyDensity.one_source_matches
```

Root independently compiled both exact files from an empty local output directory and checked both `complex_density` and `one_source_matches`; only standard axioms were reported.
