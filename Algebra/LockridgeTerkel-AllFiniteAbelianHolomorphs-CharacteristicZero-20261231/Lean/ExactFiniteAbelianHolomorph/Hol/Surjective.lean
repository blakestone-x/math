import Hol.Construction
namespace HolReal
set_option linter.unusedSectionVars false
variable {A : Type*} [AddCommGroup A] [Finite A]

def linEnd (f : AddMonoid.End (A×ℤ)) : AddMonoid.End A where
  toFun a := (f (a,0)).1
  map_zero' := by change (f (0:A×ℤ)).1=0; rw [map_zero]; rfl
  map_add' x y := by simpa using congrArg Prod.fst (f.map_add (x,0) (y,0))

theorem linEnd_apply (f : AddMonoid.End (A×ℤ)) (a : A) :
    linEnd f a=(f (a,0)).1 := rfl

theorem linEnd_mul (f g : AddMonoid.End (A×ℤ)) :
    linEnd (f*g)=linEnd f*linEnd g := by
  apply AddMonoidHom.ext; intro a
  change (f (g (a,0))).1=(f ((g (a,0)).1,0)).1
  have h := congrArg Prod.snd (end_formula g a 0)
  simp at h
  apply congrArg (fun p : A×ℤ=>(f p).1)
  exact (Prod.ext rfl h)

theorem linEnd_one : linEnd (1:AddMonoid.End (A×ℤ))=1 := by
  apply AddMonoidHom.ext; intro a; rfl

def linHom : AddMonoid.End (A×ℤ) →* AddMonoid.End A where
  toFun:=linEnd
  map_mul':=linEnd_mul
  map_one':=linEnd_one

def intEnd (f : AddMonoid.End (A×ℤ)) : ℤ := (f (0,1)).2

theorem intEnd_mul (f g : AddMonoid.End (A×ℤ)) :
    intEnd (f*g)=intEnd f*intEnd g := by
  change (f (g (0,1))).2=(f (0,1)).2*(g (0,1)).2
  have h := congrArg Prod.snd (end_formula f (g (0,1)).1 (g (0,1)).2)
  simpa [mul_comm] using h

def intHom : AddMonoid.End (A×ℤ) →* ℤ where
  toFun:=intEnd
  map_mul':=intEnd_mul
  map_one':=rfl

def scaleEnd (b : ℤ) : AddMonoid.End A where
  toFun:=fun a=>b•a
  map_zero':=by simp
  map_add':=by simp [smul_add]

theorem scaleEnd_mul (b c : ℤ) : scaleEnd (A:=A) (b*c)=scaleEnd b*scaleEnd c := by
  apply AddMonoidHom.ext; intro a; exact mul_zsmul a b c

theorem scaleEnd_one : scaleEnd (A:=A) 1=1 := by
  apply AddMonoidHom.ext; intro a; exact one_zsmul a

def scaleHom : ℤ →* AddMonoid.End A where
  toFun:=scaleEnd
  map_mul':=scaleEnd_mul
  map_one':=scaleEnd_one

theorem affine_surjective : Function.Surjective (affineHom (A:=A)) := by
  intro f
  let b : ℤˣ := Units.map intHom f
  let a : (AddMonoid.End A)ˣ := Units.map linHom f
  let x := (f.val (0,1)).1
  let g : AddAut A := unitAut (Units.map scaleHom b⁻¹ * a)
  let w : Hol A × ℤˣ := (⟨(↑b⁻¹:ℤ)•x,g⟩,b)
  refine ⟨w,Units.ext ?_⟩
  apply AddMonoidHom.ext
  rintro ⟨u,k⟩
  change affineEnd w (u,k)=f.val (u,k)
  rw [affineEnd_apply]
  have hb : (b:ℤ)=(f.val (0,1)).2 := rfl
  have hg : g u=(↑b⁻¹:ℤ)•(f.val (u,0)).1 := rfl
  change ((b:ℤ)•(g u+k•((↑b⁻¹:ℤ)•x)),(b:ℤ)*k)=f.val (u,k)
  rw [hg]
  conv_rhs => rw [end_formula f.val u k]
  ext
  · change (b:ℤ)•((↑b⁻¹:ℤ)•(f.val (u,0)).1+k•((↑b⁻¹:ℤ)•x))=
      (f.val (u,0)).1+k•x
    rw [←smul_comm (↑b⁻¹:ℤ) k x,←smul_add,smul_smul,←Units.val_mul,mul_inv_cancel,Units.val_one,one_zsmul]
  · change (b:ℤ)*k=k*(f.val (0,1)).2
    rw [hb,mul_comm]

noncomputable def ringUnitEquiv : (AddMonoid.End (A×ℤ))ˣ ≃* Hol A × ℤˣ :=
  (MulEquiv.ofBijective affineHom ⟨affine_injective,affine_surjective⟩).symm

end HolReal

#print axioms HolReal.linEnd
#print axioms HolReal.linEnd_apply
#print axioms HolReal.linEnd_mul
#print axioms HolReal.linEnd_one
#print axioms HolReal.linHom
#print axioms HolReal.intEnd
#print axioms HolReal.intEnd_mul
#print axioms HolReal.intHom
#print axioms HolReal.scaleEnd
#print axioms HolReal.scaleEnd_mul
#print axioms HolReal.scaleEnd_one
#print axioms HolReal.scaleHom
#print axioms HolReal.affine_surjective
#print axioms HolReal.ringUnitEquiv
