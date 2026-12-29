import Necessity
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
namespace Orthotope
open scoped BigOperators
variable {J : Type*} [Fintype J] {D : ℕ} [NeZero D]

noncomputable def sideLength (p : J→ℕ) (h : J→ZMod D) : ℝ :=
  ∏ j,(p j:ℝ)^((h j).val/(D:ℝ))

def orderNumber (p a : J→ℕ) : ℕ := ∏ j,(p j)^(a j)

def gridMult (p a : J→ℕ) (h : J→ZMod D) : ℕ :=
  ∏ j,(p j)^((a j+(h j).val)/D)

omit [NeZero D] in theorem sideLength_pos (p : J→ℕ) (hp : ∀ j,0<p j) (h : J→ZMod D) :
    0<sideLength p h := by
  apply Finset.prod_pos
  intro j _
  exact Real.rpow_pos_of_pos (by exact_mod_cast hp j) _

omit [NeZero D] in theorem gridMult_pos (p a : J→ℕ) (hp : ∀ j,0<p j) (h : J→ZMod D) :
    0<gridMult p a h := by
  unfold gridMult
  exact Finset.prod_pos (fun j _=>Nat.pow_pos (hp j))

theorem order_pos (p a : J→ℕ) (hp : ∀ j,0<p j) : 0<orderNumber p a := by
  unfold orderNumber
  exact Finset.prod_pos (fun j _=>Nat.pow_pos (hp j))

theorem residue_carry (a : ℕ) (b : ZMod D) :
    (a+(b.val:ℕ)) / D * D + ((a:ZMod D)+b).val=a+b.val := by
  rw [ZMod.val_add,ZMod.val_natCast,Nat.mod_add_mod,mul_comm]
  exact Nat.div_add_mod _ _

theorem one_coordinate_grid (p a : ℕ) (hp : 0<p) (b : ZMod D) :
    (p:ℝ)^((a:ℝ)/(D:ℝ))*(p:ℝ)^(b.val/(D:ℝ))=
      (p:ℝ)^((a+b.val)/D)*(p:ℝ)^(((a:ZMod D)+b).val/(D:ℝ)) := by
  have hp' : (0:ℝ)<p := by exact_mod_cast hp
  have hD : (D:ℝ)≠0 := by exact_mod_cast NeZero.ne D
  have he := residue_carry a b
  have hh : ((a:ℝ)/(D:ℝ))+(b.val:ℝ)/(D:ℝ)=
      (((a+b.val)/D:ℕ):ℝ)+(((a:ZMod D)+b).val:ℝ)/(D:ℝ) := by
    field_simp
    exact_mod_cast (show a+b.val=D*((a+b.val)/D)+((a:ZMod D)+b).val by rw [mul_comm]; exact he.symm)
  rw [←Real.rpow_add hp',hh,Real.rpow_add hp',Real.rpow_natCast]

theorem grid_ratio (p a : J→ℕ) (hp : ∀ j,0<p j) (h : J→ZMod D) :
    (orderNumber p a:ℝ)^(1/(D:ℝ))*sideLength p h =
      (gridMult p a h:ℝ)*sideLength p ((fun j=>(a j:ZMod D))+h) := by
  unfold orderNumber sideLength gridMult
  push_cast
  rw [←Real.finset_prod_rpow _ _ (fun j _=>by positivity)]
  simp_rw [←Real.rpow_natCast_mul (show (0:ℝ)≤(p _ :ℝ) from by positivity)]
  -- use per-coordinate exponent normalization and carry below
  -- the exponent (a : ℝ) * (1 / D) equals a / D.
  simp only [mul_one_div]
  rw [←Finset.prod_mul_distrib,←Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j _
  exact one_coordinate_grid (p j) (a j) (hp j) (h j)

theorem order_root_pow (p a : J→ℕ) (hp : ∀ j,0<p j) :
    ((orderNumber p a:ℝ)^(1/(D:ℝ)))^D=(orderNumber p a:ℝ) := by
  have h0 : (0:ℝ)<orderNumber p a := by exact_mod_cast order_pos p a hp
  have hD : (D:ℝ)≠0 := by exact_mod_cast NeZero.ne D
  rw [←Real.rpow_natCast,←Real.rpow_mul h0.le,one_div_mul_cancel hD,Real.rpow_one]

theorem exact_grid_cell_count (p a : J→ℕ) (hp : ∀ j,0<p j)
    (H : AddSubgroup (J→ZMod D)) [Fintype H] (ha : (fun j=>(a j:ZMod D))∈H)
    (m : ℕ) (hcard : Fintype.card H*m=D) :
    (∏ x:H×Fin m,gridMult p a x.1.val)=orderNumber p a := by
  let g : H:=⟨fun j=>(a j:ZMod D),ha⟩
  let shift : (H×Fin m)≃(H×Fin m):=(Equiv.addLeft g).prodCongr (Equiv.refl _)
  let ell : (H×Fin m)→ℝ:=fun x=>sideLength p x.1.val
  let r : ℝ:=(orderNumber p a:ℝ)^(1/(D:ℝ))
  have hratio : ∀ x:H×Fin m,r*ell x=(gridMult p a x.1.val:ℝ)*ell (shift x) := by
    intro x
    exact grid_ratio p a hp x.1.val
  have hprod : (∏ x:H×Fin m,r*ell x)=∏ x:H×Fin m,(gridMult p a x.1.val:ℝ)*ell (shift x) := by
    apply Finset.prod_congr rfl
    intro x _
    exact hratio x
  rw [Finset.prod_mul_distrib,Finset.prod_mul_distrib,Equiv.prod_comp shift ell] at hprod
  have hell : 0<∏ x:H×Fin m,ell x := by
    apply Finset.prod_pos
    intro x _
    exact sideLength_pos p hp _
  have he := mul_right_cancel₀ hell.ne' hprod
  simp only [Finset.prod_const,Finset.card_univ,Fintype.card_prod,Fintype.card_fin,hcard] at he
  change ((orderNumber p a:ℝ)^(1/(D:ℝ)))^D=∏ x:H×Fin m,(gridMult p a x.1.val:ℝ) at he
  rw [order_root_pow p a hp] at he
  exact_mod_cast he.symm

end Orthotope
#print axioms Orthotope.sideLength
#print axioms Orthotope.orderNumber
#print axioms Orthotope.gridMult
#print axioms Orthotope.sideLength_pos
#print axioms Orthotope.gridMult_pos
#print axioms Orthotope.order_pos
#print axioms Orthotope.residue_carry
#print axioms Orthotope.one_coordinate_grid
#print axioms Orthotope.grid_ratio
#print axioms Orthotope.order_root_pow
#print axioms Orthotope.exact_grid_cell_count
