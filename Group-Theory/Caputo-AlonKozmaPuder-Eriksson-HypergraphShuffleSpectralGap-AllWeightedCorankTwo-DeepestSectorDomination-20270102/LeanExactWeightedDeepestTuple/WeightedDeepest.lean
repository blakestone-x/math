import SmallComplement
import StandardAverage
import DeepestScalar
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
noncomputable def weightedTupleAverage (F : Finset (Finset A)) (w : Finset A→ℝ)
    (f : Tuple A j→ℂ) (t : Tuple A j) : ℂ :=
  ∑ E∈F,(w E:ℂ)*projection E f t
noncomputable def standardRay (S E : Finset A) : ℝ :=
  sqNorm (standardAverage E (centeredIndicator S))/sqNorm (centeredIndicator S)
theorem standardRay_nonneg (S E : Finset A) : 0≤standardRay S E := by
  unfold standardRay sqNorm
  positivity
theorem standardRay_deepest (E : Finset A) (t : Tuple A j) (ht : Function.Injective t)
    (hj : 0<j) (hjn : j<Fintype.card A) (hk : Eᶜ.card=j) :
    standardRay (support t) E=deepestRay j E.card (deficit E t) := by
  have hhm : E.card+Eᶜ.card=Fintype.card A := by
    have hcard := Finset.card_le_univ E
    rw [Finset.card_compl]
    omega
  have hm : 0<E.card := by omega
  unfold standardRay
  rw [standard_rayleigh_formula _ _ (by rwa [support_card t ht]) (by rwa [support_card t ht]) hm]
  rw [support_card t ht,Finset.inter_comm]
  unfold deepestRay deficit
  have hnc : (Fintype.card A:ℝ)=(j:ℝ)+(E.card:ℝ) := by exact_mod_cast (by omega : Fintype.card A=j+E.card)
  rw [hnc]
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hm' : (0:ℝ)<E.card := by exact_mod_cast hm
  have hh : (j:ℝ)+(E.card:ℝ)-(j:ℝ)=E.card := by ring
  rw [hh]
  ring
theorem projection_le_standard_deepest (E : Finset A) (f : Tuple A j→ℂ)
    (hf : ZeroOutside f) (hdel : DeleteZero f) (B : ℝ) (hB : 0≤B)
    (hbound : ∀ t,Function.Injective t→‖f t‖≤B) (t : Tuple A j) (ht : Function.Injective t)
    (hj : 2≤j) (hjn : j<Fintype.card A) (hk : Eᶜ.card≤j) :
    ‖projection E f t‖≤standardRay (support t) E*B := by
  by_cases hlt : Eᶜ.card<j
  · rw [projection_zero_small_complement E f hf hdel hlt t,norm_zero]
    exact mul_nonneg (standardRay_nonneg _ _) hB
  have he : Eᶜ.card=j := by omega
  have hhm : E.card+Eᶜ.card=Fintype.card A := by
    have hcard := Finset.card_le_univ E
    rw [Finset.card_compl]
    omega
  have hm : 0<E.card := by omega
  have hbound' := tuple_deletion_ratio_bound E f hf hdel B hbound (by omega : j≤Eᶜ.card) t ht
  rw [he,Nat.sub_self] at hbound'
  unfold ratio at hbound'
  simp only [zero_add,Nat.choose_self,Nat.cast_one] at hbound'
  rw [standardRay_deepest E t ht (by omega) hjn he]
  exact hbound'.trans (mul_le_mul_of_nonneg_right
    (deepest_scalar_comparison hj hm (deficit_le_j E t ht) (deficit_le E t)) hB)
theorem weighted_deepest_sector_domination (F : Finset (Finset A)) (w : Finset A→ℝ)
    (hw : ∀ E∈F,0≤w E) (hk : ∀ E∈F,Eᶜ.card≤j)
    (f : Tuple A j→ℂ) (hf : ZeroOutside f) (hdel : DeleteZero f)
    (hnonzero : ∃ t,f t≠0) (Λ : ℝ) (hl : 0≤Λ)
    (heigen : ∀ t,weightedTupleAverage F w f t=(Λ:ℂ)*f t)
    (hj : 2≤j) (hjn : j<Fintype.card A) :
    ∃ S : Finset A,S.card=j ∧ Λ≤∑ E∈F,w E*standardRay S E := by
  classical
  obtain ⟨x,hx⟩ := hnonzero
  obtain ⟨t,htmem,htmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Tuple A j)) (fun t=>‖f t‖) ⟨x,Finset.mem_univ _⟩
  have hB : 0<‖f t‖ := (norm_pos_iff.mpr hx).trans_le (htmax x (Finset.mem_univ _))
  have ht : Function.Injective t := by
    by_contra h
    simp [hf t h] at hB
  refine ⟨support t,support_card t ht,?_⟩
  have hnorm : Λ*‖f t‖≤(∑ E∈F,w E*standardRay (support t) E)*‖f t‖ := by
    calc
      _ = ‖weightedTupleAverage F w f t‖ := by
        rw [heigen,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hl]
      _ ≤ ∑ E∈F,‖(w E:ℂ)*projection E f t‖ := norm_sum_le _ _
      _ = ∑ E∈F,w E*‖projection E f t‖ := by
        apply Finset.sum_congr rfl
        intro E hE
        rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (hw E hE)]
      _ ≤ ∑ E∈F,w E*(standardRay (support t) E*‖f t‖) := by
        apply Finset.sum_le_sum
        intro E hE
        exact mul_le_mul_of_nonneg_left
          (projection_le_standard_deepest E f hf hdel ‖f t‖ hB.le
            (fun u hu=>htmax u (Finset.mem_univ _)) t ht hj hjn (hk E hE)) (hw E hE)
      _ = _ := by simp_rw [←mul_assoc,Finset.sum_mul]
  by_contra! hn
  have hcontra := mul_lt_mul_of_pos_right hn hB
  linarith
end CaputoTuple

#print axioms CaputoTuple.weightedTupleAverage
#print axioms CaputoTuple.standardRay
#print axioms CaputoTuple.standardRay_nonneg
#print axioms CaputoTuple.standardRay_deepest
#print axioms CaputoTuple.projection_le_standard_deepest
#print axioms CaputoTuple.weighted_deepest_sector_domination
