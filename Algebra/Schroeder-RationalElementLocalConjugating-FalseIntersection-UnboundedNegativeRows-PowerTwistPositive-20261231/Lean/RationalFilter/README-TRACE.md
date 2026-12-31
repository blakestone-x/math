# Rational-element filter: exact class-orbit trace sums −1 and −12

This 27-declaration module imports the unchanged RationalFilter62 actual finite group and orbit module. It proves the concrete complex additive-character trace and actual orbit-class sums in both examples.

* `lam` is the product of source additive characters; `tr` is the actual finite sum over common-sign H acting on translations. It is invariant under the action.
* `stratum_trace_sum` proves exactly Σ over elements with support S of tr = |H| (−1)^|S|, by finite product summation and nontrivial additive character orthogonality after scaling by units.
* Actual stratum orbit sets form a disjoint finite partition, and the trace average on each orbit equals its representative trace. `stratum_row_formula` sums one trace per actual orbit and proves |H| (−1)^|S|/L_S, with L_S the actual orbit cardinal from RationalFilter62, including zero support.
* Concrete selected support families are exactly the zero plus four singletons, and zero plus five singletons and the pair corresponding to primes 5,13. The supplement proves the rational and joint-power filter predicates coincide with these support families. The exact row sums are −1 and −12.
* `standardAddChar` constructs the literal additive character on ZMod n using Complex.exp(2πi·val/n); the proof uses exact modular addition and the complex exponential period, and establishes nontriviality for n>1. `concrete_row4` and `concrete_row5` evaluate the actual trace sums on these explicitly constructed characters unconditionally.

The trace on translations is exactly the ordinary induced-character formula from the manuscript, and the trace vanishes off translations for the stated induced representation. The identification with an actual irreducible representation/character and the standard character inner-product theorem are still manuscript arguments, not claimed formal by this module. This scope is stronger than a numeric certificate: it proves the complete group structure, orbit filters and actual complex class-orbit sums, with no independent representation-theory API claim.

## Build
Integrated build-integrated.sh checks unchanged RationalFilter and its Check module, exact RationalTrace and its Check module, builds both named modules, compares all 89 source/fresh-import reports and checks permitted standard axioms. Set LEAN_BIN and MATHLIB_ROOT for pinned Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No native_decide or admitted proof. Fresh integrated named build replay passed all 89 source and 89 import reports; see integrated-replay.log.
