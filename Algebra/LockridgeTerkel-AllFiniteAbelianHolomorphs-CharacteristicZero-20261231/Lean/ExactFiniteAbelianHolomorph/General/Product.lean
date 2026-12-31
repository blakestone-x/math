import General.Cardinal
namespace HolGeneral
open HolReal
variable {C B : Type*} [AddCommGroup C] [AddCommGroup B]

def holCongr {D : Type*} [AddCommGroup D] (e : C≃+D) : Hol C ≃* Hol D where
  toFun u := ⟨e u.shift,(e.symm.trans u.lin).trans e⟩
  invFun v := ⟨e.symm v.shift,(e.trans v.lin).trans e.symm⟩
  left_inv u := by apply Hol.ext; simp; ext x; simp
  right_inv v := by apply Hol.ext; simp; ext x; simp
  map_mul' u v := by apply Hol.ext; simp; ext x; simp

def holProdHom : Hol C×Hol B→*Hol (C×B) where
  toFun u := ⟨(u.1.shift,u.2.shift),AddEquiv.prodCongr u.1.lin u.2.lin⟩
  map_one':=by apply Hol.ext; rfl; ext x <;> rfl
  map_mul' u v:=by apply Hol.ext; rfl; ext x <;> rfl

theorem holProd_injective : Function.Injective (holProdHom (C:=C) (B:=B)) := by
  intro u v h
  have hs := congrArg Hol.shift h
  have hl := congrArg Hol.lin h
  change (u.1.shift,u.2.shift)=(v.1.shift,v.2.shift) at hs
  change AddEquiv.prodCongr u.1.lin u.2.lin=AddEquiv.prodCongr v.1.lin v.2.lin at hl
  refine Prod.ext (Hol.ext _ _ (congrArg Prod.fst hs) ?_) (Hol.ext _ _ (congrArg Prod.snd hs) ?_)
  · ext x
    exact congrArg (fun f : AddAut (C×B)=>(f (x,0)).1) hl
  · ext x
    exact congrArg (fun f : AddAut (C×B)=>(f (0,x)).2) hl

theorem cross_zero (f : AddAut (C×B))
    (hCB : ∀ g : C→+B,∀ c,g c=0) (hBC : ∀ g : B→+C,∀ b,g b=0) :
    (∀ c,(f (c,0)).2=0) ∧ (∀ b,(f (0,b)).1=0) := by
  let g : C→+B :=
    {toFun:=fun c=>(f (c,0)).2
     map_zero':=by change (f 0).2=0; simp
     map_add':=fun x y=>by simpa using congrArg Prod.snd (f.map_add (x,0) (y,0))}
  let h : B→+C :=
    {toFun:=fun b=>(f (0,b)).1
     map_zero':=by change (f 0).1=0; simp
     map_add':=fun x y=>by simpa using congrArg Prod.fst (f.map_add (0,x) (0,y))}
  exact ⟨hCB g,hBC h⟩

def restrLeft (f : AddAut (C×B))
    (hCB : ∀ g : C→+B,∀ c,g c=0) (hBC : ∀ g : B→+C,∀ b,g b=0) : AddAut C where
  toFun c := (f (c,0)).1
  invFun c := (f.symm (c,0)).1
  left_inv c:=by
    have h := (cross_zero f hCB hBC).1 c
    have h' : ((f (c,0)).1,0)=f (c,0) := Prod.ext rfl h.symm
    change (f.symm ((f (c,0)).1,0)).1=c
    rw [h',f.symm_apply_apply]
  right_inv c:=by
    have h := (cross_zero f.symm hCB hBC).1 c
    have h' : ((f.symm (c,0)).1,0)=f.symm (c,0) := Prod.ext rfl h.symm
    change (f ((f.symm (c,0)).1,0)).1=c
    rw [h',f.apply_symm_apply]
  map_add' x y:=by simpa using congrArg Prod.fst (f.map_add (x,0) (y,0))

def restrRight (f : AddAut (C×B))
    (hCB : ∀ g : C→+B,∀ c,g c=0) (hBC : ∀ g : B→+C,∀ b,g b=0) : AddAut B where
  toFun c := (f (0,c)).2
  invFun c := (f.symm (0,c)).2
  left_inv c:=by
    have h := (cross_zero f hCB hBC).2 c
    have h' : (0,(f (0,c)).2)=f (0,c) := Prod.ext h.symm rfl
    change (f.symm (0,(f (0,c)).2)).2=c
    rw [h',f.symm_apply_apply]
  right_inv c:=by
    have h := (cross_zero f.symm hCB hBC).2 c
    have h' : (0,(f.symm (0,c)).2)=f.symm (0,c) := Prod.ext h.symm rfl
    change (f (0,(f.symm (0,c)).2)).2=c
    rw [h',f.apply_symm_apply]
  map_add' x y:=by simpa using congrArg Prod.snd (f.map_add (0,x) (0,y))

theorem holProd_surjective
    (hCB : ∀ g : C→+B,∀ c,g c=0) (hBC : ∀ g : B→+C,∀ b,g b=0) :
    Function.Surjective (holProdHom (C:=C) (B:=B)) := by
  intro w
  refine ⟨(⟨w.shift.1,restrLeft w.lin hCB hBC⟩,⟨w.shift.2,restrRight w.lin hCB hBC⟩),?_⟩
  apply Hol.ext
  · rfl
  · apply AddEquiv.ext
    intro x
    have he := w.lin.map_add (x.1,0) (0,x.2)
    have h1 := (cross_zero w.lin hCB hBC).1 x.1
    have h2 := (cross_zero w.lin hCB hBC).2 x.2
    simp only [Prod.mk_add_mk,add_zero,zero_add] at he
    apply Prod.ext
    · change (w.lin (x.1,0)).1=(w.lin (x.1,x.2)).1
      simpa [h2] using (congrArg Prod.fst he).symm
    · change (w.lin (0,x.2)).2=(w.lin (x.1,x.2)).2
      simpa [h1] using (congrArg Prod.snd he).symm

noncomputable def holProdEquiv
    (hCB : ∀ g : C→+B,∀ c,g c=0) (hBC : ∀ g : B→+C,∀ b,g b=0) :
    Hol C×Hol B≃*Hol (C×B) := MulEquiv.ofBijective holProdHom ⟨holProd_injective,holProd_surjective hCB hBC⟩

end HolGeneral

#print axioms HolGeneral.holCongr
#print axioms HolGeneral.holProdHom
#print axioms HolGeneral.holProd_injective
#print axioms HolGeneral.cross_zero
#print axioms HolGeneral.restrLeft
#print axioms HolGeneral.restrRight
#print axioms HolGeneral.holProd_surjective
#print axioms HolGeneral.holProdEquiv
