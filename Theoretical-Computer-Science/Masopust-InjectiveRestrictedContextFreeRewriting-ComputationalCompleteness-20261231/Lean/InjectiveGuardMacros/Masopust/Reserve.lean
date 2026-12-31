import Masopust.Guard
namespace Masopust
set_option linter.unusedSectionVars false
inductive Phase where | P | R | S | K | L | H deriving DecidableEq
inductive Token where | C | A | B | D | other deriving DecidableEq
abbrev Local := Phase × List Token

inductive LocalStep : Local→Local→Prop
  | candidate (l r) : LocalStep (.P,l++Token.C::r) (.P,l++Token.A::r)
  | restore (p l r) (h : Token.B∉l++Token.A::r) :
      LocalStep (p,l++Token.A::r) (p,l++Token.C::r)
  | reserve (p l r) (h : Token.B∉l++Token.A::r) :
      LocalStep (p,l++Token.A::r) (p,l++Token.B::r)
  | leaveP (s) : LocalStep (.P,s) (.R,s)
  | enterS (s) (h : Token.B∈s) : LocalStep (.R,s) (.S,s)
  | enterK (s) (h : Token.A∉s) : LocalStep (.S,s) (.K,s)
  | spend (l r) : LocalStep (.K,l++Token.B::r) (.K,l++Token.D::r)
  | enterL (s) (h : Token.D∈s) : LocalStep (.K,s) (.L,s)
  | erase (l r) : LocalStep (.L,l++Token.D::r) (.L,l++r)
  | finish (s) (h : Token.D∉s) : LocalStep (.L,s) (.H,s)

inductive Reach {α : Type*} (R : α→α→Prop) : α→α→Prop
  | refl (a) : Reach R a a
  | tail {a b c} : Reach R a b→R b c→Reach R a c

theorem reach_trans {α : Type*} {R : α→α→Prop} {a b c : α}
    (h1 : Reach R a b) (h2 : Reach R b c) : Reach R a c := by
  induction h2 with
  | refl => exact h1
  | tail h hs ih => exact Reach.tail ih hs

def cnt (s : List Token) (a : Token) := s.count a
def clean (s : List Token) : Prop := cnt s .A=0 ∧ cnt s .B=0 ∧ cnt s .D=0
def inv (n o : ℕ) (u : Local) : Prop :=
  cnt u.2 .other=o ∧
  match u.1 with
  | .P | .R => cnt u.2 .D=0 ∧ cnt u.2 .B≤1 ∧ cnt u.2 .C+cnt u.2 .A+cnt u.2 .B=n
  | .S => cnt u.2 .D=0 ∧ cnt u.2 .B=1 ∧ cnt u.2 .C+cnt u.2 .A+cnt u.2 .B=n
  | .K => cnt u.2 .A=0 ∧ cnt u.2 .B+cnt u.2 .D=1 ∧ cnt u.2 .C+1=n
  | .L => cnt u.2 .A=0 ∧ cnt u.2 .B=0 ∧ cnt u.2 .D≤1 ∧ cnt u.2 .C+1=n
  | .H => clean u.2 ∧ cnt u.2 .C+1=n

theorem source_reservation_invariant_step (n o : ℕ) {u v : Local} (h : LocalStep u v)
    (hi : inv n o u) : inv n o v := by
  cases h with
  | candidate l r =>
    simp [inv,cnt,List.count_append] at hi ⊢
    omega
  | restore p l r h =>
    have hb := List.count_eq_zero.mpr h
    cases p <;> simp [inv,cnt,clean,List.count_append] at hi hb ⊢ <;> omega
  | reserve p l r h =>
    have hb := List.count_eq_zero.mpr h
    cases p <;> simp [inv,cnt,clean,List.count_append] at hi hb ⊢ <;> omega
  | leaveP s => exact hi
  | enterS s h =>
    have hp := List.count_pos_iff.mpr h
    simp only [inv,cnt] at hi ⊢
    omega
  | enterK s h =>
    have hp := List.count_eq_zero.mpr h
    simp only [inv,cnt] at hi ⊢
    omega
  | spend l r =>
    simp [inv,cnt,List.count_append] at hi ⊢
    omega
  | enterL s h =>
    have hp := List.count_pos_iff.mpr h
    simp only [inv,cnt] at hi ⊢
    omega
  | erase l r =>
    simp [inv,cnt,List.count_append] at hi ⊢
    omega
  | finish s h =>
    have hp := List.count_eq_zero.mpr h
    simp only [inv,clean,cnt] at hi ⊢
    omega

theorem source_reservation_invariant (u v : Local) (n o : ℕ)
    (h : Reach LocalStep u v) (hi : inv n o u) : inv n o v := by
  induction h with
  | refl => exact hi
  | tail hr hs ih => exact source_reservation_invariant_step _ _ hs ih

theorem source_decrement_sound (s t : List Token) (hclean : clean s)
    (h : Reach LocalStep (.P,s) (.H,t)) :
    clean t ∧ cnt t .C+1=cnt s .C ∧ cnt t .other=cnt s .other := by
  have hi : inv (cnt s .C) (cnt s .other) (.P,s) := by
    obtain ⟨ha,hb,hd⟩ := hclean
    simp [inv,ha,hb,hd]
  have hf := source_reservation_invariant _ _ _ _ h hi
  exact ⟨hf.2.1,hf.2.2,hf.1⟩

theorem source_decrement_complete (s : List Token) (hclean : clean s) (hp : 0<cnt s .C) :
    ∃ t,Reach LocalStep (.P,s) (.H,t) ∧ clean t ∧ cnt t .C+1=cnt s .C ∧ cnt t .other=cnt s .other := by
  obtain ⟨l,r,rfl⟩ := List.mem_iff_append.mp (List.count_pos_iff.mp hp)
  obtain ⟨ha,hb,hd⟩ := hclean
  have ha' : Token.A∉l++r := by
    apply List.count_eq_zero.mp
    simp [cnt,List.count_append] at ha ⊢
    omega
  have hb' : Token.B∉l++r := by
    apply List.count_eq_zero.mp
    simp [cnt,List.count_append] at hb ⊢
    omega
  have hd' : Token.D∉l++r := by
    apply List.count_eq_zero.mp
    simp [cnt,List.count_append] at hd ⊢
    omega
  have h0 : Token.B∉l++Token.A::r := by simp at hb' ⊢; exact hb'
  have h1 : Token.A∉l++Token.B::r := by simp at ha' ⊢; exact ha'
  have h2 : Token.B∈l++Token.B::r := by simp
  have h3 : Token.D∈l++Token.D::r := by simp
  have h : Reach LocalStep (.P,l++Token.C::r) (.H,l++r) :=
    Reach.tail (Reach.tail (Reach.tail (Reach.tail (Reach.tail (Reach.tail (Reach.tail (Reach.tail
      (Reach.tail (Reach.refl _) (LocalStep.candidate l r)) (LocalStep.reserve .P l r h0))
      (LocalStep.leaveP _)) (LocalStep.enterS _ h2)) (LocalStep.enterK _ h1))
      (LocalStep.spend l r)) (LocalStep.enterL _ h3)) (LocalStep.erase l r)) (LocalStep.finish _ hd')
  exact ⟨_,h,source_decrement_sound _ _ ⟨ha,hb,hd⟩ h⟩

theorem source_decrement_iff (s : List Token) (hclean : clean s) :
    (∃ t,Reach LocalStep (.P,s) (.H,t)) ↔ 0<cnt s .C := by
  constructor
  · rintro ⟨t,ht⟩
    have h := source_decrement_sound _ _ hclean ht
    omega
  · intro h; obtain ⟨t,ht,_⟩ := source_decrement_complete s hclean h; exact ⟨t,ht⟩

end Masopust

#print axioms Masopust.reach_trans
#print axioms Masopust.source_reservation_invariant_step
#print axioms Masopust.source_reservation_invariant
#print axioms Masopust.source_decrement_sound
#print axioms Masopust.source_decrement_complete
#print axioms Masopust.source_decrement_iff
