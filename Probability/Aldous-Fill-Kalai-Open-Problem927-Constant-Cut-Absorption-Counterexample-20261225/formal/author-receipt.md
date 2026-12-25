# Kalai AF 9.27 boundary Lean artifact v1, author compile receipt

Exact source /agent_notes/Aldous-Fill-Kalai-Open-Problem927-Boundary-Actual-Finite-Kernel-Tail-Mean-Lean-v1-20261225.lean, 9283B SHA256 54fc52c03a5ae042ebd688034d48bc4f18499e800b30bd845770b33813cd8959.

Actual build 25 Dec 2026: Lean 4.19.0 commit 6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, existing pinned cache, separate source/output directory /tmp/kalai-r4-lean. From /tmp/fathom-lean-check/project:
PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean --root=/tmp/kalai-r4-lean -o /tmp/kalai-r4-lean/KalaiBoundary.olean -i /tmp/kalai-r4-lean/KalaiBoundary.ilean /tmp/kalai-r4-lean/KalaiBoundary.lean
Exit 0. No sorry/admit/axiom/unsafe tokens. Olean SHA b7e7586a7c18f7872c4d0ce319f1b8807643d28be2a0ac2167eac16b35cf0c92, ilean d4a50acf3e58928f0d1418642eb0d32d0502b7136b6ad86bbeb068c6e43788fd. Eight printed reports exactly [propext, Classical.choice, Quot.sound]: kalai_ratio_kernel, tail_sum_eq_mean, survival_zero, kalai_full_kernel, mean_unique, cutMass_eq, kalai_boundary, mean_geometric_bound.

Top theorem kalai_ratio_kernel quantifies over N transient vertices 0,...,N-1 and full N+1-state matrix p (absorbing index N only used as possible destination; its row unused). Every transient row has sum 1, entries in [0,1], prohibited nondecreasing transient moves zero. For every i>j transient, ratio 2((N:ℝ)+1-2)/(((N:ℝ)+1)*cutMass N p i j) <= 1+a/((N:ℝ)+1) with a>=0. cutMass is literally sum of both rows to states outside {i,j}; cutMass_eq proves equality to 2-p(i,j), positive by p<=1, hence original ratio implication. survival p k i is actual finite transient path-weight recurrence, 1 at k=0, next sum over j<i of p(i,j) times previous survival. survival_zero proves it vanishes for k>i, all N. tail_sum_eq_mean proves sum for k in range N equals unique recursively defined absorption mean (not a free hypothesized mean). The geometric bound by strong induction matches the binomial-series prose argument with exact geometric sum; exp bound follows 1+c<=exp c. Thus for every transient i the exact finite path tail sum is <=exp(2a+4), specializing a=0 to e^4. Original global kappa assumption implies all required pair cuts immediately. N=0 transient condition vacuous; N=1 no pair cuts and tail mean 1.

Scope: finite-kernel path probability and mean recurrence are formalized, not measure-theoretic construction of a probability space/CTMC (unnecessary for finite strictly downward process). The K>1 family is not formalized; don't label full classical counterexample Lean-proved. This is the complementary uniform endpoint theorem, not independent new open-problem resolution. The author compile is not independent fresh checkout replay.

Clean dependency setup: lean-toolchain leanprover/lean4:v4.19.0; lakefile:
import Lake
open Lake DSL
package KalaiBoundaryProject
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
Run lake update && lake exe cache get && lake env lean KalaiBoundary.lean.
