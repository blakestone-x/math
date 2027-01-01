import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
abbrev C := ℂ
abbrev Two := Fin 2
def rankOne (v : Two → C) : Matrix Two Two C := Matrix.vecMulVec v (star v)
theorem rankOne_psd (v : Two → C) : (rankOne v).PosSemidef :=
  Matrix.posSemidef_vecMulVec_self_star v
def B1 : Matrix Two Two C := rankOne ![1,0]
def B2 : Matrix Two Two C := rankOne ![0,1]
def C1 (a : C) : Matrix Two Two C := rankOne ![1,a]
def C2 (a : C) : Matrix Two Two C := rankOne ![-a,1]
theorem star_blocks_psd (a : C) : B1.PosSemidef ∧ B2.PosSemidef ∧ (C1 a).PosSemidef ∧ (C2 a).PosSemidef :=
  ⟨rankOne_psd _,rankOne_psd _,rankOne_psd _,rankOne_psd _⟩
theorem star_center_compression (a : ℝ) :
  B1 * C1 (a:C) + B2 * C2 (a:C) = !![1,(a:C);-(a:C),1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [B1,B2,C1,C2,rankOne,Matrix.vecMulVec,Matrix.mul_apply,Fin.sum_univ_two]
def blockStar (a : ℝ) : Matrix (Fin 3 × Two) (Fin 3 × Two) C :=
  fun u v => if u.1=0 ∧ v.1=1 then B1 u.2 v.2
    else if u.1=0 ∧ v.1=2 then B2 u.2 v.2
    else if u.1=1 ∧ v.1=0 then C1 (a:C) u.2 v.2
    else if u.1=2 ∧ v.1=0 then C2 (a:C) u.2 v.2 else 0
def block (A : Matrix (Fin 3 × Two) (Fin 3 × Two) C) (i j : Fin 3) : Matrix Two Two C :=
  fun u v => A (i,u) (j,v)
theorem star_all_blocks_psd (a : ℝ) : ∀ i j, (block (blockStar a) i j).PosSemidef := by
  intro i j
  fin_cases i <;> fin_cases j
  all_goals first | exact rankOne_psd _ | exact Matrix.PosSemidef.zero
def center (v : Fin 3 × Two → C) : Two → C := fun i => v (0,i)
def leaf1 (v : Fin 3 × Two → C) : Two → C := fun i => v (1,i)
def leaf2 (v : Fin 3 × Two → C) : Two → C := fun i => v (2,i)
theorem star_apply (a : ℝ) (v : Fin 3 × Two → C) :
  center ((blockStar a).mulVec v) = B1.mulVec (leaf1 v) + B2.mulVec (leaf2 v) ∧
  leaf1 ((blockStar a).mulVec v) = (C1 (a:C)).mulVec (center v) ∧
  leaf2 ((blockStar a).mulVec v) = (C2 (a:C)).mulVec (center v) := by
  constructor
  · funext i
    simp [center,leaf1,leaf2,blockStar,Matrix.mulVec,dotProduct,Fintype.sum_prod_type,Fin.sum_univ_three]
  · constructor <;> funext i <;>
      simp [center,leaf1,leaf2,blockStar,Matrix.mulVec,dotProduct,Fintype.sum_prod_type]
def Eigen (n : Type*) [Fintype n] (A : Matrix n n C) (l : C) : Prop :=
  ∃ v : n → C, v ≠ 0 ∧ A.mulVec v = l • v
def Perron (n : Type*) [Fintype n] (A : Matrix n n C) : Prop :=
  ∃ r : ℝ, 0 ≤ r ∧ Eigen n A (r:C) ∧ ∀ l, Eigen n A l → ‖l‖ ≤ r
theorem bad_from_no_positive {n : Type*} [Fintype n] (A : Matrix n n C)
  (hnz : ∃ l : C, l ≠ 0 ∧ Eigen n A l)
  (hno : ∀ r : ℝ, 0 < r → ¬ Eigen n A (r:C)) : ¬ Perron n A := by
  rintro ⟨r,hr,hE,hmax⟩
  obtain ⟨l,hl,hEl⟩ := hnz
  exact hno r (lt_of_lt_of_le (norm_pos_iff.mpr hl) (hmax l hEl)) hE
theorem center_nonzero (a : ℝ) (v : Fin 3 × Two → C) (l : C) (hl : l ≠ 0)
  (hv : v ≠ 0) (h : (blockStar a).mulVec v = l • v) : center v ≠ 0 := by
  intro h0
  obtain ⟨hc,h1,h2⟩ := star_apply a v
  rw [h] at h1 h2
  have h1' : l • leaf1 v = 0 := by
    rw [h0,Matrix.mulVec_zero] at h1
    exact h1
  have h2' : l • leaf2 v = 0 := by
    rw [h0,Matrix.mulVec_zero] at h2
    exact h2
  have hv1 : leaf1 v = 0 := (smul_eq_zero.mp h1').resolve_left hl
  have hv2 : leaf2 v = 0 := (smul_eq_zero.mp h2').resolve_left hl
  apply hv
  funext p
  obtain ⟨i,j⟩ := p
  fin_cases i
  · exact congrFun h0 j
  · exact congrFun hv1 j
  · exact congrFun hv2 j
theorem star_center_eigen (a : ℝ) (v : Fin 3 × Two → C) (l : C)
  (h : (blockStar a).mulVec v = l • v) :
  (!![1,(a:C);-(a:C),1] : Matrix Two Two C).mulVec (center v) = l^2 • center v := by
  obtain ⟨hc,h1,h2⟩ := star_apply a v
  rw [h] at hc h1 h2
  change l • center v = _ at hc
  change l • leaf1 v = _ at h1
  change l • leaf2 v = _ at h2
  rw [← star_center_compression a,Matrix.add_mulVec,← Matrix.mulVec_mulVec,← Matrix.mulVec_mulVec,← h1,← h2,
      Matrix.mulVec_smul,Matrix.mulVec_smul,← smul_add,← hc,smul_smul,pow_two]
theorem star_no_real_nonzero (a r : ℝ) (ha : a ≠ 0) (hr : r ≠ 0) : ¬ Eigen _ (blockStar a) (r:C) := by
  rintro ⟨v,hv,h⟩
  have hn := center_nonzero a v (r:C) (by exact_mod_cast hr) hv h
  have H := star_center_eigen a v (r:C) h
  let x := center v 0
  let y := center v 1
  have H0 : x + (a:C)*y = (r:C)^2*x := by
    simpa [Matrix.mulVec,dotProduct,Fin.sum_univ_two,x,y] using congrFun H 0
  have H1 : -(a:C)*x + y = (r:C)^2*y := by
    simpa [Matrix.mulVec,dotProduct,Fin.sum_univ_two,x,y] using congrFun H 1
  have hd : ((r:C)^2-1)^2+(a:C)^2 ≠ 0 := by
    have hr' : 0 < (r^2-1)^2+a^2 := by positivity
    exact_mod_cast hr'.ne'
  have hz : (((r:C)^2-1)^2+(a:C)^2)*x = 0 := by
    linear_combination -((r:C)^2-1)*H0 - (a:C)*H1
  have hx : x=0 := (mul_eq_zero.mp hz).resolve_left hd
  have hy : y=0 := by
    have hh : (a:C)*y=0 := by rw [hx] at H0; simpa using H0
    exact (mul_eq_zero.mp hh).resolve_left (by exact_mod_cast ha)
  apply hn
  funext i
  fin_cases i
  · exact hx
  · exact hy
def glue (x y z : Two → C) : Fin 3 × Two → C := fun p => (![x,y,z] : Fin 3 → Two → C) p.1 p.2
theorem star_lift_eigen (a : ℝ) (l : C) (hl : l ≠ 0) (x : Two → C)
  (hx : x ≠ 0) (H : (!![1,(a:C);-(a:C),1] : Matrix Two Two C).mulVec x = l^2 • x) :
  Eigen _ (blockStar a) l := by
  let y := l⁻¹ • (C1 (a:C)).mulVec x
  let z := l⁻¹ • (C2 (a:C)).mulVec x
  let v := glue x y z
  have hy : l • y = (C1 (a:C)).mulVec x := by simp [y,smul_smul,hl]
  have hz : l • z = (C2 (a:C)).mulVec x := by simp [z,smul_smul,hl]
  have hc : B1.mulVec y + B2.mulVec z = l • x := by
    dsimp [y,z]
    rw [Matrix.mulVec_smul,Matrix.mulVec_smul,← smul_add,Matrix.mulVec_mulVec,Matrix.mulVec_mulVec,← Matrix.add_mulVec,
      star_center_compression,H,smul_smul]
    have hsc : l⁻¹ * l^2 = l := by field_simp [hl]
    rw [hsc]
  refine ⟨v,?_,?_⟩
  · intro h0
    apply hx
    exact congrArg center h0
  · obtain ⟨H0,H1,H2⟩ := star_apply a v
    change center ((blockStar a).mulVec v) = B1.mulVec y+B2.mulVec z at H0
    change leaf1 ((blockStar a).mulVec v) = (C1 (a:C)).mulVec x at H1
    change leaf2 ((blockStar a).mulVec v) = (C2 (a:C)).mulVec x at H2
    rw [hc] at H0
    rw [← hy] at H1
    rw [← hz] at H2
    funext p
    obtain ⟨i,j⟩ := p
    fin_cases i
    · exact congrFun H0 j
    · exact congrFun H1 j
    · exact congrFun H2 j
theorem explicit_star_eigen : Eigen _ (blockStar (15/8)) ((5/4:C) + (3/4:C)*Complex.I) := by
  refine star_lift_eigen (15/8) ((5/4:C)+(3/4:C)*Complex.I) ?_ ![1,Complex.I] ?_ ?_
  · intro h
    have H := congrArg Complex.re h
    norm_num at H
  · intro h
    have H := congrFun h 0
    norm_num at H
  · funext i
    fin_cases i <;> simp [Matrix.mulVec,dotProduct,Fin.sum_univ_two]
    all_goals ring_nf
    all_goals rw [Complex.I_sq]
    all_goals try rw [show Complex.I^3 = -Complex.I by rw [pow_succ,Complex.I_sq]; ring]
    all_goals ring
theorem explicit_star_fails : ¬ Perron _ (blockStar (15/8)) := by
  apply bad_from_no_positive
  · refine ⟨(5/4:C)+(3/4:C)*Complex.I,?_,explicit_star_eigen⟩
    intro h
    have H := congrArg Complex.re h
    norm_num at H
  · intro r hr
    exact star_no_real_nonzero (15/8) r (by norm_num) hr.ne'
theorem eigen_iff_charpoly {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n C) (l : C) :
  Eigen n M l ↔ M.charpoly.eval l = 0 := by
  rw [Matrix.eval_charpoly,← Matrix.exists_mulVec_eq_zero_iff]
  unfold Eigen
  constructor <;> rintro ⟨v,hv,H⟩ <;> refine ⟨v,hv,?_⟩
  · rw [Matrix.sub_mulVec,H]
    change (Matrix.diagonal (fun _ : n => l)).mulVec v - l • v = 0
    rw [Matrix.diagonal_const_mulVec,sub_self]
  · rw [Matrix.sub_mulVec] at H
    change (Matrix.diagonal (fun _ : n => l)).mulVec v - M.mulVec v = 0 at H
    rw [Matrix.diagonal_const_mulVec] at H
    exact (sub_eq_zero.mp H).symm
def LA : Matrix Two Two C := rankOne ![1,-1]
def LB : Matrix Two Two C := rankOne ![4,0]
def LC : Matrix Two Two C := rankOne ![1,4]
def loopMat : Matrix (Two × Two) (Two × Two) C :=
  fun u v => if u.1=0 ∧ v.1=0 then LA u.2 v.2
    else if u.1=0 ∧ v.1=1 then LB u.2 v.2
    else if u.1=1 ∧ v.1=0 then LC u.2 v.2 else 0
def loopU : Matrix (Two×Two) (Fin 3) C :=
  fun u j => if u.1=0 then if j=0 then ![1,-1] u.2 else if j=1 then ![4,0] u.2 else 0
    else if j=2 then ![1,4] u.2 else 0
def loopV : Matrix (Fin 3) (Two×Two) C :=
  fun i v => if i=0 ∧ v.1=0 then ![1,-1] v.2
    else if i=1 ∧ v.1=1 then ![4,0] v.2
    else if i=2 ∧ v.1=0 then ![1,4] v.2 else 0
theorem loop_blocks_psd : ∀ i j : Two, Matrix.PosSemidef ((fun u v => loopMat (i,u) (j,v)) : Matrix Two Two C) := by
  intro i j
  fin_cases i <;> fin_cases j
  all_goals first | exact rankOne_psd _ | exact Matrix.PosSemidef.zero
theorem loop_factorization : loopMat = loopU * loopV := by
  ext u v
  obtain ⟨i,j⟩ := u
  obtain ⟨k,l⟩ := v
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [loopMat,loopU,loopV,LA,LB,LC,rankOne,Matrix.vecMulVec,Matrix.mul_apply,Fin.sum_univ_three]
  all_goals change star (4:C) = 4
  all_goals exact star_ofNat 4
theorem loop_reduced : loopV * loopU = !![2,4,0;0,0,4;-3,4,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [loopU,loopV,Matrix.mul_apply,Fintype.sum_prod_type,Fin.sum_univ_two] <;> norm_num
theorem loop_charpoly :
  loopMat.charpoly = Polynomial.X * (Polynomial.X^3-2*Polynomial.X^2-16*Polynomial.X+80) := by
  rw [loop_factorization,Matrix.charpoly_mul_comm_of_le loopU loopV (by decide),loop_reduced]
  norm_num [Fintype.card_prod]
  rw [Matrix.charpoly,Matrix.det_fin_three]
  simp [Matrix.charmatrix,Matrix.scalar]
  norm_num [Polynomial.C_ofNat]
  ring
theorem cubic_positive (r : ℝ) (hr : 0 ≤ r) : 0 < r^3-2*r^2-16*r+80 := by
  by_cases h : 1/4 ≤ r/4
  · have hsq : 0 ≤ (r/4-1)^2*(r/4+3/2) := by positivity
    have heq : r^3-2*r^2-16*r+80 = 64*((r/4-1)^2*(r/4+3/2)+r/4-1/4) := by ring
    rw [heq]
    by_cases he : r/4=1/4
    · rw [he]
      norm_num
    · have hp : 0 < r/4-1/4 := sub_pos.mpr (lt_of_le_of_ne h (Ne.symm he))
      nlinarith
  · have hlt : r < 1 := by linarith
    have hs : r^2 ≤ 1 := by nlinarith
    have hc : 0 ≤ r^3 := by positivity
    nlinarith
theorem loop_no_positive (r : ℝ) (hr : 0 < r) : ¬ Eigen _ loopMat (r:C) := by
  rw [eigen_iff_charpoly,loop_charpoly]
  simp only [Polynomial.eval_mul,Polynomial.eval_sub,Polynomial.eval_add,Polynomial.eval_pow,Polynomial.eval_X,
    Polynomial.eval_ofNat]
  have hc := cubic_positive r hr.le
  refine mul_ne_zero (by exact_mod_cast hr.ne') ?_
  intro h
  have H := congrArg Complex.re h
  norm_num [pow_succ,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im] at H
  exact hc.ne' (by linarith)
theorem loop_has_negative_root : ∃ r : ℝ, r < 0 ∧ Eigen _ loopMat (r:C) := by
  let p := fun r : ℝ => r^3-2*r^2-16*r+80
  have hp : Continuous p := by fun_prop
  have hleft : p (-5) < 0 := by norm_num [p]
  have hright : 0 < p (-4) := by norm_num [p]
  have H := intermediate_value_Icc (show (-5:ℝ) ≤ -4 by norm_num) hp.continuousOn
    (show (0:ℝ) ∈ Set.Icc (p (-5)) (p (-4)) from ⟨hleft.le,hright.le⟩)
  obtain ⟨r,hr,he⟩ := H
  refine ⟨r,lt_of_le_of_lt hr.2 (by norm_num),?_⟩
  rw [eigen_iff_charpoly,loop_charpoly]
  simp only [Polynomial.eval_mul,Polynomial.eval_sub,Polynomial.eval_add,Polynomial.eval_pow,Polynomial.eval_X,
    Polynomial.eval_ofNat]
  have hC : (r:C)^3-2*(r:C)^2-16*(r:C)+80=0 := by exact_mod_cast he
  rw [hC,mul_zero]
theorem explicit_loop_fails : ¬ Perron _ loopMat := by
  apply bad_from_no_positive
  · obtain ⟨r,hr,hE⟩ := loop_has_negative_root
    exact ⟨(r:C),by exact_mod_cast hr.ne,hE⟩
  · exact loop_no_positive
end
end HornPatterns



#print axioms HornPatterns.C
#print axioms HornPatterns.Two
#print axioms HornPatterns.rankOne
#print axioms HornPatterns.rankOne_psd
#print axioms HornPatterns.B1
#print axioms HornPatterns.B2
#print axioms HornPatterns.C1
#print axioms HornPatterns.C2
#print axioms HornPatterns.star_blocks_psd
#print axioms HornPatterns.star_center_compression
#print axioms HornPatterns.blockStar
#print axioms HornPatterns.block
#print axioms HornPatterns.star_all_blocks_psd
#print axioms HornPatterns.center
#print axioms HornPatterns.leaf1
#print axioms HornPatterns.leaf2
#print axioms HornPatterns.star_apply
#print axioms HornPatterns.Eigen
#print axioms HornPatterns.Perron
#print axioms HornPatterns.bad_from_no_positive
#print axioms HornPatterns.center_nonzero
#print axioms HornPatterns.star_center_eigen
#print axioms HornPatterns.star_no_real_nonzero
#print axioms HornPatterns.glue
#print axioms HornPatterns.star_lift_eigen
#print axioms HornPatterns.explicit_star_eigen
#print axioms HornPatterns.explicit_star_fails
#print axioms HornPatterns.eigen_iff_charpoly
#print axioms HornPatterns.LA
#print axioms HornPatterns.LB
#print axioms HornPatterns.LC
#print axioms HornPatterns.loopMat
#print axioms HornPatterns.loopU
#print axioms HornPatterns.loopV
#print axioms HornPatterns.loop_blocks_psd
#print axioms HornPatterns.loop_factorization
#print axioms HornPatterns.loop_reduced
#print axioms HornPatterns.loop_charpoly
#print axioms HornPatterns.cubic_positive
#print axioms HornPatterns.loop_no_positive
#print axioms HornPatterns.loop_has_negative_root
#print axioms HornPatterns.explicit_loop_fails
