# Lean 4: full connected degree-four counterexample family

Independent pinned local replay on 27 December 2026: both actual proof modules and fresh standalone importer EXIT 0. All 86 distinct named declarations depend only on standard Lean axioms or subsets, including an axiom-free declaration. No warnings, sorry or added axioms. This is not a public clean-checkout CI run.

The full arbitrary auxiliary-host family uses actual finite SimpleGraph adjacency, explicit ordinary and artificial edge constraints, local robust packing, disjoint global counts, exact lower/upper minima, and actual connectedness and degree at most four for the path family. The theorem full_pair_path_family gives exact L=52r²−6r and R=52r²−4r, and unbounded_path_family_gap proves the negative answer to Problem 6.4. The universal gap upper bound and disjoint padding in the paper are not formalized here.

Run LEAN_BIN=lean SIERPINSKI_HOSTS_DEPS=/path/to/pinned/packages bash build.sh. The unchanged local module is included, and the script verifies exact Lean and dependency pins before fresh compilation.
