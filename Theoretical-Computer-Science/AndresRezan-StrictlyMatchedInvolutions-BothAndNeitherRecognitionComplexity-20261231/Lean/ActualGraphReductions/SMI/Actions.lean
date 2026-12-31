import SMI.Colored
namespace SMI
set_option linter.unusedSectionVars false
variable {I C : Type*}

def globalImage (f : Vertex I C→Vertex I C) (a : Bit) : Bit :=
  match f (.global a) with | .global b=>b | _=>0
def varImage (f : Vertex I C→Vertex I C) (i : I) (a b : Bit) : Bit×Bit :=
  match f (.var i a b) with | .var _ c d=>(c,d) | _=>(0,0)
def clauseImage (f : Vertex I C→Vertex I C) (c : C) (z : Fin 3→Bit) : Fin 3→Bit :=
  match f (.clause c z) with | .clause _ w=>w | _=>fun _=>0

theorem global_image_eq {f : Vertex I C→Vertex I C} (hf : ColorPreserving f) (a : Bit) :
    f (.global a)=.global (globalImage f a) := by
  have h := hf (.global a)
  cases he : f (.global a) <;> simp [he,color,globalImage] at h ⊢

theorem var_image_eq {f : Vertex I C→Vertex I C} (hf : ColorPreserving f) (i : I) (a b : Bit) :
    f (.var i a b)=.var i (varImage f i a b).1 (varImage f i a b).2 := by
  have h := hf (.var i a b)
  cases he : f (.var i a b) <;> simp [he,color,varImage] at h ⊢
  exact h

theorem clause_image_eq {f : Vertex I C→Vertex I C} (hf : ColorPreserving f) (c : C) (z : Fin 3→Bit) :
    f (.clause c z)=.clause c (clauseImage f c z) := by
  have h := hf (.clause c z)
  cases he : f (.clause c z) <;> simp [he,color,clauseImage] at h ⊢
  exact h

theorem bit_injective_translation (f : Bit→Bit) (hf : Function.Injective f) (a : Bit) :
    f a=a+f 0 := by
  rcases bit_eq_zero_or_one a with rfl|rfl
  · simp
  · have he : f 1≠f 0 := fun h=>by have hh := hf h; exact (by decide : (1:Bit)≠0) hh
    rcases bit_eq_zero_or_one (f 0) with h0|h0 <;> rcases bit_eq_zero_or_one (f 1) with h1|h1 <;> rw [h0,h1] at he ⊢ <;> first | contradiction | decide

theorem global_shift {F : Formula I C} {f : Vertex I C→Vertex I C}
    (ha : Automorphism (coloredGraph F) f) (hc : ColorPreserving f) (a : Bit) :
    globalImage f a=a+globalImage f 0 := by
  apply bit_injective_translation
  intro u v he
  apply Vertex.global.inj
  apply ha.1.1
  rw [global_image_eq hc u,global_image_eq hc v,he]

theorem var_first {F : Formula I C} {f : Vertex I C→Vertex I C}
    (ha : Automorphism (coloredGraph F) f) (hc : ColorPreserving f) (i : I) (a b : Bit) :
    (varImage f i a b).1=a+globalImage f 0 := by
  have had : (coloredGraph F).Adj (.global a) (.var i a b) := rfl
  have him := (ha.2 _ _).mpr had
  rw [global_image_eq hc,var_image_eq hc] at him
  change globalImage f a=(varImage f i a b).1 at him
  rw [global_shift ha hc a] at him
  exact him.symm

theorem var_second {F : Formula I C} {f : Vertex I C→Vertex I C}
    (ha : Automorphism (coloredGraph F) f) (hc : ColorPreserving f) (i : I) (a b : Bit) :
    (varImage f i a b).2=b+(varImage f i a 0).2 := by
  apply bit_injective_translation (fun b=> (varImage f i a b).2)
  intro u v he
  change (varImage f i a u).2=(varImage f i a v).2 at he
  have h1 : f (.var i a u)=f (.var i a v) := by
    rw [var_image_eq hc,var_image_eq hc,var_first ha hc,var_first ha hc,he]
  exact (Vertex.var.inj (ha.1.1 h1)).2.2

theorem clause_coord {F : Formula I C} {f : Vertex I C→Vertex I C}
    (ha : Automorphism (coloredGraph F) f) (hc : ColorPreserving f)
    (c : C) (z : Fin 3→Bit) (j : Fin 3) (a : Bit) :
    clauseImage f c z j=z j+(varImage f (F.var c j) a 0).2+F.neg c j*globalImage f 0 := by
  let i := F.var c j
  let b := z j+F.neg c j*a
  have hh : z j=b+F.neg c j*a := by dsimp [b]; rw [bit_cancel_twice]
  have had : (coloredGraph F).Adj (.clause c z) (.var i a b) := ⟨j,rfl,hh⟩
  have him := (ha.2 _ _).mpr had
  rw [clause_image_eq hc,var_image_eq hc,var_first ha hc,var_second ha hc] at him
  obtain ⟨j',hj',he⟩ := him
  have heq : j'=j := F.distinct c hj'
  subst j'
  change clauseImage f c z j=b+(varImage f i a 0).2+F.neg c j*(a+globalImage f 0) at he
  dsimp [b,i] at *
  have hzero := bit_add_self (F.neg c j*a)
  linear_combination he+hzero

theorem var_second_constant {F : Formula I C} {f : Vertex I C→Vertex I C}
    (ha : Automorphism (coloredGraph F) f) (hc : ColorPreserving f) (i : I) (a : Bit) :
    (varImage f i a 0).2=(varImage f i 0 0).2 := by
  obtain ⟨c,j,hj⟩ := F.occurs i
  have h1 := clause_coord ha hc c (fun _=>0) j a
  have h0 := clause_coord ha hc c (fun _=>0) j 0
  rw [hj] at h1 h0
  linear_combination h0-h1

theorem source_exact_colored_actions (F : Formula I C) (f : Vertex I C→Vertex I C) :
    Automorphism (coloredGraph F) f ∧ ColorPreserving f ↔ ∃ g x,f=Translation F g x := by
  constructor
  · rintro ⟨ha,hc⟩
    refine ⟨globalImage f 0,fun i=>(varImage f i 0 0).2,?_⟩
    funext u
    cases u with
    | global a => rw [global_image_eq hc,global_shift ha hc,Translation]
    | var i a b => rw [var_image_eq hc,var_first ha hc,var_second ha hc,var_second_constant ha hc,Translation]
    | clause c z =>
      rw [clause_image_eq hc,Translation]
      congr 1
      funext j
      exact clause_coord ha hc c z j 0
  · rintro ⟨g,x,rfl⟩
    exact ⟨translation_auto F g x,translation_color F g x⟩

def Satisfies (F : Formula I C) (x : I→Bit) : Prop :=
  ∀ c,∃ j,x (F.var c j)+F.neg c j≠0

theorem translation_free_iff (F : Formula I C) (g : Bit) (x : I→Bit) :
    (∀ u,Translation F g x u≠u) ↔ g=1 ∧ Satisfies F x := by
  constructor
  · intro h
    have hg : g≠0 := by intro he; exact h (.global 0) (by simp [Translation,he])
    have hg' : g=1 := (bit_eq_zero_or_one g).resolve_left hg
    refine ⟨hg',?_⟩
    intro c
    by_contra! hn
    apply h (.clause c (fun _=>0))
    simp only [Translation,Vertex.clause.injEq,true_and]
    funext j
    simpa [hg'] using hn j
  · rintro ⟨rfl,h⟩ u he
    cases u with
    | global a =>
      have hh : a+1=a+0 := (Vertex.global.inj he).trans (add_zero _).symm
      exact (by decide : (1:Bit)≠0) (add_left_cancel hh)
    | var i a b =>
      have hh : a+1=a := (Vertex.var.inj he).2.1
      exact (by decide : (1:Bit)≠0) (add_left_cancel (hh.trans (add_zero _).symm))
    | clause c z =>
      obtain ⟨j,hj⟩ := h c
      have hh := congrFun (Vertex.clause.inj he).2 j
      change z j+x (F.var c j)+F.neg c j*1=z j at hh
      exact hj (by linear_combination hh)

def ColoredFF (F : Formula I C) : Prop :=
  ∃ f : Vertex I C→Vertex I C,Matched (coloredGraph F) f ∧ (∀ u,f u≠u) ∧ ColorPreserving f

theorem source_colored_sat_iff (F : Formula I C) :
    ColoredFF F ↔ ∃ x : I→Bit,Satisfies F x := by
  constructor
  · rintro ⟨f,hf,hfree,hc⟩
    obtain ⟨g,x,rfl⟩ := (source_exact_colored_actions F f).mp ⟨matched_auto hf,hc⟩
    exact ⟨x,((translation_free_iff F g x).mp hfree).2⟩
  · rintro ⟨x,hx⟩
    have hf := (translation_free_iff F 1 x).mpr ⟨rfl,hx⟩
    exact ⟨Translation F 1 x,translated_matched F 1 x hf,hf,translation_color F 1 x⟩


#print axioms SMI.global_image_eq
#print axioms SMI.var_image_eq
#print axioms SMI.clause_image_eq
#print axioms SMI.bit_injective_translation
#print axioms SMI.global_shift
#print axioms SMI.var_first
#print axioms SMI.var_second
#print axioms SMI.clause_coord
#print axioms SMI.var_second_constant
#print axioms SMI.source_exact_colored_actions
#print axioms SMI.translation_free_iff
#print axioms SMI.source_colored_sat_iff

end SMI
