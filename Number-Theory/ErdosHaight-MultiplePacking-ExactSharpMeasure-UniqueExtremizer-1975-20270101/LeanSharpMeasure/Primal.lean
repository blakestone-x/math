import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
def lo : Fin 5 → ℚ := ![27/16,5/2,27/10,9/2,20/3]
def hi : Fin 5 → ℚ := ![20/9,8/3,3,5,27/4]
def extremizer : Set ℝ := ⋃ i : Fin 5, Ioo (lo i:ℝ) (hi i:ℝ)
def Admissible (S:Set ℝ) : Prop :=
  ∀ x:ℝ, 1<x → ∀ m n:ℕ, 0<m → 0<n → (m:ℝ)*x∈S → (n:ℝ)*x∈S → m=n
theorem primal_interval_certificate :
    ∀ m n:Fin 6, ∀ i j:Fin 5, m≠n →
      (hi i / (m.val+1:ℕ))≤(max (1:ℚ) (lo j/(n.val+1:ℕ))) ∨
      (hi j / (n.val+1:ℕ))≤(max (1:ℚ) (lo i/(m.val+1:ℕ))) := by unfold lo hi; decide +kernel
theorem extremizer_subset : extremizer⊆Ioo (1:ℝ) 7 := by
  intro x hx
  obtain ⟨i,hi'⟩ := mem_iUnion.mp hx
  have h1 : ∀ i:Fin 5, (1:ℚ)≤lo i ∧ hi i≤7 := by unfold lo hi; decide +kernel
  obtain ⟨h2,h3⟩:=h1 i
  exact ⟨lt_of_le_of_lt (by exact_mod_cast h2) hi'.1,lt_of_lt_of_le hi'.2 (by exact_mod_cast h3)⟩
theorem extremizer_admissible : Admissible extremizer := by
  intro x hx m n hm hn hmx hnx
  by_contra hmn
  have hmx' := extremizer_subset hmx
  have hnx' := extremizer_subset hnx
  have hm6 : m≤6 := by
    by_contra! h
    have H : (7:ℝ)≤m := by exact_mod_cast h
    have H' : (7:ℝ)<(m:ℝ)*x := by nlinarith [mul_lt_mul_of_pos_left hx (show (0:ℝ)<m by exact_mod_cast hm)]
    linarith [hmx'.2]
  have hn6 : n≤6 := by
    by_contra! h
    have H : (7:ℝ)≤n := by exact_mod_cast h
    have H' : (7:ℝ)<(n:ℝ)*x := by nlinarith [mul_lt_mul_of_pos_left hx (show (0:ℝ)<n by exact_mod_cast hn)]
    linarith [hnx'.2]
  let m' : Fin 6 := ⟨m-1,by omega⟩
  let n' : Fin 6 := ⟨n-1,by omega⟩
  have hm' : m'.val+1=m := by dsimp [m']; omega
  have hn' : n'.val+1=n := by dsimp [n']; omega
  have hmn' : m'≠n' := by
    intro H
    have H':=congrArg Fin.val H
    omega
  obtain ⟨i,hi'⟩:=mem_iUnion.mp hmx
  obtain ⟨j,hj'⟩:=mem_iUnion.mp hnx
  have h1 : (lo i:ℝ)/m<x := (div_lt_iff₀ (by exact_mod_cast hm)).mpr (by simpa [mul_comm] using hi'.1)
  have h2 : x<(hi i:ℝ)/m := (lt_div_iff₀ (by exact_mod_cast hm)).mpr (by simpa [mul_comm] using hi'.2)
  have h3 : (lo j:ℝ)/n<x := (div_lt_iff₀ (by exact_mod_cast hn)).mpr (by simpa [mul_comm] using hj'.1)
  have h4 : x<(hi j:ℝ)/n := (lt_div_iff₀ (by exact_mod_cast hn)).mpr (by simpa [mul_comm] using hj'.2)
  have H:=primal_interval_certificate m' n' i j hmn'
  rw [hm',hn'] at H
  rcases H with H|H
  · have H' : (hi i:ℝ)/m≤max 1 ((lo j:ℝ)/n) := by exact_mod_cast H
    exact (not_lt_of_ge H') (lt_trans (max_lt hx h3) h2)
  · have H' : (hi j:ℝ)/n≤max 1 ((lo i:ℝ)/m) := by exact_mod_cast H
    exact (not_lt_of_ge H') (lt_trans (max_lt hx h1) h4)
theorem extremizer_measurable : MeasurableSet extremizer := MeasurableSet.iUnion fun _ => measurableSet_Ioo
theorem interval_index_disjoint :
    Pairwise (fun i j : Fin 5 => Disjoint (Ioo (lo i:ℝ) (hi i:ℝ)) (Ioo (lo j:ℝ) (hi j:ℝ))) := by
  intro i j hij
  have H : ∀ i j:Fin 5, i≠j → hi i≤lo j ∨ hi j≤lo i := by unfold lo hi; decide +kernel
  rcases H i j hij with h|h
  · exact disjoint_left.mpr fun x hx hy => (not_lt_of_ge (show (hi i:ℝ)≤lo j by exact_mod_cast h)) (lt_trans hy.1 hx.2)
  · exact disjoint_left.mpr fun x hx hy => (not_lt_of_ge (show (hi j:ℝ)≤lo i by exact_mod_cast h)) (lt_trans hx.1 hy.2)
theorem extremizer_volume : volume extremizer=ENNReal.ofReal (1141/720:ℝ) := by
  rw [extremizer,measure_iUnion interval_index_disjoint (fun _=>measurableSet_Ioo),tsum_fintype]
  simp only [Real.volume_Ioo]
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_zero]
  norm_num [lo,hi,Matrix.cons_val,Fin.succ,← ENNReal.ofReal_add]
end Haight
#print axioms Haight.lo
#print axioms Haight.hi
#print axioms Haight.extremizer
#print axioms Haight.Admissible
#print axioms Haight.primal_interval_certificate
#print axioms Haight.extremizer_subset
#print axioms Haight.extremizer_admissible
#print axioms Haight.extremizer_measurable
#print axioms Haight.interval_index_disjoint
#print axioms Haight.extremizer_volume
