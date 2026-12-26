# Bezdek–Litvak finite plank Lean author build receipt

26 Dec 2026. After initial reported infrastructure reset, official compiler and exact pinned Mathlib dependencies restored by designated formal lane. I independently recovered exact source from durable notes and iterated direct stdin. Final frozen source <frozen audit artifact> 10630B SHA-256 333aee1de56cf66fad43bad7ed3949bcb1dafe04d2d9155f3317c79d0adb3787. Author compile actual exit code 0, not a proof prediction. Two warnings for unused hr (not proof gaps). Nine principal declarations printed axioms [propext, Classical.choice, Quot.sound] each; no sorryAx, placeholders or custom axioms.

Version: Lean 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release. Actual git HEADs from restored official packages:
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf

Build used direct LEAN_PATH with each pinned package .lake/build/lib/lean and official lean -j1 --stdin. Source exact theorem scope:
coordinate_bound and coordinate_attained identify actual crosspolytope projection interval [-1,1].
crosspolytope_actual_r_cover uses actual closed-plank membership and Finset cardinal count, no coverage hypothesis beyond body membership.
crosspolytope_total_relative_width is actual relative interval length divided by 2.
crosspolytope_cost_strict proves N>r≥2 cost<r.
octahedral_double_cover specializes literal r2,d3, actual every x in CrossBody has coverCount≥2 and relative width sum equals3/2.
fixed_subset_average proves all-k-subset lower bound by cardinal induction and summing deleted-index inequalities, no premise on individual positivity.
subfamily_is_cover proves actual r-fold cover ⇒ every N−r+1 subfamily is a one-cover.
fixed_N_lower_from_Ball concludes N/(N−r+1) bound with sole external hBall premise for one-cover inequalities on actual family. Classical geometric Ball theorem itself NOT formalized; this local combinatorial consequence is.
No formal claim of all convex bodies' all-multiplicity classification, planar 3-fold counterexample, finite-N equality-width necessity, or N<d general projection extension, all of which remain manuscript proofs. Independent cold exact replay requested from formal_recovery3; this receipt reports author build only, not externally accepted or cold replay. No repository edits by this lane. Prior gate separate.
