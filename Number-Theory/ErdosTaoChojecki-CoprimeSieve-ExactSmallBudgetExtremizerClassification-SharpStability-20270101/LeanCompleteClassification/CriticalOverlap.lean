import CompositeCount
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
theorem overlap_mono (A T : Finset ℕ) (N : ℕ) (hT:T⊆A) :
    overlap T N ≤ overlap A N := by
  unfold overlap
  apply div_le_div_of_nonneg_right _ (by positivity)
  apply sum_le_sum
  intro m hm
  have hsub : active T m ⊆ active A m := by
    intro a ha
    exact mem_filter.2 ⟨hT (mem_filter.1 ha).1,(mem_filter.1 ha).2⟩
  exact_mod_cast (Nat.sub_le_sub_right (card_le_card hsub) 1)
theorem triple_free_active (T : Finset ℕ) (N m:ℕ)
    (hm:m∈sample N)
    (h : ∀ a ∈ T, ∀ b ∈ T, a≠b → a.Coprime b)
    (h3 : ∀ S∈T.powersetCard 3, N<∏ a ∈ S,a) :
    (active T m).card≤2 := by
  by_contra! H
  obtain ⟨S,hS⟩ := powersetCard_nonempty.2 (show 3≤(active T m).card by omega)
  have H' := mem_powersetCard.1 hS
  have hST : S⊆T := H'.1.trans (filter_subset _ _)
  have hd := (active_subset_product T S m hST h).1 H'.1
  have hm' := mem_Ioc.1 hm
  exact (not_lt_of_ge ((Nat.le_of_dvd hm'.1 hd).trans hm'.2)) (h3 S (mem_powersetCard.2 ⟨hST,H'.2⟩))
theorem triple_free_overlap (T : Finset ℕ) (N:ℕ)
    (h : ∀ a ∈ T, ∀ b ∈ T, a≠b → a.Coprime b)
    (h3 : ∀ S∈T.powersetCard 3, N<∏ a ∈ S,a) :
    overlap T N = moment T N 2 := by
  unfold overlap moment
  congr 1
  apply sum_congr rfl
  intro m hm
  have H := triple_free_active T N m hm h h3
  generalize hx : (active T m).card=x at H ⊢
  interval_cases x <;> norm_num [Nat.choose]
theorem floor_error (N p : ℕ) (hN:0<N) (hp:0<p) :
    (p:ℝ)⁻¹ - 1/(N:ℝ) ≤ ((N/p:ℕ):ℝ)/(N:ℝ) := by
  have hN' : 0<(N:ℝ) := by exact_mod_cast hN
  have hp' : 0<(p:ℝ) := by exact_mod_cast hp
  have hmod := Nat.mod_lt N hp
  have hdiv := Nat.mod_add_div N p
  have H : (N:ℝ)<((N/p:ℕ):ℝ)*(p:ℝ)+(p:ℝ) := by exact_mod_cast (show N<N/p*p+p by nlinarith)
  apply (le_div_iff₀ hN').2
  rw [sub_mul,div_mul_cancel₀ _ hN'.ne',inv_mul_eq_div]
  have H' := (div_lt_iff₀ hp').2 (show (N:ℝ)<(((N/p:ℕ):ℝ)+1)*p by linarith)
  linarith
theorem critical_overlap_exact (A T : Finset ℕ) (N : ℕ) (C:ℝ)
    (hT:T⊆A) (h : ∀ a ∈ A, ∀ b ∈ A, a≠b → a.Coprime b)
    (hp:∀ a∈A,0<a) (hN:0<N) (hC:mass A≤C)
    (h3 : ∀ S∈T.powersetCard 3,N<∏ a ∈ S,a) :
    (mass T^2 - ∑ a∈T, ((a:ℝ)⁻¹)^2)/2 -
      ((T.card.choose 2:ℕ):ℝ)/N ≤ deficit A N C := by
  have ht : ∀ a ∈ T, ∀ b ∈ T, a≠b → a.Coprime b := fun a ha b hb => h a (hT ha) b (hT hb)
  have hd : overlap A N≤deficit A N C := by
    have h1 := moment_one_le_mass A N h hp hN
    linarith [exact_deficit A N C hN]
  have h0 := overlap_mono A T N hT
  rw [triple_free_overlap T N ht h3] at h0
  have hM := moment_joint T N 2 ht
  have he := square_mass_identity T
  have hf : (∑ S ∈ T.powersetCard 2, ((∏ a ∈ S,a:ℕ):ℝ)⁻¹) -
      ((T.card.choose 2:ℕ):ℝ)/N ≤ ∑ S ∈ T.powersetCard 2, joint N S := by
    have he : (∑ S ∈ T.powersetCard 2, (1:ℝ)/N) = ((T.card.choose 2:ℕ):ℝ)/N := by
      simp [sum_const,nsmul_eq_mul,card_powersetCard,div_eq_mul_inv]
    rw [←he]
    rw [← sum_sub_distrib]
    apply sum_le_sum
    intro S hs
    exact floor_error N _ hN (prod_pos fun a ha => hp a (hT ((mem_powersetCard.1 hs).1 ha)))
  linarith
theorem triple_free_deficit_two_sided (A:Finset ℕ) (N:ℕ) (C:ℝ)
    (h:∀ a∈A,∀ b∈A,a≠b→a.Coprime b)
    (hN:0<N)
    (h3:∀ S∈A.powersetCard 3,N<∏ a∈S,a) :
    deficit A N C = C - moment A N 1 + ∑ S ∈ A.powersetCard 2,joint N S := by
  rw [exact_deficit A N C hN, triple_free_overlap A N h h3, moment_joint A N 2 h]
  ring
theorem sharpness_band_overlap (A T : Finset ℕ) (N:ℕ)
    (hT:T⊆A) (h:∀ a∈A,∀ b∈A,a≠b→a.Coprime b)
    (h3:∀ S∈A.powersetCard 3,N<∏ a∈S,a)
    (hsep:∀ S∈A.powersetCard 2, ¬S⊆T → N<∏ a∈S,a) :
    overlap A N = moment T N 2 := by
  rw [triple_free_overlap A N h h3,moment_joint A N 2 h,
    moment_joint T N 2 (fun a ha b hb => h a (hT ha) b (hT hb))]
  have H : T.powersetCard 2 = (A.powersetCard 2).filter (·⊆T) := by
    ext S
    simp only [mem_powersetCard,mem_filter]
    exact ⟨fun H=>⟨⟨H.1.trans hT,H.2⟩,H.1⟩,fun H=>⟨H.2,H.1.2⟩⟩
  rw [H,sum_filter]
  apply sum_congr rfl
  intro S hS
  by_cases hs:S⊆T
  · simp [hs]
  · simp [hs,joint,Nat.div_eq_of_lt (hsep S hS hs)]
end
end Erdos783

#print axioms Erdos783.overlap_mono
#print axioms Erdos783.triple_free_active
#print axioms Erdos783.triple_free_overlap
#print axioms Erdos783.floor_error
#print axioms Erdos783.critical_overlap_exact
#print axioms Erdos783.triple_free_deficit_two_sided
#print axioms Erdos783.sharpness_band_overlap
