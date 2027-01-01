import SieveMoments
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
theorem floor_half (N p : ℕ) (hp : 0<p) (h : p≤N) :
    (p:ℝ)⁻¹ ≤ 2 * (((N/p:ℕ):ℝ)/(N:ℝ)) := by
  have hN : 0<N := lt_of_lt_of_le hp h
  have hq : 0<N/p := Nat.div_pos h hp
  have he := Nat.mod_add_div N p
  have hr := Nat.mod_lt N hp
  have hnp : N ≤ 2*(N/p)*p := by nlinarith
  have H : (N:ℝ) ≤ 2*((N/p:ℕ):ℝ)*(p:ℝ) := by exact_mod_cast hnp
  rw [←mul_div_assoc]
  apply (le_div_iff₀ (by exact_mod_cast hN)).2
  rw [inv_mul_eq_div]
  exact (div_le_iff₀ (by exact_mod_cast hp)).2 H
theorem pairMass_bound (A : Finset ℕ) (N : ℕ) (C : ℝ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a ∈ A, 0<a) (hN : 0<N) (hC : mass A≤C) (hC3 : C<3) :
    pairMass A N ≤ 2*deficit A N C/(1-C/3) := by
  have H := (main_pair_deficit A N C h hp hN hC hC3).2.2
  rw [moment_joint A N 2 h] at H
  unfold pairMass
  calc
    _ ≤ ∑ S ∈ (A.powersetCard 2).filter (fun S => (∏ a ∈ S,a)≤N), 2*joint N S := by
      apply sum_le_sum
      intro S hs
      have Hs := mem_powersetCard.1 (mem_filter.1 hs).1
      exact floor_half N _ (prod_pos fun a ha => hp a (Hs.1 ha)) (mem_filter.1 hs).2
    _ ≤ ∑ S ∈ A.powersetCard 2, 2*joint N S := by
      apply sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
      intro S hS _
      unfold joint
      positivity
    _ = 2*∑ S ∈ A.powersetCard 2, joint N S := by rw [mul_sum]
    _ ≤ _ := by rw [mul_div_assoc]; linarith
theorem pair_mass_small (A T : Finset ℕ) (N : ℕ) (hT : T⊆A)
    (h : ∀ a ∈ T, ∀ b ∈ T, a*b≤N) :
    (∑ S ∈ T.powersetCard 2, ((∏ a ∈ S,a:ℕ):ℝ)⁻¹) ≤ pairMass A N := by
  unfold pairMass
  apply sum_le_sum_of_subset_of_nonneg
  · intro S hs
    have hS := mem_powersetCard.1 hs
    obtain ⟨a,b,hab,hset⟩ := card_eq_two.1 hS.2
    apply mem_filter.2
    refine ⟨mem_powersetCard.2 ⟨hS.1.trans hT,hS.2⟩,?_⟩
    rw [hset,prod_insert (by simpa using hab),prod_singleton]
    exact h a (hS.1 (by simp [hset])) b (hS.1 (by simp [hset]))
  · intro S hS _
    positivity
theorem square_mass_identity (T : Finset ℕ) :
    mass T ^ 2 - ∑ a ∈ T, ((a:ℝ)⁻¹)^2 =
      2*∑ S ∈ T.powersetCard 2, ((∏ a ∈ S,a:ℕ):ℝ)⁻¹ := by
  have h := extensions_sum T 1 (fun S => ((∏ a ∈ S,a:ℕ):ℝ)⁻¹)
  norm_num at h
  rw [powersetCard_one,sum_map] at h
  simp only [Nat.cast_prod]
  rw [← h]
  unfold mass
  rw [pow_two, sum_mul, ← sum_sub_distrib]
  apply sum_congr rfl
  intro a ha
  change (a:ℝ)⁻¹ * (∑ b ∈ T,(b:ℝ)⁻¹) - ((a:ℝ)⁻¹)^2 =
    ∑ b ∈ T \ {a}, (∏ c ∈ insert b {a},(c:ℝ))⁻¹
  rw [mul_sum]
  have he : ∑ b ∈ T, (a:ℝ)⁻¹*(b:ℝ)⁻¹ =
      (∑ b ∈ T.erase a,(a:ℝ)⁻¹*(b:ℝ)⁻¹)+(a:ℝ)⁻¹*(a:ℝ)⁻¹ :=
    (sum_erase_add _ _ ha).symm
  rw [he, pow_two, add_sub_cancel_right, sdiff_singleton_eq_erase]
  apply sum_congr rfl
  intro b hb
  rw [prod_insert (by simpa using (mem_erase.1 hb).1), prod_singleton, mul_inv_rev]
theorem small_mass_concentration (A T : Finset ℕ) (N : ℕ) (w : ℝ)
    (hT : T⊆A) (h : ∀ a ∈ T, ∀ b ∈ T, a*b≤N)
    (hw : ∀ a ∈ T, (a:ℝ)⁻¹≤w) :
    mass T*(mass T-w) ≤ 2*pairMass A N := by
  have H := pair_mass_small A T N hT h
  have he := square_mass_identity T
  have Hsq : ∑ a ∈ T, ((a:ℝ)⁻¹)^2 ≤ w*mass T := by
    unfold mass
    rw [mul_sum]
    apply sum_le_sum
    intro a ha
    rw [pow_two]
    exact mul_le_mul_of_nonneg_right (hw a ha) (by positivity)
  nlinarith
end
end Erdos783

#print axioms Erdos783.floor_half
#print axioms Erdos783.pairMass_bound
#print axioms Erdos783.pair_mass_small
#print axioms Erdos783.square_mass_identity
#print axioms Erdos783.small_mass_concentration
