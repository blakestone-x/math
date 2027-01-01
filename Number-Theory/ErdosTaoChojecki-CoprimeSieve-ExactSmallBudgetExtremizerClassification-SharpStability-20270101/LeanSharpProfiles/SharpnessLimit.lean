import CriticalTail
open scoped BigOperators Topology
open Finset Filter
namespace Erdos783
noncomputable section
theorem moment_two_upper (T:Finset ℕ) (N:ℕ)
    (h:∀ a∈T,∀ b∈T,a≠b→a.Coprime b)
    (hp:∀ a∈T,0<a) (hN:0<N) :
    moment T N 2 ≤ (mass T^2 - ∑ a∈T,((a:ℝ)⁻¹)^2)/2 := by
  rw [moment_joint T N 2 h,square_mass_identity]
  rw [mul_div_cancel_left₀ _ (by norm_num : (2:ℝ)≠0)]
  apply sum_le_sum
  intro S hs
  have hpos := prod_pos (fun a ha => hp a ((mem_powersetCard.1 hs).1 ha))
  have H : ((N/∏ a∈S,a:ℕ):ℝ)*((∏ a∈S,a:ℕ):ℝ)≤N := by exact_mod_cast Nat.div_mul_le_self N (∏ a∈S,a)
  unfold joint
  apply (div_le_iff₀ (by exact_mod_cast hN)).2
  have H' := (le_div_iff₀ (by exact_mod_cast hpos : 0<((∏ a∈S,a:ℕ):ℝ))).2 H
  simpa [div_eq_mul_inv,mul_comm] using H'
theorem moment_two_lower (T:Finset ℕ) (N:ℕ)
    (h:∀ a∈T,∀ b∈T,a≠b→a.Coprime b)
    (hp:∀ a∈T,0<a) (hN:0<N) :
    (mass T^2 - ∑ a∈T,((a:ℝ)⁻¹)^2)/2 - ((T.card.choose 2:ℕ):ℝ)/N ≤ moment T N 2 := by
  rw [moment_joint T N 2 h,square_mass_identity]
  rw [mul_div_cancel_left₀ _ (by norm_num : (2:ℝ)≠0)]
  have he : (∑ S ∈ T.powersetCard 2, (1:ℝ)/N) = ((T.card.choose 2:ℕ):ℝ)/N := by
    simp [sum_const,nsmul_eq_mul,card_powersetCard,div_eq_mul_inv]
  rw [←he,←sum_sub_distrib]
  apply sum_le_sum
  intro S hs
  exact floor_error N _ hN (prod_pos fun a ha=>hp a ((mem_powersetCard.1 hs).1 ha))
theorem sharpness_exact_squeeze (A T:Finset ℕ) (N:ℕ) (C:ℝ)
    (hT:T⊆A) (hA:Admissible A N C) (hN:0<N)
    (h3:∀ S∈A.powersetCard 3,N<∏ a∈S,a)
    (hsep:∀ S∈A.powersetCard 2, ¬S⊆T → N<∏ a∈S,a) :
    let B := (mass T^2 - ∑ a∈T,((a:ℝ)⁻¹)^2)/2
    C-mass A+B-((T.card.choose 2:ℕ):ℝ)/N≤deficit A N C ∧
      deficit A N C≤C-mass A+B+(A.card:ℝ)/N := by
  have h:=hA.2.1
  have hp:∀ a∈A,0<a := fun a ha=>by have := (hA.1 a ha).1; omega
  have htp:∀ a∈T,0<a := fun a ha=>hp a (hT ha)
  have ht:∀ a∈T,∀ b∈T,a≠b→a.Coprime b := fun a ha b hb=>h a (hT ha) b (hT hb)
  have h1:=moment_one_le_mass A N h hp hN
  have h2:=moment_floor_loss A N h hp hN
  have h3':=moment_two_lower T N ht htp hN
  have h4:=moment_two_upper T N ht htp hN
  have he:=exact_deficit A N C hN
  rw [sharpness_band_overlap A T N hT h h3 hsep] at he
  dsimp only
  constructor <;> linarith
theorem sharpness_limit_from_bands (C s:ℝ) (A T:ℕ→Finset ℕ)
    (hA:∀ᶠ N in atTop, Admissible (A N) N C)
    (hT:∀ᶠ N in atTop, T N⊆A N)
    (h3:∀ᶠ N in atTop, ∀ S∈(A N).powersetCard 3,N<∏ a∈S,a)
    (hsep:∀ᶠ N in atTop, ∀ S∈(A N).powersetCard 2,¬S⊆T N→N<∏ a∈S,a)
    (hAmass:Tendsto (fun N=>mass (A N)) atTop (𝓝 C))
    (hTmass:Tendsto (fun N=>mass (T N)) atTop (𝓝 s))
    (hSq:Tendsto (fun N=>∑ a∈T N,((a:ℝ)⁻¹)^2) atTop (𝓝 0))
    (hCount:Tendsto (fun N=>(((T N).card.choose 2:ℕ):ℝ)/N) atTop (𝓝 0)) :
    Tendsto (fun N=>deficit (A N) N C) atTop (𝓝 (s^2/2)) := by
  have hB : Tendsto (fun N=>(mass (T N)^2-∑ a∈T N,((a:ℝ)⁻¹)^2)/2) atTop (𝓝 (s^2/2)) := by
    simpa using ((hTmass.pow 2).sub hSq).div_const 2
  have hC : Tendsto (fun N=>C-mass (A N)) atTop (𝓝 0) := by
    have hc : Tendsto (fun _ : ℕ=>C) atTop (𝓝 C) := tendsto_const_nhds
    simpa using hc.sub hAmass
  have hLow : Tendsto (fun N=>C-mass (A N)+(mass (T N)^2-∑ a∈T N,((a:ℝ)⁻¹)^2)/2 -
      (((T N).card.choose 2:ℕ):ℝ)/N) atTop (𝓝 (s^2/2)) := by simpa using (hC.add hB).sub hCount
  have hHigh : Tendsto (fun N=>C-mass (A N)+(mass (T N)^2-∑ a∈T N,((a:ℝ)⁻¹)^2)/2 +
      ((A N).card:ℝ)/N) atTop (𝓝 (s^2/2)) := by
    simpa using (hC.add hB).add (coprime_card_error_tendsto C A hA)
  have H : ∀ᶠ N in atTop, C-mass (A N)+(mass (T N)^2-∑ a∈T N,((a:ℝ)⁻¹)^2)/2 -
      (((T N).card.choose 2:ℕ):ℝ)/N≤deficit (A N) N C ∧
      deficit (A N) N C≤C-mass (A N)+(mass (T N)^2-∑ a∈T N,((a:ℝ)⁻¹)^2)/2 +
      ((A N).card:ℝ)/N := by
    filter_upwards [hA,hT,h3,hsep,eventually_ge_atTop (1:ℕ)] with N ha ht h3 hsep hN
    exact sharpness_exact_squeeze (A N) (T N) N C ht ha (by omega) h3 hsep
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' hLow hHigh (H.mono fun _ h=>h.1) (H.mono fun _ h=>h.2)
end
end Erdos783

#print axioms Erdos783.moment_two_upper
#print axioms Erdos783.moment_two_lower
#print axioms Erdos783.sharpness_exact_squeeze
#print axioms Erdos783.sharpness_limit_from_bands
