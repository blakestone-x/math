import WeightedDeepest
import HigherScalar
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
theorem standardRay_general (E : Finset A) (t : Tuple A j) (ht : Function.Injective t)
    (hj : 0<j) (hjn : j<Fintype.card A) (hm : 0<E.card) :
    standardRay (support t) E=generalRay (Fintype.card A) j E.card (deficit E t) := by
  unfold standardRay generalRay
  rw [standard_rayleigh_formula _ _ (by rwa [support_card t ht]) (by rwa [support_card t ht]) hm]
  rw [support_card t ht,Finset.inter_comm]
  rfl
theorem projection_le_standard_higher (K : ℕ) (hK : 3≤K) (hbig : 2*K^2≤Fintype.card A)
    (E : Finset A) (f : Tuple A j→ℂ) (hf : ZeroOutside f) (hdel : DeleteZero f)
    (B : ℝ) (hB : 0≤B) (hbound : ∀ t,Function.Injective t→‖f t‖≤B) (t : Tuple A j)
    (ht : Function.Injective t) (hj : 3≤j) (hjn : j<Fintype.card A) (hk : Eᶜ.card≤K) :
    ‖projection E f t‖≤standardRay (support t) E*B := by
  by_cases hlt : Eᶜ.card<j
  · rw [projection_zero_small_complement E f hf hdel hlt t,norm_zero]
    exact mul_nonneg (standardRay_nonneg _ _) hB
  have he : j≤Eᶜ.card := by omega
  have hhm : Fintype.card A=Eᶜ.card+E.card := by
    have hcard := Finset.card_le_univ E
    rw [Finset.card_compl]
    omega
  have hm : 0<E.card := by nlinarith
  have hbound' := tuple_deletion_ratio_bound E f hf hdel B hbound he t ht
  rw [standardRay_general E t ht (by omega) hjn hm]
  exact hbound'.trans (mul_le_mul_of_nonneg_right
    (high_deficiency_comparison hK hbig hj he hk hhm (deficit_le_j E t ht) (deficit_le E t)) hB)
theorem weighted_higher_sector_domination (F : Finset (Finset A)) (w : Finset A→ℝ)
    (K : ℕ) (hK : 3≤K) (hbig : 2*K^2≤Fintype.card A)
    (hw : ∀ E∈F,0≤w E) (hk : ∀ E∈F,Eᶜ.card≤K)
    (f : Tuple A j→ℂ) (hf : ZeroOutside f) (hdel : DeleteZero f)
    (hnonzero : ∃ t,f t≠0) (Λ : ℝ) (hl : 0≤Λ)
    (heigen : ∀ t,weightedTupleAverage F w f t=(Λ:ℂ)*f t)
    (hj : 3≤j) (hjn : j<Fintype.card A) :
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
          (projection_le_standard_higher K hK hbig E f hf hdel ‖f t‖ hB.le
            (fun u hu=>htmax u (Finset.mem_univ _)) t ht hj hjn (hk E hE)) (hw E hE)
      _ = _ := by simp_rw [←mul_assoc,Finset.sum_mul]
  by_contra! hn
  have hcontra := mul_lt_mul_of_pos_right hn hB
  linarith
end CaputoTuple

#print axioms CaputoTuple.standardRay_general
#print axioms CaputoTuple.projection_le_standard_higher
#print axioms CaputoTuple.weighted_higher_sector_domination
