import Masopust.Reserve
namespace Masopust
set_option linter.unusedSectionVars false
abbrev LocalSym := Phase ⊕ Token
def encodeLocal (u : Local) : List LocalSym := Sum.inl u.1::u.2.map Sum.inr

inductive LocalRule : LocalSym→List LocalSym→Prop
  | candidate : LocalRule (.inr .C) [.inr .A]
  | restore : LocalRule (.inr .A) [.inr .C]
  | reserve : LocalRule (.inr .A) [.inr .B]
  | leaveP : LocalRule (.inl .P) [.inl .R]
  | enterS : LocalRule (.inl .R) [.inl .S]
  | enterK : LocalRule (.inl .S) [.inl .K]
  | spend : LocalRule (.inr .B) [.inr .D]
  | enterL : LocalRule (.inl .K) [.inl .L]
  | erase : LocalRule (.inr .D) []
  | finish : LocalRule (.inl .L) [.inl .H]

def localAllows (a : LocalSym) (w : List LocalSym) : Prop :=
  match a with
  | .inr .C => Sum.inl Phase.P∈w
  | .inr .A => Sum.inr Token.B∉w
  | .inl .P => True
  | .inl .R => Sum.inr Token.B∈w
  | .inl .S => Sum.inr Token.A∉w
  | .inr .B => Sum.inl Phase.K∈w
  | .inl .K => Sum.inr Token.D∈w
  | .inr .D => Sum.inl Phase.L∈w
  | .inl .L => Sum.inr Token.D∉w
  | _ => False

def LiteralStep (u v : List LocalSym) : Prop :=
  ∃ a rhs l r,LocalRule a rhs ∧ u=l++a::r ∧ v=l++rhs++r ∧ localAllows a u

theorem source_control_occurrence (p q : Phase) (s : List Token) (l r : List LocalSym)
    (h : encodeLocal (p,s)=l++Sum.inl q::r) :
    p=q ∧ l=[] ∧ r=s.map Sum.inr := by
  have hmem : Sum.inl q∈encodeLocal (p,s) := by rw [h]; simp
  have he : q=p := by simpa [encodeLocal] using hmem
  subst q
  have hh := List.append_eq_cons_iff.mp h.symm
  rcases hh with ⟨rfl,hh⟩|⟨l',hl,hr⟩
  · exact ⟨rfl,rfl,(List.cons.inj hh).2⟩
  · have hmem' : Sum.inl p∈s.map Sum.inr := by rw [hr]; simp
    simp at hmem'

theorem source_token_occurrence (p : Phase) (s : List Token) (a : Token) (l r : List LocalSym)
    (h : encodeLocal (p,s)=l++Sum.inr a::r) :
    ∃ x y : List Token,s=x++a::y ∧ l=Sum.inl p::x.map Sum.inr ∧ r=y.map Sum.inr := by
  rcases List.append_eq_cons_iff.mp h.symm with ⟨rfl,hh⟩|⟨l',hl,hr⟩
  · have he := (List.cons.inj hh).1
    cases he
  · obtain ⟨x,ar,hs,hx,ha⟩ := List.map_eq_append_iff.mp hr
    obtain ⟨b,y,hy,hb,hr'⟩ := List.map_eq_cons_iff.mp ha
    have hba : b=a := Sum.inr.inj hb
    subst b
    exact ⟨x,y,hs.trans (congrArg (fun z=>x++z) hy),by rw [hl,←hx],hr'.symm⟩

theorem source_literal_to_local (u : Local) (v : List LocalSym)
    (h : LiteralStep (encodeLocal u) v) :
    ∃ v' : Local,v=encodeLocal v' ∧ LocalStep u v' := by
  rcases u with ⟨p,s⟩
  obtain ⟨a,rhs,l,r,hr,hu,rfl,hguard⟩ := h
  cases hr with
  | candidate =>
    obtain ⟨x,y,rfl,rfl,rfl⟩ := source_token_occurrence _ _ _ _ _ hu
    have hp : p=.P := Eq.symm (by simpa [localAllows,encodeLocal] using hguard)
    subst p
    exact ⟨_,by simp [encodeLocal,List.map_append,List.append_assoc],LocalStep.candidate x y⟩
  | restore =>
    obtain ⟨x,y,rfl,rfl,rfl⟩ := source_token_occurrence _ _ _ _ _ hu
    have hb : Token.B∉x++Token.A::y := by simpa [localAllows,encodeLocal] using hguard
    exact ⟨_,by simp [encodeLocal,List.map_append,List.append_assoc],LocalStep.restore p x y hb⟩
  | reserve =>
    obtain ⟨x,y,rfl,rfl,rfl⟩ := source_token_occurrence _ _ _ _ _ hu
    have hb : Token.B∉x++Token.A::y := by simpa [localAllows,encodeLocal] using hguard
    exact ⟨_,by simp [encodeLocal,List.map_append,List.append_assoc],LocalStep.reserve p x y hb⟩
  | leaveP =>
    obtain ⟨rfl,rfl,rfl⟩ := source_control_occurrence _ _ _ _ _ hu
    exact ⟨_,rfl,LocalStep.leaveP s⟩
  | enterS =>
    obtain ⟨rfl,rfl,rfl⟩ := source_control_occurrence _ _ _ _ _ hu
    have hb : Token.B∈s := by simpa [localAllows,encodeLocal] using hguard
    exact ⟨_,rfl,LocalStep.enterS s hb⟩
  | enterK =>
    obtain ⟨rfl,rfl,rfl⟩ := source_control_occurrence _ _ _ _ _ hu
    have ha : Token.A∉s := by simpa [localAllows,encodeLocal] using hguard
    exact ⟨_,rfl,LocalStep.enterK s ha⟩
  | spend =>
    obtain ⟨x,y,rfl,rfl,rfl⟩ := source_token_occurrence _ _ _ _ _ hu
    have hp : p=.K := Eq.symm (by simpa [localAllows,encodeLocal] using hguard)
    subst p
    exact ⟨_,by simp [encodeLocal,List.map_append,List.append_assoc],LocalStep.spend x y⟩
  | enterL =>
    obtain ⟨rfl,rfl,rfl⟩ := source_control_occurrence _ _ _ _ _ hu
    have hd : Token.D∈s := by simpa [localAllows,encodeLocal] using hguard
    exact ⟨_,rfl,LocalStep.enterL s hd⟩
  | erase =>
    obtain ⟨x,y,rfl,rfl,rfl⟩ := source_token_occurrence _ _ _ _ _ hu
    have hp : p=.L := Eq.symm (by simpa [localAllows,encodeLocal] using hguard)
    subst p
    exact ⟨_,by simp [encodeLocal,List.map_append],LocalStep.erase x y⟩
  | finish =>
    obtain ⟨rfl,rfl,rfl⟩ := source_control_occurrence _ _ _ _ _ hu
    have hd : Token.D∉s := by simpa [localAllows,encodeLocal] using hguard
    exact ⟨_,rfl,LocalStep.finish s hd⟩

theorem source_local_to_literal {u v : Local} (h : LocalStep u v) :
    LiteralStep (encodeLocal u) (encodeLocal v) := by
  cases h with
  | candidate l r =>
    exact ⟨_,_,Sum.inl Phase.P::l.map Sum.inr,r.map Sum.inr,LocalRule.candidate,
      by simp [encodeLocal,List.map_append],by simp [encodeLocal,List.map_append,List.append_assoc],by simp [encodeLocal,localAllows]⟩
  | restore p l r hb =>
    exact ⟨_,_,Sum.inl p::l.map Sum.inr,r.map Sum.inr,LocalRule.restore,
      by simp [encodeLocal,List.map_append],by simp [encodeLocal,List.map_append,List.append_assoc],by simpa [encodeLocal,localAllows] using hb⟩
  | reserve p l r hb =>
    exact ⟨_,_,Sum.inl p::l.map Sum.inr,r.map Sum.inr,LocalRule.reserve,
      by simp [encodeLocal,List.map_append],by simp [encodeLocal,List.map_append,List.append_assoc],by simpa [encodeLocal,localAllows] using hb⟩
  | leaveP s => exact ⟨_,_,[],s.map Sum.inr,LocalRule.leaveP,rfl,rfl,trivial⟩
  | enterS s h => exact ⟨_,_,[],s.map Sum.inr,LocalRule.enterS,rfl,rfl,by simpa [encodeLocal,localAllows] using h⟩
  | enterK s h => exact ⟨_,_,[],s.map Sum.inr,LocalRule.enterK,rfl,rfl,by simpa [encodeLocal,localAllows] using h⟩
  | spend l r =>
    exact ⟨_,_,Sum.inl Phase.K::l.map Sum.inr,r.map Sum.inr,LocalRule.spend,
      by simp [encodeLocal,List.map_append],by simp [encodeLocal,List.map_append,List.append_assoc],by simp [encodeLocal,localAllows]⟩
  | enterL s h => exact ⟨_,_,[],s.map Sum.inr,LocalRule.enterL,rfl,rfl,by simpa [encodeLocal,localAllows] using h⟩
  | erase l r =>
    exact ⟨_,_,Sum.inl Phase.L::l.map Sum.inr,r.map Sum.inr,LocalRule.erase,
      by simp [encodeLocal,List.map_append],by simp [encodeLocal,List.map_append],by simp [encodeLocal,localAllows]⟩
  | finish s h => exact ⟨_,_,[],s.map Sum.inr,LocalRule.finish,rfl,rfl,by simpa [encodeLocal,localAllows] using h⟩

theorem encodeLocal_injective : Function.Injective encodeLocal := by
  rintro ⟨p,s⟩ ⟨q,t⟩ h
  have he := List.cons.inj h
  exact Prod.ext (Sum.inl.inj he.1) ((List.map_injective_iff.mpr (fun _ _ h=>Sum.inr.inj h)) he.2)

theorem source_literal_macro_reach (u : Local) (v : List LocalSym)
    (h : Reach LiteralStep (encodeLocal u) v) :
    ∃ v' : Local,v=encodeLocal v' ∧ Reach LocalStep u v' := by
  induction h with
  | refl => exact ⟨u,rfl,Reach.refl _⟩
  | tail hr hs ih =>
    obtain ⟨b,rfl,hb⟩ := ih
    obtain ⟨c,rfl,hc⟩ := source_literal_to_local b _ hs
    exact ⟨c,rfl,Reach.tail hb hc⟩

theorem source_local_macro_reach {u v : Local} (h : Reach LocalStep u v) :
    Reach LiteralStep (encodeLocal u) (encodeLocal v) := by
  induction h with
  | refl => exact Reach.refl _
  | tail hr hs ih => exact Reach.tail ih (source_local_to_literal hs)

theorem source_literal_decrement_sound (s t : List Token) (hclean : clean s)
    (h : Reach LiteralStep (encodeLocal (.P,s)) (encodeLocal (.H,t))) :
    clean t ∧ cnt t .C+1=cnt s .C ∧ cnt t .other=cnt s .other := by
  obtain ⟨v,hv,hr⟩ := source_literal_macro_reach _ _ h
  have hv' := encodeLocal_injective hv
  subst v
  exact source_decrement_sound s t hclean hr

theorem source_literal_decrement_iff (s : List Token) (hclean : clean s) :
    (∃ t,Reach LiteralStep (encodeLocal (.P,s)) (encodeLocal (.H,t))) ↔ 0<cnt s .C := by
  constructor
  · rintro ⟨t,ht⟩; have h := source_literal_decrement_sound _ _ hclean ht; omega
  · intro h
    obtain ⟨t,ht,_⟩ := source_decrement_complete s hclean h
    exact ⟨t,source_local_macro_reach ht⟩

end Masopust

#print axioms Masopust.source_control_occurrence
#print axioms Masopust.source_token_occurrence
#print axioms Masopust.source_literal_to_local
#print axioms Masopust.source_local_to_literal
#print axioms Masopust.encodeLocal_injective
#print axioms Masopust.source_literal_macro_reach
#print axioms Masopust.source_local_macro_reach
#print axioms Masopust.source_literal_decrement_sound
#print axioms Masopust.source_literal_decrement_iff
