# Full finite even-power complete-mapping classification in Lean

**Status:** Actual finite theorem machine-checked. Exact official Lean 4.30.0-rc1, pinned Mathlib and transitive dependencies, fresh two-module proof and independent standalone importer exited successfully; all 31 printed axiom reports standard-only (propext, Classical.choice, Quot.sound), no sorry, admit, or new axioms.

The theorem `KCompleteEven.actual_even_k_classification` proves for every finite semigroup S and every even integer k≥2 that an actual k-complete mapping exists if and only if S is completely regular. The necessity theorem applies for all k≥2 and uses actual Green principal ideals in a finite semigroup: permutations, finite sum size equality, stable Green relations and construction of local identities and inverses. The sufficient direction finds a uniform period, uses the proved Mathlib CRT theorem with residues 1 or 2, and constructs an actual power permutation with its product permutation. No Green group or CRT statement is introduced as an unproved assumption. The unrestricted odd-k converse and infinite-semigroup questions are not covered.

[Main theorem](KCompleteEven.lean) · [Necessity](KComplete.lean) · [Check](Check.lean) · [Exact build](root-build.txt) · [Independent importer](independent-import-audit.md) · [Audited prose manuscript](../../Algebra/Araujo-Et-Al-Power-Complete-Mappings-All-Finite-Even-Powers-Odd-Lift-20261226/README.md)

To reproduce, prepare the official exact Lean and pinned Mathlib cache, set KCOMPLETE_EVEN_DEPS to the package directory and LEAN_BIN to the executable; run bash build.sh. The build creates fresh objects and checks named theorems in a standalone importer. External priority and peer review remain provisional.
