# Lean verification: Boolean extinction and immortal-token invariants

Eighteen declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 36 axiom reports contain only the standard Lean axioms. No admissions or added axioms.

The checked statements establish exact finite extinction-tree detection, monotone Boolean iteration from empty and stabilization by species count, immortal replacement necessarily having an immortal child, and immortal-token count monotonicity under literal replacement, immigration and permutation transitions with multiplicities. Mutual reachability forces conservation; an immortal replacement must have exactly one immortal child and communicating immigration zero immortal children.

The stochastic interpretation of extinction, SCC/closed class graph classification, marked PGF, continuous-time and recurrence limits remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and libraries at the pins.
