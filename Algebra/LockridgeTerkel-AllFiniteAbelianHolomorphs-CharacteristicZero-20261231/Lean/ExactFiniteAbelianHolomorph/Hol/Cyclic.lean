import Hol.Surjective
namespace HolReal
structure Aff (R : Type*) [CommRing R] where
  shift : R
  lin : Rˣ

namespace Aff
variable {R S : Type*} [CommRing R] [CommRing S]
@[ext] theorem ext (u v : Aff R) (hs : u.shift=v.shift) (hl : u.lin=v.lin) : u=v := by cases u; cases v; simp_all
instance : Mul (Aff R) := ⟨fun u v=>⟨u.shift+(u.lin:R)*v.shift,u.lin*v.lin⟩⟩
instance : One (Aff R) := ⟨⟨0,1⟩⟩
instance : Inv (Aff R) := ⟨fun u=>⟨-(↑u.lin⁻¹:R)*u.shift,u.lin⁻¹⟩⟩
@[simp] theorem mul_shift (u v : Aff R) : (u*v).shift=u.shift+(u.lin:R)*v.shift := rfl
@[simp] theorem mul_lin (u v : Aff R) : (u*v).lin=u.lin*v.lin := rfl
@[simp] theorem one_shift : (1:Aff R).shift=0 := rfl
@[simp] theorem one_lin : (1:Aff R).lin=1 := rfl
@[simp] theorem inv_shift (u : Aff R) : u⁻¹.shift=-(↑u.lin⁻¹:R)*u.shift := rfl
@[simp] theorem inv_lin (u : Aff R) : u⁻¹.lin=u.lin⁻¹ := rfl
instance : Group (Aff R) where
  mul_assoc a b c := by ext <;> simp [mul_add,mul_assoc,add_assoc]
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by ext <;> simp

def congr (e : R ≃+* S) : Aff R ≃* Aff S where
  toFun u := ⟨e u.shift,Units.mapEquiv e.toMulEquiv u.lin⟩
  invFun v := ⟨e.symm v.shift,Units.mapEquiv e.symm.toMulEquiv v.lin⟩
  left_inv u := by ext <;> simp
  right_inv v := by ext <;> simp
  map_mul' u v := by ext <;> simp

def unitPair (u : Rˣ) (v : Sˣ) : (R×S)ˣ where
  val:=(u,v)
  inv:=(↑u⁻¹,↑v⁻¹)
  val_inv:=by ext <;> simp
  inv_val:=by ext <;> simp

def prodEquiv : Aff (R×S) ≃* Aff R × Aff S where
  toFun w := (⟨w.shift.1,Units.map (MonoidHom.fst R S) w.lin⟩,
              ⟨w.shift.2,Units.map (MonoidHom.snd R S) w.lin⟩)
  invFun uv := ⟨(uv.1.shift,uv.2.shift),unitPair uv.1.lin uv.2.lin⟩
  left_inv w := by apply Aff.ext; rfl; apply Units.ext; rfl
  right_inv uv := by apply Prod.ext <;> apply Aff.ext <;> rfl
  map_mul' w v := by apply Prod.ext <;> apply Aff.ext <;> rfl

end Aff

theorem cyc_aut_apply (n : ℕ) (f : AddAut (ZMod n)) (x : ZMod n) :
    f x=(ZMod.AddAutEquivUnits n f:ZMod n)*x := by
  change f x=f 1*x
  rw [mul_comm,←x.intCast_zmod_cast,←zsmul_eq_mul,←map_zsmul,zsmul_one]

def holCyclic (n : ℕ) : Hol (ZMod n) ≃* Aff (ZMod n) where
  toFun u:=⟨u.shift,ZMod.AddAutEquivUnits n u.lin⟩
  invFun v:=⟨v.shift,(ZMod.AddAutEquivUnits n).symm v.lin⟩
  left_inv u:=by
    apply Hol.ext
    · rfl
    · exact MulEquiv.symm_apply_apply (ZMod.AddAutEquivUnits n) _
  right_inv v:=by
    apply Aff.ext
    · rfl
    · exact MulEquiv.apply_symm_apply (ZMod.AddAutEquivUnits n) _
  map_mul' u v:=by
    apply Aff.ext
    · change u.shift+u.lin v.shift=u.shift+ (ZMod.AddAutEquivUnits n u.lin:ZMod n)*v.shift
      rw [cyc_aut_apply]
    · exact map_mul (ZMod.AddAutEquivUnits n) u.lin v.lin

def cyclicCRT (m n : ℕ) (h : m.Coprime n) :
    Hol (ZMod (m*n)) ≃* (Hol (ZMod m)×Hol (ZMod n)) :=
  (holCyclic (m*n)).trans ((Aff.congr (ZMod.chineseRemainder h)).trans
    (Aff.prodEquiv.trans (MulEquiv.prodCongr (holCyclic m).symm (holCyclic n).symm)))

end HolReal

#print axioms HolReal.Aff.ext
#print axioms HolReal.Aff.mul_shift
#print axioms HolReal.Aff.mul_lin
#print axioms HolReal.Aff.one_shift
#print axioms HolReal.Aff.one_lin
#print axioms HolReal.Aff.inv_shift
#print axioms HolReal.Aff.inv_lin
#print axioms HolReal.Aff.congr
#print axioms HolReal.Aff.unitPair
#print axioms HolReal.Aff.prodEquiv
#print axioms HolReal.cyc_aut_apply
#print axioms HolReal.holCyclic
#print axioms HolReal.cyclicCRT
