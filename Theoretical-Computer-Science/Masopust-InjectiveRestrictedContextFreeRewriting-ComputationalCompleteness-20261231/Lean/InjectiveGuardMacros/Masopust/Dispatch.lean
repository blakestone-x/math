import Masopust.Embed
namespace Masopust
set_option linter.unusedSectionVars false
variable {Q T : Type}

abbrev letter (a : Core Q) : Sym Q T := Sum.inl (active a)

inductive DispatchProduction (c : Counter) : Nonterminal Q→List (Sym Q T)→Prop
  | guess (q : Q) : DispatchProduction c (active (.H c)) [letter (.E c q)]
  | certify (q : Q) : DispatchProduction c (active (.E c q)) [letter (.F c q)]
  | remove (q : Q) : DispatchProduction c (active (.M c q)) []
  | ret (q : Q) : DispatchProduction c (active (.F c q)) [letter (.Qstate q)]

theorem source_dispatch_rhs_bound (c : Counter) {a : Nonterminal Q} {rhs : List (Sym Q T)}
    (h : DispatchProduction c a rhs) : rhs.length≤1 := by cases h <;> simp

theorem rewrite_single (P : Nonterminal Q→List (Sym Q T)→Prop) (a : Nonterminal Q) (w : List (Sym Q T)) :
    Rewrite P [Sum.inl a] w ↔ P a w ∧ guardAllows (T:=T) a [Sum.inl a] := by
  constructor
  · rintro ⟨b,rhs,l,r,hp,hu,rfl,hg⟩
    have h := List.append_eq_cons_iff.mp hu.symm
    rcases h with ⟨rfl,hh⟩|⟨l',hl,hr⟩
    · obtain ⟨he,rfl⟩ := List.cons.inj hh
      have hab := Sum.inl.inj he
      subst b
      exact ⟨by simpa using hp,hg⟩
    · have hh : 0=l'.length+1+r.length := by simpa using congrArg List.length hr
      omega
  · rintro ⟨hp,hg⟩; exact ⟨a,w,[],[],hp,rfl,by simp,hg⟩

theorem rewrite_pair (P : Nonterminal Q→List (Sym Q T)→Prop) (a b : Nonterminal Q) (w : List (Sym Q T)) :
    Rewrite P [Sum.inl a,Sum.inl b] w ↔
      (∃ rhs,P a rhs ∧ guardAllows (T:=T) a [Sum.inl a,Sum.inl b] ∧ w=rhs++[Sum.inl b]) ∨
      (∃ rhs,P b rhs ∧ guardAllows (T:=T) b [Sum.inl a,Sum.inl b] ∧ w=Sum.inl a::rhs) := by
  constructor
  · rintro ⟨d,rhs,l,r,hp,hu,rfl,hg⟩
    rcases List.append_eq_cons_iff.mp hu.symm with ⟨rfl,hh⟩|⟨l',hl,hr⟩
    · obtain ⟨he,rfl⟩ := List.cons.inj hh
      have hed := Sum.inl.inj he
      subst d
      exact Or.inl ⟨rhs,hp,hg,rfl⟩
    · rcases List.append_eq_cons_iff.mp hr.symm with ⟨rfl,hh⟩|⟨l'',hl',hr'⟩
      · obtain ⟨he,rfl⟩ := List.cons.inj hh
        have hed := Sum.inl.inj he
        subst d
        subst l
        exact Or.inr ⟨rhs,hp,hg,by simp⟩
      · have hh : 0=l''.length+1+r.length := by simpa using congrArg List.length hr'
        omega
  · rintro (⟨rhs,hp,hg,rfl⟩|⟨rhs,hp,hg,rfl⟩)
    · exact ⟨a,rhs,[],[Sum.inl b],hp,rfl,rfl,hg⟩
    · exact ⟨b,rhs,[Sum.inl a],[],hp,rfl,by simp,hg⟩

def dispatchInv (c : Counter) (q : Q) (w : List (Sym Q T)) : Prop :=
  w=[letter (.H c),letter (.M c q)] ∨
  (∃ v,w=[letter (.E c v),letter (.M c q)]) ∨
  w=[letter (.F c q),letter (.M c q)] ∨
  w=[letter (.F c q)] ∨ w=[letter (.Qstate q)]

theorem source_dispatch_invariant_step (c : Counter) (q : Q) {u v : List (Sym Q T)}
    (hi : dispatchInv c q u) (h : Rewrite (DispatchProduction c) u v) : dispatchInv c q v := by
  rcases hi with rfl|⟨w,rfl⟩|rfl|rfl|rfl
  · rcases (rewrite_pair _ _ _ _).mp h with ⟨rhs,hp,hg,rfl⟩|⟨rhs,hp,hg,rfl⟩
    · cases hp with
      | guess w => exact Or.inr (Or.inl ⟨w,rfl⟩)
    · cases hp with
      | remove v => simp [guardAllows,guard] at hg
  · rcases (rewrite_pair _ _ _ _).mp h with ⟨rhs,hp,hg,rfl⟩|⟨rhs,hp,hg,rfl⟩
    · cases hp with
      | certify v =>
        have he : w=q := by simpa [guardAllows,guard] using hg
        subst w
        exact Or.inr (Or.inr (Or.inl rfl))
    · cases hp with
      | remove v => simp [guardAllows,guard] at hg
  · rcases (rewrite_pair _ _ _ _).mp h with ⟨rhs,hp,hg,rfl⟩|⟨rhs,hp,hg,rfl⟩
    · cases hp with
      | ret v => simp [guardAllows,guard] at hg
    · cases hp with
      | remove v => exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · obtain ⟨hp,hg⟩ := (rewrite_single _ _ _).mp h
    cases hp with
    | ret v => exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
  · obtain ⟨hp,hg⟩ := (rewrite_single _ _ _).mp h
    cases hp

theorem source_dispatch_sound (c : Counter) (q w : Q)
    (h : Reach (Rewrite (T:=T) (DispatchProduction c)) [letter (.H c),letter (.M c q)] [letter (.Qstate w)]) :
    w=q := by
  have hi : ∀ v,Reach (Rewrite (T:=T) (DispatchProduction c)) [letter (.H c),letter (.M c q)] v→dispatchInv c q v := by
    intro v hv
    induction hv with
    | refl => exact Or.inl rfl
    | tail h hs ih => exact source_dispatch_invariant_step c q ih hs
  simpa [dispatchInv] using hi _ h

theorem source_dispatch_complete (c : Counter) (q : Q) :
    Reach (Rewrite (T:=T) (DispatchProduction c)) [letter (.H c),letter (.M c q)] [letter (.Qstate q)] := by
  have h1 : Rewrite (T:=T) (DispatchProduction c) [letter (.H c),letter (.M c q)] [letter (.E c q),letter (.M c q)] :=
    (rewrite_pair _ _ _ _).mpr (Or.inl ⟨_,DispatchProduction.guess q,by simp [guardAllows,guard],rfl⟩)
  have h2 : Rewrite (T:=T) (DispatchProduction c) [letter (.E c q),letter (.M c q)] [letter (.F c q),letter (.M c q)] :=
    (rewrite_pair _ _ _ _).mpr (Or.inl ⟨_,DispatchProduction.certify q,by simp [guardAllows,guard],rfl⟩)
  have h3 : Rewrite (T:=T) (DispatchProduction c) [letter (.F c q),letter (.M c q)] [letter (.F c q)] :=
    (rewrite_pair _ _ _ _).mpr (Or.inr ⟨_,DispatchProduction.remove q,by simp [guardAllows,guard],rfl⟩)
  have h4 : Rewrite (T:=T) (DispatchProduction c) [letter (.F c q)] [letter (.Qstate q)] :=
    (rewrite_single _ _ _).mpr ⟨DispatchProduction.ret q,by simp [guardAllows,guard]⟩
  exact Reach.tail (Reach.tail (Reach.tail (Reach.tail (Reach.refl _) h1) h2) h3) h4

theorem source_dispatch_iff (c : Counter) (q w : Q) :
    Reach (Rewrite (T:=T) (DispatchProduction c)) [letter (.H c),letter (.M c q)] [letter (.Qstate w)] ↔ w=q := by
  constructor
  · exact source_dispatch_sound c q w
  · intro he; subst w; exact source_dispatch_complete c q

end Masopust

#print axioms Masopust.source_dispatch_rhs_bound
#print axioms Masopust.rewrite_single
#print axioms Masopust.rewrite_pair
#print axioms Masopust.source_dispatch_invariant_step
#print axioms Masopust.source_dispatch_sound
#print axioms Masopust.source_dispatch_complete
#print axioms Masopust.source_dispatch_iff
