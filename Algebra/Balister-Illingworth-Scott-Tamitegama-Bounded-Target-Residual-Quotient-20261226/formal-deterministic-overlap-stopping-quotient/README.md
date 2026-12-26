# Lean: deterministic group residual reconstruction core
**Status:** author and two independent fresh-object Lean 4.30.0-rc1 replays passed, 35 + 35 theorem reports, standard axioms only, no placeholders. Dependency pins reused; immutable public replay not yet performed.

Formalizes the actual deterministic nonabelian mechanism of the passive group-reconstruction papers: integer empirical shift overlap identifies the true image subgroup, retained observed rows generate it, no-medium stopping set yields a common exceptional set, Hamming clusters distinguish corrected homomorphisms, simultaneous product kernel is the intersection, and the recovered subgroup is equivalent to the residual quotient. Final theorem conditional on nearby true homomorphisms, observed sample consistency and no medium stopping sets.

Not a Lean proof of probabilistic VC sampling, majority-correction existence, query complexity, matrix polynomial bound or algorithmic runtime. Reproduce with pinned dependencies and Lean executable using BIST_OVERLAP_DEPS and LEAN_BIN, then bash build.sh. See exact wrapper and receipts.
