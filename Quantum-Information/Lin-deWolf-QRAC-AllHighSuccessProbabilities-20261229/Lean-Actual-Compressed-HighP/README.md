# Actual finite complex-matrix QRAC high-success counterexample — Lean

**98 declarations and 196 axiom reports**, independent pinned fresh root replay, 188 standard-only and eight axiom-free, no warnings/errors/admissions/additional axioms. Root SHA256 6ebcac9d910275e16924d2c94ba9cd43c890ee89c200f17f9142612de5133bf4.

[Exact theorem](HighP.lean): `compressed_highP_from_prior` constructs for every real p in (3/4,1) a finite mixed-state complex PSD density-matrix QRAC with dimension at most 2^(n−1) and a universal word-POVM pointwise error above 2p(1−p), conditional on the precise Rødgaard prior compressed obstruction at .75. This verifies actual matrix density/POVM semantics, arbitrary joint POVM slicing, tensor product, block diagonal flag, diagonal parity readout and all-p strict arithmetic, not a surrogate scalar model. Prior Rødgaard construction itself, qubit-space padding, asymptotic lower bound and linear compression strengthening remain prose, as in [parent manuscript](../manuscript.pdf). No pure-state/optimality claim.

Reproduce from this folder: `CLONECHAIN_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`. All eight modules and standalone importer included; [root log](root-replay.log). Internal formal verification, not external acceptance.
