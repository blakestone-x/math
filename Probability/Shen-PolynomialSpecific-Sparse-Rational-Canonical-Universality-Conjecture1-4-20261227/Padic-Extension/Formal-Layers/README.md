# Lean 4: actual p-power filtration and common information-set lift

Independent pinned local replay on 27 December 2026: actual module and fresh standalone importer EXIT 0; all 26 distinct axiom reports use standard Lean axioms only. Two class-valued definition reducibility linter warnings reproduced; no errors, sorry or new axioms. This is not a public clean-checkout CI run.

The actual theorem common_ZMod_information_lifts proves common information-set injectivity for arbitrary p^k-annihilated additive abelian groups under injectivity on each actual quotient layer. The module establishes the p^jG filtration, genuine graded ZMod p quotient, endomorphism-intertwining surjection from the first layer, coefficient congruence, and repeated-residual-slot naturality. Classical primary decomposition/Edmonds packing to obtain each layer's information set and the stochastic moment/limit theorem remain mathematical prose.

Run LEAN_BIN=lean SHEN_P_LAYERS_DEPS=/path/to/pinned/packages bash build.sh.
