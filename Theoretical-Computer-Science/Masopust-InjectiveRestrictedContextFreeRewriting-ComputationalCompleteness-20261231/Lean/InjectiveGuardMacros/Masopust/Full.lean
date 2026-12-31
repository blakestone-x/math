import Masopust.Filter
namespace Masopust
set_option linter.unusedSectionVars false
variable {Q T : Type}

inductive Instr (Q T : Type) where
  | jump (q v : Q)
  | emit (q : Q) (a : T) (v : Q)
  | inc (q : Q) (c : Counter) (v : Q)
  | dec (q : Q) (c : Counter) (v : Q)
  | zero (q : Q) (c : Counter) (v : Q)

inductive OrdinaryProduction (M : Instr Q T→Prop) (halt : Q) : Nonterminal Q→List (Sym Q T)→Prop
  | jump (q v) (h : M (.jump q v)) : OrdinaryProduction M halt (active (.Qstate q)) [letter (.Qstate v)]
  | emit (q a v) (h : M (.emit q a v)) : OrdinaryProduction M halt (active (.Qstate q)) [Sum.inr a,letter (.Qstate v)]
  | inc (q c v) (h : M (.inc q c v)) : OrdinaryProduction M halt (active (.Qstate q)) [letter (.Qstate v),letter (.C c)]
  | dec (q c v) (h : M (.dec q c v)) : OrdinaryProduction M halt (active (.Qstate q)) [letter (.P c),letter (.M c v)]
  | zero (q c v) (h : M (.zero q c v)) : OrdinaryProduction M halt (active (.Qstate q)) [letter (.Z c),letter (.M c v)]
  | stop : OrdinaryProduction M halt (active (.Qstate halt)) []

inductive ZeroProduction (c : Counter) : Nonterminal Q→List (Sym Q T)→Prop
  | test : ZeroProduction c (active (.Z c)) [letter (.H c)]

def FullProduction (M : Instr Q T→Prop) (halt : Q) (a : Nonterminal Q) (rhs : List (Sym Q T)) : Prop :=
  OrdinaryProduction M halt a rhs ∨ (∃ c,reserveProduction c a rhs) ∨
    (∃ c,DispatchProduction c a rhs) ∨ (∃ c,ZeroProduction c a rhs)

theorem source_full_rhs_bound (M : Instr Q T→Prop) (halt : Q) {a : Nonterminal Q} {rhs : List (Sym Q T)}
    (h : FullProduction M halt a rhs) : rhs.length≤2 := by
  rcases h with h|⟨c,h⟩|⟨c,h⟩|⟨c,h⟩
  · cases h <;> simp
  · exact (source_reserve_rhs_bound _ _ _ h).trans (by decide)
  · exact (source_dispatch_rhs_bound c h).trans (by decide)
  · cases h; simp

theorem active_mem_filtered (u : List (Sym Q T)) (c : Counter) (p : Phase) (s : List Token) (a : Core Q)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c))
    (ha : reserveKeep (letter (T:=T) a)=true) :
    letter a∈u ↔ ∃ x∈encodeLocal (p,s),localCore c x=a := by
  have h : letter a∈filtered reserveKeep u ↔ letter a∈u := by simp [filtered,ha]
  rw [←h,hu,List.mem_map]
  constructor
  · rintro ⟨x,hx,he⟩; exact ⟨x,hx,Sum.inl.inj (Sum.inl.inj he)⟩
  · rintro ⟨x,hx,rfl⟩; exact ⟨x,hx,rfl⟩

theorem reserve_no_Q (u : List (Sym Q T)) (c : Counter) (p : Phase) (s : List Token) (q : Q)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c)) :
    letter (.Qstate q)∉u := by
  rw [active_mem_filtered u c p s _ hu rfl]
  rintro ⟨x,hx,he⟩
  cases x <;> rename_i x <;> cases x <;> simp [localCore] at he

theorem reserve_no_Z (u : List (Sym Q T)) (c d : Counter) (p : Phase) (s : List Token)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c)) :
    letter (.Z d)∉u := by
  rw [active_mem_filtered u c p s _ hu rfl]
  rintro ⟨x,hx,he⟩
  cases x <;> rename_i x <;> cases x <;> simp [localCore] at he

theorem reserve_no_E (u : List (Sym Q T)) (c d : Counter) (p : Phase) (s : List Token) (q : Q)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c)) :
    letter (.E d q)∉u := by
  rw [active_mem_filtered u c p s _ hu rfl]
  rintro ⟨x,hx,he⟩
  cases x <;> rename_i x <;> cases x <;> simp [localCore] at he

theorem reserve_no_F (u : List (Sym Q T)) (c d : Counter) (p : Phase) (s : List Token) (q : Q)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c)) :
    letter (.F d q)∉u := by
  rw [active_mem_filtered u c p s _ hu rfl]
  rintro ⟨x,hx,he⟩
  cases x <;> rename_i x <;> cases x <;> simp [localCore] at he

theorem reserve_H_mem (u : List (Sym Q T)) (c d : Counter) (p : Phase) (s : List Token)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c)) :
    letter (.H d)∈u ↔ p=.H ∧ c=d := by
  rw [active_mem_filtered u c p s _ hu rfl]
  constructor
  · rintro ⟨x,hx,he⟩
    cases x with
    | inl ph =>
      cases ph <;> simp [localCore] at he
      have hp : p=.H := by simpa [encodeLocal,eq_comm] using hx
      exact ⟨hp,he⟩
    | inr t => cases t <;> simp [localCore] at he
  · rintro ⟨rfl,rfl⟩; exact ⟨Sum.inl Phase.H,by simp [encodeLocal],rfl⟩

theorem reserve_other_disabled (u : List (Sym Q T)) (c d : Counter) (p : Phase) (s : List Token)
    (hcd : c≠d) (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c))
    (a : Nonterminal Q) (rhs : List (Sym Q T)) (h : reserveProduction d a rhs)
    (hm : Sum.inl a∈u) (hg : guardAllows a u) : False := by
  obtain ⟨x,xs,hx,rfl,rfl⟩ := h
  have no (y : LocalSym) (hy : y≠Sum.inr Token.C) (hy' : y≠Sum.inr Token.other) :
      letter (localCore (Q:=Q) d y)∉u := by
    cases c <;> cases d <;> try contradiction
    all_goals
      rw [active_mem_filtered u _ p s _ hu (by cases y <;> rename_i y <;> cases y <;> rfl)]
      rintro ⟨a,ha,he⟩
      cases y <;> cases a <;> rename_i y a <;> cases y <;> cases a <;> simp_all [localCore]
  cases hx with
  | candidate =>
    exact no (.inl .P) (by simp) (by simp) (by simpa [localCore,guardAllows,guard] using hg)
  | restore => exact no (.inr .A) (by simp) (by simp) hm
  | reserve => exact no (.inr .A) (by simp) (by simp) hm
  | leaveP => exact no (.inl .P) (by simp) (by simp) hm
  | enterS => exact no (.inl .R) (by simp) (by simp) hm
  | enterK => exact no (.inl .S) (by simp) (by simp) hm
  | spend => exact no (.inr .B) (by simp) (by simp) hm
  | enterL => exact no (.inl .K) (by simp) (by simp) hm
  | erase => exact no (.inr .D) (by simp) (by simp) hm
  | finish => exact no (.inl .L) (by simp) (by simp) hm

theorem source_full_reserve_isolation (M : Instr Q T→Prop) (halt : Q) (u v : List (Sym Q T))
    (c : Counter) (p : Phase) (s : List Token) (hp : p≠.H)
    (hu : filtered reserveKeep u=(encodeLocal (p,s)).map (liftLocalSym c))
    (h : Rewrite (FullProduction M halt) u v) : Rewrite (reserveProduction c) u v := by
  obtain ⟨a,rhs,l,r,hP,he,hv,hg⟩ := h
  have hm : Sum.inl a∈u := by rw [he]; simp
  rcases hP with hP|⟨d,hP⟩|⟨d,hP⟩|⟨d,hP⟩
  · cases hP <;> exact False.elim (reserve_no_Q _ _ _ _ _ hu hm)
  · by_cases hc : d=c
    · subst d; exact ⟨a,rhs,l,r,hP,he,hv,hg⟩
    · exact False.elim (reserve_other_disabled _ _ _ _ _ (Ne.symm hc) hu _ _ hP hm hg)
  · cases hP with
    | guess q => exact False.elim (hp ((reserve_H_mem _ _ _ _ _ hu).mp hm).1)
    | certify q => exact False.elim (reserve_no_E _ _ _ _ _ _ hu hm)
    | remove q => exact False.elim (reserve_no_F _ _ _ _ _ _ hu (by simpa [guardAllows,guard] using hg))
    | ret q => exact False.elim (reserve_no_F _ _ _ _ _ _ hu hm)
  · cases hP
    exact False.elim (reserve_no_Z _ _ _ _ _ hu hm)

end Masopust

namespace Masopust
variable {Q T : Type}
set_option linter.unusedSectionVars false

def pending (c : Counter) (q : Q) (w : List (Sym Q T)) : Prop :=
  w=[letter (.H c),letter (.M c q)] ∨
  (∃ v,w=[letter (.E c v),letter (.M c q)]) ∨
  w=[letter (.F c q),letter (.M c q)] ∨
  w=[letter (.F c q)]

theorem dispatch_pending_mem (c : Counter) (q : Q) (u : List (Sym Q T)) (a : Core Q)
    (hi : pending c q (filtered dispatchKeep u))
    (hkeep : dispatchKeep (letter (T:=T) a)=true) (hm : letter a∈u) :
    a=.H c ∨ (∃ v,a=.E c v) ∨ a=.F c q ∨ a=.M c q := by
  have hmem : letter a∈filtered dispatchKeep u := List.mem_filter.mpr ⟨hm,hkeep⟩
  rcases hi with h|⟨v,h⟩|h|h
  · rw [h] at hmem
    simp only [List.mem_cons,List.not_mem_nil,or_false,Sum.inl.injEq] at hmem
    exact hmem.elim Or.inl (fun h=>Or.inr (Or.inr (Or.inr h)))
  · rw [h] at hmem
    simp only [List.mem_cons,List.not_mem_nil,or_false,Sum.inl.injEq] at hmem
    exact hmem.elim (fun h=>Or.inr (Or.inl ⟨v,h⟩)) (fun h=>Or.inr (Or.inr (Or.inr h)))
  · rw [h] at hmem
    simp only [List.mem_cons,List.not_mem_nil,or_false,Sum.inl.injEq] at hmem
    exact hmem.elim (fun h=>Or.inr (Or.inr (Or.inl h))) (fun h=>Or.inr (Or.inr (Or.inr h)))
  · rw [h] at hmem
    simp only [List.mem_cons,List.not_mem_nil,or_false,Sum.inl.injEq] at hmem
    exact Or.inr (Or.inr (Or.inl hmem))

theorem source_full_dispatch_isolation (M : Instr Q T→Prop) (halt : Q) (c : Counter) (q : Q)
    (u v : List (Sym Q T)) (hi : pending c q (filtered dispatchKeep u))
    (h : Rewrite (FullProduction M halt) u v) : Rewrite (DispatchProduction c) u v := by
  obtain ⟨a,rhs,l,r,hP,hu,hv,hg⟩ := h
  have hm : Sum.inl a∈u := by rw [hu]; simp
  rcases hP with hP|⟨d,hP⟩|⟨d,hP⟩|⟨d,hP⟩
  · cases hP <;> have he := dispatch_pending_mem c q u _ hi rfl hm <;> simp at he
  · obtain ⟨x,xs,hx,rfl,rfl⟩ := hP
    cases hx
    · have hp : letter (.P d)∈u := by simpa [guardAllows,guard,localCore] using hg
      have he := dispatch_pending_mem c q u _ hi rfl hp
      simp at he
    all_goals
      have he := dispatch_pending_mem c q u _ hi rfl hm
      simp [localCore] at he
  · have hd : d=c := by
      cases hP <;> have he := dispatch_pending_mem c q u _ hi rfl hm <;> simp at he <;> aesop
    subst d
    exact ⟨a,rhs,l,r,hP,hu,hv,hg⟩
  · cases hP
    have he := dispatch_pending_mem c q u _ hi rfl hm
    simp at he

end Masopust

#print axioms Masopust.source_full_rhs_bound
#print axioms Masopust.active_mem_filtered
#print axioms Masopust.reserve_no_Q
#print axioms Masopust.reserve_no_Z
#print axioms Masopust.reserve_no_E
#print axioms Masopust.reserve_no_F
#print axioms Masopust.reserve_H_mem
#print axioms Masopust.reserve_other_disabled
#print axioms Masopust.source_full_reserve_isolation
#print axioms Masopust.dispatch_pending_mem
#print axioms Masopust.source_full_dispatch_isolation
