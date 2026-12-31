import Hol.Basic
namespace HolReal
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
variable {A : Type*} [AddCommGroup A]

def affineEnd (w : Hol A × ℤˣ) : AddMonoid.End (A×ℤ) :=
  {toFun:=fun p=>((w.2:ℤ)•(w.1.lin p.1+p.2•w.1.shift),(w.2:ℤ)*p.2)
   map_zero':=by simp
   map_add':=by rintro ⟨a,k⟩ ⟨b,l⟩; ext <;> simp [map_add,zsmul_add,add_zsmul,mul_add] <;> abel_nf}

theorem affineEnd_apply (w : Hol A × ℤˣ) (p : A×ℤ) :
    affineEnd w p = ((w.2:ℤ)•(w.1.lin p.1+p.2•w.1.shift),(w.2:ℤ)*p.2) := rfl

theorem affineEnd_one : affineEnd (1:Hol A×ℤˣ)=1 := by
  apply AddMonoidHom.ext; rintro ⟨a,k⟩; change affineEnd _ _=(a,k); simp [affineEnd_apply]

theorem affineEnd_mul (w v : Hol A × ℤˣ) :
    affineEnd (w*v)=affineEnd w*affineEnd v := by
  apply AddMonoidHom.ext
  rintro ⟨a,k⟩
  change affineEnd (w*v) (a,k)=affineEnd w (affineEnd v (a,k))
  simp only [affineEnd_apply,Prod.snd_mul,Prod.fst_mul,Units.val_mul,Hol.mul_lin,
    Hol.mul_shift,AddAut.mul_apply,map_zsmul,map_add,zsmul_add,mul_zsmul]
  ext
  · change _ = _
    abel_nf
  · ring

def affineUnit (w : Hol A × ℤˣ) : (AddMonoid.End (A×ℤ))ˣ where
  val := affineEnd w
  inv := affineEnd w⁻¹
  val_inv := by rw [←affineEnd_mul,mul_inv_cancel,affineEnd_one]
  inv_val := by rw [←affineEnd_mul,inv_mul_cancel,affineEnd_one]

def affineHom : (Hol A × ℤˣ) →* (AddMonoid.End (A×ℤ))ˣ where
  toFun := affineUnit
  map_one' := Units.ext affineEnd_one
  map_mul' w v := Units.ext (affineEnd_mul w v)

theorem affine_injective : Function.Injective (affineHom (A:=A)) := by
  intro w v h
  have he := congrArg (fun u : (AddMonoid.End (A×ℤ))ˣ=>u.val) h
  change affineEnd w=affineEnd v at he
  have hb := congrArg (fun f : AddMonoid.End (A×ℤ)=>(f (0,1)).2) he
  simp only [affineEnd_apply,mul_one] at hb
  have hb' : w.2=v.2 := Units.ext hb
  have hs := congrArg (fun f : AddMonoid.End (A×ℤ)=>(f (0,1)).1) he
  simp only [affineEnd_apply,map_zero,one_zsmul,zero_add] at hs
  rw [hb'] at hs
  have hshift : w.1.shift=v.1.shift := by
    have h' := congrArg (fun a : A=>(↑v.2⁻¹:ℤ)•a) hs
    simpa [smul_smul,←Units.val_mul] using h'
  have hlin : w.1.lin=v.1.lin := by
    ext a
    have h' := congrArg (fun f : AddMonoid.End (A×ℤ)=>(f (a,0)).1) he
    simp only [affineEnd_apply,zero_zsmul,add_zero] at h'
    rw [hb'] at h'
    have h'' := congrArg (fun x : A=>(↑v.2⁻¹:ℤ)•x) h'
    simpa [smul_smul,←Units.val_mul] using h''
  exact Prod.ext (Hol.ext _ _ hshift hlin) hb'

end HolReal

#print axioms HolReal.affineEnd
#print axioms HolReal.affineEnd_apply
#print axioms HolReal.affineEnd_one
#print axioms HolReal.affineEnd_mul
#print axioms HolReal.affineUnit
#print axioms HolReal.affineHom
#print axioms HolReal.affine_injective
