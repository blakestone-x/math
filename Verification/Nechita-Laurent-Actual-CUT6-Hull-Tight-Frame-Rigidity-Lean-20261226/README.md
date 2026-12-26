# Actual arbitrary six-vector coordinate rigidity in Lean

**Status:** Exact finite geometric propositions machine-checked. Four modules, exact official Lean 4.30.0-rc1 and pinned Mathlib dependencies. Author direct compilation, four fresh module builds and standalone importer passed with 115 standard-only axiom reports; scope is stated below.

Actual arbitrary six real unit vectors: under credited complete CUT6 facet description, tight frame and signed norm bound, proves a distinct zero triangle, constructs an actual orthogonal matrix, signs and relabeling, and classifies standardized midpoint coordinates in a common orientation. No preselected triangle or coordinate premise. Explicit tetrahedral-edge reference equivalence and quantum operator reduction remain prose.

The final `NechitaNormalize.actual_arbitrary_six_coordinate_rigidity` gives a real orthogonal matrix B with BBᵀ=I, a permutation of six labels, signs and an injective midpoint code with one common orientation. Hypotheses are the literal unit-vector, 2I frame and all-signed-sum maximum conditions plus the credited CUT6 complete facet characterization. It does not formalize the external CUT6 classification, the full identification of this standardized coordinate set with named tetrahedral edge lines, nor the quantum operator reduction. See the corresponding audited [mathematical manuscript](../../Quantum-Information/Nechita-Laurent-Six-Qubit-Measurements-Complete-Tetrahedral-Equality-Classification-20261226/README.md).

[Final theorem source](NechitaNormalize.lean) · [Arbitrary zero triangle](NechitaGeneral.lean) · [Actual cut hull](NechitaCut.lean) · [Midpoint core](NechitaRigidity.lean) · [Build script](build.sh) · [Fresh build output](root-build.txt) · [Independent importer receipt](independent-import-audit.md)

With the official pinned Mathlib cache, set NECHITA_NORMALIZE_DEPS to the package directory and LEAN_BIN to the matching executable, then run bash build.sh. The script builds all four proof modules in a fresh object directory, then independently imports the exact declarations from Check.lean. External priority and peer review remain provisional.
