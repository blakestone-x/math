# Lean verification: exact finite erasure transport and branching survival products

Sixteen declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 32 axiom reports standard only, no admissions or added axioms.

The checked statements establish exact minimum finite support ℓ1 coupling cost when a componentwise monotone coupling exists, exact nonnegative erasure cost, and finite offspring survival-product bounds with pairwise quadratic identity and cubic remainder for an arbitrary offspring list including repeated children.

The continuous-time branching process, Perron–Frobenius estimates, asymptotic survival, genealogy erasure and infinite-state TV/W1 limits remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` using compiled Mathlib and packages at the exact pins.
