# Riis p = 1/16: exact conditional all-length reduction and unconditional short-range exclusion

This is a **local Lean 4.19 kernel-checked partial formalization**, with independent source-scope audit supplied separately. It is not a proof of the full equal-length nontransitivity conjecture. The mathematical question is Riis's original strict triangle exclusion for an unfair coin with one-probability `p = 1/16`, using the original race function `RiisUnequal.W`; no arithmetic surrogate is substituted in the final statements.

## Actual checked results

- `RiisFiniteRootSmall.no_triangle_small`: for all three original bit words `a b c` and every natural length `n < 16`, no strict cyclic triangle `1/2 < W p n n a b`, `1/2 < W p n n b c`, `1/2 < W p n n c a`. **Unconditional**, including every short length, not just enumerated witnesses with stipulated composition. The outer source bridge uses the already formalized low-count exclusions; exact standard kernel `nCheck 0` through `nCheck 15` is discharged, with individually checked composition rows for 11–15. The Std mirror is proved equivalent to the original finite checker (`RiisSmallHighCountStd.nCheck_eq`). See `RiisFiniteRootSmall16Formal.lean`, `RiisFiniteRootSmallFormal.lean`, and `RiisSmallHighCountStdBridgeFormal.lean`.
- `RiisCombined49Actual.rank_of_adaptive_combined40`: actual original race orientation gives strict rank increase for genuine same-length words under the precise stated guards `n ≥ 16`, equal one counts ≥ 4, at least one zero, and reciprocal top weight `< 2^51`, if `K` below holds. The earlier root windows through 55 are reduced to **combined bands 0–40** using the separately published medium-scale theorem and exact count-sensitive tail inequalities. This is conditional on the numerical certificates, not their assertion.
- `RiisAdaptiveQ2Reduction.no_triangle_of_adaptive_certificates`: all natural lengths and all original bit words, using the exact original race function, under `K`, `P`, and an effective-log lattice bound `L`. This integrates the actual short, low-count, rank, medium, practical, and global tail source implications.
- `RiisRawMatveevApplication.effective_of_raw`: actual `EffectiveLogLattice S` for every real S ≥ 0 under the explicit `RawMatveevBounds` contract. It checks positive weights, raw coefficient and period-height inequalities, nonzero logarithmic forms via injectivity, and the exact exponent constants. **The raw contract itself is an assumption, not a theorem proved here.**
- `RiisAdaptiveQ2Reduction.no_triangle_of_raw_matveev`: the final exact original-W conditional statement, for all natural lengths. Three remaining input families are written in the Lean theorem itself; no hidden axiom or proof placeholder.

```lean
theorem no_triangle_of_raw_matveev
    (K : ∀ j ≤ 40, CombinedWindow j)
    (P : ResidualGapBelow ((2 : Real)^85) (dyad 40) → PracticalGapCertificates)
    (M : RawMatveevBounds) (a b c : Bits) (n : Nat) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a)
```

## Exactly what remains

1. `K`: every combined numerical window j=0,…,40. `CombinedWindow` is a typed structure containing actual rows, full per-band row coverage, sortedness, and a successful complete sweep checker. The current packet defines and transfers it, but does **not** supply the full numerical family. Earlier published original-window checks are different assertions and do not automatically fill this stronger combined family.
2. `P`: the implication from the 85-bit residual gap to all five practical residual-gap certificates. The prior [actual practical assembly source packet](../Riis-Lean-Actual-Practical-All-Five-Assembly-1108/) was locally kernel-checked before this recovery and contains that implication. Its historical dependencies are being reconstructed. This packet explicitly accepts `P` as a hypothesis and does not imply it has been composed into this exact build.
3. `M`: an explicit raw rational logarithm bound, for two bases 16 and 15 plus one positive rational factor:
   - homogeneous nonzero form `m log 16 + k log 15`, coefficients bounded by `B ≥ 1`: absolute value greater than `exp(-10^10 (1+log B))`;
   - nonzero three-log form `m log 16 + k log 15 + log(a/b)`, positive natural `a,b`: absolute value greater than `exp(-2·10^12 (1+log B)(1+max(log a,log b)))`.
   The adapter uses this **conditional** contract. Classical Matveev rational logarithm bounds motivate these constants. An external formalization was located (`jcobosmeta/lean-matveev-theorem`, commit `4ecdc9f1dc6bac40a7f61ca41f620b176704e550`, Lean 4.36), but is not imported, not independently compiled here, and not part of this 4.19 proof closure. The exact mathematical mapping to the candidate external theorem is documented separately; no external kernel validation or full conjecture claim.

## Source and reproduction

540 exact research-source modules (465 byte-identical from the [medium-scale base packet](../Riis-Lean-Actual-Adaptive-Medium-Scale-Gap40-85-1400/), exact immutable snapshot `3f6c9b1ed1b48f20c3b018cbd091b0c6430dbcec`, plus 75 new source files in `Riis-Adaptive-Q2-Reduction-Delta.tar.gz`). The source lock and build order cover the complete transitive module closure, excluding pinned upstream Mathlib/Std. No research `.olean` objects are distributed. The author-object lock records locally built exact object hashes and source provenance; it is historical evidence, not a guarantee of cross-machine byte equivalence. `author-kernel-replay.txt` gives the actual successful new checks, and the prior base packet gives earlier provenance. No successful hosted CI or independent clean *rebuild* is claimed for these 540 files.

From a clean public checkout, install the pinned official Lean version (via elan), Python is not required for this build, and run `bash build.sh` in this directory. This verifies manifest/base archive SHA256, extracts exact source closure, fetches pinned Mathlib cache, compiles every source in order (single Lean job) and requires the exact final axiom report. The upstream cache may require disk and network access. The author check ran on x86_64 Linux with peak RSS about 5.2 GB for the final all-length source; complete fresh rebuild can be substantial. It does not dispatch a workflow or send data externally except normal pinned package retrieval. The expected final axiom report contains only `propext`, `Classical.choice`, and `Quot.sound`; the explicit theorem hypotheses `K`, `P`, `M` remain hypotheses regardless of this standard report. Neither standard axioms nor a successful compiler result alone implies that those hypotheses have been discharged.

Primary question/source and previous formal research context: see the prior medium and practical source packets and their bibliography; the result here changes exact formal coverage, not novelty priority or external acceptance. All proofs are offered for mathematical review. No external expert acceptance is asserted.
