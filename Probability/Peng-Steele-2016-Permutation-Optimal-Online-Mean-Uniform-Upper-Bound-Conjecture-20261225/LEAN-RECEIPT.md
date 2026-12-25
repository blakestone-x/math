# Peng–Steele 2016 strict all-n upper residual — actual Lean certificate
Date 2026-12-25 UTC. Exact formal source `/agent_notes/Peng-Steele-2016-Permutation-Uniform-Strict-Upper-Bound-Lean419-20261225.lean`, 21525 bytes, SHA256 `097255e40d4d897561b7f159d69f5734b9e6c3d3d0f4834f7a785485a4c006b7`. Mathematical source 6532 bytes SHA414417… `/agent_notes/Peng-Steele-2016-Permutation-Optimal-Online-Mean-Uniform-Upper-Bound-Conjecture-Review-20261225.tex`; original Peng–Steele Proc AMS 144 (2016) 4973–4982 DOI 10.1090/proc/13104, Eq7 and residual conjecture after Eq23 on p4981.

## Exact theorem and scope

```lean
PengSteeleUpper.strict_upper_ascending (v : ℕ → ℝ) (h0 : v 0 = 0)
  (hb : ∀ (n : ℕ), v (n+1) =
    (List.map (fun k => max (v n) (1+v k)) (List.range (n+1))).sum / (↑n+1))
  (n : ℕ) (hn : 0<n) : v n < √(2*↑n) + Real.log ↑n / 6
```

Actual Eq(7) with reversed rank, n+1 admissible ranks, no extra hypotheses or numerical approximations. `strict_upper` uses descending index n−j and `range_reflect` proves the two exactly equal. All positive n including finite base are verified. `supersolution` proves actual clipped gain sum H at every n≥8, not merely a numerical inequality or local expansion. Real natural log and square root from Mathlib.

The proof follows the manuscript but uses a simpler, slightly weaker forward logarithm bound log(1+u)≥u−u² (u≥0), established from classical log(x)≤x−1 at reciprocal. Source uses u−u²/2. This produces forward lower bound 1/A−1/(2A³)+1/(3A²)−2/(3A⁴) rather than −1/(3A⁴). Strict positive difference remains: after multiplying (n+1)*forwardLower−Hupper by A, difference is 5/18−1/(12A)−3/A²−2/(3A³)>0 for A≥4, by substitution of 1/A≤1/4, 1/A²≤1/16 and 1/A³≤1/64. Other analytic steps include exact sqrt identity for D=A−sqrt(A²−2J), squaring bound at A−2, monotone integer gains, existence of first strictly negative rank t using Nat.find (including a zero tie), A−2≤t≤A+1, exact polynomial sum by induction, cubic bound by absolute factors, exact eight rational recursion values via norm_num, and strong induction. The stopped rank is ≤n so no log at zero used.

**Remaining scope:** Formalization accepts the classical exact Bellman recurrence as a premise. The elementary probability/model reduction from uniform permutation and history-optimal policy is proved in manuscript and known in Peng–Steele but not separately formalized in Lean. No novelty, publication priority, or external review is inferred. Accurate label: full all-n strict upper bound for Bellman recursion Lean-verified; probabilistic model identification separately mathematical.

## Actual build and replay

Official Lean 4.19.0 x86_64 release commit 6caaee842e94; pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Same existing disposable pinned project used for previous concavity and Arlotto–Steele. Setup:
```
lean-toolchain: leanprover/lean4:v4.19.0
```
lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`, then `lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Place source as PengSteeleUpper.lean. Actual compilation:
```
sha256sum PengSteeleUpper.lean
lake env lean -o PengSteeleUpper.olean PengSteeleUpper.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import PengSteeleUpper
#check PengSteeleUpper.strict_upper_ascending
#check PengSteeleUpper.supersolution
#print axioms PengSteeleUpper.strict_upper_ascending
#print axioms PengSteeleUpper.strict_upper
#print axioms PengSteeleUpper.supersolution
EOF
```
Both compilation and separate imported OLEAN process exit 0. Three declarations each report exactly `[propext, Classical.choice, Quot.sound]`; actual theorem printed matches above. No sorry/admit/new axiom. Harmless linter warnings only (unused guard, unused ring in field_simp sequence). No externally clean GitHub checkout claimed, no public edit performed.


Root isolated replay: exact SHA, actual Mathlib revision, OLEAN compile succeeded with standard axioms. Initial root fresh import mistakenly used namespace PengSteele; correct namespace PengSteeleUpper import and axiom check then exit0. The recurrence conclusion was inspected. No complete probability model reduction claim.
