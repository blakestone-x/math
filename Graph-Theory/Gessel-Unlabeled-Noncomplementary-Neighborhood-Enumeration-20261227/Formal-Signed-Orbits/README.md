# Lean 4: actual signed-neighborhood fixed graph orbit count

Independent pinned local replay on 27 December 2026: actual graph module and fresh standalone importer EXIT 0; all 31 distinct reports use standard Lean axioms or subsets, including 10 axiom-free declarations. No warnings, sorry or added axioms. This is not a public clean-checkout CI run.

The proof covers actual simple graph row XOR constraints, the exact signed graph quotient bijection, genuine unordered-pair permutation action, return-orbit equations, one-cycle XOR parity and independent orbit product. The theorem fixed_signed_graph_orbit_count gives the actual fixed-graph count 2^(number of orbits) conditional on a supplied orbit decomposition and compatibility; incompatible parity gives no graph. Weighted edge factors, invariant-poset Möbius and Burnside summation remain mathematical prose.

Run LEAN_BIN=lean SIGNED_NEIGHBORHOOD_DEPS=/path/to/pinned/packages bash build.sh.
