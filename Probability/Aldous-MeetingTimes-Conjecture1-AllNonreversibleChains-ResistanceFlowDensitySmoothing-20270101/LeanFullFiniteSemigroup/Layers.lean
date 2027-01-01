import Flow
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def threshold (rank : V→ℕ) (k : ℕ) (i : V) : ℝ :=
  if k<rank i then 1 else 0

noncomputable def layerPotential (S : Finset ℕ) (d : ℕ→ℝ) (rank : V→ℕ) (i : V) : ℝ :=
  ∑ k∈S,d k*threshold rank k i

omit [Fintype V] [DecidableEq V] in
theorem threshold_mono (rank : V→ℕ) (k : ℕ) {i j : V} (h : rank i≤rank j) :
    threshold rank k i≤threshold rank k j := by
  unfold threshold
  split_ifs <;> norm_num
  omega

omit [Fintype V] [DecidableEq V] in
theorem layer_difference (S : Finset ℕ) (d : ℕ→ℝ) (rank : V→ℕ) (i j : V) :
    layerPotential S d rank i-layerPotential S d rank j=
      ∑ k∈S,d k*(threshold rank k i-threshold rank k j) := by
  unfold layerPotential
  simp_rw [mul_sub,Finset.sum_sub_distrib]

omit [Fintype V] [DecidableEq V] in
theorem layer_sq_lower (S : Finset ℕ) (d : ℕ→ℝ) (rank : V→ℕ)
    (hd : ∀ k∈S,0≤d k) (i j : V) :
    (∑ k∈S,d k^2*(threshold rank k i-threshold rank k j)^2)≤
       (layerPotential S d rank i-layerPotential S d rank j)^2 := by
  rw [layer_difference]
  simp_rw [←mul_pow]
  by_cases h : rank j≤rank i
  · exact Finset.sum_sq_le_sq_sum_of_nonneg
      (fun k hk=>mul_nonneg (hd k hk) (sub_nonneg.mpr (threshold_mono rank k h)))
  · have h' : rank i≤rank j:=by omega
    have H:=Finset.sum_sq_le_sq_sum_of_nonneg (s:=S)
      (f:=fun k=>d k*(threshold rank k j-threshold rank k i))
      (fun k hk=>mul_nonneg (hd k hk) (sub_nonneg.mpr (threshold_mono rank k h')))
    have HH : ∀ k,d k*(threshold rank k j-threshold rank k i)=
                    -(d k*(threshold rank k i-threshold rank k j)) := by intro k; ring
    simp_rw [HH,neg_sq,Finset.sum_neg_distrib] at H
    simpa using H

omit [DecidableEq V] in
theorem layer_energy_lower (c : V→V→ℝ) (S : Finset ℕ) (d : ℕ→ℝ) (rank : V→ℕ)
    (hc : ∀ i j,0≤c i j) (hd : ∀ k∈S,0≤d k) :
    ∑ k∈S,d k^2*energy c (threshold rank k) ≤ energy c (layerPotential S d rank) := by
  unfold energy
  have H : (∑ i,∑ j,c i j*(∑ k∈S,d k^2*(threshold rank k i-threshold rank k j)^2))≤
             ∑ i,∑ j,c i j*(layerPotential S d rank i-layerPotential S d rank j)^2 :=
    Finset.sum_le_sum (fun i _=>Finset.sum_le_sum (fun j _=>
      mul_le_mul_of_nonneg_left (layer_sq_lower S d rank hd i j) (hc i j)))
  have he : (∑ k∈S,d k^2*((∑ i,∑ j,c i j*(threshold rank k i-threshold rank k j)^2)/2)) =
        (∑ i,∑ j,c i j*(∑ k∈S,d k^2*(threshold rank k i-threshold rank k j)^2))/2 := by
    simp only [←mul_div_assoc,←Finset.sum_div,Finset.mul_sum]
    congr 1
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [he]
  exact div_le_div_of_nonneg_right H (by norm_num)

omit [Fintype V] [DecidableEq V] in
theorem endpoint_layers (S : Finset ℕ) (d : ℕ→ℝ) (rank : V→ℕ) (x y : V)
    (h : rank y≤rank x) :
    layerPotential S d rank x-layerPotential S d rank y =
      ∑ k∈S.filter (fun k=>rank y≤k∧k<rank x),d k := by
  rw [layer_difference,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro k hk
  unfold threshold
  split_ifs <;> simp_all <;> omega

theorem layered_resistance (J c : V→V→ℝ) (C : ℝ) (x y : V)
    (S : Finset ℕ) (d : ℕ→ℝ) (rank : V→ℕ)
    (hc : ∀ i j,0≤c i j) (hC : 0≤C) (hd : ∀ k∈S,0≤d k)
    (hanti : ∀ i j,J j i= -J i j) (hdiv : ∀ i,∑ j,J i j=source x y i)
    (hcap : ∀ i j,|J i j|≤C*c i j) (h : rank y≤rank x) :
    (layerPotential S d rank x-layerPotential S d rank y)^2≤
      (S.card:ℝ)*C*energy c (layerPotential S d rank) := by
  let S' := S.filter (fun k=>rank y≤k∧k<rank x)
  have hcut : ∀k∈S',1≤C*energy c (threshold rank k) := by
    intro k hk
    have H:rank y≤k∧k<rank x := (Finset.mem_filter.mp hk).2
    apply cut_capacity J c C x y _ hanti hdiv hcap
    · intro i; unfold threshold; split_ifs <;> simp
    · simp [threshold,H.2]
    · simp [threshold,not_lt.mpr H.1]
  have hsum : ∑ k∈S',d k^2≤∑ k∈S',C*(d k^2*energy c (threshold rank k)) := by
    apply Finset.sum_le_sum
    intro k hk
    have hh:=mul_le_mul_of_nonneg_left (hcut k hk) (sq_nonneg (d k))
    nlinarith
  have hsub : S'⊆S := Finset.filter_subset _ _
  have hE : ∑ k∈S',d k^2≤C*energy c (layerPotential S d rank) := by
    have H:=Finset.sum_le_sum_of_subset_of_nonneg hsub
      (fun k _ _=>show 0≤d k^2*energy c (threshold rank k) by
        apply mul_nonneg (sq_nonneg _)
        unfold energy
        exact div_nonneg (Finset.sum_nonneg (fun i _=>Finset.sum_nonneg (fun j _=>mul_nonneg (hc i j) (sq_nonneg _)))) (by norm_num))
    rw [←Finset.mul_sum] at hsum
    exact hsum.trans (mul_le_mul_of_nonneg_left (H.trans (layer_energy_lower c S d rank hc hd)) hC)
  have hSch:=Finset.sum_mul_sq_le_sq_mul_sq S' d (fun _=>(1:ℝ))
  simp only [mul_one,one_pow,Finset.sum_const,nsmul_eq_mul,mul_one] at hSch
  have hcard : (S'.card:ℝ)≤S.card := by exact_mod_cast Finset.card_le_card hsub
  have hnonneg : 0≤∑ k∈S',d k^2 := Finset.sum_nonneg (fun _ _=>sq_nonneg _)
  rw [endpoint_layers S d rank x y h]
  change (∑ k∈S',d k)^2≤_
  calc
    _ ≤ (∑ k∈S',d k^2)*(S'.card:ℝ) := hSch
    _ ≤ (∑ k∈S',d k^2)*(S.card:ℝ) := mul_le_mul_of_nonneg_left hcard hnonneg
    _ ≤ (C*energy c (layerPotential S d rank))*(S.card:ℝ) :=
      mul_le_mul_of_nonneg_right hE (Nat.cast_nonneg _)
    _ = _ := by ring

end AldousMeeting

#print axioms AldousMeeting.threshold_mono
#print axioms AldousMeeting.layer_difference
#print axioms AldousMeeting.layer_sq_lower
#print axioms AldousMeeting.layer_energy_lower
#print axioms AldousMeeting.endpoint_layers
#print axioms AldousMeeting.layered_resistance
