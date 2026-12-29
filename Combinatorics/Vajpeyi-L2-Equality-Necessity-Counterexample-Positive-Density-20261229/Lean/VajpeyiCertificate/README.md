# Lean: exact prime modular arithmetic certificate

21 actual declarations: Nat.Prime 8161, verified modular exponent evaluator, all numeric residues used in the witness, multiplicative orders 1360 and 680, exact 5 as (3^247)^2, subgroup membership/nonmembership, density residue-pattern witnesses. Fourier quartic cancellation independently exact checked outside Lean; Chebotarev argument remains audited prose.

Fresh pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a / Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0, 42 standard-or-fewer reports, no new axioms/admissions/warnings. Not a clean public CI or full theorem formalization. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to exact pins, run bash build.sh.
