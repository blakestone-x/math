import QCounter.RealTime
namespace QCounter
set_option linter.constructorNameAsVariable false

def stackStepWord (s : Side) (st : Mode×SignedStack) (l : Sym) : Mode×SignedStack :=
  match readLocal s l with
  | none => st
  | some c => stackStep st c

def stackWordRun (s : Side) : Mode×SignedStack→Word→Mode×SignedStack
| st,[] => st
| st,l::w => stackWordRun s (stackStepWord s st l) w

theorem stackWord_projection (s : Side) (st : Mode×SignedStack) (w : Word) :
    stackWordRun s st w=stackRun st (projection s w) := by
  induction w generalizing st with
  | nil => rfl
  | cons l w ih =>
    cases h : readLocal s l <;> simp [stackWordRun,stackStepWord,projection,h,stackRun,ih]

def stack0Word (st : SignedStack) (w : Word) := w.foldl (fun s l=>stackAdvance s (weight0 l)) st

theorem source_stack0_exact (st : SignedStack) (h : stackValid st) (w : Word) :
    stackValid (stack0Word st w) ∧ stackValue (stack0Word st w)=w.foldl check0 (stackValue st) := by
  induction w generalizing st with
  | nil => exact ⟨h,rfl⟩
  | cons l w ih =>
    have hw : weight0 l=-1 ∨ weight0 l=0 ∨ weight0 l=1 := by cases l <;> simp [weight0]
    obtain ⟨hv,he⟩ := stack_advance_exact st h _ hw
    obtain ⟨hv',he'⟩ := ih _ hv
    refine ⟨hv',?_⟩
    change stackValue (stack0Word (stackAdvance st (weight0 l)) w)=w.foldl check0 (check0 (stackValue st) l)
    rw [he',he,check0]

def stack2Step (st : Bool×Bool×SignedStack) (l : Sym) : Bool×Bool×SignedStack :=
  (st.1 || decide (l=.z2),st.2.1 || decide (l=.z5),stackAdvance st.2.2 (weight2 l))
def stack2Word (st : Bool×Bool×SignedStack) (w : Word) := w.foldl stack2Step st
def decode2 (st : Bool×Bool×SignedStack) : Bool×Bool×ℤ := (st.1,st.2.1,stackValue st.2.2)

theorem stack2Step_exact (st : Bool×Bool×SignedStack) (h : stackValid st.2.2) (l : Sym) :
    stackValid (stack2Step st l).2.2 ∧ decode2 (stack2Step st l)=check2 (decode2 st) l := by
  have hw : weight2 l=-1 ∨ weight2 l=0 ∨ weight2 l=1 := by cases l <;> simp [weight2,weight0]
  obtain ⟨hv,he⟩ := stack_advance_exact st.2.2 h _ hw
  exact ⟨hv,by simp [decode2,stack2Step,check2,he]⟩

theorem source_stack2_exact (st : Bool×Bool×SignedStack) (h : stackValid st.2.2) (w : Word) :
    stackValid (stack2Word st w).2.2 ∧ decode2 (stack2Word st w)=w.foldl check2 (decode2 st) := by
  induction w generalizing st with
  | nil => exact ⟨h,rfl⟩
  | cons l w ih =>
    obtain ⟨hv,he⟩ := stack2Step_exact st h l
    obtain ⟨hv',he'⟩ := ih _ hv
    refine ⟨hv',?_⟩
    change decode2 (stack2Word (stack2Step st l) w)=w.foldl check2 (check2 (decode2 st) l)
    rw [he',he]

def stackReject (b : Branch) (w : Word) : Prop :=
  match b with
  | .A3 => endKind (decodeStack (stackWordRun .A (.pre,stackInitial) w))=.three
  | .B3 => endKind (decodeStack (stackWordRun .B (.pre,stackInitial) w))=.three
  | .D0 => stackValue (stack0Word stackInitial w)=0
  | .D2 => let s := stack2Word (false,false,stackInitial) w
           s.1=true ∧ s.2.1=true ∧ stackValue s.2.2=0

theorem source_stack_branch (b : Branch) (w : Word) :
    stackReject b w ↔ branchReject b w := by
  cases b with
  | A3 =>
    have h := (source_selected_stack .A w).2
    simp only [stackReject,stackWord_projection,branchReject,h]
  | B3 =>
    have h := (source_selected_stack .B w).2
    simp only [stackReject,stackWord_projection,branchReject,h]
  | D0 =>
    have h := (source_stack0_exact stackInitial rfl w).2
    simp only [stackReject,branchReject,h]
    rfl
  | D2 =>
    have h := (source_stack2_exact (false,false,stackInitial) rfl w).2
    change (decode2 (stack2Word (false,false,stackInitial) w)).1=true ∧
      (decode2 (stack2Word (false,false,stackInitial) w)).2.1=true ∧
      (decode2 (stack2Word (false,false,stackInitial) w)).2.2=0 ↔ branchReject .D2 w
    rw [h]
    rfl

theorem source_L1_stack_union (w : Word) : ¬L1 w ↔ ∃ b,stackReject b w := by
  rw [source_four_branches]
  simp only [source_stack_branch]


#print axioms QCounter.stackWord_projection
#print axioms QCounter.source_stack0_exact
#print axioms QCounter.stack2Step_exact
#print axioms QCounter.source_stack2_exact
#print axioms QCounter.source_stack_branch
#print axioms QCounter.source_L1_stack_union

end QCounter
