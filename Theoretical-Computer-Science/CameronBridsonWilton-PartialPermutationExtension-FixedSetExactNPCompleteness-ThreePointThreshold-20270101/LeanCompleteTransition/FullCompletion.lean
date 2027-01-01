import Color
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
variable {M S:Type*}
theorem exists_right_split (m:Equiv.Perm M) (F:Equiv.Perm (M⊕S))
    (h:∀ x:M,F (Sum.inl x)=Sum.inl (m x)) :
    ∃ f:Equiv.Perm S,F=Equiv.sumCongr m f := by
  classical
  have hr(x:S):∃ y:S,F (Sum.inr x)=Sum.inr y := by
    cases H:F (Sum.inr x) with
    | inr y=>exact ⟨y,rfl⟩
    | inl z=>
      have He:F (Sum.inl (m.symm z))=F (Sum.inr x):=by rw [h,m.apply_symm_apply,H]
      cases F.injective He
  let f:S→S:=fun x=>Classical.choose (hr x)
  have hf(x:S):F (Sum.inr x)=Sum.inr (f x):=Classical.choose_spec (hr x)
  have hfinj:Function.Injective f:=by
    intro x y hxy
    exact Sum.inr.inj (F.injective ((hf x).trans (congrArg Sum.inr hxy |>.trans (hf y).symm)))
  have hfsurj:Function.Surjective f:=by
    intro y
    obtain ⟨z,hz⟩:=F.surjective (Sum.inr y)
    cases z with
    | inl x => rw [h] at hz; contradiction
    | inr x => exact ⟨x,Sum.inr.inj ((hf x).symm.trans hz)⟩
  let e:=Equiv.ofBijective f ⟨hfinj,hfsurj⟩
  refine ⟨e,?_⟩
  apply Equiv.ext
  intro z
  cases z with
  | inl x => exact h x
  | inr x => exact hf x
theorem sum_right_injective (m:Equiv.Perm M) :
    Function.Injective (Equiv.sumCongr m : Equiv.Perm S → Equiv.Perm (M⊕S)) := by
  intro f g h
  apply Equiv.ext
  intro x
  exact Sum.inr.inj (congrArg (fun e:Equiv.Perm (M⊕S)=>e (Sum.inr x)) h)
variable {n:ℕ} {E:Type*} [DecidableEq E]
namespace EdgeSystem
variable (G:EdgeSystem n E)
def FullCompletion (pars:Bool) (f:G.Label→Equiv.Perm G.BaseSpace) : Prop :=
    (∀ a x y,G.partialValue pars a x=some y→f a x=y) ∧
    ∀ a b c,G.ValueRel pars a b c→f a*f b=f c
def fullFromSemantic (f:G.Label→Equiv.Perm (Fin 3)) :
    G.Label→Equiv.Perm G.BaseSpace :=
  fun a=>Equiv.sumCongr (actualMarker n (G.mark a)) (f a)
theorem fullFromSemantic_injective : Function.Injective G.fullFromSemantic := by
  intro f g h
  funext a
  exact sum_right_injective _ (congrFun h a)
theorem fullFromSemantic_iff {pars:Bool} (f:G.Label→Equiv.Perm (Fin 3)) :
    G.FullCompletion pars (G.fullFromSemantic f) ↔ G.SemCompletion pars f := by
  constructor
  · intro H
    constructor
    · intro a x y h
      have H' := H.1 a (.inr x) (.inr y) (by simp [partialValue,h])
      exact Sum.inr.inj H'
    · intro a b c h
      have H' := H.2 a b c (G.exact_value_rel.mpr h)
      apply Equiv.ext
      intro x
      exact Sum.inr.inj (congrArg (fun p:Equiv.Perm G.BaseSpace=>p (Sum.inr x)) H')
  · intro H
    constructor
    · intro a x y hx
      cases x with
      | inl x =>
        change some (.inl (actualMarker n (G.mark a) x))=some y at hx
        exact Option.some.inj hx
      | inr x =>
        change (G.semPart pars a x).map Sum.inr=some y at hx
        cases h:G.semPart pars a x with
        | none => simp [h] at hx
        | some z =>
          simp [h] at hx
          subst y
          exact congrArg Sum.inr (H.1 a x z h)
    · intro a b c h
      have hm:=congrArg (actualMarker n) (G.exact_value_rel.mp h)
      rw [actualMarker_mul] at hm
      have hs:=H.2 a b c (G.exact_value_rel.mp h)
      apply Equiv.ext
      intro x
      cases x with
      | inl x => exact congrArg Sum.inl (congrArg (fun p:Equiv.Perm G.MarkSpace=>p x) hm)
      | inr x => exact congrArg Sum.inr (congrArg (fun p:Equiv.Perm (Fin 3)=>p x) hs)
noncomputable def fullSemanticEquiv (pars:Bool) :
    {f:G.Label→Equiv.Perm (Fin 3) // G.SemCompletion pars f} ≃
      {f:G.Label→Equiv.Perm G.BaseSpace // G.FullCompletion pars f} := by
  classical
  let F : {f:G.Label→Equiv.Perm (Fin 3) // G.SemCompletion pars f} →
      {f:G.Label→Equiv.Perm G.BaseSpace // G.FullCompletion pars f} :=
    fun f=>⟨G.fullFromSemantic f.val,(G.fullFromSemantic_iff f.val).mpr f.property⟩
  apply Equiv.ofBijective F
  constructor
  · intro f g h
    exact Subtype.ext (G.fullFromSemantic_injective (congrArg Subtype.val h))
  · intro f
    have H : ∀ a,∃ g:Equiv.Perm (Fin 3),f.val a=Equiv.sumCongr (actualMarker n (G.mark a)) g := by
      intro a
      apply exists_right_split
      intro x
      exact f.property.1 a (.inl x) _ rfl
    choose g hg using H
    have he : f.val=G.fullFromSemantic g := funext hg
    have hs:G.SemCompletion pars g := (G.fullFromSemantic_iff g).mp (he ▸ f.property)
    exact ⟨⟨g,hs⟩,Subtype.ext he.symm⟩
theorem full_feasible_iff_coloring (hn:G.NoIsolated) (pars:Bool) :
    (∃ f,G.FullCompletion pars f) ↔ ∃ q,G.Proper q := by
  constructor
  · rintro ⟨f,hf⟩
    let h := (G.fullSemanticEquiv pars).symm ⟨f,hf⟩
    exact (G.semantic_feasible_iff_coloring hn pars).mp ⟨h.val,h.property⟩
  · rintro ⟨q,hq⟩
    exact ⟨G.fullFromSemantic (G.colorCompletion q hq),(G.fullFromSemantic_iff _).mpr (G.colorCompletion_valid q hq pars)⟩
noncomputable def fullParsimoniousEquiv (hn:G.NoIsolated) :
    {q:Fin n→Fin 3 // G.Proper q} ≃
      {f:G.Label→Equiv.Perm G.BaseSpace // G.FullCompletion true f} :=
    (G.parsimoniousEquiv hn).trans (G.fullSemanticEquiv true)
theorem valid_input_unique_relation {pars:Bool} {a b c d:G.Label}
    (hc:G.ValueRel pars a b c) (hd:G.ValueRel pars a b d) : c=d :=
  G.mark_injective ((G.exact_value_rel.mp hc).symm.trans (G.exact_value_rel.mp hd))
theorem identity_partial (pars:Bool) (x:G.BaseSpace) : G.partialValue pars G.oneLabel x=some x := by
  cases x with
  | inl x =>
    change some (Sum.inl (actualMarker n (G.mark G.oneLabel) x))=some (Sum.inl x)
    rw [G.mark_one]
    cases x <;> rfl
  | inr x => simp [partialValue,semPart,oneLabel,semU]
end EdgeSystem
end Cameron

#print axioms Cameron.exists_right_split
#print axioms Cameron.sum_right_injective
#print axioms Cameron.EdgeSystem.FullCompletion
#print axioms Cameron.EdgeSystem.fullFromSemantic
#print axioms Cameron.EdgeSystem.fullFromSemantic_injective
#print axioms Cameron.EdgeSystem.fullFromSemantic_iff
#print axioms Cameron.EdgeSystem.fullSemanticEquiv
#print axioms Cameron.EdgeSystem.full_feasible_iff_coloring
#print axioms Cameron.EdgeSystem.fullParsimoniousEquiv
#print axioms Cameron.EdgeSystem.valid_input_unique_relation
#print axioms Cameron.EdgeSystem.identity_partial
