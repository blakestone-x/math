# Lean 4 actual cubic graph structure and trial-energy bounds

Fresh independent pinned build passed: real simple connected graph, exactly three neighbors per vertex, exact cardinality, actual adjacency quadratic form and norm recurrence, sine trial Rayleigh lower bound and indicator trial exact value. 34 distinct theorem axiom reports, 68 reports across module and importing checker; standard axioms only, no warnings/errors or sorryAx/new axioms observed. See AXIOMS.txt. The spectral Perron and probabilistic bridge-return/range conclusions remain in the audited prose proof, not formalized; arbitrary expander edge-replacement expansion also not formal here.

Reproduce with Lean 4.30.0-rc1 and precompiled packages at the exact commit pins in build.sh. Set CUBIC_BRIDGE_DEPS to the package directory and LEAN_BIN to the executable, then run bash build.sh.
