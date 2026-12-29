# Actual stable roommate rank transfer and cubic completion in Lean

**Status:** Mathematical theorems on the actual finite strict reciprocal preference model, not an abstract color toy. 5 proof modules plus standalone importer, 59 checked declarations and 118 axiom reports in independent clean author and research director builds (70 standard-three, 12 propext+Quot.sound, 18 propext, 6 Quot.sound, 12 none). No warnings, errors, admissions or new axioms.

- `Instance` encodes literal reciprocal ranked edges, simplicity, distinct neighbors, and incoming first choice; `Matching` is genuine optional-partner reciprocity and `Stable` asserts no acceptable blocking pair. Stability implies perfect matching on this class.
- `Roommates.family_iff_prefix` proves exactly the full-family equivalence with proper edge coloring and complementary prefix/suffix condition.
- `Roommates.cubic_pair_completion` completes a given pair to a triple, preserving both original stable matchings, on the stated complementary-rank cubic model with first-choice permutation.
- `Transfer.lean` proves cardinalities, disjointness and connector transfer of top/bottom color sets.
- `Circuit.lean` proves odd/even source Kneser homomorphism soundness from the explicit connector neighbor equations and source circuit hypotheses. The clone orbit is proved by actual prime `ZMod` propagation. It does not assert graph construction, Kneser converse, or NP-completeness class inference already formalized.

The parent manuscript's literal construction and converse, classical graph-homomorphism hardness and complexity inference remain prose or future packages. Lean 4.30.0-rc1, pinned dependencies in build.sh. Set CLONECHAIN_DEPS and LEAN_BIN to the pinned packages/binary and run `bash build.sh`. Each replay builds in a fresh temporary directory.

Director root log SHA-256 ebfe041692e173f42d155f355cbbdbd060b4c80cc6b9c475fe467d91f0809796. Author log and exact sources included. AI-assisted proof, external review pending.


**Subsequent Lean result:** [actual odd/even graph constructors and exact gadget equivalences including converse](../Lean-Exact-Odd-Even-Gadget-Equivalence/README.md). The source compiler and complexity inference are separate.
