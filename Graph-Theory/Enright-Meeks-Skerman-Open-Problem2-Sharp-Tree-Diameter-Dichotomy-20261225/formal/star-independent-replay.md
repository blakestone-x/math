# Independent actual Lean replay: EMS tailored star scalar v2 (partial formalization)

Exact frozen source /agent_notes/Enright-Meeks-Skerman-Local-Star-Deadline-Exact-Tailored-Scalar-Gadget-v2-Partial-Lean-20261225.lean, 10,373 UTF-8 bytes SHA256 e95cc247b14db838d9e6aec2037dcb9ead840e9b3a47d39e196eb5500f621fd1. Read from durable note; exact bytes piped to sha256sum and Lean --stdin using shell printf '%s' with correctly escaped source; terminal independently confirmed same SHA. No authored code, read-only cloud computer, no source file written or public edits. Geometry coordinated separate compiler jobs.

Lean4.19.0 x86_64-unknown-linux-gnu commit6caaee842e94 Release, Mathlib pinned actual Git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b verified in this same environment. Command equivalent to
```bash
export LEAN_PATH=$(printf '%s:' /tmp/fathom-lean-check/project/.lake/packages/*/.lake/build/lib/lean)
printf '%s' "$EXACT_SOURCE_TEXT" | sha256sum
printf '%s' "$EXACT_SOURCE_TEXT" | /tmp/fathom-lean-check/lean-4.19.0-linux/bin/lean --stdin
```
Exact byte stream SHA above; compiler exit0, no warnings/errors. All7 observed axiom reports:
```
'EMSStar.job_deadline_order' depends on axioms: [propext, Quot.sound]
'EMSStar.tailored_minimum_load' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMSStar.tailored_cut_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMSStar.deadline_pigeonhole' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMSStar.contribution_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMSStar.cut_feasible_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMSStar.exact_minimum_load' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorryAx or extra axioms. Earlier superseded exact v1 source /agent_notes/Enright-Meeks-Skerman-Local-Star-Deadline-Exact-Scalar-Gadget-Partial-Lean-20261225.lean (5876B SHA411d7059a4c02e6e11d303eb408eceaf82a7e82824ef4e40b9f724b07a44cba3) also independently streamed source-only to compiler and passed all4 standard axioms; v2 includes stronger tailored result and is final target.

Statement scope independently inspected: general scalar inputLoad x ℓ w p =1+sum_{i<p}w_i + if ℓ≤p then x else0, hubBefore=1+sum_{i<ℓ}w_i, hubFinal=1+x+sum_{i<b}w_i. For sorted deadlines d with base d(i)≥i+1, natural weights w_i≥1, cut feasibility iff 1+x+b≤k and all positions r≥ℓ satisfy x+r+1≤d_r, via exact permutation pigeonhole. Minimal feasible cut exists, hub-before min1+least cut attained by identity order w=1. New jobDeadline for b=m*a−1 uses h=(i+1)/a, deadline i+1 if h0 else i+1+T_h+1. With a,j,x positive, j≤m, nondecreasing thresholds T, x≤T_j+1 and x>T_h+1 for 0<h<j (least feasible rate), tailored_cut_exact proves least cut j*a−1. job_deadline_order establishes sorted/base conditions. Final tailored_minimum_load gives hub-before ≥j*a for every feasible permutation/weight choice at any valid cut, and exact j*a attained at cut j*a−1 with sorted stars; assumes final capacity 1+x+(m*a−1)≤k. This certifies the exact local scalar gadget arithmetic and minimal-load forcing, not the relation to actual temporal graph ordering/reachability, graph gadget composition, source complexity reduction, or NP-hardness theorem. Those remain prose; label partial Lean only. Exact source replay with pinned existing dependencies is independent local compilation, not clean public build or external review.
