import QCounter.Format
namespace QCounter
set_option linter.constructorNameAsVariable false

theorem stepWord_mode_zero (s : Side) (m : Mode) (z z' : ℤ) (l : Sym) (h : z=0 ↔ z'=0) :
    (stepWord s (m,z) l).1=(stepWord s (m,z') l).1 := by
  unfold stepWord
  cases readLocal s l
  · rfl
  · exact step_mode_depends_zero m z z' _ h

theorem stepWord_delta (s : Side) (m : Mode) (z z' : ℤ) (l : Sym) :
    (stepWord s (m,z) l).2-z=(stepWord s (m,z') l).2-z' := by
  unfold stepWord
  cases readLocal s l
  · simp
  · exact step_increment_independent m z z' _

theorem endKind_zero (m : Mode) (z z' : ℤ) (h : z=0 ↔ z'=0) :
    endKind (m,z)=endKind (m,z') := by
  cases m <;> simp [endKind]
  case candidate b => cases b <;> simp [h]

theorem update_phase_zero (next : Side) (ph : Phase) (z z' : ℤ) (l : Input) (h : z=0 ↔ z'=0) :
    (update next (ph,z) l).1=(update next (ph,z') l).1 := by
  cases ph with
  | sink => cases l <;> rfl
  | wait s k => cases l <;> simp [update]; split <;> rfl
  | collect s m dirty done =>
    cases l with
    | base a => simp [update,stepWord_mode_zero s m z z' a h]
    | sep => simp only [update]; rw [endKind_zero m z z' h]; split <;> rfl
    | label l => rfl

theorem update_delta_independent (next : Side) (ph : Phase) (z z' : ℤ) (l : Input) :
    (update next (ph,z) l).2-z=(update next (ph,z') l).2-z' := by
  cases ph with
  | sink => cases l <;> simp [update]
  | wait s k => cases l <;> simp [update]; split <;> simp
  | collect s m dirty done =>
    cases l with
    | base a => exact stepWord_delta s m z z' a
    | sep =>
      simp only [update]
      split <;> split <;> simp
    | label l => simp [update]

-- The signed unary-stack realization uses a distinguished bottom-most
-- occupied symbol, so a pop can update the sign without a second input move.
inductive Sign
| zero | pos | neg
deriving DecidableEq,Fintype,Repr
inductive Token
| first | more
deriving DecidableEq,Fintype,Repr
abbrev SignedStack := Sign×List Token

def stackInitial : SignedStack := (.zero,[])
def stackValid (s : SignedStack) : Prop :=
  match s.1 with
  | .zero => s.2=[]
  | _ => ∃ n : ℕ,s.2=List.replicate n .more++[.first]

def stackValue (s : SignedStack) : ℤ :=
  match s.1 with
  | .zero => 0
  | .pos => (s.2.length : ℤ)
  | .neg => -(s.2.length : ℤ)

def representative (s : Sign) : ℤ := match s with
| .zero => 0
| .pos => 1
| .neg => -1

theorem stack_zero_iff (s : SignedStack) (h : stackValid s) :
    stackValue s=0 ↔ representative s.1=0 := by
  obtain ⟨sg,l⟩ := s
  cases sg with
  | zero => simp [stackValue,representative]
  | pos =>
    obtain ⟨n,rfl⟩ := h
    simp [stackValue,representative]; omega
  | neg =>
    obtain ⟨n,rfl⟩ := h
    simp [stackValue,representative]; omega

def pushPlus (s : SignedStack) : SignedStack :=
  match s with
  | (.zero,_) => (.pos,[.first])
  | (.pos,l) => (.pos,.more::l)
  | (.neg,.first::l) => (.zero,l)
  | (.neg,.more::l) => (.neg,l)
  | (.neg,[]) => (.zero,[])

def pushMinus (s : SignedStack) : SignedStack :=
  match s with
  | (.zero,_) => (.neg,[.first])
  | (.neg,l) => (.neg,.more::l)
  | (.pos,.first::l) => (.zero,l)
  | (.pos,.more::l) => (.pos,l)
  | (.pos,[]) => (.zero,[])

theorem push_plus_correct (s : SignedStack) (h : stackValid s) :
    stackValid (pushPlus s) ∧ stackValue (pushPlus s)=stackValue s+1 := by
  obtain ⟨sg,l⟩ := s
  cases sg with
  | zero => exact ⟨⟨0,rfl⟩,rfl⟩
  | pos =>
    obtain ⟨n,rfl⟩ := h
    refine ⟨⟨n+1,rfl⟩,?_⟩
    simp [pushPlus,stackValue]
  | neg =>
    obtain ⟨n,rfl⟩ := h
    cases n with
    | zero => exact ⟨rfl,by decide⟩
    | succ n =>
      refine ⟨⟨n,rfl⟩,?_⟩
      simp [pushPlus,stackValue,List.replicate_succ]

theorem push_minus_correct (s : SignedStack) (h : stackValid s) :
    stackValid (pushMinus s) ∧ stackValue (pushMinus s)=stackValue s-1 := by
  obtain ⟨sg,l⟩ := s
  cases sg with
  | zero => exact ⟨⟨0,rfl⟩,rfl⟩
  | neg =>
    obtain ⟨n,rfl⟩ := h
    refine ⟨⟨n+1,rfl⟩,?_⟩
    simp [pushMinus,stackValue]
    omega
  | pos =>
    obtain ⟨n,rfl⟩ := h
    cases n with
    | zero => exact ⟨rfl,by decide⟩
    | succ n =>
      refine ⟨⟨n,rfl⟩,?_⟩
      simp [pushMinus,stackValue,List.replicate_succ]

def stackAdvance (s : SignedStack) (a : ℤ) : SignedStack :=
  if a=1 then pushPlus s else if a=-1 then pushMinus s else s

theorem stack_advance_exact (s : SignedStack) (h : stackValid s) (a : ℤ)
    (ha : a=-1 ∨ a=0 ∨ a=1) :
    stackValid (stackAdvance s a) ∧ stackValue (stackAdvance s a)=stackValue s+a := by
  rcases ha with rfl|rfl|rfl
  · simpa [stackAdvance] using push_minus_correct s h
  · simp [stackAdvance,h]
  · simpa [stackAdvance] using push_plus_correct s h

-- The control reads a sign representative only; the stack update is a single
-- push, pop or no change, exactly simulating the signed integer transition.
def stackStep (st : Mode×SignedStack) (l : Local) : Mode×SignedStack :=
  let z := representative st.2.1
  let ns := step (st.1,z) l
  (ns.1,stackAdvance st.2 (ns.2-z))

def decodeStack (st : Mode×SignedStack) : State := (st.1,stackValue st.2)

theorem source_stack_step (st : Mode×SignedStack) (h : stackValid st.2) (l : Local) :
    stackValid (stackStep st l).2 ∧ decodeStack (stackStep st l)=step (decodeStack st) l := by
  let z := representative st.2.1
  let ns := step (st.1,z) l
  have hd := step_single_increment (st.1,z) l
  obtain ⟨hv,he⟩ := stack_advance_exact st.2 h (ns.2-z) hd
  refine ⟨hv,?_⟩
  apply Prod.ext
  · exact step_mode_depends_zero st.1 z (stackValue st.2) l (stack_zero_iff st.2 h).symm
  · change stackValue (stackAdvance st.2 (ns.2-z))=(step (st.1,stackValue st.2) l).2
    rw [he]
    have hh := step_increment_independent st.1 z (stackValue st.2) l
    change ns.2-z=(step (st.1,stackValue st.2) l).2-stackValue st.2 at hh
    omega

def stackRun : Mode×SignedStack→List Local→Mode×SignedStack
| st,[]=>st
| st,l::w=>stackRun (stackStep st l) w

theorem source_stack_run (st : Mode×SignedStack) (h : stackValid st.2) (w : List Local) :
    stackValid (stackRun st w).2 ∧ decodeStack (stackRun st w)=run (decodeStack st) w := by
  induction w generalizing st with
  | nil => exact ⟨h,rfl⟩
  | cons l w ih =>
    obtain ⟨hv,he⟩ := source_stack_step st h l
    obtain ⟨hv',he'⟩ := ih _ hv
    exact ⟨hv',by rw [stackRun,he',he,run]⟩

theorem source_selected_stack (s : Side) (w : Word) :
    let st := stackRun (.pre,stackInitial) (projection s w)
    stackValid st.2 ∧ endKind (decodeStack st)=computeType s w := by
  obtain ⟨hv,he⟩ := source_stack_run (.pre,stackInitial) rfl (projection s w)
  refine ⟨hv,?_⟩
  rw [he,computeType,runWord_projection]
  rfl


#print axioms QCounter.stepWord_mode_zero
#print axioms QCounter.stepWord_delta
#print axioms QCounter.endKind_zero
#print axioms QCounter.update_phase_zero
#print axioms QCounter.update_delta_independent
#print axioms QCounter.stack_zero_iff
#print axioms QCounter.push_plus_correct
#print axioms QCounter.push_minus_correct
#print axioms QCounter.stack_advance_exact
#print axioms QCounter.source_stack_step
#print axioms QCounter.source_stack_run
#print axioms QCounter.source_selected_stack

end QCounter
