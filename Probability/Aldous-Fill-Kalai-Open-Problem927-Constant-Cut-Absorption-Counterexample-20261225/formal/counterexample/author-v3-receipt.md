# Kalai numeric downward-kernel negative answer Lean v3, author compile receipt

Exact source /agent_notes/Aldous-Fill-Kalai-Open-Problem927-Numeric-Downward-Kernel-No-Polynomial-Bound-Lean-v3-20261225.lean 29,954B SHA256 dc05e11a035c7d243416a8c5261d7430c737005cca87a5af241d296be733acdb. Retains v1 and v2 unchanged and closes numeric-label equivalence.

Actual compile on 25 Dec 2026: Lean 4.19.0 commit 6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Pinned existing dependency cache used, no clean public checkout/independent replay claimed. From /tmp/fathom-lean-check/project:
PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean --root=/tmp/kalai-r4-lean -o /tmp/kalai-r4-lean/KalaiBranchV3.olean -i /tmp/kalai-r4-lean/KalaiBranchV3.ilean /tmp/kalai-r4-lean/KalaiBranchV3.lean
Exit0, no warnings. No sorry/admit/axiom/unsafe tokens. Olean SHA8a52a8ba4ea19cba375a923545867031ce19a5c44e54e4c503c795c9e3bce847; ilean SHA273e7f81daf4523db4a6f26a13c7727493773924d94cba69a66f2144b09d3e22.

All 25 printed declarations have exactly [propext, Classical.choice, Quot.sound]: numeric_negative_answer, numericMean_eq, numericSurvival_eq, numericCut_ratio, numericCut_image, numericP_row_sum, numericP_downward, numericP_absorbing, flat_time_strict, negative_answer, no_polynomial_bound, fair_binary_counterexample, fair_binary_size, fair_binary_mean, mean_lower, survival_deadline, survival_lower, P_apply, cut_ratio, state_count, outgoing_bound, P_row_sum, P_nonnegative, P_downward, success_unique.

## Actual numeric top theorem
numeric_negative_answer (C : ℝ) (hC : 0<C) (d : ℕ) proves existence of L≥1, let M=2^L and n=M*card(Inner(L,2))+1, with the actual matrix Q on Fin n satisfying simultaneously:
- all entries nonnegative and each entire row sums to one;
- Q(0,0)=1;
- for all i≠0 and i≤j, Q(i,j)=0 (strictly downward source condition);
- for every nonempty D⊆Fin n excluding 0, |D|(n−|D|)/(n × numericCut(D))≤4, where numericCut is the literal outgoing double sum of entries of Q;
- at the explicit numeric start state i0, complete finite path-survival tail sum numericMean(i0)>C (4 log n)^d.
Thus no universal polynomial upper bound in kappa log n for finite downward chains. Original labels 1,...,n and absorber 1 are exactly translated by adding one to the zero-based Fin n labels; no substantive ordering assumption differs.

## How new equivalence is proved
flat maps Fin M × Inner(L,b) by arbitrary inner-index bijection into a contiguous numbered time block using finProdFinEquiv. Its value is innerIndex+B*time, proving strict increase across time levels. flatAll appends absorber at 0 with finSuccEquiv, every transient index positive. numericP transports actual P by inverse bijection, proves nonnegative, row sum, absorbing and downward property directly. numericCut_image proves cut equality by image of complement; numericCut_ratio takes **arbitrary** nonempty numeric subset excluding 0, proves its exact preimage transient subset and cardinality and applies earlier theorem. numericSurvival recursively sums full numeric kernel, base indicator i≠0; induction and finite-sum reindexing proves equivalence to original survival. numericMean sums k in 0,...,n−1 of that recurrence. For every transient start, M≤n and terms k≥M vanish by deadline theorem, so numericMean_eq proves entire numeric tail sum equals previous mean. Log estimate and divergence from exact v2 supply same explicit numeric witness.

## Remaining boundary
This is a formal proof of the original negative answer in standard finite transition-matrix / finite path-sum formulation, not just an abstract time potential. No additional measure-space construction of a probability space is formalized (finite path probability recursion is explicit). The more general prose theorem for every prescribed fixed K>1 and arbitrary asymptotic exponent δ is not fully formalized, though generic b,p kernel cut and survival estimates are present. Independent replay and public clean CI remain separate verification statuses. No peer review or priority claim.

Clean dependency setup: lean-toolchain leanprover/lean4:v4.19.0; lakefile:
import Lake
open Lake DSL
package KalaiBranchProject
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
Run lake update && lake exe cache get && lake env lean KalaiBranchV3.lean.
