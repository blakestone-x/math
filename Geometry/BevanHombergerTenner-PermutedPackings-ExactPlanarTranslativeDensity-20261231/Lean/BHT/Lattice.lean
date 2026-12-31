import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Order.Round
import Mathlib.Analysis.Normed.Lp.ProdLp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

namespace BHT
noncomputable section
abbrev Plane := WithLp 2 (ℝ × ℝ)

def vec (x y : ℝ) : Plane := WithLp.toLp 2 (x,y)

theorem vec_norm_sq (x y : ℝ) : ‖vec x y‖^2=x^2+y^2 := by
  rw [WithLp.prod_norm_sq_eq_of_L2]
  simp [vec,Real.norm_eq_abs,sq_abs]

theorem vec_add (x y u v : ℝ) : vec x y + vec u v = vec (x+u) (y+v) := by
  rfl

theorem vec_smul (r x y : ℝ) : r • vec x y = vec (r*x) (r*y) := by
  rfl

theorem vec_sub (x y u v : ℝ) : vec x y - vec u v = vec (x-u) (y-v) := by
  rfl

def Q (j l : ℝ) := j^2+j*l+l^2

def idealVec (j l : ℝ) : Plane := vec (j+l/2) (Real.sqrt 3*l/2)

def errVec (e j l : ℝ) : Plane := vec (-l/2) (j+e*l)

def latticeVec (m k h j l : ℤ) : Plane :=
    vec ((m:ℝ)*j+(k:ℝ)*l) ((j:ℝ)+(h:ℝ)*l)

theorem ideal_norm (j l : ℝ) : ‖idealVec j l‖^2 = Q j l := by
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  rw [idealVec,vec_norm_sq,Q]
  nlinarith [congrArg (fun a : ℝ => a*l^2) hs]

theorem Q_ge_one (j l : ℤ) (hn : j ≠ 0 ∨ l ≠ 0) : 1 ≤ Q (j:ℝ) l := by
  have h0 : 0 ≤ j^2+j*l+l^2 := by nlinarith [sq_nonneg (j+l),sq_nonneg j,sq_nonneg l]
  have hp : 0 < j^2+j*l+l^2 := by
    by_contra! hh
    have hj : j^2=0 := by nlinarith [sq_nonneg (j+l),sq_nonneg l]
    have hl : l^2=0 := by nlinarith [sq_nonneg (j+l),sq_nonneg j]
    exact hn.elim (fun h => h (by simpa using hj)) (fun h => h (by simpa using hl))
  have hi : 1 ≤ j^2+j*l+l^2 := by omega
  unfold Q; exact_mod_cast hi

theorem error_norm_le (e j l : ℝ) (he : |e| ≤ 1/2) :
    ‖errVec e j l‖ ≤ 2*‖idealVec j l‖ := by
  apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
  rw [errVec,vec_norm_sq,mul_pow,ideal_norm,Q]
  have he2 : e^2 ≤ 1/4 := by nlinarith [sq_abs e,abs_nonneg e]
  have hm := mul_nonneg (show 0 ≤ 1/4-e^2 by linarith) (sq_nonneg l)
  nlinarith [sq_nonneg (j-e*l),sq_nonneg (j+l),sq_nonneg l]

theorem lattice_decomp (m k h j l : ℤ) (hm : m=2*k+1) :
    latticeVec m k h j l =
      (m:ℝ) • idealVec j l + errVec ((h:ℝ)-Real.sqrt 3*(m:ℝ)/2) j l := by
  have hmr : (m:ℝ)=2*(k:ℝ)+1 := by exact_mod_cast hm
  rw [latticeVec,idealVec,errVec,vec_smul,vec_add]
  congr 1 <;> rw [hmr] <;> ring

theorem lattice_min (m k h j l : ℤ) (hm : m=2*k+1) (hm2 : 2 ≤ m)
    (he : |(h:ℝ)-Real.sqrt 3*(m:ℝ)/2| ≤ 1/2) (hn : j≠0 ∨ l≠0) :
    (m:ℝ)-2 ≤ ‖latticeVec m k h j l‖ := by
  let V := idealVec j l
  let E := errVec ((h:ℝ)-Real.sqrt 3*(m:ℝ)/2) j l
  have hE : ‖E‖ ≤ 2*‖V‖ := error_norm_le _ _ _ he
  have hV : 1 ≤ ‖V‖ := by
    apply (sq_le_sq₀ (by norm_num) (norm_nonneg _)).mp
    rw [show ‖V‖^2 = Q (j:ℝ) l from ideal_norm _ _]
    simpa using Q_ge_one j l hn
  have hmr : 2 ≤ (m:ℝ) := by exact_mod_cast hm2
  have htri := norm_sub_norm_le ((m:ℝ) • V) (-E)
  rw [norm_neg,norm_smul,Real.norm_eq_abs,abs_of_nonneg (by linarith : 0 ≤ (m:ℝ)),sub_neg_eq_add] at htri
  rw [lattice_decomp m k h j l hm]
  change (m:ℝ)-2 ≤ ‖(m:ℝ) • V + E‖
  nlinarith [mul_nonneg (show 0 ≤ (m:ℝ)-2 by linarith) (show 0 ≤ ‖V‖-1 by linarith)]

end
end BHT

#print axioms BHT.vec_norm_sq
#print axioms BHT.vec_add
#print axioms BHT.vec_smul
#print axioms BHT.vec_sub
#print axioms BHT.ideal_norm
#print axioms BHT.Q_ge_one
#print axioms BHT.error_norm_le
#print axioms BHT.lattice_decomp
#print axioms BHT.lattice_min
