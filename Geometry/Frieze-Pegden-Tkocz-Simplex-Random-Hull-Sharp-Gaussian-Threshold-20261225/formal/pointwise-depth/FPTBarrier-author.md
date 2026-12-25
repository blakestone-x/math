# FPT partial Lean v3 actual verified analytic transfer + normalized barrier

Exact source /agent_notes/Frieze-Pegden-Tkocz-Simplex-Barrier-Centered-Tilt-Block-Capture-Partial-Lean-v3-20261225.lean, 20803 UTF8 bytes SHA256 391ca719bbc85278ea66ebe38bb21c21a0ddc732a17fcd4f6ac17011623119da. v2 proofs unchanged; adds one import and three substantive declarations. Independently written.

Actual Lean4.19.0 commit6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; command from /tmp/fathom-lean-check/project:
`PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean /workspace/scratch/01fd41cb57a8/FPTBarrier.lean`
Exit0, no warnings/errors; all sixteen #print axioms outputs [propext, Classical.choice, Quot.sound], including every v2 theorem and new tilted_laplace_lower, barrier_normalized_identity, barrier_normalized_upper. Grep no sorry/admit/axiom. Source itself compiled from scratch against pinned dependency cache. Root independently replayed v2, v3 needs separate delta replay. 

New scope:
- tilted_laplace_lower proves actual nonnegative Lebesgue integral over [0,∞) of exp(−z) f(z) ≥ c exp(−1)/(9(1+s)) if s>0, c≥0 and f≥ c/s on [0,s/9]. The theorem explicitly assumes the local density bound (the cited Lovász–Vempala log-concavity anti-concentration result), does not prove it. Proof integrates constant lower bound on [0,min(s/9,1)], exact volume_Icc, monotonic integrals. This is paper Eq.(11) tilted Laplace step with explicit constant.
- barrier_normalized_identity proves the actual normalized positive-coordinate vector barrier B(e/Σe)=m log(Σe/m)−Σlog e exactly (Eq.15). No distribution assumption.
- barrier_normalized_upper proves B(e/Σe)≤Σ(e_i−1−log e_i) deterministically via log u≤u−1, as used in Eq.(4) exponential error Chernoff calculation.
This v3 supplements v2's centered tilt existence/normalization/variance, product exponential likelihood ratio, arbitrary restricted-measure integral transfer, and finite-product block amplification. Source and v2 receipt record full inventory and replay. STILL NOT machine-checked: centered log-concavity local density lower bound itself, actual probability transport from exponential product to uniform simplex, HLO median sampling theorem, full halfspace depth/capture probability, gamma moments and CLT, upper threshold in original sampling model. Only actual partial lemmas machine checked.

Replay independent clean project with lean-toolchain leanprover/lean4:v4.19.0 and lakefile:
import Lake
open Lake DSL
package FPTBarrierProject
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
Place exact FPTBarrier.lean, run lake update; lake exe cache get; lake env lean FPTBarrier.lean. 
External Pegden prior clone pinned Lean4.30.0-rc1 Mathlib a090f46…; cache download completed all 8286 objects, lake build Tablet still running at time of v3 freeze; no license file seen, so no external code reused or integrated. External build status separate from these proofs.