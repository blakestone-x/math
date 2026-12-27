# Local Lean verification of the actual cap scalar and positive integral kernel

`VertexMonotonicityScalar.cap_scalar_contradiction` verifies the scalar consequence of the actual cone and subsolution inequalities (5)/(7) for every d≥4; `vertexKernel_integral_positive` verifies positivity of the actual interval integral in the strict expected-vertex lower bound. It includes exact finite comparisons, dimension-unbounded integer-power proof, and weighted geometric identities. The geometric cap derivation, volume formula, and probabilistic conclusion remain prose.

Author elaboration and independent fresh local pinned module/importer both returned exit 0, 26 distinct standard-only axiom reports and no compiler warnings. No `sorry`, `admit` or native decision axioms. These checks do not formalize the entire parent result and are not public clean-checkout CI.

Reproduce with Lean 4.30.0-rc1 and the nine package pins in `build.sh`; set `VERTEX_MONOTONICITY_SCALAR_DEPS` and `LEAN_BIN` to the pinned cache and compiler, then `bash build.sh`. [Full axiom report](AXIOMS.txt).
