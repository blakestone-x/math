import ABMT.Diamond

namespace ABMT
open scoped BigOperators
abbrev Vec := Fin 3 → ℝ
noncomputable def mass (z : Vec) := ∑ i, z i
noncomputable def act (p : ℝ) (e : Fin 4) (rev : Bool) (z : Vec) : Vec :=
  fun i => ∑ j, M p e rev i j * z j

theorem mass_act (p : ℝ) (e : Fin 4) (rev : Bool) (z : Vec) :
    mass (act p e rev z) = ∑ j, (∑ i, M p e rev i j) * z j := by
  unfold mass act
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.sum_mul]

theorem p_bounds {p : ℝ} (hp : 0 < p) (h : p^2+p=1) :
    3/5 < p ∧ p < 5/8 := by
  constructor
  · by_contra! hc
    nlinarith [mul_nonneg (sub_nonneg.mpr hc) (show 0 ≤ p + 3/5 by positivity)]
  · by_contra! hc
    nlinarith [mul_nonneg (sub_nonneg.mpr hc) (show 0 ≤ p + 5/8 by positivity)]

theorem m_nonneg {p : ℝ} (hp : 0 < p) (h : p^2+p=1)
    (e : Fin 4) (rev : Bool) (i j : Fin 3) : 0 ≤ M p e rev i j := by
  exact transfer_nonneg _ _ _ hp.le ((p_bounds hp h).2.trans (by norm_num)).le _ _ _

theorem column_bounds {p : ℝ} (hp : 0 < p) (h : p^2+p=1)
    (e : Fin 4) (rev : Bool) (j : Fin 3) :
    p ≤ ∑ i, M p e rev i j ∧
    (∑ i, M p e rev i j) ≤ 1 ∧
    p^2 * (∑ i, M p e rev i j) ≤ M p e rev 2 j := by
  have hp1 : p < 1 := (p_bounds hp h).2.trans (by norm_num)
  have h3 : p^3 = 2*p-1 := by linear_combination p*h - h
  have h4 : p^4 = 2-3*p := by linear_combination p^2*h - p*h + 2*h
  have h5 : p^5 = 5*p-3 := by linear_combination p^3*h - p^2*h + 2*p*h - 3*h
  simp only [oriented_diamond_matrix h,Fin.sum_univ_three]
  fin_cases e <;> cases rev <;> fin_cases j <;>
    norm_num [L,R,orientCol,Matrix.cons_val_succ,Fin.ext_iff] <;>
    (refine ⟨?_,?_,?_⟩) <;> nlinarith [sq_nonneg p,h,h3,h4,h5]

theorem column_both {p : ℝ} (h : p^2+p=1) (e : Fin 4) (rev : Bool) :
    ∑ i, M p e rev i 2 = 1 := by
  have h3 : p^3 = 2*p-1 := by linear_combination p*h-h
  simp only [oriented_diamond_matrix h,Fin.sum_univ_three]
  fin_cases e <;> cases rev <;>
    norm_num [L,R,orientCol,Matrix.cons_val_succ,Fin.ext_iff] <;> nlinarith

theorem act_nonneg {p : ℝ} (hp : 0 < p) (h : p^2+p=1)
    (e : Fin 4) (rev : Bool) (z : Vec) (hz : ∀ j, 0 ≤ z j) :
    ∀ i, 0 ≤ act p e rev z i := by
  intro i
  exact Finset.sum_nonneg fun j _ => mul_nonneg (m_nonneg hp h e rev i j) (hz j)

theorem act_cone {p : ℝ} (hp : 0 < p) (h : p^2+p=1)
    (e : Fin 4) (rev : Bool) (z : Vec) (hz : ∀ j, 0 ≤ z j) :
    p^2 * mass (act p e rev z) ≤ act p e rev z 2 := by
  rw [mass_act,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (column_bounds hp h e rev j).2.2 (hz j)

theorem act_growth {p : ℝ} (hp : 0 < p) (h : p^2+p=1)
    (e : Fin 4) (rev : Bool) (z : Vec) (hz : ∀ j, 0 ≤ z j)
    (hc : p^2 * mass z ≤ z 2) :
    2*p^2*mass z ≤ mass (act p e rev z) := by
  have hp1 : p < 1 := (p_bounds hp h).2.trans (by norm_num)
  have hh : p+(1-p)*p^2 = 2*p^2 := by
    linear_combination -p*h
  have hL := mul_le_mul_of_nonneg_right (column_bounds hp h e rev 0).1 (hz 0)
  have hR := mul_le_mul_of_nonneg_right (column_bounds hp h e rev 1).1 (hz 1)
  have hc' := mul_le_mul_of_nonneg_left hc (sub_nonneg.mpr hp1.le)
  have hi : 2*p^2*mass z = p*mass z + (1-p)*(p^2*mass z) := by
    linear_combination -mass z * hh
  rw [hi,mass_act,Fin.sum_univ_three,column_both h]
  simp only [mass,Fin.sum_univ_three] at *
  linarith only [hL,hR,hc']

noncomputable def initial : Vec := ![0,0,1]
noncomputable def run (p : ℝ) : List (Fin 4 × Bool) → Vec
  | [] => initial
  | (e,r)::xs => act p e r (run p xs)

theorem run_cone_growth {p : ℝ} (hp : 0 < p) (h : p^2+p=1)
    (xs : List (Fin 4 × Bool)) :
    (∀ i, 0 ≤ run p xs i) ∧
    p^2 * mass (run p xs) ≤ run p xs 2 ∧
    (2*p^2)^xs.length ≤ mass (run p xs) := by
  induction xs with
  | nil =>
    have hp1 := (p_bounds hp h).2
    simp [run,initial,mass,Fin.sum_univ_three]
    constructor
    · intro i
      fin_cases i <;> norm_num [Matrix.cons_val_succ]
    · rw [abs_of_pos hp]
      linarith
  | cons er xs ih =>
    rcases er with ⟨e,r⟩
    refine ⟨act_nonneg hp h e r _ ih.1,act_cone hp h e r _ ih.1,?_⟩
    simp only [List.length_cons,pow_succ,run]
    calc
      (2*p^2)^xs.length * (2*p^2) ≤ mass (run p xs) * (2*p^2) :=
        mul_le_mul_of_nonneg_right ih.2.2 (by positivity)
      _ = 2*p^2*mass (run p xs) := by ring
      _ ≤ _ := act_growth hp h e r _ ih.1 ih.2.1

theorem zeta_D_gt_one {p : ℝ} (hp : 0 < p) (h : p^2+p=1) :
    1 < (4*p^2)*(2*p^2) := by
  have hp' := (p_bounds hp h).1
  have hq : (3/5:ℝ)^2 ≤ p^2 := by gcongr
  have hq' : (3/5:ℝ)^4 ≤ p^4 := by gcongr
  nlinarith

#print axioms ABMT.mass_act
#print axioms ABMT.p_bounds
#print axioms ABMT.m_nonneg
#print axioms ABMT.column_bounds
#print axioms ABMT.column_both
#print axioms ABMT.act_nonneg
#print axioms ABMT.act_cone
#print axioms ABMT.act_growth
#print axioms ABMT.run_cone_growth
#print axioms ABMT.zeta_D_gt_one

end ABMT
