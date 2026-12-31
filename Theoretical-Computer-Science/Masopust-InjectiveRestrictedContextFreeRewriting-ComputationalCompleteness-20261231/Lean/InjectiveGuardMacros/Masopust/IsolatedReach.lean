import Masopust.Full
namespace Masopust
set_option linter.unusedSectionVars false
variable {Q T : Type}

inductive ReachUntil {α : Type*} (R : α→α→Prop) (stop : α→Prop) : α→α→Prop
  | refl (a) : ReachUntil R stop a a
  | tail {a b c} : ReachUntil R stop a b→¬stop b→R b c→ReachUntil R stop a c

def reserveDone (c : Counter) (w : List (Sym Q T)) : Prop :=
  ∃ t : List Token,filtered reserveKeep w=(encodeLocal (.H,t)).map (liftLocalSym c)

def dispatchDone (w : List (Sym Q T)) : Prop :=
  ∃ q : Q,filtered dispatchKeep w=[letter (.Qstate q)]

theorem source_full_reserve_until (M : Instr Q T→Prop) (halt : Q) (c : Counter)
    (u v : List (Sym Q T)) (s : List Token)
    (hu : filtered reserveKeep u=(encodeLocal (.P,s)).map (liftLocalSym c))
    (h : ReachUntil (Rewrite (FullProduction M halt)) (reserveDone c) u v) :
    Reach (Rewrite (reserveProduction c)) u v ∧
      ∃ t : Local,filtered reserveKeep v=(encodeLocal t).map (liftLocalSym c) ∧
        Reach LocalStep (.P,s) t := by
  induction h with
  | refl => exact ⟨Reach.refl _,⟨_,hu,Reach.refl _⟩⟩
  | tail hr hn hs ih =>
    obtain ⟨hraw,t,ht,hlocal⟩ := ih
    rcases t with ⟨p,ts⟩
    have hp : p≠.H := by intro he; subst p; exact hn ⟨ts,ht⟩
    have hstep := source_full_reserve_isolation M halt _ _ c p ts hp ht hs
    have hfilter := (source_filter_rewrite reserveKeep _ (source_reserve_compatible c) hstep).1
    rw [ht] at hfilter
    obtain ⟨w,hw,hlit⟩ := source_signed_to_literal c _ _ hfilter
    obtain ⟨v',hv',hlocal'⟩ := source_literal_to_local _ _ hlit
    exact ⟨Reach.tail hraw hstep,⟨v',hw.trans (congrArg (List.map (liftLocalSym c)) hv'),Reach.tail hlocal hlocal'⟩⟩

theorem source_full_decrement_sound (M : Instr Q T→Prop) (halt : Q) (c : Counter)
    (u v : List (Sym Q T)) (s t : List Token) (hc : clean s)
    (hu : filtered reserveKeep u=(encodeLocal (.P,s)).map (liftLocalSym c))
    (hv : filtered reserveKeep v=(encodeLocal (.H,t)).map (liftLocalSym c))
    (h : ReachUntil (Rewrite (FullProduction M halt)) (reserveDone c) u v) :
    clean t ∧ cnt t .C+1=cnt s .C ∧ cnt t .other=cnt s .other ∧
      dropped reserveKeep v=dropped reserveKeep u := by
  exact source_padded_signed_decrement_sound c s t u v hc hu hv (source_full_reserve_until M halt c u v s hu h).1

theorem source_full_dispatch_until (M : Instr Q T→Prop) (halt : Q) (c : Counter) (q : Q)
    (u v : List (Sym Q T))
    (hu : filtered dispatchKeep u=[letter (.H c),letter (.M c q)])
    (h : ReachUntil (Rewrite (FullProduction M halt)) dispatchDone u v) :
    Reach (Rewrite (DispatchProduction c)) u v ∧ dispatchInv c q (filtered dispatchKeep v) := by
  induction h with
  | refl => exact ⟨Reach.refl _,Or.inl hu⟩
  | tail hr hn hs ih =>
    obtain ⟨hraw,hi⟩ := ih
    rename_i b v

    have hp : pending c q (filtered dispatchKeep b) := by
      rcases hi with h|h|h|h|h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
      · exact False.elim (hn ⟨q,h⟩)
    have hstep := source_full_dispatch_isolation M halt c q _ _ hp hs
    have hf := (source_filter_rewrite dispatchKeep _ (source_dispatch_compatible c) hstep).1
    exact ⟨Reach.tail hraw hstep,source_dispatch_invariant_step c q hi hf⟩

theorem source_full_dispatch_sound (M : Instr Q T→Prop) (halt : Q) (c : Counter) (q w : Q)
    (u v : List (Sym Q T))
    (hu : filtered dispatchKeep u=[letter (.H c),letter (.M c q)])
    (hv : filtered dispatchKeep v=[letter (.Qstate w)])
    (h : ReachUntil (Rewrite (FullProduction M halt)) dispatchDone u v) :
    w=q ∧ dropped dispatchKeep v=dropped dispatchKeep u :=
  source_padded_dispatch_sound c q w u v hu hv (source_full_dispatch_until M halt c q u v hu h).1

def zeroFrame (c : Counter) (q : Q) (u : List (Sym Q T)) : Prop :=
  (∀ a : Core Q,letter a∈u→a=.Z c∨a=.M c q∨∃ d,a=.C d) ∧ letter (.Z c)∈u

theorem source_zero_isolation (M : Instr Q T→Prop) (halt : Q) (c : Counter) (q : Q)
    (u v : List (Sym Q T)) (hf : zeroFrame c q u)
    (h : Rewrite (FullProduction M halt) u v) : Rewrite (ZeroProduction c) u v := by
  obtain ⟨a,rhs,l,r,hP,hu,hv,hg⟩ := h
  have hm : Sum.inl a∈u := by rw [hu]; simp
  rcases hP with hP|⟨d,hP⟩|⟨d,hP⟩|⟨d,hP⟩
  · cases hP <;> have he := hf.1 _ hm <;> simp at he
  · obtain ⟨x,xs,hx,rfl,rfl⟩ := hP
    cases hx
    · have hp : letter (.P d)∈u := by simpa [guardAllows,guard,localCore] using hg
      have he := hf.1 _ hp
      simp at he
    all_goals
      have he := hf.1 _ hm
      simp [localCore] at he
  · cases hP
    case guess w => have he := hf.1 _ hm; simp at he
    case certify w => have he := hf.1 _ hm; simp at he
    case remove w =>
      have hh : letter (.F d w)∈u := by simpa [guardAllows,guard] using hg
      have he := hf.1 _ hh; simp at he
    case ret w => have he := hf.1 _ hm; simp at he
  · cases hP
    have he := hf.1 _ hm
    simp at he
    subst d
    exact ⟨_,_,l,r,ZeroProduction.test,hu,hv,hg⟩

theorem source_zero_test_iff (M : Instr Q T→Prop) (halt : Q) (c : Counter) (q : Q)
    (u : List (Sym Q T)) (hf : zeroFrame c q u) :
    (∃ v,Rewrite (FullProduction M halt) u v) ↔ letter (.C c)∉u := by
  constructor
  · rintro ⟨v,hv⟩
    obtain ⟨a,rhs,l,r,hP,_,_,hg⟩ := source_zero_isolation M halt c q u v hf hv
    cases hP
    simpa [guardAllows,guard] using hg
  · intro h
    obtain ⟨l,r,hu⟩ := List.mem_iff_append.mp hf.2
    exact ⟨l++[letter (.H c)]++r,⟨_,_,l,r,Or.inr (Or.inr (Or.inr ⟨c,ZeroProduction.test⟩)),hu,rfl,
      by simpa [guardAllows,guard] using h⟩⟩

end Masopust

#print axioms Masopust.source_full_reserve_until
#print axioms Masopust.source_full_decrement_sound
#print axioms Masopust.source_full_dispatch_until
#print axioms Masopust.source_full_dispatch_sound
#print axioms Masopust.source_zero_isolation
#print axioms Masopust.source_zero_test_iff
