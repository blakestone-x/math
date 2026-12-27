# Lean 4: exact local Sierpiński graph isolation minima

Independent pinned local replay on 27 December 2026: actual finite SimpleGraph module and fresh standalone importer EXIT 0. All 30 distinct declarations use standard Lean axioms or subsets (including one axiom-free declaration). No warnings, sorry or added axioms. This is not a public clean-checkout CI run.

The module encodes the actual six-vertex base and thirty-six-vertex Sierpiński graph and proves robust local lower L=9, R=10 and ordinary optimum 10, including exact feasible witnesses, forced-two-vertex contradiction and row-H robust lower bound 2. The lower bounds use all arbitrary finite selection sets, not exhaustive testing of subsets. Global host-family formulas remain mathematical prose.

Run LEAN_BIN=lean SIERPINSKI_ISOLATION_DEPS=/path/to/pinned/packages bash build.sh.
