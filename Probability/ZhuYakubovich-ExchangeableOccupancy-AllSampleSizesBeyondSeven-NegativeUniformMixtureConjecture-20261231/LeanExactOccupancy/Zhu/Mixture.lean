import Zhu.Witness
import Mathlib.Analysis.Convex.Combination
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def castLaw (u : ℕ→ℚ) : ℕ→ℝ := fun r => u r

noncomputable def linearStatR (n : ℕ) (u : ℕ→ℝ) : ℝ := u 1/(S n 1:ℝ)-u 2/(S n 2:ℝ)+u 3/(2*(S n 3:ℝ))-u 4/(6*(S n 4:ℝ))

theorem cast_stat (n : ℕ) (u : ℕ→ℚ) : linearStatR n (castLaw u)=(linearStat n u : ℝ) := by
  simp [linearStatR,linearStat,castLaw,Rat.cast_div,Rat.cast_add,Rat.cast_sub,Rat.cast_mul]

def infiniteLaw (n : ℕ) : ℕ→ℝ := fun r => if r=n then 1 else 0

def generators (n : ℕ) : Set (ℕ→ℝ) := Set.range (fun m : ℕ => castLaw (uniformLaw n (m+1))) ∪ {infiniteLaw n}

def hull (n : ℕ) : Set (ℕ→ℝ) := convexHull ℝ (generators n)

theorem generators_nonneg (n : ℕ) (v : ℕ→ℝ) (hv : v∈generators n) (r : ℕ) : 0≤v r := by
  rcases hv with ⟨m,rfl⟩|h
  · exact Rat.cast_nonneg.mpr (occupancy_nonneg (fun _ : Fin (m+1) => 1/((m+1:ℕ):ℚ)) (fun _ => by positivity) n r)
  · rcases Set.mem_singleton_iff.mp h with rfl
    simp [infiniteLaw]; split <;> norm_num

theorem uniform_five_pos (n m : ℕ) (hn : 8≤n) (hm : 5≤m) : 0<uniformLaw n m 5 := by
  rw [uniform_formula]
  have h1 : (0:ℚ)<S n 5 := by exact_mod_cast S_pos n 5 (by omega) (by omega)
  have h2 : (0:ℚ)<m.descFactorial 5 := by exact_mod_cast Nat.descFactorial_pos.mpr hm
  have hm0 : (0:ℚ)<m := by exact_mod_cast (show 0<m by omega)
  positivity

theorem generators_face_stat (n : ℕ) (hn : 8≤n) (v : ℕ→ℝ) (hv : v∈generators n) (hface : ∀ r, 4<r → v r=0) :
    0≤linearStatR n v := by
  rcases hv with ⟨m,rfl⟩|h
  · have hm : m+1≤4 := by
      by_contra hm
      have H := uniform_five_pos n (m+1) hn (by omega)
      have he := hface 5 (by omega)
      exact (ne_of_gt (Rat.cast_pos.mpr H)) he
    rw [cast_stat]
    exact Rat.cast_nonneg.mpr (uniformStat n _ hn (by omega) hm)
  · rcases Set.mem_singleton_iff.mp h with rfl
    have H := hface n (by omega)
    simp [infiniteLaw] at H

theorem linearStatR_combo {K : Type*} [Fintype K] (n : ℕ) (w : K→ℝ) (z : K→ℕ→ℝ) :
    linearStatR n (∑ i,w i • z i) = ∑ i,w i*linearStatR n (z i) := by
  simp only [linearStatR,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,div_eq_mul_inv,Finset.sum_mul,←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _; ring

theorem hull_face_stat (n : ℕ) (hn : 8≤n) (u : ℕ→ℝ) (hu : u∈hull n) (hface : ∀ r,4<r → u r=0) : 0≤linearStatR n u := by
  classical
  obtain ⟨K,inst,w,z,hw,hwt,hz,he⟩ := mem_convexHull_iff_exists_fintype.mp hu
  letI : Fintype K := inst
  rw [←he,linearStatR_combo]
  apply Finset.sum_nonneg
  intro i _
  by_cases h : w i=0
  · simp [h]
  · have hwpos : 0<w i := lt_of_le_of_ne (hw i) (Ne.symm h)
    have hfacei : ∀ r,4<r → z i r=0 := by
      intro r hr
      have hh := congrFun he r
      simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,hface r hr] at hh
      have H := Finset.single_le_sum (f:=fun j => w j*z j r) (fun j _ => mul_nonneg (hw j) (generators_nonneg n _ (hz j) r)) (Finset.mem_univ i)
      rw [hh] at H
      have H' : w i*z i r=0 := le_antisymm H (mul_nonneg (hw i) (generators_nonneg n _ (hz i) r))
      exact (mul_eq_zero.mp H').resolve_left h
    exact mul_nonneg (hw i) (generators_face_stat n hn (z i) (hz i) hfacei)

theorem four_atom_not_hull (n : ℕ) (hn : 8≤n) (e : ℚ) (he : 0<e) (heps : e≤epsilon n) :
    castLaw (occupancyLaw (atomWeight e) n) ∉ hull n := by
  intro H
  have hf : ∀ r,4<r → castLaw (occupancyLaw (atomWeight e) n) r=0 := by
    intro r hr
    unfold castLaw
    rw [occupancy_no_more (atomWeight e) n r (by simp; omega),Rat.cast_zero]
  have H' := hull_face_stat n hn _ H hf
  rw [cast_stat] at H'
  exact (not_le_of_gt (show linearStat n (occupancyLaw (atomWeight e) n)<0 from actual_negative n hn e he heps)) (Rat.cast_nonneg.mp H') -- reverse inequality handled below

theorem all_n_counterexample (n : ℕ) (hn : 8≤n) : ∃ w : Option (Fin 3)→ℚ,
    (∀ i,0<w i) ∧ (∑ i,w i=1) ∧ castLaw (occupancyLaw w n) ∉ hull n := by
  refine ⟨atomWeight (epsilon n),atomWeight_positive n hn _ (epsilon_pos n hn) le_rfl,atomWeight_total _,four_atom_not_hull n hn _ (epsilon_pos n hn) le_rfl⟩

end Zhu

#print axioms Zhu.castLaw
#print axioms Zhu.linearStatR
#print axioms Zhu.cast_stat
#print axioms Zhu.infiniteLaw
#print axioms Zhu.generators
#print axioms Zhu.hull
#print axioms Zhu.generators_nonneg
#print axioms Zhu.uniform_five_pos
#print axioms Zhu.generators_face_stat
#print axioms Zhu.linearStatR_combo
#print axioms Zhu.hull_face_stat
#print axioms Zhu.four_atom_not_hull
#print axioms Zhu.all_n_counterexample
