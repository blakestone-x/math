# Verification scope

The final corrected mathematical proof and exact finite checker were independently reconstructed/replayed. Checks covered the source one-core reduction, both lower constructions, the global-to-actual maximum parameter inequalities, raw edge capacity and deficit, weighted zero/one-incidence counting (including vertices in no selected support), all analytic endpoint inequalities, the four-large-support overlap bound, exact integer partition pruning, and the complete membership-class recursion.

The final checker exhausts 320 candidate partitions, uses exact membership-class recursion on thirteen, excludes nine and finds four two-support exceptions. Independent replay without the initial F-prune exhausts 17,159 partitions and returns the same thirteen exact recursion cases and four exceptions.

Primary source Hu–Wang arXiv:2612.46101v1 states the remaining divisible-by-three diagonal problem and credits the exact reduction to DeBiasio–Gyárfás–Sárközy JCTB 146 (2021). The live research registry, current repository and focused historical/current literature were checked for the full remaining diagonal theorem; the source's already known cases and large-r threshold are explicitly credited. External priority remains provisional.

This is a prose proof plus exact finite certificate; not a Lean formalization or external peer review. Two TeX passes and all rendered pages were checked.
