# Optional independent GAP screen for the exact Sun trade pattern

This supplementary script is designed to enumerate all groups of order divisible by six strictly below 288, using GAP's public SmallGroups library, and attempt to exclude the precise partition used in the order-288 Stone witness: a collection of size-six left cosets, exactly one size-three coset, exactly one size-two coset and exactly one singleton.

**Official GitHub Actions replay: PASS (23 December 2026).** GAP 4.15.1 and SmallGroups were installed in the hosted runner. All 3,104 enumerated groups were assigned one exact exclusion category: 2,761 Sylow obstructions, 299 tower obstructions, 42 exact linear obstructions, and 2 applications of the previously audited S4 quotient theorem. Zero groups remained unresolved. [Permanent replay receipt](CI-RECEIPT-51250833416.md) · [Timestamped program output](sun-gap-screen-ci-51250833416.log) · [GitHub Actions run](https://github.com/blakestone-x/math/actions/runs/51250833416). The independently authored screen uses the companion analytical theorems in several categories; it is not a theorem-independent brute-force proof. The global structural theorem does not depend on this optional replay.

## Run

```sh
gap -q sun_trade_screen.g
```

GAP 4.x with the SmallGrp package is needed. A manually triggerable GitHub Actions workflow template is included; after copying it into the repository's workflows directory, provide the repository-relative script path when manually running it. The workflow installs GAP and gap-smallgrp from the runner package repository, runs the script, and saves the transcript. It deliberately fails the final check if unresolved groups remain.

## Exact tests

1. If the group is solvable and its Sylow 2 or Sylow 3 subgroup has a unique subgroup of that prime order, the audited near-uniform Sylow obstruction excludes this block pattern. These are exact subgroup/element-order tests, not estimates.
2. If the group has a Sylow tower, the audited second-largest-index chain/lcm bound excludes a disjoint family with constant index gcd `|G|/6` and `|G|/6+1` cosets. The script recursively finds towers by removing a full normal Sylow subgroup.
3. For remaining groups, enumerate every subgroup of order 2,3,6. For order six this is complete because an involution and its unique order-three subgroup generate it. Enumerate all left cosets. Normalize the singleton to the identity by translation. Compute exact linear spans over GF(2) and GF(3) of indicator vectors of ordinary size-six cosets. For each disjoint candidate pair and triple both avoiding identity, the difference of the all-ones indicator and singleton, pair and triple indicators must belong to both spans if a trade exists. No such residual implies exact exclusion; an individual surviving residual is only a necessary condition, not a construction.
4. For each group surviving the linear relaxation, search its normal-subgroup quotients and apply the independently audited companion theorems excluding the exact block pattern below order 288 in groups with quotient S4 or below order 432 in groups with quotient S3 × A4.

The script reports separate counts, every exact linear exclusion and its two span ranks, every exclusion by companion quotient, any unresolved group IDs, and progress by group order. A final ALL EXCLUDED line occurs only if it obtained a certificate category for every enumerated group. This case-split screen is supplementary to, not the proof of, the global structural theorem.

No result is asserted for other block sizes, smaller number of cosets, the least unrestricted Sun counterexample, or the integer conjecture. The concrete Stone 49-coset witness is available at [the pinned public construction](https://github.com/blakestone-x/math/tree/27e93463b8a36ceebe4816ce9a4e21e3015b98ff/Discrete-Mathematics/2026-12-23-exact-degrees/cosets).

