# Pymar–Sousi–Peres two-sided permuted random walk

[Source paper](https://github.com/blakestone-x/math/blob/52bd317b6a4b1561374a5104ef6e09f6cdc418bd/Probability/PymarSousiPeres-PermutedWalk-TwoSidedExitTime-Counterexamples-20261231/paper.md), immutable Git blob bc334bf08095a799d9bad5f89d8403b2b68be8aa, SHA256 8469fd517605bb157e091ba8ac58680443f6b40120f70bfb766344428481e9d4, 13659 bytes. This package proves the literal two-sided counterexamples and all odd radii n≥3. The one-sided theorem is not contradicted, and no exact maximum over all permutations is claimed.

## Actual probabilistic interpretation

Walk.Model, next and run describe a fair two-successor walk stopped at absorbing states. coinWords_length, coinWords_nodup and coinWords_all give exactly all length-t binary words, each once. survival_exact identifies the survival probability after t steps with the count of those words whose resulting state remains alive, divided by 2^t. expectation is the sum of those actual survival probabilities. expectation_certificate proves the sum converges and equals any nonnegative bounded Dirichlet solution by telescoping the finite residual and proving it tends to zero. finite_expectation_certificate applies this to every finite state type. expected truncated stopping times are independently represented by truncatedHit and averageHit; averageHit_exact and truncated_mean_limit identify the finite uniform-word average and its limit with the same expectation. expectation_unique_real proves uniqueness even among arbitrary real Dirichlet solutions once one nonnegative solution exists. finite_absorbing_path shows every state has an absorbing path.

## Exact source theorem

- identity_expectation: identity permutation mean n² from the middle state.
- radius_three_counterexample: the specified radius-three permutation, mean 14>9.
- radius_four_endpoint_fixed: the specified radius-four permutation fixes both endpoints, mean 49/3>16.
- p3_bijective, p4_bijective, p3_absorbing_paths, p4_absorbing_paths: literal permutations and all explicit absorbing paths.
- odd_family_counterexample and odd_family_actual_truncated_mean: for every odd n≥3, a literal permutation with expected exit time n²+2n−1>n², as the limit of the exact uniform finite-word truncated hit averages. odd_family_absorbing_paths proves existence of an absorbing path from every state in this family. The explicitly verified closed form for the source's parity-path assignment is p(0)=2n−2, p(1)=0, p(2n−1)=2n, p(x)=2n+1−x for positive even x, and p(x)=2n−1−x for other odd x. The piecewise exact mean table oddTime is proved nonnegative and satisfies every equation; oddPerm_bijective proves bijectivity.

The expectation is modeled by exact finite coin-word probabilities and the limit of expected truncated hitting times, not by a pre-assumed solution of linear equations. This finite-horizon construction avoids importing any abstract infinite probability-space model.

## Reproduction

Use Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built imports. Set MATHLIB_ROOT and LEAN_BIN and run build.sh. It compiles every module in an empty temporary module directory, then independently imports the resulting modules and checks identical axiom reports, allowing only propext, Classical.choice and Quot.sound.
