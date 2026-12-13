# Scope, correction and checks

**13 December 2026.** The proof concerns the seed-independent eventual leading-8 decision in [Shannon’s A369303](https://oeis.org/A369303). Its inputs are the project’s earlier proofs of the block shapes and stabilization, existence of an earlier clean record, the mixed-leading selector bound and the slope-6/5 growth bound. It does not assume that a short artificial trial has the eventual bit.

## Correction during review

The first draft used only the total of an already matched suffix subtree and set all three partial extrema to zero. That shortcut is invalid in general with positive drift. A last digit inside the chosen set can give a positive term even after a match. The corrected certificate combines the full tuples of all ten final digits and repeats the resulting tuple recursively. This computes all partial extrema as well as the total. The two drifted maxima, before dividing by 10,000, are 527014329588900 and 1314830304072240. Both fit the stated bounds. All eight marker checks were rerun after the correction. The rank inequality and program also use the full rounding allowance of three.

## Proof dependencies and possible failure modes

- The score identity keeps both the hole indicators and the two selectors pending at the endpoints. It applies only on intervals with the same leading digit throughout. An outside choice adds one to the score, so its sign is important. Each use starts after the last such choice or at a time with a separate initial bound.
- In the nine-pair argument the eighth-rank strip calculation bounds the holes above the ninth threshold, which include every nonbare hole when the singleton is last. The reset estimate counts all values avoiding eight specified pairs above the last singleton that took a nonbare value. This still works if that value matched several pairs.
- For one or two missing types, each prior level still contains every eligible earlier hole. The four-digit selector estimate applies on that previous level. The budget proof first clears its remaining holes below the new interval. At a first failure in the new interval, the pair inequality is proved before the individual inequalities. Universal contact can advance the maximum by one, which costs 0.1 in the budget.
- The global rank bound does not force a clean start by itself. The last level must have enough consecutive records after clearance to set both pending digits. The crossing argument then allows other leading digits and retains the exact surviving earlier holes across all eight trials.
- The cutoff-switch lower bound concerns partitions preserving the order of the separate last-answer cutoffs. It imposes no bound on methods that process many switches together. In particular the two types in the lower bound can be coalesced during their common prefix.

## Replays

The [arithmetic transcript](verification.txt) records the rank, marker and budget checks. In [check.py](check.py), cumulative sums over literal words verify total, prefix, suffix and interval extrema for 88 four-digit cases, including already matched subtrees. A separate direct simulation tests all 511 nonempty sets of pair types for each leading digit, over 150 answers in each history. Of the 4,599 identities, 2,295 have outside choices. The [short trial program](trial.py) preserves the earlier 90-cutoff representation and compares its exact choices and final hole identities with a literal search in 24 artificial windows.

The prescription still requires an infeasible number of individual choices if replayed directly. The eventual bit remains open. The next target is a joint transition for locally equivalent queues that also determines their separate cutoffs once their eligibility diverges.
