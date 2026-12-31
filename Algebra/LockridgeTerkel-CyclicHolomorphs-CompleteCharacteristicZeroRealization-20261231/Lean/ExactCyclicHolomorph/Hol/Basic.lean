import Mathlib.Algebra.Group.End
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.ZMod.Aut
import Mathlib.Tactic

namespace HolReal
structure Hol (A : Type*) [AddCommGroup A] where
  shift : A
  lin : AddAut A

namespace Hol
variable {A : Type*} [AddCommGroup A]
@[ext] theorem ext (u v : Hol A) (h₁ : u.shift=v.shift) (h₂ : u.lin=v.lin) : u=v := by
  cases u; cases v; simp_all

instance : Mul (Hol A) := ⟨fun u v=>⟨u.shift+u.lin v.shift,u.lin*v.lin⟩⟩
instance : One (Hol A) := ⟨⟨0,1⟩⟩
instance : Inv (Hol A) := ⟨fun u=>⟨-(u.lin⁻¹ u.shift),u.lin⁻¹⟩⟩
@[simp] theorem mul_shift (u v : Hol A) : (u*v).shift=u.shift+u.lin v.shift := rfl
@[simp] theorem mul_lin (u v : Hol A) : (u*v).lin=u.lin*v.lin := rfl
@[simp] theorem one_shift : (1:Hol A).shift=0 := rfl
@[simp] theorem one_lin : (1:Hol A).lin=1 := rfl
@[simp] theorem inv_shift (u : Hol A) : u⁻¹.shift=-(u.lin⁻¹ u.shift) := rfl
@[simp] theorem inv_lin (u : Hol A) : u⁻¹.lin=u.lin⁻¹ := rfl
instance : Group (Hol A) where
  mul_assoc u v w := by ext <;> simp [add_assoc,mul_assoc]
  one_mul u := by ext <;> simp
  mul_one u := by ext <;> simp
  inv_mul_cancel u := by ext <;> simp

end Hol

variable {A : Type*} [AddCommGroup A]

def unitAut : (AddMonoid.End A)ˣ ≃* AddAut A where
  toFun u :=
    { toFun := u.val
      invFun := u.inv
      left_inv := fun x=>congrArg (fun f : AddMonoid.End A=>f x) u.inv_val
      right_inv := fun x=>congrArg (fun f : AddMonoid.End A=>f x) u.val_inv
      map_add' := u.val.map_add }
  invFun e :=
    {val:=e.toAddMonoidHom, inv:=e.symm.toAddMonoidHom,
     val_inv:=by apply AddMonoidHom.ext; intro x; exact e.apply_symm_apply x,
     inv_val:=by apply AddMonoidHom.ext; intro x; exact e.symm_apply_apply x}
  left_inv u := by apply Units.ext; rfl
  right_inv e := by ext x; rfl
  map_mul' u v := by ext x; rfl

theorem finite_to_int_zero [Finite A] (f : A→+ℤ) (a : A) : f a=0 := by
  have h := congrArg f (addOrderOf_nsmul_eq_zero a)
  rw [map_nsmul,map_zero] at h
  rw [nsmul_eq_mul] at h
  exact (mul_eq_zero.mp h).resolve_left (by exact_mod_cast (Nat.ne_of_gt (addOrderOf_pos a)))

theorem int_hom (f : ℤ→+A) (n : ℤ) : f n=n•f 1 := by
  calc f n = f (n • (1:ℤ)) := by simp
    _ = n•f 1 := map_zsmul f n 1

theorem end_formula [Finite A] (f : AddMonoid.End (A×ℤ)) (a : A) (k : ℤ) :
    f (a,k)=((f (a,0)).1+k•(f (0,1)).1,k*(f (0,1)).2) := by
  let g : A→+ℤ := { toFun:=fun a=>(f (a,0)).2, map_zero':=by change (f (0 : A×ℤ)).2=0; rw [map_zero]; rfl,
                    map_add':=fun x y=>by simpa using congrArg Prod.snd (f.map_add (x,0) (y,0))}
  have hg : (f (a,0)).2=0 := finite_to_int_zero g a
  have hk : f (0,k)=k•f (0,1) := by
    calc f (0,k) = f (k • ((0,1):A×ℤ)) := by congr 1; simp
      _ = k•f (0,1) := map_zsmul f _ _
  have h := f.map_add (a,0) (0,k)
  simp only [Prod.mk_add_mk,add_zero,zero_add] at h
  calc f (a,k) = f (a,0)+f (0,k) := h
    _ = _ := by rw [hk]; ext <;> simp [hg]

instance endCharZero : CharZero (AddMonoid.End (A×ℤ)) := by
  constructor
  intro m n h
  have hh := congrArg (fun f : AddMonoid.End (A×ℤ)=> (f (0,1)).2) h
  simpa using hh

end HolReal

#print axioms HolReal.Hol.ext
#print axioms HolReal.Hol.mul_shift
#print axioms HolReal.Hol.mul_lin
#print axioms HolReal.Hol.one_shift
#print axioms HolReal.Hol.one_lin
#print axioms HolReal.Hol.inv_shift
#print axioms HolReal.Hol.inv_lin
#print axioms HolReal.unitAut
#print axioms HolReal.finite_to_int_zero
#print axioms HolReal.int_hom
#print axioms HolReal.end_formula
#print axioms HolReal.endCharZero
