import Color
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
theorem coset_parameter_exists :
    ∀ z w0 w:Equiv.Perm (Fin 3),z*w0=w0*cycle3→z*w=w*cycle3→
      ∃ k:Fin 3,w=w0*cycle3^k.val := by decide +kernel
theorem coset_parameter_sound :
    ∀ z w0:Equiv.Perm (Fin 3),z*w0=w0*cycle3→∀ k:Fin 3,z*(w0*cycle3^k.val)=(w0*cycle3^k.val)*cycle3 := by
  decide +kernel
theorem coset_parameter_injective : ∀ w0:Equiv.Perm (Fin 3), ∀ i j:Fin 3,
    w0*cycle3^i.val=w0*cycle3^j.val→i=j := by decide +kernel
variable {n:ℕ} {E:Type*} [DecidableEq E]
namespace EdgeSystem
variable (G:EdgeSystem n E)
def freeCompletion (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) : G.Label→Equiv.Perm (Fin 3)
  | .inl u=>evalColor q u.val
  | .inr (e,b)=>if b then w e*cycle3 else w e
theorem freeCompletion_one (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) : G.freeCompletion q w G.oneLabel=1 := rfl
theorem freeCompletion_c (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) : G.freeCompletion q w G.cLabel=cycle3 := G.evalColor_c q
theorem freeCompletion_x (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) (i:Fin n) :
    G.freeCompletion q w (G.xLabel i)=colorPerm (q i) := leafColor_liftV q i
theorem freeCompletion_z (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) (e:E) :
    G.freeCompletion q w (G.zLabel e)=colorPerm (q (G.src e))*colorPerm (q (G.dst e)) := G.evalColor_z q e
theorem freeCompletion_w (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) (e:E) :
    G.freeCompletion q w (G.wLabel e)=w e := rfl
theorem freeCompletion_u (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3)) (e:E) :
    G.freeCompletion q w (G.uLabel e)=w e*cycle3 := rfl
theorem freeCompletion_valid (q:Fin n→Fin 3) (w:E→Equiv.Perm (Fin 3))
    (hw:∀ e,(colorPerm (q (G.src e))*colorPerm (q (G.dst e)))*w e=w e*cycle3) :
    G.SemCompletion false (G.freeCompletion q w) := by
  constructor
  · intro a x y h
    cases a with
    | inl u =>
      change G.semU u.val x=some y at h
      change evalColor q u.val x=y
      by_cases hone:u.val=.one
      · simpa [hone,semU,evalColor] using h
      · by_cases hc:u.val=G.cCode
        · rw [hc,G.evalColor_c]
          rw [hc,G.semU_c] at h
          exact Option.some.inj h
        · simp [semU,hone,hc] at h
    | inr u =>
      obtain ⟨e,b⟩:=u
      simp [semPart] at h
  · intro a b c H
    cases a with
    | inl D =>
      cases b with
      | inl F =>
        obtain ⟨C,rfl,ht⟩:=G.untag_product_output H
        exact evalColor_table q ht
      | inr u =>
        obtain ⟨e,b⟩:=u
        obtain ⟨d,rfl⟩:=G.left_untagged_output H
        rcases G.left_untagged_complete H with ⟨h,rfl⟩|⟨h,rfl,rfl⟩
        · rw [h,G.freeCompletion_one,one_mul]
        · change G.freeCompletion q w (.inl D)*G.freeCompletion q w (G.wLabel e)=G.freeCompletion q w (G.uLabel e)
          rw [h,G.freeCompletion_z,G.freeCompletion_w,G.freeCompletion_u]
          exact hw e
    | inr u =>
      obtain ⟨e,a⟩:=u
      cases b with
      | inl D =>
        obtain ⟨d,rfl⟩:=G.right_untagged_output H
        rcases G.right_untagged_complete H with ⟨h,rfl⟩|⟨h,rfl,rfl⟩
        · rw [h,G.freeCompletion_one,mul_one]
        · change G.freeCompletion q w (G.wLabel e)*G.freeCompletion q w (.inl D)=G.freeCompletion q w (G.uLabel e)
          rw [h,G.freeCompletion_c,G.freeCompletion_w,G.freeCompletion_u]
      | inr v =>
        obtain ⟨f,b⟩:=v
        exact (G.no_tag_double e f a b c H).elim
noncomputable def paramW (q:Fin n→Fin 3) (hq:G.Proper q) (s:E→Fin 3) (e:E) : Equiv.Perm (Fin 3) :=
    G.conjugator q hq e*cycle3^(s e).val
theorem paramW_spec (q:Fin n→Fin 3) (hq:G.Proper q) (s:E→Fin 3) (e:E) :
    (colorPerm (q (G.src e))*colorPerm (q (G.dst e)))*G.paramW q hq s e=G.paramW q hq s e*cycle3 :=
    coset_parameter_sound _ _ (G.conjugator_spec q hq e).1 _
noncomputable def commonHoleEquiv (hn:G.NoIsolated) :
    ({q:Fin n→Fin 3 // G.Proper q} × (E→Fin 3)) ≃ {f:G.Label→Equiv.Perm (Fin 3) // G.SemCompletion false f} := by
  classical
  let F : ({q:Fin n→Fin 3 // G.Proper q} × (E→Fin 3)) → {f:G.Label→Equiv.Perm (Fin 3) // G.SemCompletion false f} :=
    fun qs=>⟨G.freeCompletion qs.1.val (G.paramW qs.1.val qs.1.property qs.2),G.freeCompletion_valid _ _ (G.paramW_spec qs.1.val qs.1.property qs.2)⟩
  apply Equiv.ofBijective F
  constructor
  · rintro ⟨q,s⟩ ⟨r,t⟩ h
    have hqr:q=r:=by
      apply Subtype.ext
      funext i
      apply colorPerm_injective
      have H:=congrArg (fun f=>f.val (G.xLabel i)) h
      change G.freeCompletion q.val (G.paramW q.val q.property s) (G.xLabel i)=G.freeCompletion r.val (G.paramW r.val r.property t) (G.xLabel i) at H
      rwa [G.freeCompletion_x,G.freeCompletion_x] at H
    subst r
    apply Prod.ext
    · rfl
    · funext e
      have H:=congrArg (fun f=>f.val (G.wLabel e)) h
      change G.freeCompletion q.val (G.paramW q.val q.property s) (G.wLabel e)=G.freeCompletion q.val (G.paramW q.val q.property t) (G.wLabel e) at H
      rw [G.freeCompletion_w,G.freeCompletion_w] at H
      exact coset_parameter_injective _ _ _ H
  · intro f
    let q:=G.extractColor hn f.val f.property
    have hq:G.Proper q:=G.extractColor_proper hn f.val f.property
    have Hw(e:E):(colorPerm (q (G.src e))*colorPerm (q (G.dst e)))*f.val (G.wLabel e)=f.val (G.wLabel e)*cycle3 := by
      have H:=G.completion_tag_equation f.property e
      rw [←G.extractColor_spec hn f.val f.property (G.src e),←G.extractColor_spec hn f.val f.property (G.dst e),G.completion_z_product f.property e,H.1,H.2]
    have H(e:E):∃ k:Fin 3,f.val (G.wLabel e)=G.conjugator q hq e*cycle3^k.val :=
      coset_parameter_exists _ _ _ (G.conjugator_spec q hq e).1 (Hw e)
    choose t ht using H
    refine ⟨(⟨q,hq⟩,t),?_⟩
    apply Subtype.ext
    funext a
    change G.freeCompletion q (G.paramW q hq t) a=f.val a
    cases a with
    | inl u => exact (G.completion_unmarked_eq hn f.val f.property u).symm
    | inr u =>
      obtain ⟨e,b⟩:=u
      cases b
      · exact (ht e).symm
      · change G.paramW q hq t e*cycle3=f.val (G.uLabel e)
        rw [show G.paramW q hq t e=f.val (G.wLabel e) from (ht e).symm]
        exact (G.completion_tag_equation f.property e).2
end EdgeSystem
end Cameron

#print axioms Cameron.coset_parameter_exists
#print axioms Cameron.coset_parameter_sound
#print axioms Cameron.coset_parameter_injective
#print axioms Cameron.EdgeSystem.freeCompletion
#print axioms Cameron.EdgeSystem.freeCompletion_one
#print axioms Cameron.EdgeSystem.freeCompletion_c
#print axioms Cameron.EdgeSystem.freeCompletion_x
#print axioms Cameron.EdgeSystem.freeCompletion_z
#print axioms Cameron.EdgeSystem.freeCompletion_w
#print axioms Cameron.EdgeSystem.freeCompletion_u
#print axioms Cameron.EdgeSystem.freeCompletion_valid
#print axioms Cameron.EdgeSystem.paramW
#print axioms Cameron.EdgeSystem.paramW_spec
#print axioms Cameron.EdgeSystem.commonHoleEquiv
