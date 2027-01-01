import BPS.Core
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
open scoped BigOperators
namespace BPS

noncomputable def factor (x : ℝ) (i : Bool) : ℝ := if i then (1-x)/2 else (1+x)/2
noncomputable def product (x y z : ℝ) (i j k : Bool) := factor x i*factor y j*factor z k
noncomputable def data (i j k : Bool) : ℝ := if i=j ∧ j=k then 43/128 else 7/128
noncomputable def distance (x y z : ℝ) := ∑ i : Bool,∑ j : Bool,∑ k : Bool,(product x y z i j k-data i j k)^2

theorem factor_sum (x : ℝ) : ∑ i : Bool,factor x i=1 := by simp [factor]; ring
theorem normalized_factor (a : Bool→ℝ) (ha : ∑ i,a i=1) : ∃! x : ℝ,∀i,a i=factor x i := by
  refine ⟨a false-a true,?_,?_⟩
  · intro i; cases i <;> simp [factor] at * <;> linarith
  · intro y hy
    have h := hy false
    simp [factor] at h
    simp at ha
    linarith

theorem positive_data : (∀i j k,data i j k>0) ∧ (∑ i : Bool,∑ j : Bool,∑ k : Bool,data i j k)=1 := by
  constructor
  · intro i j k; cases i <;> cases j <;> cases k <;> norm_num [data]
  · norm_num [Fintype.sum_bool,data]

theorem product_marginal_left (x y z : ℝ) (i : Bool) :
    (∑ j : Bool,∑ k : Bool,product x y z i j k)=factor x i := by
  cases i <;> simp [product,factor] <;> ring

theorem product_marginal_mid (x y z : ℝ) (j : Bool) :
    (∑ i : Bool,∑ k : Bool,product x y z i j k)=factor y j := by
  cases j <;> simp [product,factor] <;> ring

theorem product_marginal_right (x y z : ℝ) (k : Bool) :
    (∑ i : Bool,∑ j : Bool,product x y z i j k)=factor z k := by
  cases k <;> simp [product,factor] <;> ring

theorem product_injective {x y z x' y' z' : ℝ}
    (h : ∀i j k,product x y z i j k=product x' y' z' i j k) : x=x' ∧ y=y' ∧ z=z' := by
  have hx : (∑ j : Bool,∑ k : Bool,product x y z false j k)=
      (∑ j : Bool,∑ k : Bool,product x' y' z' false j k) := by simp only [h]
  have hy : (∑ i : Bool,∑ k : Bool,product x y z i false k)=
      (∑ i : Bool,∑ k : Bool,product x' y' z' i false k) := by simp only [h]
  have hz : (∑ i : Bool,∑ j : Bool,product x y z i j false)=
      (∑ i : Bool,∑ j : Bool,product x' y' z' i j false) := by simp only [h]
  rw [product_marginal_left,product_marginal_left] at hx
  rw [product_marginal_mid,product_marginal_mid] at hy
  rw [product_marginal_right,product_marginal_right] at hz
  simp [factor] at hx hy hz
  exact ⟨by linarith,by linarith,by linarith⟩

noncomputable def reduced (t x y z : ℝ) := q x*q y*q z-2*(1+t*(x*y+x*z+y*z))

theorem distance_formula (x y z : ℝ) :
    8*distance x y z=reduced (9/16) x y z+499/256 := by
  unfold reduced q distance product factor data
  norm_num [Fintype.sum_bool]
  ring

theorem distance_perm_xy (x y z : ℝ) : distance x y z=distance y x z := by
  have h1 := distance_formula x y z
  have h2 := distance_formula y x z
  unfold reduced at *
  nlinarith

theorem distance_perm_xz (x y z : ℝ) : distance x y z=distance z y x := by
  have h1 := distance_formula x y z
  have h2 := distance_formula z y x
  unfold reduced at *
  nlinarith

theorem derivative_x (x y z : ℝ) :
    HasDerivAt (fun a=>distance a y z) ((x*q y*q z-(9/16)*(y+z))/4) x := by
  have hfun : (fun a=>distance a y z)=fun a=>(reduced (9/16) a y z+499/256)/8 := by
    funext a
    linarith [distance_formula a y z]
  rw [hfun]
  unfold reduced q
  convert ((((hasDerivAt_id x).pow 2).const_add 1).mul_const (1+y^2) |>.mul_const (1+z^2) |>.sub
    (((((hasDerivAt_id x).mul_const y).add ((hasDerivAt_id x).mul_const z)).add_const (y*z)).const_mul (9/16) |>.const_add 1 |>.const_mul 2) |>.add_const (499/256) |>.div_const 8) using 1 ; simp only [id_eq]; ring

theorem derivative_y (x y z : ℝ) :
    HasDerivAt (fun a=>distance x a z) ((y*q x*q z-(9/16)*(x+z))/4) y := by
  simpa only [distance_perm_xy x] using derivative_x y x z

theorem derivative_z (x y z : ℝ) :
    HasDerivAt (fun a=>distance x y a) ((z*q x*q y-(9/16)*(x+y))/4) z := by
  have h : (fun a=>distance x y a)=fun a=>distance a y x := by funext a; exact distance_perm_xz x y a
  rw [h]
  convert derivative_x z y x using 1 ; ring

noncomputable def critical (x y z : ℝ) : Prop :=
    deriv (fun a=>distance a y z) x=0 ∧ deriv (fun a=>distance x a z) y=0 ∧ deriv (fun a=>distance x y a) z=0

theorem critical_iff (x y z : ℝ) : critical x y z ↔ tripleStationary (9/16) x y z := by
  unfold critical tripleStationary
  rw [(derivative_x x y z).deriv,(derivative_y x y z).deriv,(derivative_z x y z).deriv]
  constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨by linarith,by linarith,by linarith⟩

theorem exact_critical_points (x y z : ℝ) : critical x y z ↔
    (x=0 ∧ y=0 ∧ z=0) ∨
    (x=root (9/16) ∧ y=root (9/16) ∧ z=root (9/16)) ∨
    (x= -root (9/16) ∧ y= -root (9/16) ∧ z= -root (9/16)) := by
  rw [critical_iff]
  exact exact_three (by norm_num) (by norm_num)

end BPS

#print axioms BPS.factor_sum
#print axioms BPS.normalized_factor
#print axioms BPS.positive_data
#print axioms BPS.product_marginal_left
#print axioms BPS.product_marginal_mid
#print axioms BPS.product_marginal_right
#print axioms BPS.product_injective
#print axioms BPS.distance_formula
#print axioms BPS.distance_perm_xy
#print axioms BPS.distance_perm_xz
#print axioms BPS.derivative_x
#print axioms BPS.derivative_y
#print axioms BPS.derivative_z
#print axioms BPS.critical_iff
#print axioms BPS.exact_critical_points
