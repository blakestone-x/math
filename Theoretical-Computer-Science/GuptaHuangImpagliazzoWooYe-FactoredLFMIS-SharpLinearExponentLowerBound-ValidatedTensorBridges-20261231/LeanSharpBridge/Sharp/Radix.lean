import Sharp.Validation
import LFMIS.Final
namespace Sharp
variable {b : ℕ}
inductive Mode where
  | equal | increment | decrement
deriving DecidableEq
inductive State where
  | prefix | suffix | failure
deriving DecidableEq
def stepBit : Mode → Mask → Bool
  | .equal, _ => false
  | .increment, a => a.2.1
  | .decrement, a => a.2.2.1
def wrapBit : Mode → Mask → Bool
  | .equal, _ => false
  | .increment, a => a.2.2.2.1
  | .decrement, a => a.2.2.2.2
def transition (mode : Mode) : State → Mask → State
  | .failure, _ => .failure
  | .prefix, β =>
      if β.1 then .prefix else if stepBit mode β then .suffix else .failure
  | .suffix, β => if wrapBit mode β then .suffix else .failure
def accepts : Mode → State → Prop
  | .equal, s => s=.prefix
  | _, s => s=.suffix
def runBlock (mode : Mode) : State → List (Fin b) → List (Fin b) → State
  | s,x::xs,p::ps => runBlock mode (transition mode s (category x p)) xs ps
  | s,_,_ => s
def incrementPattern : List (Fin b) → List (Fin b) → Prop
  | x::xs, p::ps =>
      (x=p ∧ incrementPattern xs ps) ∨
      (x.val=p.val+1 ∧ (∀ a ∈ xs, a.val=0) ∧ (∀ a ∈ ps, a.val+1=b))
  | _, _ => False
def decrementPattern : List (Fin b) → List (Fin b) → Prop
  | x::xs, p::ps =>
      (x=p ∧ decrementPattern xs ps) ∨
      (p.val=x.val+1 ∧ (∀ a ∈ xs, a.val+1=b) ∧ (∀ a ∈ ps, a.val=0))
  | _, _ => False
theorem run_failure (mode : Mode) (xs ps : List (Fin b)) :
    runBlock mode .failure xs ps = .failure := by
  induction xs generalizing ps with
  | nil => rfl
  | cons x xs ih => cases ps <;> simp [runBlock,transition,ih]
theorem run_equal (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    accepts .equal (runBlock .equal .prefix xs ps) ↔ xs=ps := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all [accepts,runBlock]
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      by_cases he : x=p
      · subst p
        simpa [accepts,runBlock,transition,category] using ih ps hl
      · simp [accepts,runBlock,transition,category,he,stepBit,run_failure]
theorem run_suffix_inc (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    runBlock .increment .suffix xs ps = .suffix ↔
      (∀ a ∈ xs, a.val=0) ∧ (∀ a ∈ ps, a.val+1=b) := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all [runBlock]
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      by_cases h : x.val=0 ∧ p.val+1=b
      · simpa [runBlock,transition,wrapBit,category,h,h.1,h.2] using ih ps hl
      · simp [runBlock,transition,wrapBit,category,h,run_failure]
        tauto
theorem run_suffix_dec (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    runBlock .decrement .suffix xs ps = .suffix ↔
      (∀ a ∈ xs, a.val+1=b) ∧ (∀ a ∈ ps, a.val=0) := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all [runBlock]
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      by_cases h : x.val+1=b ∧ p.val=0
      · simpa [runBlock,transition,wrapBit,category,h,h.1,h.2] using ih ps hl
      · simp [runBlock,transition,wrapBit,category,h,run_failure]
        tauto
theorem run_inc (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    accepts .increment (runBlock .increment .prefix xs ps) ↔ incrementPattern xs ps := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all [accepts,runBlock,incrementPattern]
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      by_cases he : x=p
      · subst p
        simpa [accepts,runBlock,transition,category,incrementPattern] using ih ps hl
      · by_cases hstep : x.val=p.val+1
        · simp [runBlock,transition,category,he,stepBit,hstep,accepts,incrementPattern]
          rw [run_suffix_inc xs ps hl]
        · simp [accepts,runBlock,transition,category,he,stepBit,hstep,run_failure,incrementPattern]
theorem run_dec (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    accepts .decrement (runBlock .decrement .prefix xs ps) ↔ decrementPattern xs ps := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all [accepts,runBlock,decrementPattern]
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      by_cases he : x=p
      · subst p
        simpa [accepts,runBlock,transition,category,decrementPattern] using ih ps hl
      · by_cases hstep : p.val=x.val+1
        · simp [runBlock,transition,category,he,stepBit,hstep,accepts,decrementPattern]
          rw [run_suffix_dec xs ps hl]
        · simp [accepts,runBlock,transition,category,he,stepBit,hstep,run_failure,decrementPattern]
theorem increment_rank (hb : 0<b) (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    incrementPattern xs ps ↔ LFMIS.rank xs = LFMIS.rank ps+1 := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all [incrementPattern,LFMIS.rank]
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      have he := LFMIS.path_carry hb [p] ps [x] xs rfl hl.symm
      simp [LFMIS.pathEdge,LFMIS.wrapEdge,List.length_cons,
        hl,LFMIS.rank,List.length_nil,pow_zero,mul_one,add_zero,
        List.cons.injEq] at he
      simp only [incrementPattern,ih ps hl]
      rw [LFMIS.rank_max_iff hb,LFMIS.rank_zero_iff hb] at he
      constructor
      · intro h
        have hh : (p=x ∧ LFMIS.rank xs=LFMIS.rank ps+1) ∨ (x.val=p.val+1 ∧ (∀ a ∈ ps, a.val+1=b) ∧ (∀ a ∈ xs, a.val=0)) := by
          rcases h with ⟨h1,h2⟩ | ⟨h1,h2,h3⟩
          · exact Or.inl ⟨h1.symm,h2⟩
          · exact Or.inr ⟨h1,h3,h2⟩
        have he' := he.2 hh
        simpa [LFMIS.rank,hl] using he'
      · intro h
        have he' := he.1 (by simpa [LFMIS.rank,hl] using h)
        rcases he' with ⟨h1,h2⟩ | ⟨h1,h2,h3⟩
        · exact Or.inl ⟨h1.symm,h2⟩
        · exact Or.inr ⟨h1,h3,h2⟩
theorem decrement_swap (xs ps : List (Fin b)) :
    decrementPattern xs ps ↔ incrementPattern ps xs := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp [decrementPattern,incrementPattern]
  | cons x xs ih =>
    cases ps with
    | nil => simp [decrementPattern,incrementPattern]
    | cons p ps => simp only [decrementPattern,incrementPattern,ih]; tauto
theorem run_inc_exact (hb : 0<b) (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    accepts .increment (runBlock .increment .prefix xs ps) ↔ LFMIS.rank xs=LFMIS.rank ps+1 :=
  (run_inc xs ps hl).trans (increment_rank hb xs ps hl)
theorem run_dec_exact (hb : 0<b) (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    accepts .decrement (runBlock .decrement .prefix xs ps) ↔ LFMIS.rank ps=LFMIS.rank xs+1 :=
  (run_dec xs ps hl).trans ((decrement_swap xs ps).trans (increment_rank hb ps xs hl.symm))
end Sharp

#print axioms Sharp.Mode
#print axioms Sharp.State
#print axioms Sharp.stepBit
#print axioms Sharp.wrapBit
#print axioms Sharp.transition
#print axioms Sharp.accepts
#print axioms Sharp.runBlock
#print axioms Sharp.incrementPattern
#print axioms Sharp.decrementPattern
#print axioms Sharp.run_failure
#print axioms Sharp.run_equal
#print axioms Sharp.run_suffix_inc
#print axioms Sharp.run_suffix_dec
#print axioms Sharp.run_inc
#print axioms Sharp.run_dec
#print axioms Sharp.increment_rank
#print axioms Sharp.decrement_swap
#print axioms Sharp.run_inc_exact
#print axioms Sharp.run_dec_exact
