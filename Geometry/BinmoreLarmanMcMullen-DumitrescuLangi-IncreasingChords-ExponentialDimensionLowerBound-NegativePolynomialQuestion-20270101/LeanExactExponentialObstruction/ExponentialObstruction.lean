import HelixLength

open scoped BigOperators
namespace HelixChord
open Filter Set
open scoped Topology ENNReal
theorem coord_card (m : ℕ) : Fintype.card (Coord m) = 2*m+1 := by
  simp [Coord,Nat.mul_comm,Nat.add_comm]
theorem exact_helix (m : ℕ) :
    (Fintype.card (Coord m) = 2*m+1) ∧ Topology.IsEmbedding (gamma m) ∧ (∀ t, AnalyticAt ℝ (gamma m) t) ∧
    dist (gamma m 1) (gamma m 0) = 1 ∧
    eVariationOn (gamma m) (Icc (0:ℝ) 1) = ENNReal.ofReal ((2:ℝ)^m) ∧
    (∀ t : ℝ, ‖deriv (gamma m) t‖ = (2:ℝ)^m) ∧
    ∀ t1 t2 t3 t4 : ℝ, t1 ≤ t2 → t2 ≤ t3 → t3 ≤ t4 →
      dist (gamma m t3) (gamma m t2) ≤ dist (gamma m t4) (gamma m t1) :=
  ⟨coord_card m,gamma_embedding m,gamma_analytic m,gamma_endpoint m,gamma_length m,
    gamma_speed m,fun _ _ _ _ => gamma_increasing_chords m⟩
theorem no_polynomial_bound (C : ℝ) (hC : 0 < C) (k : ℕ) :
    ∃ m : ℕ, 1 ≤ m ∧ C*(Fintype.card (Coord m):ℝ)^k < (2:ℝ)^m := by
  have h := isLittleO_pow_const_const_pow_of_one_lt (R:=ℝ) k (r:=2) (by norm_num)
  let ε : ℝ := (2*C*3^k)⁻¹
  have he : 0 < ε := by dsimp [ε]; positivity
  obtain ⟨m,hm,hbound⟩ := ((eventually_ge_atTop (1:ℕ)).and (h.def he)).exists
  have hm' : (1:ℝ) ≤ m := by exact_mod_cast hm
  have hbound' : (m:ℝ)^k ≤ ε*2^m := by
    simpa [Real.norm_eq_abs,abs_of_nonneg (show (0:ℝ) ≤ (m:ℝ)^k by positivity),abs_of_nonneg (pow_nonneg (by norm_num : (0:ℝ) ≤ 2) m)] using hbound
  have hdim : (Fintype.card (Coord m):ℝ) ≤ 3*m := by
    rw [coord_card]
    push_cast
    linarith
  have hh : C*(Fintype.card (Coord m):ℝ)^k ≤ C*3^k*((m:ℝ)^k) := by
    rw [mul_assoc,← mul_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hdim k) hC.le
  have hhh : C*3^k*ε = 1/2 := by
    dsimp [ε]
    field_simp
  refine ⟨m,hm,?_⟩
  calc
    _ ≤ C*3^k*((m:ℝ)^k) := hh
    _ ≤ C*3^k*(ε*2^m) := mul_le_mul_of_nonneg_left hbound' (by positivity)
    _ = (1/2:ℝ)*2^m := by rw [← mul_assoc,hhh]
    _ < _ := by nlinarith [pow_pos (by norm_num : (0:ℝ)<2) m]
end HelixChord

#print axioms HelixChord.coord_card
#print axioms HelixChord.exact_helix
#print axioms HelixChord.no_polynomial_bound
#check HelixChord.exact_helix
#check HelixChord.no_polynomial_bound
