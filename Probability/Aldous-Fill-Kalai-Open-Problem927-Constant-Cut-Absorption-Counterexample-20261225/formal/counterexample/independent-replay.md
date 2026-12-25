# Independent actual Lean replay: Kalai Open Problem9.27 finite-kernel counterexample v2

Date Dec25 2026. Exact frozen source /agent_notes/Aldous-Fill-Kalai-Open-Problem927-Actual-Branched-Kernel-No-Polynomial-Bound-Lean-v2-20261225.lean; independent on-disk source /tmp/kalai-r4-lean/KalaiBranchV2.lean measured 19,583 bytes and SHA256 e8b3bdd39e701f9248fc3dfaafd23832e60727c67a1cd06ffdbd9121dc9807ee. I did not author this Lean file. Attached read-only cloud computer, no public modifications.

Actual compiler identity:
Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release).
Mathlib checkout HEAD independently via git rev-parse: c44e0c8ee63ca166450922a373c7409c5d26b00b, matching project lake-manifest and lean-toolchain leanprover/lean4:v4.19.0.

Independent source-only command:
```bash
export LEAN_PATH=$(printf '%s:' /tmp/fathom-lean-check/project/.lake/packages/*/.lake/build/lib/lean)
/tmp/fathom-lean-check/lean-4.19.0-linux/bin/lean /tmp/kalai-r4-lean/KalaiBranchV2.lean
```
Process exited 0, no warning/errors, no file written. This recompiles exact source through elaboration/kernel (not loading preexisting target .olean), using existing pinned Mathlib dependencies. All 16 explicit axiom reports identical standard Lean axioms; copy of observed terminal:
```
'KalaiBranch.negative_answer' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.no_polynomial_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.fair_binary_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.fair_binary_size' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.fair_binary_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.mean_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.survival_deadline' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.survival_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.cut_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.state_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.outgoing_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_row_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_nonnegative' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.P_downward' depends on axioms: [propext, Classical.choice, Quot.sound]
'KalaiBranch.success_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorry/admit/axiom/unsafe declarations found by source scan, no sorryAx among reports.

Scope inspection: actual finite state type St M L b = Fin M × Σ(j:Fin L),Fin(b^j), with Option none absorber. Success decreases time, increments level and branches among b choices; at deadline/final level absorb. Failure decreases time and resets streak unless deadline. P explicitly sums success branch probabilities p/b and failure 1−p, with absorbing row none. P_nonnegative/P_row_sum establish valid stochastic kernel; P_downward says any nondecreasing time transient transition has probability0. Thus ordering states by time with absorber first, tie arbitrary, gives true strict downward chain. outgoing explicitly sums all y in Option-state universe outside D.image some; absorber included. cut_ratio exactly |D|(n−|D|)/(n outgoing) with finite n count including absorber; denominator strictly positive shown in proof. survival recursively sums P row times next survival, base 1 on transient and 0 absorber, immediate finite Markov survival law (the elementary probabilistic identification is prose). survival_deadline proves no survival beyond time, mean finite sum up to M−1 therefore true complete expected absorption time, not truncated below unverified tail. negative_answer quantifies ∀C>0,d:N, ∃L≥1 with M=2^L, n=card Option(St M L 2), p=1/2, such that every nonempty transient cut ratio≤4 and C(4 log n)^d < mean starting from max deadline zero streak. This refutes every fixed polynomial majorant in κ log n (a polynomial on nonnegative arguments bounded by C(1+x)^d, absorb constant since log n fixed positive and κ≤4). Primary Aldous–Fill Book chapter9 §9.6.3 Open Problem9.27 at https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch9.S6.html exact chain downward, absorber p(1,1)=1, transient cut definition and polynomial question directly checked. No need stationarity or irreducibility (source absorbing). The code formalizes actual branching kernels and full finite survival sums, not only scalar inequalities. Relabeling as {1,...,n} and ordinary probability interpretation are straightforward prose bridges, not separate formal Markov probability-space construction. No claim fresh public dependency build or external verification; exact local source replay with pinned existing dependencies independently passed.
