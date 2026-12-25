# Kalai actual kernel negative answer Lean v2, author compile receipt

Exact source /agent_notes/Aldous-Fill-Kalai-Open-Problem927-Actual-Branched-Kernel-No-Polynomial-Bound-Lean-v2-20261225.lean, 19,583 bytes SHA256 e8b3bdd39e701f9248fc3dfaafd23832e60727c67a1cd06ffdbd9121dc9807ee.

Lean 4.19.0 commit 6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Existing pinned dependency cache, independent replay/public clean checkout not yet asserted. From /tmp/fathom-lean-check/project:
PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean --root=/tmp/kalai-r4-lean -o /tmp/kalai-r4-lean/KalaiBranchV2.olean -i /tmp/kalai-r4-lean/KalaiBranchV2.ilean /tmp/kalai-r4-lean/KalaiBranchV2.lean
Exit 0, no sorry/admit/axiom/unsafe tokens. Olean SHA 2b218ce267184b3f6400e3033a2d2444cb8ef1ec00f56c2b8bcbd646074efacd, ilean 8eca8362e4cb06da87a6670aade3706f091b2d52d1c05cc5c7f176589a1e56c1. All 16 printed declarations standard [propext, Classical.choice, Quot.sound]: negative_answer, no_polynomial_bound, fair_binary_counterexample, fair_binary_size, fair_binary_mean, mean_lower, survival_deadline, survival_lower, P_apply, cut_ratio, state_count, outgoing_bound, P_row_sum, P_nonnegative, P_downward, success_unique.

## What v2 adds
Retains entire exact v1 finite state construction, actual stochastic kernel, cut and tail-mean proofs. Adds actual no-polynomial-growth contradiction: for each C>0 and natural d, let A=4 C 8^d>0. Mathlib tendsto_pow_const_div_const_pow_of_one_lt yields for sufficiently large integer L, A L^d<2^L. With n the exact actual state count, 1<=n<=(2^L)^2 implies 0<=log n<=2L log 2<=2L. Therefore C(4 log n)^d <= C(8L)^d <2^L/4<=mean. Top theorem negative_answer packages the SAME explicit L witness with every original cut ratio <=4 (all nonempty transient subsets) AND complete finite path-tail mean strictly greater than C(4 log n)^d. Since fixed polynomial growth is dominated by a positive monomial for large arguments, this negates the sought universal polynomial upper bound. Actual kernel and tail recurrence: see exact v1 receipt, retained unchanged except imports/open namespace and the new final two theorems.

Scope caution: finite-kernel interpretation, stochasticity, strict time descent, exact counting and finite mean path-sum are machine checked. Relabeling all finite states by integers with downward order follows from strict time decrease, but no separate explicit numeric label bijection formalized. No full measure-space realization, and general every fixed K>1 or arbitrary exponent δ from prose not separately formalized (general b,p cut and survival inequalities are). Independent replay and clean public CI still advisable.

Clean project setup: lean-toolchain leanprover/lean4:v4.19.0, lakefile:
import Lake
open Lake DSL
package KalaiBranchProject
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
Run lake update && lake exe cache get && lake env lean KalaiBranchV2.lean.
