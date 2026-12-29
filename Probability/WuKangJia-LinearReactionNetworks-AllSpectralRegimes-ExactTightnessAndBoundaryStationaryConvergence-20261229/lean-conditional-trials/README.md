# Lean verification: conditional trial product and harmonic lower tail

Eleven declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 22 axiom reports contain only standard Lean axioms. No admissions or extra axioms.

The checked mathematics covers arbitrary finite history-dependent Bernoulli trial trees with conditional success-probability lower bounds. It proves the conditional product transform, Markov lower-tail inequality, exponential product control, harmonic step and dyadic growth, and the explicit lower-tail bound for trials with inverse-time conditional success probability. It makes no independent-trial assumption.

The continuous-time protected-lineage construction and full all-regime stationary-convergence theorem remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` using compiled Mathlib and dependencies at the pins displayed.
