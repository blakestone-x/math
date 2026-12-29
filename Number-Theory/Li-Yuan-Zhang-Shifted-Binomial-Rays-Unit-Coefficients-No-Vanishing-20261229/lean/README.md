# Lean 4: end-to-end generic shifted-binomial nonvanishing

The actual theorem SignedRayShiftFormal.every_shift_nonzero quantifies over a prime p, coprime natural a=b+h with positive b,h and all a,b,h nonzero in ZMod p, arbitrary integer shifts c,d and arbitrary lower bound N. It proves an integer index n≥N and natural K,Ntop with K≤Ntop, K=bn+d and Ntop=an+c whose genuine Nat.choose coefficient is nonzero in ZMod p. This is an unconditional end-to-end proof of arbitrarily large proper **nonzero** shifted binomial coefficients under the paper's coefficient-unit hypotheses.

The formal chain includes the finite cyclic orbit argument, signed representability, carry-free digits, shift arithmetic, internally derived positive unshifted witness, high-digit append, and actual Mathlib Lucas congruence. The manuscript's further recurrence for **every residue** is still prose and uses the source recurrence, not formally verified here.

35 local declarations and 70 axiom reports across proof modules plus independent importers, standard axioms or fewer. Both pinned author and coordinator replays passed without warnings or admissions. Mathlib Lucas was compiled offline from the exact pinned source and already-cached dependencies; build script includes the same offline local compile if needed. The root replays used installed pinned dependencies and independently staged sources; no public clean-checkout CI claim.

Run bash build.sh with absolute LEAN_DEPS and LEAN_BIN paths. The pinned toolchain and package commit checks are embedded in the script. Full.lean and Nonzero.lean are the two proof modules; Check.lean and NonzeroCheck.lean are independent importers. The earlier Shift supplement is superseded and is not part of this package.
