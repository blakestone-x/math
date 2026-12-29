# P4 join-profile acceleration formal receipt

Companion to the all-budget output-linear proof. Seven exact source files below.

Five Lean modules and separate importer; two fresh pinned replays PASS. 30 theorem declarations, 60 axiom reports: 42 standard triple propext Classical.choice Quot.sound, 16 propext Quot.sound, 2 propext only. Zero warnings/errors, no sorry/admit/native_decide or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and all dependency pins in build.sh. Use `bash build.sh` with the pinned dependencies and Lean on PATH; set CLONECHAIN_DEPS to existing dependency checkout if necessary.

Actual formal scope: integer join profile formula's full small pair and one large-operand branch reduction (symmetric via exchange), actual monotone crossing Nat.find with sentinel, adjacent optimum and exact feasible demand readout, finite set hitting constraints unit increments from removing a selected vertex, large-case clipped adjacent optimum and vacuous branch, monotone pointer cumulative increment ≤u+1. For caps u,w≤Q, this is actual amortized O(Q) pointer-movement arithmetic theorem; executable algorithm and complete machine operation count remain prose. Actual graph fort-neighborhood structural formula and spider DP transition, full decomposition and witness reconstruction remain prose. No claim external acceptance, full graph algorithm Lean verified, nor independent novelty.

Frozen hashes and signatures:
e46c03857292db0eb7626e33d08fabde11e45f1870fc1c32ec76076650afa971  CheckP4.lean
47fa6c972bfc97e81bbcf5a5a271d0b931b4780f18cb3ecd197138e95a841979  Crossing.lean
ba6e29ccb7691c2fab3db6aea77fa619f52c67b436a7bb1c8721d6d52668ee5f  ExactJoin.lean
3d36faea1c66242137b8d9219c0872947b177b1f452aa65001e63a8145955629  Join.lean
6cf7ae7464c6941fe8b8c2a6f4c646aef774f6556bb12a58b140e4e11716fdd0  Readout.lean
f6a9b41570896abad606cb38b1555fc291a8f5eacfe4be29f09362813c16ac4a  Selection.lean
89ec9e9c7bcf0f886946c59bc2fda3f8c3cd68f95d062d15cbb657009ff00afe  build.sh
'P4Profile.pivot_scan_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'P4Profile.small_join_readout' depends on axioms: [propext, Classical.choice, Quot.sound]
'P4Profile.small_join_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'P4Profile.large_join_exact_adjacent' depends on axioms: [propext, Classical.choice, Quot.sound]
P4Profile.small_join_exact {g j h k : ℕ → ℕ} {Q u w s q : ℕ} (hq : q ≤ Q)
  (hinv : ∀ a ≤ min u Q, ∀ d ≤ Q, g d ≤ a ↔ d ≤ h a) (kinv : ∀ b ≤ min w Q, ∀ d ≤ Q, j d ≤ b ↔ d ≤ k b)
  (hf : Monotone (P4Profile.shortDeficit h)) (hg : Monotone (P4Profile.shortDeficit k)) :
  (∃ a, P4Profile.admiss (min u Q) (min w Q) s a ∧ P4Profile.joinFeasible g j u w q a (s - a)) ↔
    ∃ b,
      P4Profile.admiss (min u Q) (min w Q) s b ∧
        (b = P4Profile.pivot (min u Q) (min w Q) (P4Profile.shortDeficit h) (P4Profile.shortDeficit k) s ∨
            b + 1 = P4Profile.pivot (min u Q) (min w Q) (P4Profile.shortDeficit h) (P4Profile.shortDeficit k) s) ∧
          q ≤ P4Profile.maxDemand h k Q s b
P4Profile.large_join_exact_adjacent {g j : ℕ → ℕ} {u w q l r t a b : ℕ} (hj : j 0 = 0)
  (hab : P4Profile.joinFeasible g j u w q a b) (ha : q ≤ a) (hb : b ≤ q) (hl : l ≤ q - b) (hr : q - b ≤ r) (hrq : r ≤ q)
  (hlw : q - w ≤ l) (hcap : ∀ e ≤ r, g e ≤ u) (hcross : ∀ x ≤ r, g x ≤ q ↔ x ≤ t)
  (hstep : ∀ (x y : ℕ), x ≤ y → y ≤ r → y - x ≤ g y - g x) :
  ∃ e,
    l ≤ e ∧
      e ≤ r ∧
        (e = P4Profile.clip l r t ∨ e = P4Profile.clip l r (t + 1)) ∧
          P4Profile.joinFeasible g j u w q (max q (g e)) (q - e) ∧ P4Profile.largeCost g q e ≤ a + b
P4Profile.pivot_scan_bound (u w : ℕ) (f g : ℕ → ℕ) (hg : Monotone g) :
  ∑ s ∈ Finset.range (u + w), (P4Profile.pivot u w f g (s + 1) - P4Profile.pivot u w f g s) ≤ u + 1
PASS proof module and standalone importer.
