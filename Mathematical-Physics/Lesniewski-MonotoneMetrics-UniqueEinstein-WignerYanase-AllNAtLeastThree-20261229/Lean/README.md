# Lean verification: algebraic Ricci rigidity

The full proof and standalone importer compile on Lean 4.30.0-rc1 and pinned Mathlib. Fourteen actual theorems; 28 axiom reports, all standard Lean axioms only. No admissions or additional axioms. The central algebraic steps are the two-variable rank-one kernel decomposition, tangent-isotropic projector formula, pair matrix off-diagonal equality and degree-minus-four rigidity for all n≥3. The flag-chart Koszul computation, geometric reduction and final Wigner–Yanase identification remain prose; the full differential-geometric theorem is not claimed Lean-formalized.

Run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. All dependency commits are checked; packages must have their Mathlib artifacts built or fetched. See `receipt.txt` for actual independent file and importer output. Source SHA-256: 412b230ca3f8fa386215a4c20089de990b6b0f7e9adf0670e76510d21069f6ac.
