import Dowker.Orientation
namespace Dowker
variable {F : Type*} [Field F] {V I : Type*} (C : Cover V I)

noncomputable def qQ : (Chain F V ⧸ K (F:=F) C)→ₗ[F](Chain F I ⧸ B (F:=F) C) :=
  (K C).liftQ ((nQ C).comp (q C)) (fun c hc=>q_K C c hc)

noncomputable def lQ : (Chain F I ⧸ B (F:=F) C)→ₗ[F](Chain F V ⧸ K (F:=F) C) :=
  (B C).liftQ ((gQ C).comp (lift C)) (fun c hc=>lift_B C c hc)

theorem qQ_apply (c : Chain F V) : qQ C (gQ C c)=nQ C (q C c) := rfl
theorem lQ_apply (c : Chain F I) : lQ C (nQ C c)=gQ C (lift C c) := rfl

noncomputable abbrev graphClasses : Submodule F (Chain F V ⧸ K (F:=F) C) :=
  (cycles (unionEdge C)).map (gQ C)
noncomputable abbrev nerveClasses : Submodule F (Chain F I ⧸ B (F:=F) C) :=
  (cycles (nerveEdge C)).map (nQ C)

theorem qQ_maps (c : Chain F V ⧸ K (F:=F) C) (hc : c∈graphClasses (F:=F) C) :
    qQ C c∈nerveClasses (F:=F) C := by
  obtain ⟨z,hz,rfl⟩:=hc
  exact ⟨q C z,q_cycles C z hz,qQ_apply C z⟩

theorem lQ_maps (c : Chain F I ⧸ B (F:=F) C) (hc : c∈nerveClasses (F:=F) C) :
    lQ C c∈graphClasses (F:=F) C := by
  obtain ⟨z,hz,rfl⟩:=hc
  exact ⟨lift C z,lift_cycles C z hz,lQ_apply C z⟩

noncomputable def qClass : graphClasses (F:=F) C →ₗ[F] nerveClasses (F:=F) C where
  toFun c := ⟨qQ C c.val,qQ_maps C c.val c.property⟩
  map_add' a b := Subtype.ext (map_add (qQ C) a.val b.val)
  map_smul' a b := Subtype.ext (map_smul (qQ C) a b.val)

noncomputable def lClass : nerveClasses (F:=F) C →ₗ[F] graphClasses (F:=F) C where
  toFun c := ⟨lQ C c.val,lQ_maps C c.val c.property⟩
  map_add' a b := Subtype.ext (map_add (lQ C) a.val b.val)
  map_smul' a b := Subtype.ext (map_smul (lQ C) a b.val)

theorem q_l_class (c : nerveClasses (F:=F) C) : qClass C (lClass C c)=c := by
  apply Subtype.ext
  change qQ C (lQ C c.val)=c.val
  obtain ⟨z,hz,he⟩:=c.property
  rw [←he,lQ_apply,qQ_apply,q_lift_cycle C z hz]

theorem l_q_class (c : graphClasses (F:=F) C) : lClass C (qClass C c)=c := by
  apply Subtype.ext
  change lQ C (qQ C c.val)=c.val
  obtain ⟨z,hz,he⟩:=c.property
  rw [←he,qQ_apply,lQ_apply,lift_q_cycle C z hz]

noncomputable def exact_cycle_classes :
    graphClasses (F:=F) C ≃ₗ[F] nerveClasses (F:=F) C :=
  LinearEquiv.ofLinear (qClass C) (lClass C) (LinearMap.ext (q_l_class C)) (LinearMap.ext (l_q_class C))

end Dowker

#print axioms Dowker.qQ
#print axioms Dowker.lQ
#print axioms Dowker.qQ_apply
#print axioms Dowker.lQ_apply
#print axioms Dowker.graphClasses
#print axioms Dowker.nerveClasses
#print axioms Dowker.qQ_maps
#print axioms Dowker.lQ_maps
#print axioms Dowker.qClass
#print axioms Dowker.lClass
#print axioms Dowker.q_l_class
#print axioms Dowker.l_q_class
#print axioms Dowker.exact_cycle_classes
