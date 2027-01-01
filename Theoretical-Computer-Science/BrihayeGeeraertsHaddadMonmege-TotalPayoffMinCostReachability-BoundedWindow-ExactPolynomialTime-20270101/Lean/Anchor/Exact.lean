import Anchor.Game
import Mathlib.Data.Nat.Log
open scoped NNReal
namespace Anchoring
noncomputable section
open Classical
variable {D : Type*} [Fintype D]
def dyadicExponent (B n Q : ℕ) : ℕ := Nat.log 2 (16*B*n*Q)+1
def dyadicAlpha (B n Q : ℕ) : ℝ := 1/(2:ℝ)^dyadicExponent B n Q
theorem dyadic_positive (B n Q : ℕ) : 0<dyadicAlpha B n Q := by unfold dyadicAlpha; positivity
theorem dyadic_le_one (B n Q : ℕ) : dyadicAlpha B n Q≤1 := by
  unfold dyadicAlpha
  exact (div_le_one (by positivity)).2 (one_le_pow₀ (by norm_num : (1:ℝ)≤2))
theorem dyadic_small {B n Q : ℕ} (hQ : 0<Q) : 2*(B:ℝ)*n*dyadicAlpha B n Q<1/(8*(Q:ℝ)) := by
  have hN := Nat.lt_pow_succ_log_self (b:=2) (by decide) (16*B*n*Q)
  have hR : 16*(B:ℝ)*n*Q<(2:ℝ)^dyadicExponent B n Q := by
    exact_mod_cast hN
  unfold dyadicAlpha
  rw [← mul_div_assoc,mul_one]
  apply (div_lt_div_iff₀ (by positivity) (by positivity)).2
  nlinarith
theorem upper_exact_recovery {B Q : ℕ} {F : (D→ℝ)→D→ℝ} (hQ : 0<Q)
    (hF : MapsBox B F) (hm : MonotoneBox B F) (hg : MapsGrid B Q F)
    (hn : NonexpansiveBox B F) :
    let n := K D B Q
    let alpha := dyadicAlpha B n Q
    let v := F^[n] (upper B)
    F v=v ∧ Grid Q v ∧
      (∀ w : D→ℝ,InBox B w→F w=w→∀ i,w i≤v i) ∧
      ∃! z : D→ℝ, anchored B F alpha (upper B) z=z ∧
        ∀ a : D→ℝ,dist a z<1/(8*(Q:ℝ))→ recover Q a=v := by
  dsimp only
  have hfix := upper_stabilizes hQ hF hm hg
  have hv := iterate_grid hF hg (upper_inBox B) (upper_grid B Q) (K D B Q)
  refine ⟨hfix,hv,fun w hw hf => upper_dominates hF hm hw hf _,?_⟩
  let alpha := dyadicAlpha B (K D B Q) Q
  have hG := anchored_contracting hn (dyadic_positive B (K D B Q) Q) (dyadic_le_one B (K D B Q) Q) (upper B)
  let z := hG.fixedPoint _
  have hz := hG.fixedPoint_isFixedPt.eq
  refine ⟨z,⟨hz,?_⟩,fun w hw=>hG.fixedPoint_unique hw.1⟩
  intro a ha
  have hb := (upper_anchor_bound hF hm hn (K D B Q) (dyadic_positive B (K D B Q) Q)
    (dyadic_le_one B (K D B Q) Q) hfix hz).2
  exact approximate_recover hQ hv hb (dyadic_small hQ) ha
theorem lower_exact_recovery {B Q : ℕ} {F : (D→ℝ)→D→ℝ} (hQ : 0<Q)
    (hF : MapsBox B F) (hm : MonotoneBox B F) (hg : MapsGrid B Q F)
    (hn : NonexpansiveBox B F) :
    let n := K D B Q
    let alpha := dyadicAlpha B n Q
    let v := F^[n] (lower B)
    F v=v ∧ Grid Q v ∧
      (∀ w : D→ℝ,InBox B w→F w=w→∀ i,v i≤w i) ∧
      ∃! z : D→ℝ, anchored B F alpha (lower B) z=z ∧
        ∀ a : D→ℝ,dist a z<1/(8*(Q:ℝ))→ recover Q a=v := by
  dsimp only
  have hfix := lower_stabilizes hQ hF hm hg
  have hv := iterate_grid hF hg (lower_inBox B) (lower_grid B Q) (K D B Q)
  refine ⟨hfix,hv,fun w hw hf => lower_dominated hF hm hw hf _,?_⟩
  let alpha := dyadicAlpha B (K D B Q) Q
  have hG := anchored_contracting hn (dyadic_positive B (K D B Q) Q) (dyadic_le_one B (K D B Q) Q) (lower B)
  let z := hG.fixedPoint _
  have hz := hG.fixedPoint_isFixedPt.eq
  refine ⟨z,⟨hz,?_⟩,fun w hw=>hG.fixedPoint_unique hw.1⟩
  intro a ha
  have hb := (lower_anchor_bound hF hm hn (K D B Q) (dyadic_positive B (K D B Q) Q)
    (dyadic_le_one B (K D B Q) Q) hfix hz).2
  exact approximate_recover hQ hv hb (dyadic_small hQ) ha
/-- Literal compressed inner total-payoff map admits exact greatest fixed-point recovery
at every rational-grid outer query. -/
theorem inner_exact_recovery (g : WeightedGame D) {B Q : ℕ} (hQ : 0<Q)
    {Y : D→ℝ} (hY : Grid Q Y) :
    let F := inner g B Y
    let n := K D B Q
    let alpha := dyadicAlpha B n Q
    let v := F^[n] (upper B)
    F v=v ∧ Grid Q v ∧
      (∀ w : D→ℝ,InBox B w→F w=w→∀ i,w i≤v i) ∧
      ∃! z : D→ℝ, anchored B F alpha (upper B) z=z ∧
        ∀ a : D→ℝ,dist a z<1/(8*(Q:ℝ))→ recover Q a=v :=
  upper_exact_recovery hQ (inner_maps_box g B Y) (inner_monotone g B Y) (inner_grid g hY) (inner_nonexpansive g B Y)
end
end Anchoring

#print axioms Anchoring.dyadicExponent
#print axioms Anchoring.dyadicAlpha
#print axioms Anchoring.dyadic_positive
#print axioms Anchoring.dyadic_le_one
#print axioms Anchoring.dyadic_small
#print axioms Anchoring.upper_exact_recovery
#print axioms Anchoring.lower_exact_recovery
#print axioms Anchoring.inner_exact_recovery
