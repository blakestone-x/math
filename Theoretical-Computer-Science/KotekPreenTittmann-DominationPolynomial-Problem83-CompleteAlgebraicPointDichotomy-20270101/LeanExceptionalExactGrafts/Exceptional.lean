import Gadgets
import Mathlib.Data.Rat.Defs
namespace Domination
open scoped BigOperators
variable {α κ:Type*} [Fintype α] [DecidableEq α] [Fintype κ] [DecidableEq κ]

omit [DecidableEq α] in
theorem weight_map {R S:Type*} [CommRing R] [CommRing S] (f:R→+*S) (x:R) (s:Selection α):
    f (weight x s)=weight (f x) s:=by
  rw [weight,weight,map_prod]
  apply Finset.prod_congr rfl
  intro i _
  cases h:s i <;> simp [vertexWeight]

theorem A_map {R S:Type*} [CommRing R] [CommRing S] (f:R→+*S) (H:SimpleGraph α) (r:α→Prop) (x:R):
    f (A H r x)=A H r (f x):=by
  classical
  unfold A
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> simp [weight_map]

theorem B_map {R S:Type*} [CommRing R] [CommRing S] (f:R→+*S) (H:SimpleGraph α) (x:R):
    f (B H x)=B H (f x):=by
  classical
  unfold B D
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> simp [weight_map]

theorem C_map {R S:Type*} [CommRing R] [CommRing S] (f:R→+*S) (H:SimpleGraph α) (r:α→Prop) (x:R):
    f (C H r x)=C H r (f x):=by
  classical
  unfold C
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> simp [weight_map]

theorem cycle_weights_rat :
    A cycle4 cycleRoot (-1:ℚ)=2 ∧ B cycle4 (-1:ℚ)=3 ∧ C cycle4 cycleRoot (-1:ℚ)=2:=by
  obtain ⟨ha,hb,hc⟩:=cycle_weights
  have HA:=A_map (Int.castRingHom ℚ) cycle4 cycleRoot (-1)
  have HB:=B_map (Int.castRingHom ℚ) cycle4 (-1)
  have HC:=C_map (Int.castRingHom ℚ) cycle4 cycleRoot (-1)
  rw [ha] at HA; rw [hb] at HB; rw [hc] at HC
  exact ⟨by simpa using HA.symm,by simpa using HB.symm,by simpa using HC.symm⟩

theorem triangle_shift (G:SimpleGraph α):
    D (graft (κ:=Unit) G triangleLeaves triangleRoot) (-2:ℤ)=(-2:ℤ)^Fintype.card α * D G (2:ℤ):=by
  classical
  have HH(s:Selection α)(i:α):factor G triangleLeaves triangleRoot (-2:ℤ) s i 1=
      (-2:ℤ)*(if domAt G s i then vertexWeight (2:ℤ) (s i) else 0):=by
    obtain ⟨ha,hb,hc⟩:=triangle_weights
    unfold factor
    rw [ha,hb,hc]
    by_cases hi:s i=true
    · have hd:domAt G s i:=Or.inl hi
      simp [hi,hd,vertexWeight]
    · by_cases hd:domAt G s i <;> simp [hi,hd,vertexWeight]
  rw [D_graft_product,Fintype.card_unit]
  simp_rw [HH,Finset.prod_mul_distrib,Finset.prod_const,Finset.card_univ,prod_indicator]
  rw [←Finset.mul_sum]
  congr 1
  unfold D dominating weight
  apply Finset.sum_congr rfl
  intro s _
  split_ifs <;> rfl

noncomputable def cycleNormalized (G:SimpleGraph α) (z:ℚ):ℚ:=
  ∑s:Selection α,(-z)^(selected s).card*(1-z)^U G s

attribute [local instance] Classical.propDecidable

omit [DecidableEq α] in
theorem cycle_factor (G:SimpleGraph α) (s:Selection α) (i:α) (k:ℕ):
    factor G cycle4 cycleRoot (-1:ℚ) s i k=(3:ℚ)^k*
      ((if s i=true then -((2/3:ℚ)^k) else 1)*
        if ¬domAt G s i then 1-(2/3:ℚ)^k else 1):=by
  obtain ⟨ha,hb,hc⟩:=cycle_weights_rat
  unfold factor
  rw [ha,hb,hc]
  have H:(3:ℚ)^k*(2/3:ℚ)^k=2^k:=by rw [←mul_pow]; norm_num
  by_cases hi:s i=true
  · have hd:domAt G s i:=Or.inl hi
    simp only [hi,hd,if_true,not_true_eq_false,if_false,mul_one,mul_neg]
    rw [H]
    ring
  · have hs:s i=false:=by cases h:s i <;> simp_all
    by_cases hd:domAt G s i
    · simp [hs,hd]
    · simp [hs,hd,mul_sub,H]

theorem cycle_shift (G:SimpleGraph α):
    D (graft (κ:=κ) G cycle4 cycleRoot) (-1:ℚ) =
      ((3:ℚ)^Fintype.card κ)^Fintype.card α*cycleNormalized G ((2/3:ℚ)^Fintype.card κ):=by
  classical
  rw [D_graft_product]
  simp_rw [cycle_factor,Finset.prod_mul_distrib,Finset.prod_const,Finset.card_univ]
  rw [←Finset.mul_sum]
  unfold cycleNormalized
  congr 1
  apply Finset.sum_congr rfl
  intro s _
  simp_rw [Finset.prod_ite,Finset.prod_const,one_pow,mul_one]
  rw [uncovered_card G s]
  rfl

end Domination
#print axioms Domination.weight_map
#print axioms Domination.A_map
#print axioms Domination.B_map
#print axioms Domination.C_map
#print axioms Domination.cycle_weights_rat
#print axioms Domination.triangle_shift
#print axioms Domination.cycle_factor
#print axioms Domination.cycle_shift
