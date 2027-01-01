import Marker
import Partial
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
variable {n:ℕ} {E:Type*} [DecidableEq E]
namespace EdgeSystem
variable (G:EdgeSystem n E)
abbrev MarkSpace (_G:EdgeSystem n E) := Option (Fin (n+2)) ⊕ (Σ _ : E, Fin 3)
abbrev BaseSpace (G:EdgeSystem n E) := G.MarkSpace ⊕ Fin 3
def semU (u:Untagged (n+2)) (x:Fin 3) : Option (Fin 3) :=
  if u=.one then some x else if u=G.cCode then some (cycle3 x) else none
def semPart (pars:Bool) (a:G.Label) (x:Fin 3) : Option (Fin 3) :=
  match a with
  | .inl u=>G.semU u.val x
  | .inr (_,b)=> if pars then if b then if x=cycle3⁻¹ 0 then some 0 else none
      else if x=0 then some 0 else none else none
def partialValue (pars:Bool) (a:G.Label) : G.BaseSpace→Option G.BaseSpace
  | .inl x=>some (.inl (actualMarker n (G.mark a) x))
  | .inr x=>(G.semPart pars a x).map Sum.inr
theorem semU_one (x:Fin 3) : G.semU .one x=some x := by simp [semU]
theorem semU_star (i:Fin (n+2)) (x:Fin 3) : G.semU (.star i) x=none := by simp [semU,cCode]
theorem semU_c (x:Fin 3) : G.semU G.cCode x=some (cycle3 x) := by simp [semU,cCode]
theorem semU_chord_ne {i j:Fin (n+2)} (h:(.chord i j:Untagged (n+2))≠G.cCode) (x:Fin 3) :
    G.semU (.chord i j) x=none := by simp [semU,h]
theorem semPart_injective {pars:Bool} {a:G.Label} {x y z:Fin 3}
    (hx:G.semPart pars a x=some z) (hy:G.semPart pars a y=some z) : x=y := by
  cases a with
  | inl u =>
    unfold semPart semU at hx hy
    by_cases h:u.val=.one
    · simp [h] at hx hy; exact hx.trans hy.symm
    · by_cases h':u.val=G.cCode
      · simp [h,h',cCode] at hx hy; exact cycle3.injective (hx.trans hy.symm)
      · simp [h,h'] at hx
  | inr v =>
    obtain ⟨e,b⟩:=v
    cases pars <;> cases b <;> simp [semPart] at hx hy
    · exact hx.1.trans hy.1.symm
    · exact hx.1.trans hy.1.symm
theorem partialValue_injective {pars:Bool} {a:G.Label} {x y z:G.BaseSpace}
    (hx:G.partialValue pars a x=some z) (hy:G.partialValue pars a y=some z) : x=y := by
  cases x with
  | inl x =>
    cases y with
    | inl y =>
      exact congrArg Sum.inl ((actualMarker n (G.mark a)).injective (Sum.inl.inj (Option.some.inj (hx.trans hy.symm))))
    | inr y =>
      change some (.inl (actualMarker n (G.mark a) x))=some z at hx
      change (G.semPart pars a y).map Sum.inr=some z at hy
      rw [←Option.some.inj hx] at hy
      cases H:G.semPart pars a y <;> simp [H] at hy
  | inr x =>
    cases y with
    | inl y =>
      change (G.semPart pars a x).map Sum.inr=some z at hx
      change some (.inl (actualMarker n (G.mark a) y))=some z at hy
      rw [←Option.some.inj hy] at hx
      cases H:G.semPart pars a x <;> simp [H] at hx
    | inr y =>
      change (G.semPart pars a x).map Sum.inr=some z at hx
      change (G.semPart pars a y).map Sum.inr=some z at hy
      cases Hx:G.semPart pars a x <;> cases Hy:G.semPart pars a y
      all_goals simp [Hx,Hy] at hx hy
      rename_i u v
      have huv:u=v:=Sum.inr.inj (hx.trans hy.symm)
      subst v
      exact congrArg Sum.inr (G.semPart_injective Hx Hy)
def ValueRel (pars:Bool) (a b c:G.Label) : Prop :=
    ∀ x y:G.BaseSpace,(G.partialValue pars b x).bind (G.partialValue pars a)=some y →
      G.partialValue pars c x=some y
def SemRel (pars:Bool) (a b c:G.Label) : Prop :=
    ∀ x y:Fin 3,(G.semPart pars b x).bind (G.semPart pars a)=some y → G.semPart pars c x=some y
theorem valueRel_iff {pars:Bool} {a b c:G.Label} :
    G.ValueRel pars a b c ↔ G.mark a*G.mark b=G.mark c ∧ G.SemRel pars a b c := by
  constructor
  · intro H
    refine ⟨?_,?_⟩
    · apply actualMarker_injective n
      rw [actualMarker_mul]
      apply Equiv.ext
      intro x
      have HH:=H (.inl x) (.inl (actualMarker n (G.mark a) (actualMarker n (G.mark b) x))) rfl
      exact (Sum.inl.inj (Option.some.inj HH)).symm
    · intro x y h
      have Hh : (G.partialValue pars b (.inr x)).bind (G.partialValue pars a)=some (.inr y) := by
        change ((G.semPart pars b x).map Sum.inr).bind _=_
        cases hb:G.semPart pars b x with
        | none => simp [hb] at h
        | some z => simp [hb,Option.bind] at h; simp [hb,partialValue,h]
      have HH:=H (.inr x) (.inr y) Hh
      change (G.semPart pars c x).map Sum.inr=some (.inr y) at HH
      cases hc:G.semPart pars c x <;> simp [hc] at HH ⊢
      exact HH
  · rintro ⟨H,h⟩ x y hx
    cases x with
    | inl x =>
      change some (Sum.inl (actualMarker n (G.mark a) (actualMarker n (G.mark b) x)))=some y at hx
      have he := congrArg (actualMarker n) H
      rw [actualMarker_mul] at he
      change some (Sum.inl (actualMarker n (G.mark c) x))=some y
      rw [←he]
      exact hx
    | inr x =>
      change ((G.semPart pars b x).map Sum.inr).bind _=some y at hx
      cases hb:G.semPart pars b x with
      | none => simp [hb] at hx
      | some z =>
        simp [hb,partialValue] at hx
        cases ha:G.semPart pars a z with
        | none => simp [ha] at hx
        | some w =>
          simp [ha] at hx
          subst y
          have HH:=h x w (by simp [hb,ha])
          simp [partialValue,HH]
theorem semU_table {a b c:Untagged (n+2)} (h:Untagged.Table a b c) :
    ∀ x y:Fin 3,(G.semU b x).bind (G.semU a)=some y → G.semU c x=some y := by
  intro x y H
  rcases h with h|h|h|h|h|h|h
  · rcases h with ⟨rfl,rfl⟩
    cases hh:G.semU b x <;> simp [hh,G.semU_one] at H ⊢
    exact H
  · rcases h with ⟨rfl,rfl⟩
    simpa [G.semU_one,Option.bind] using H
  · rcases h with ⟨i,rfl,rfl,rfl⟩
    simp [G.semU_star] at H
  · rcases h with ⟨i,j,hij,rfl,rfl,rfl⟩
    simp [G.semU_star] at H
  · rcases h with ⟨i,j,hij,rfl,rfl,rfl⟩
    cases hh:G.semU (.chord i j) x <;> simp [hh,G.semU_star] at H
  · rcases h with ⟨i,j,hij,rfl,rfl,rfl⟩
    simp [G.semU_star] at H
  · rcases h with ⟨i,j,k,hij,hjk,rfl,rfl,rfl⟩
    by_cases hh:(.chord j k:Untagged (n+2))=G.cCode
    · have hh' : (.chord i j:Untagged (n+2))≠G.cCode := by
        intro he
        have E1 := (Untagged.chord.inj (show (.chord i j:Untagged (n+2))=.chord j k from he.trans hh.symm)).1
        exact hij.ne E1
      simp [hh,G.semU_c,G.semU_chord_ne hh'] at H
    · simp [G.semU_chord_ne hh] at H
theorem semPart_one {pars:Bool} (x:Fin 3) : G.semPart pars G.oneLabel x=some x := G.semU_one x
theorem semPart_z {pars:Bool} (e:E) (x:Fin 3) : G.semPart pars (G.zLabel e) x=none := by
  apply G.semU_chord_ne
  intro h
  have H:=Untagged.chord.inj h
  exact liftV_ne_P _ H.1
theorem semPart_c {pars:Bool} (x:Fin 3) : G.semPart pars G.cLabel x=some (cycle3 x) := G.semU_c x
theorem exact_value_rel {pars:Bool} {a b c:G.Label} :
    G.ValueRel pars a b c ↔ G.mark a*G.mark b=G.mark c := by
  rw [G.valueRel_iff]
  refine ⟨And.left,fun H=>⟨H,?_⟩⟩
  cases a with
  | inl D =>
    cases b with
    | inl F =>
      obtain ⟨C,rfl,ht⟩:=G.untag_product_output H
      exact G.semU_table ht
    | inr u =>
      obtain ⟨e,b⟩:=u
      obtain ⟨d,rfl⟩:=G.left_untagged_output H
      rcases G.left_untagged_complete H with ⟨h,rfl⟩|⟨h,rfl,rfl⟩
      · intro x y hxy
        change (G.semPart pars (.inr (e,b)) x).bind (G.semPart pars (.inl D))=some y at hxy
        rw [h] at hxy
        cases hp:G.semPart pars (.inr (e,b)) x <;> simp [hp,G.semPart_one] at hxy ⊢
        exact hxy
      · intro x y hxy
        rw [h] at hxy
        cases hp:G.semPart pars (.inr (e,false)) x <;> simp [hp,G.semPart_z] at hxy
  | inr u =>
    obtain ⟨e,a⟩:=u
    cases b with
    | inl D =>
      obtain ⟨d,rfl⟩:=G.right_untagged_output H
      rcases G.right_untagged_complete H with ⟨h,rfl⟩|⟨h,rfl,rfl⟩
      · intro x y hxy
        rwa [h,G.semPart_one] at hxy
      · intro x y hxy
        rw [h,G.semPart_c] at hxy
        cases pars
        · simp [semPart] at hxy
        · simp [semPart] at hxy ⊢
          exact ⟨(cycle3.injective (by simpa using hxy.1)),hxy.2⟩
    | inr v =>
      obtain ⟨f,b⟩:=v
      exact (G.no_tag_double e f a b c H).elim
end EdgeSystem
end Cameron

#print axioms Cameron.EdgeSystem.MarkSpace
#print axioms Cameron.EdgeSystem.BaseSpace
#print axioms Cameron.EdgeSystem.semU
#print axioms Cameron.EdgeSystem.semPart
#print axioms Cameron.EdgeSystem.partialValue
#print axioms Cameron.EdgeSystem.semU_one
#print axioms Cameron.EdgeSystem.semU_star
#print axioms Cameron.EdgeSystem.semU_c
#print axioms Cameron.EdgeSystem.semU_chord_ne
#print axioms Cameron.EdgeSystem.semPart_injective
#print axioms Cameron.EdgeSystem.partialValue_injective
#print axioms Cameron.EdgeSystem.ValueRel
#print axioms Cameron.EdgeSystem.SemRel
#print axioms Cameron.EdgeSystem.valueRel_iff
#print axioms Cameron.EdgeSystem.semU_table
#print axioms Cameron.EdgeSystem.semPart_one
#print axioms Cameron.EdgeSystem.semPart_z
#print axioms Cameron.EdgeSystem.semPart_c
#print axioms Cameron.EdgeSystem.exact_value_rel
