# FPT partial Lean v2: genuine centered tilt existence and actual block capture

Exact source /agent_notes/Frieze-Pegden-Tkocz-Simplex-Barrier-Centered-Tilt-Block-Capture-Partial-Lean-v2-20261225.lean, 16367 UTF8 bytes SHA256 aedb0254df97fb07d0eb1a0720120d0188989dc6a1650117a45ecac70b37cba2. Supersedes v1, preserves previously checked proof bodies (adds imports and new lemmas). Independently written; no external Pegden source copied.

Actual Lean4.19.0 commit6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Command from /tmp/fathom-lean-check/project:
`PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean /workspace/scratch/01fd41cb57a8/FPTBarrier.lean`
Exit0 with all thirteen reported theorems standard axioms only, no warnings/errors:
tilt_log_normalization, reciprocal_rate_sum, barrier_nonnegative, tilted_variance_bound, cramer_rate_scalar, cramer_rate_reciprocal, tilted_density_identity, tilted_density_dominates, tilted_integral_transfer, exists_centered_tilt, through_point_has_positive, through_point_centered_tilt, block_capture_amplification each [propext, Classical.choice, Quot.sound]. Grep no sorry/admit/axiom declarations. 

New compared to v1:
- exists_centered_tilt proves actual existence of t>0 for finite b with Σb<0 and some b_i>0 such that every tilted rate 1−t b_i>0 and Σ b_i/(1−t b_i)=0. Explicit finite T=S/(B(S+B)), S=1+Σ|b_i|, B=max b_i>0. On [0,T] rates strictly positive, f continuous and f(0)<0, f(T)>0 because maximizing coefficient contributes S+B and others ≥−Σ|b_i|. IVT supplies t>0. No assumed intermediate value, no artificial hypothesis beyond the actual proof's negative-mean/positive-coefficient case.
- through_point_has_positive derives positive coefficient when all x_i>0, Σ b_i x_i=0 and Σb<0. through_point_centered_tilt combines t existence, centered variance ≤m², and actual ENNReal integral comparison for arbitrary base measure including restricted halfspace volume. This closes the deterministic and integral-transfer sub-argument of paper Eq.(11) lower depth, except analytic bound on tilted Laplace integral and actual measure transport.
- block_capture_amplification defines actual failure of convexHull ℝ of the entire finite sample, indexed k blocks each r, and failure of any block. Monotone hull inclusion yields allBlockMiss⊆Set.pi of block misses; exact Measure.pi_pi product measure gives probability ≤2^{-k} assuming one block miss ≤1/2. This establishes Eq.(14)'s block amplification for k independent blocks each with common block law ν. If ν=product uniform sample laws, the same formal statement applies directly. Flat indexing equivalence and arbitrary remainder are not asserted in this file. No assumption about event measurability is needed for outer measure monotonicity/product identity in finite sigma-finite measure product, nor does this claim a proof of HLO median sampling theorem.

Remaining: actual simplex volume law/exponential transport (prior Pegden formalized at his pinned versions), log-concave density lower bound and moment identities, HLO sampling theorem, infimum halfspace depth and pointwise probability integration, Berry–Esseen, quantitative convergence and full sharp upper e^γ not yet formalized. Partial Lean verification ONLY.

Replay clean project with lean-toolchain leanprover/lean4:v4.19.0 and lakefile:
import Lake
open Lake DSL
package FPTBarrierProject
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
Place exact file as FPTBarrier.lean, run lake update; lake exe cache get; lake env lean FPTBarrier.lean. Current proof replay used existing pinned object cache, no public source replay yet. Root should independently replay before public verified tag for these specific lemmas. External prior repo separate inspection and build attempt detailed in v1 receipt.