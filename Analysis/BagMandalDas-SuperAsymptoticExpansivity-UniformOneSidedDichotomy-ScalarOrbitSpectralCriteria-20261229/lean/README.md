# Lean verification: finite-power exponential dichotomy

Ten declarations compiled and independently imported with Lean 4.30.0-rc1 and pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 20 axiom reports standard only; no admissions or added axioms.

The checked statements establish upper and lower iterate bounds in arbitrary normed groups, positive one-step lower bound from an expansive power, finite block-power estimates, and full uniform exponential constants from a single strictly contracting or expansive power, including zero contraction. The mixed diagonal squared-Euclidean counterexample is verified at every integer power.

Connected-sphere necessity, Banach spectrum/minimum-modulus criterion and SOT density proof remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled packages at pinned commits.
