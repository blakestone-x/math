import Semantics
import Mathlib.GroupTheory.Perm.Fin
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
def colorPerm : Fin 3→Equiv.Perm (Fin 3) := ![Equiv.swap 0 1,Equiv.swap 1 2,Equiv.swap 0 2]
theorem colorPerm_injective : Function.Injective colorPerm := by
  intro a b h
  fin_cases a <;> fin_cases b <;> first | rfl | exfalso; revert h; decide +kernel
theorem colorPerm_square : ∀ a:Fin 3,colorPerm a*colorPerm a=1 := by decide +kernel
theorem color_edge_forward :
    ∀ a b:Equiv.Perm (Fin 3), a*a=1 → b*b=1 →
    ∀ w:Equiv.Perm (Fin 3), (a*b)*w=w*cycle3 →
    ∃ i j:Fin 3,a=colorPerm i∧b=colorPerm j∧i≠j := by decide +kernel
theorem color_edge_backward :
    ∀ i j:Fin 3,i≠j→∃ w:Equiv.Perm (Fin 3),(colorPerm i*colorPerm j)*w=w*cycle3 := by decide +kernel
theorem color_edge_fixed_conjugator :
    ∀ i j:Fin 3,i≠j→∃ w:Equiv.Perm (Fin 3),((colorPerm i*colorPerm j)*w=w*cycle3 ∧ w 0=0) ∧
      ∀ v:Equiv.Perm (Fin 3),(colorPerm i*colorPerm j)*v=v*cycle3 ∧ v 0=0→v=w := by decide +kernel
theorem cycle_color_product : colorPerm 0*colorPerm 1=cycle3 := by decide +kernel
variable {n:ℕ} {E:Type*} [DecidableEq E]
namespace EdgeSystem
variable (G:EdgeSystem n E)
def Proper (q:Fin n→Fin 3) : Prop := ∀ e,q (G.src e)≠q (G.dst e)
def NoIsolated : Prop := ∀ i:Fin n, ∃ e:E,G.src e=i ∨ G.dst e=i
def SemCompletion (pars:Bool) (f:G.Label→Equiv.Perm (Fin 3)) : Prop :=
    (∀ a x y,G.semPart pars a x=some y→f a x=y) ∧
    ∀ a b c,G.mark a*G.mark b=G.mark c→f a*f b=f c
theorem completion_one {pars:Bool} {f:G.Label→Equiv.Perm (Fin 3)} (hf:G.SemCompletion pars f) :
    f G.oneLabel=1 := by
  apply Equiv.ext;intro x
  exact hf.1 _ _ _ (G.semPart_one x)
theorem completion_c {pars:Bool} {f:G.Label→Equiv.Perm (Fin 3)} (hf:G.SemCompletion pars f) :
    f G.cLabel=cycle3 := by
  apply Equiv.ext;intro x
  exact hf.1 _ _ _ (G.semPart_c x)
theorem completion_x_square {pars:Bool} {f:G.Label→Equiv.Perm (Fin 3)} (hf:G.SemCompletion pars f) (i:Fin n) :
    f (G.xLabel i)*f (G.xLabel i)=1 := by
  rw [←G.completion_one hf]
  apply hf.2
  apply Prod.ext
  · exact Untagged.perm_star_square _
  · rfl
theorem completion_z_product {pars:Bool} {f:G.Label→Equiv.Perm (Fin 3)} (hf:G.SemCompletion pars f) (e:E) :
    f (G.xLabel (G.src e))*f (G.xLabel (G.dst e))=f (G.zLabel e) := by
  apply hf.2
  rfl
theorem completion_tag_equation {pars:Bool} {f:G.Label→Equiv.Perm (Fin 3)} (hf:G.SemCompletion pars f) (e:E) :
    f (G.zLabel e)*f (G.wLabel e)=f (G.uLabel e) ∧
    f (G.wLabel e)*cycle3=f (G.uLabel e) := by
  constructor
  · apply hf.2; rfl
  · rw [←G.completion_c hf]
    apply hf.2
    exact markerW_conjugates e (G.forward e)
theorem completion_colors {pars:Bool} {f:G.Label→Equiv.Perm (Fin 3)} (hf:G.SemCompletion pars f) (e:E) :
    ∃ i j:Fin 3,f (G.xLabel (G.src e))=colorPerm i ∧ f (G.xLabel (G.dst e))=colorPerm j ∧ i≠j := by
  have H:=G.completion_tag_equation hf e
  have H':(f (G.xLabel (G.src e))*f (G.xLabel (G.dst e)))*f (G.wLabel e)=f (G.wLabel e)*cycle3 := by
    rw [G.completion_z_product hf e,H.1,H.2]
  exact color_edge_forward _ _ (G.completion_x_square hf _) (G.completion_x_square hf _) _ H'
theorem every_vertex_color {pars:Bool} (hn:G.NoIsolated) (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion pars f) (i:Fin n) :
    ∃ a:Fin 3,f (G.xLabel i)=colorPerm a := by
  obtain ⟨e,h|h⟩:=hn i
  · obtain ⟨a,b,ha,hb,hab⟩:=G.completion_colors hf e
    exact ⟨a,by simpa [h] using ha⟩
  · obtain ⟨a,b,ha,hb,hab⟩:=G.completion_colors hf e
    exact ⟨b,by simpa [h] using hb⟩
noncomputable def extractColor {pars:Bool} (hn:G.NoIsolated) (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion pars f) :
    Fin n→Fin 3 := fun i=>Classical.choose (G.every_vertex_color hn f hf i)
theorem extractColor_spec {pars:Bool} (hn:G.NoIsolated) (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion pars f) (i:Fin n) :
    f (G.xLabel i)=colorPerm (G.extractColor hn f hf i) := Classical.choose_spec (G.every_vertex_color hn f hf i)
theorem extractColor_proper {pars:Bool} (hn:G.NoIsolated) (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion pars f) :
    G.Proper (G.extractColor hn f hf) := by
  intro e
  obtain ⟨a,b,ha,hb,hab⟩:=G.completion_colors hf e
  have h1:=colorPerm_injective ((G.extractColor_spec hn f hf (G.src e)).symm.trans ha)
  have h2:=colorPerm_injective ((G.extractColor_spec hn f hf (G.dst e)).symm.trans hb)
  rw [h1,h2]
  exact hab

def leafColor (q:Fin n→Fin 3) (i:Fin (n+2)) : Equiv.Perm (Fin 3) :=
  if h:i.val<n then colorPerm (q ⟨i.val,h⟩) else if i=P n then colorPerm 0 else colorPerm 1
@[simp] theorem leafColor_liftV (q:Fin n→Fin 3) (i:Fin n) :
    leafColor q (liftV i)=colorPerm (q i) := by simp [leafColor,liftV,Fin.isLt]
theorem leafColor_P (q:Fin n→Fin 3) : leafColor q (P n)=colorPerm 0 := by simp [leafColor,P]
theorem leafColor_Q (q:Fin n→Fin 3) : leafColor q (Q n)=colorPerm 1 := by
  simp [leafColor,P,Q,ne_of_gt (Nat.lt_succ_self n)]
theorem leafColor_square (q:Fin n→Fin 3) (i:Fin (n+2)) : leafColor q i*leafColor q i=1 := by
  unfold leafColor
  split
  · exact colorPerm_square _
  · split <;> exact colorPerm_square _
def evalColor (q:Fin n→Fin 3) : Untagged (n+2)→Equiv.Perm (Fin 3)
  | .one=>1
  | .star i=>leafColor q i
  | .chord i j=>leafColor q i*leafColor q j
theorem evalColor_c (q:Fin n→Fin 3) : evalColor q G.cCode=cycle3 := by
  simp [evalColor,cCode,leafColor_P,leafColor_Q,cycle_color_product]
theorem evalColor_z (q:Fin n→Fin 3) (e:E) :
    evalColor q (G.zCode e)=colorPerm (q (G.src e))*colorPerm (q (G.dst e)) := by simp [evalColor,zCode]
theorem evalColor_table (q:Fin n→Fin 3) {a b c:Untagged (n+2)} (h:Untagged.Table a b c) :
    evalColor q a*evalColor q b=evalColor q c := by
  rcases h with h|h|h|h|h|h|h
  · rcases h with ⟨rfl,rfl⟩; simp [evalColor]
  · rcases h with ⟨rfl,rfl⟩; simp [evalColor]
  · rcases h with ⟨i,rfl,rfl,rfl⟩; exact leafColor_square q i
  · rcases h with ⟨i,j,_,rfl,rfl,rfl⟩;rfl
  · rcases h with ⟨i,j,_,rfl,rfl,rfl⟩;simp [evalColor,←mul_assoc,leafColor_square]
  · rcases h with ⟨i,j,_,rfl,rfl,rfl⟩;simp [evalColor,mul_assoc,leafColor_square]
  · rcases h with ⟨i,j,k,_,_,rfl,rfl,rfl⟩
    simp only [evalColor]
    calc
      (leafColor q i*leafColor q j)*(leafColor q j*leafColor q k)=leafColor q i*(leafColor q j*leafColor q j)*leafColor q k := by group
      _=leafColor q i*leafColor q k:=by rw [leafColor_square,mul_one]
noncomputable def conjugator (q:Fin n→Fin 3) (hq:G.Proper q) (e:E) : Equiv.Perm (Fin 3) :=
    Classical.choose (color_edge_fixed_conjugator (q (G.src e)) (q (G.dst e)) (hq e))
theorem conjugator_spec (q:Fin n→Fin 3) (hq:G.Proper q) (e:E) :
    (colorPerm (q (G.src e))*colorPerm (q (G.dst e)))*G.conjugator q hq e=
      G.conjugator q hq e*cycle3 ∧ G.conjugator q hq e 0=0 :=
  (Classical.choose_spec (color_edge_fixed_conjugator _ _ (hq e))).1
theorem conjugator_unique (q:Fin n→Fin 3) (hq:G.Proper q) (e:E) (w:Equiv.Perm (Fin 3))
    (hw:(colorPerm (q (G.src e))*colorPerm (q (G.dst e)))*w=w*cycle3 ∧ w 0=0) :
    w=G.conjugator q hq e :=
  (Classical.choose_spec (color_edge_fixed_conjugator _ _ (hq e))).2 w hw
noncomputable def colorCompletion (q:Fin n→Fin 3) (hq:G.Proper q) :
    G.Label→Equiv.Perm (Fin 3)
  | .inl u=>evalColor q u.val
  | .inr (e,b)=>if b then G.conjugator q hq e*cycle3 else G.conjugator q hq e
theorem colorCompletion_one (q:Fin n→Fin 3) (hq:G.Proper q) : G.colorCompletion q hq G.oneLabel=1 := rfl
theorem colorCompletion_c (q:Fin n→Fin 3) (hq:G.Proper q) : G.colorCompletion q hq G.cLabel=cycle3 := G.evalColor_c q
theorem colorCompletion_x (q:Fin n→Fin 3) (hq:G.Proper q) (i:Fin n) :
    G.colorCompletion q hq (G.xLabel i)=colorPerm (q i) := leafColor_liftV q i
theorem colorCompletion_z (q:Fin n→Fin 3) (hq:G.Proper q) (e:E) :
    G.colorCompletion q hq (G.zLabel e)=colorPerm (q (G.src e))*colorPerm (q (G.dst e)) := G.evalColor_z q e
theorem colorCompletion_w (q:Fin n→Fin 3) (hq:G.Proper q) (e:E) :
    G.colorCompletion q hq (G.wLabel e)=G.conjugator q hq e := rfl
theorem colorCompletion_u (q:Fin n→Fin 3) (hq:G.Proper q) (e:E) :
    G.colorCompletion q hq (G.uLabel e)=G.conjugator q hq e*cycle3 := rfl
theorem colorCompletion_valid (q:Fin n→Fin 3) (hq:G.Proper q) (pars:Bool) :
    G.SemCompletion pars (G.colorCompletion q hq) := by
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
      cases pars <;> cases b <;> simp [semPart] at h
      · obtain ⟨rfl,rfl⟩:=h
        exact (G.conjugator_spec q hq e).2
      · obtain ⟨rfl,rfl⟩:=h
        change (G.conjugator q hq e*cycle3) (cycle3⁻¹ 0)=0
        simpa [Equiv.Perm.mul_apply] using (G.conjugator_spec q hq e).2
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
        · rw [h,G.colorCompletion_one,one_mul]
        · change G.colorCompletion q hq (.inl D)*G.colorCompletion q hq (G.wLabel e)=G.colorCompletion q hq (G.uLabel e)
          rw [h,G.colorCompletion_z,G.colorCompletion_w,G.colorCompletion_u]
          exact (G.conjugator_spec q hq e).1
    | inr u =>
      obtain ⟨e,a⟩:=u
      cases b with
      | inl D =>
        obtain ⟨d,rfl⟩:=G.right_untagged_output H
        rcases G.right_untagged_complete H with ⟨h,rfl⟩|⟨h,rfl,rfl⟩
        · rw [h,G.colorCompletion_one,mul_one]
        · change G.colorCompletion q hq (G.wLabel e)*G.colorCompletion q hq (.inl D)=G.colorCompletion q hq (G.uLabel e)
          rw [h,G.colorCompletion_c,G.colorCompletion_w,G.colorCompletion_u]
      | inr v =>
        obtain ⟨f,b⟩:=v
        exact (G.no_tag_double e f a b c H).elim
theorem semantic_feasible_iff_coloring (hn:G.NoIsolated) (pars:Bool) :
    (∃ f,G.SemCompletion pars f) ↔ ∃ q,G.Proper q := by
  constructor
  · rintro ⟨f,hf⟩
    exact ⟨G.extractColor hn f hf,G.extractColor_proper hn f hf⟩
  · rintro ⟨q,hq⟩
    exact ⟨G.colorCompletion q hq,G.colorCompletion_valid q hq pars⟩

theorem label_eq_one {u:G.ULabel} (h:u.val=.one) : (.inl u:G.Label)=G.oneLabel := by
  apply congrArg Sum.inl
  exact Subtype.ext h
theorem label_eq_c {u:G.ULabel} (h:u.val=G.cCode) : (.inl u:G.Label)=G.cLabel := by
  apply congrArg Sum.inl
  exact Subtype.ext h
theorem label_eq_x {u:G.ULabel} {i:Fin n} (h:u.val=.star (liftV i)) : (.inl u:G.Label)=G.xLabel i := by
  apply congrArg Sum.inl
  exact Subtype.ext h
theorem label_eq_z {u:G.ULabel} {e:E} (h:u.val=G.zCode e) : (.inl u:G.Label)=G.zLabel e := by
  apply congrArg Sum.inl
  exact Subtype.ext h
theorem completion_unmarked_eq {pars:Bool} (hn:G.NoIsolated) (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion pars f) (u:G.ULabel) :
    f (.inl u)=evalColor (G.extractColor hn f hf) u.val := by
  rcases u.property with h|h|⟨i,h⟩|⟨e,h⟩
  · rw [G.label_eq_one h,G.completion_one hf,h];rfl
  · rw [G.label_eq_c h,G.completion_c hf,h,G.evalColor_c]
  · rw [G.label_eq_x h,G.extractColor_spec hn f hf i,h]; exact (leafColor_liftV _ _).symm
  · rw [G.label_eq_z h,←G.completion_z_product hf e,G.extractColor_spec hn f hf (G.src e),G.extractColor_spec hn f hf (G.dst e),h,G.evalColor_z]
theorem completion_fixed_w (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion true f) (e:E) :
    f (G.wLabel e) 0=0 := hf.1 _ _ _ (by simp [wLabel,semPart])
theorem parsimonious_unique (hn:G.NoIsolated) (f:G.Label→Equiv.Perm (Fin 3)) (hf:G.SemCompletion true f) :
    f=G.colorCompletion (G.extractColor hn f hf) (G.extractColor_proper hn f hf) := by
  let q:=G.extractColor hn f hf
  let hq:=G.extractColor_proper hn f hf
  have hw (e:E):f (G.wLabel e)=G.conjugator q hq e := by
    apply G.conjugator_unique q hq e
    refine ⟨?_,G.completion_fixed_w f hf e⟩
    have H:=G.completion_tag_equation hf e
    rw [←G.extractColor_spec hn f hf (G.src e),←G.extractColor_spec hn f hf (G.dst e),G.completion_z_product hf e,H.1,H.2]
  funext a
  cases a with
  | inl u => exact G.completion_unmarked_eq hn f hf u
  | inr v =>
    obtain ⟨e,b⟩:=v
    cases b
    · exact hw e
    · change f (G.uLabel e)=G.conjugator q hq e*cycle3
      rw [←hw e]
      exact (G.completion_tag_equation hf e).2.symm
noncomputable def parsimoniousEquiv (hn:G.NoIsolated) :
    {q:Fin n→Fin 3 // G.Proper q} ≃ {f:G.Label→Equiv.Perm (Fin 3) // G.SemCompletion true f} := by
  let F : {q:Fin n→Fin 3 // G.Proper q}→{f:G.Label→Equiv.Perm (Fin 3) // G.SemCompletion true f} :=
    fun q=>⟨G.colorCompletion q.val q.property,G.colorCompletion_valid q.val q.property true⟩
  apply Equiv.ofBijective F
  constructor
  · intro q r h
    apply Subtype.ext
    funext i
    apply colorPerm_injective
    have H := congrArg (fun a=>a.val (G.xLabel i)) h
    change G.colorCompletion q.val q.property (G.xLabel i)=G.colorCompletion r.val r.property (G.xLabel i) at H
    rwa [G.colorCompletion_x,G.colorCompletion_x] at H
  · intro f
    refine ⟨⟨G.extractColor hn f.val f.property,G.extractColor_proper hn f.val f.property⟩,?_⟩
    apply Subtype.ext
    exact (G.parsimonious_unique hn f.val f.property).symm
end EdgeSystem
end Cameron

#print axioms Cameron.colorPerm
#print axioms Cameron.colorPerm_injective
#print axioms Cameron.colorPerm_square
#print axioms Cameron.color_edge_forward
#print axioms Cameron.color_edge_backward
#print axioms Cameron.color_edge_fixed_conjugator
#print axioms Cameron.cycle_color_product
#print axioms Cameron.EdgeSystem.Proper
#print axioms Cameron.EdgeSystem.NoIsolated
#print axioms Cameron.EdgeSystem.SemCompletion
#print axioms Cameron.EdgeSystem.completion_one
#print axioms Cameron.EdgeSystem.completion_c
#print axioms Cameron.EdgeSystem.completion_x_square
#print axioms Cameron.EdgeSystem.completion_z_product
#print axioms Cameron.EdgeSystem.completion_tag_equation
#print axioms Cameron.EdgeSystem.completion_colors
#print axioms Cameron.EdgeSystem.every_vertex_color
#print axioms Cameron.EdgeSystem.extractColor
#print axioms Cameron.EdgeSystem.extractColor_spec
#print axioms Cameron.EdgeSystem.extractColor_proper
#print axioms Cameron.EdgeSystem.leafColor
#print axioms Cameron.EdgeSystem.leafColor_liftV
#print axioms Cameron.EdgeSystem.leafColor_P
#print axioms Cameron.EdgeSystem.leafColor_Q
#print axioms Cameron.EdgeSystem.leafColor_square
#print axioms Cameron.EdgeSystem.evalColor
#print axioms Cameron.EdgeSystem.evalColor_c
#print axioms Cameron.EdgeSystem.evalColor_z
#print axioms Cameron.EdgeSystem.evalColor_table
#print axioms Cameron.EdgeSystem.conjugator
#print axioms Cameron.EdgeSystem.conjugator_spec
#print axioms Cameron.EdgeSystem.conjugator_unique
#print axioms Cameron.EdgeSystem.colorCompletion
#print axioms Cameron.EdgeSystem.colorCompletion_one
#print axioms Cameron.EdgeSystem.colorCompletion_c
#print axioms Cameron.EdgeSystem.colorCompletion_x
#print axioms Cameron.EdgeSystem.colorCompletion_z
#print axioms Cameron.EdgeSystem.colorCompletion_w
#print axioms Cameron.EdgeSystem.colorCompletion_u
#print axioms Cameron.EdgeSystem.colorCompletion_valid
#print axioms Cameron.EdgeSystem.semantic_feasible_iff_coloring
#print axioms Cameron.EdgeSystem.label_eq_one
#print axioms Cameron.EdgeSystem.label_eq_c
#print axioms Cameron.EdgeSystem.label_eq_x
#print axioms Cameron.EdgeSystem.label_eq_z
#print axioms Cameron.EdgeSystem.completion_unmarked_eq
#print axioms Cameron.EdgeSystem.completion_fixed_w
#print axioms Cameron.EdgeSystem.parsimonious_unique
#print axioms Cameron.EdgeSystem.parsimoniousEquiv
