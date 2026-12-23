# Actual real-word residual separation, all five practical scales

Actual local ordinary Lean 4.19.0 kernel compilation PASS at 11:07:16 UTC (23 December 2026). The key final theorem is

```lean
RiisAllPracticalNormalizedAssembly.practical_gaps_of_85
  (H85 : ResidualGapBelow ((2:Real)^85) (dyad 40)) :
  PracticalGapCertificates
```

This theorem assembles all five concrete practical-scale certificates, each for actual binary words, not only integer residue proxies. For two nonempty words of possibly different lengths, `ResidualGapBelow H δ` assumes distinct top compositions, absence of canonical dominance and both reciprocal top weights ≤ H. It concludes absolute difference of actual border-profile means ≥ δ times the larger top weight. The five components of `PracticalGapCertificates` are:

- `actual_gap0`: H = 2^(2·10^50), δ = 2^(−43·485) = 2^−20855;
- `actual_stage20879_gap` (previously independently audited and published): H = 2^20879, δ = 2^(−43·149) = 2^−6407;
- `actual_gap2`: H = 2^6430, δ = 2^(−43·87) = 2^−3741;
- `actual_gap3`: H = 2^3763, δ = 2^(−43·85) = 2^−3655;
- `actual_gap4 H85`: H = 2^3677, δ = 2^−40, **conditional on H85**.

The first four are unconditional actual-word residual gap propositions. The fifth is a rigorous contraction from an explicit smaller-scale actual-word gap `H85`, not an assumed fact hidden in a checker. This packet does not establish H85. It also does not close the finite original root window checks or the external specialized Matveev dependency, and is not the full Question 2 formalization.

The normalized real log lattice statements `normalized3763 : NormalizedLattice 3763 13 21 32`, `normalized3677 : NormalizedLattice 3677 13 21 32`, `normalized6430 : NormalizedLattice 6430 14 23 32`, and `normalized0 : NormalizedLattice (2*10^50) 168 212 241` use the exact published circular and CF witnesses. The final successful log records standard Lean/Mathlib axioms [propext, Classical.choice, Quot.sound] only.

## Exact source reconstruction (no binary artifacts)

Run `bash build.sh` from this folder in a writable clean checkout of the **math repository**, or pass repo root as first argument. Official Lean 4.19.0 commit 6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b are pinned. The complete 517-module source closure is locked by individual SHA-256 hashes and topological build order. To avoid duplicating more than 20 MB of historical source archives, the packet uses immutable hash-pinned archive parts from three earlier public packets (T180/T224, CF20879 and B6430), covering 515 exact modules. Those dependencies are present at repository commit `17d1b107bf2bcfb8b3d72749908d7b1ee95bcae4`. Only the two genuinely new Lean sources accompany this packet. `reconstruct.py` checks each archive part, full archive, every source byte and every import, then reconstructs exact named sources only; it never executes archive payloads. The build script verifies and recompiles all 517 modules in dependency order without using author object files. The local source/object receipt authenticates the author compilation; it is not an independent clean-checkout replay. A separate source-scope audit is included when available. No external peer review claimed.
