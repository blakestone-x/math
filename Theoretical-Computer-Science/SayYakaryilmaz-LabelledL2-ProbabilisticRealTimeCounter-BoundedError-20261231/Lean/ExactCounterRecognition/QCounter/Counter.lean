import QCounter.Words
namespace QCounter
attribute [local instance] Classical.propDecidable
set_option linter.unusedSimpArgs false
inductive Mode
| pre | one | candidate (seen : Bool) | bad
deriving DecidableEq, Fintype, Repr

abbrev State := Mode×ℤ
def initial : State := (.pre,0)

def step (s : State) (l : Local) : State :=
  match s.1,l with
  | .pre,.plus => (.pre,s.2+1)
  | .pre,.minus => (.pre,s.2-1)
  | .pre,.mark => (if s.2=0 then .one else .candidate false,s.2)
  | .one,.tail => (.one,s.2)
  | .candidate _,.tail => (.candidate true,s.2-1)
  | _,_ => (.bad,s.2)

def run : State→List Local→State
| s,[] => s
| s,l::w => run (step s l) w

def endKind (s : State) : Kind :=
  match s.1 with
  | .one => .one
  | .candidate true => if s.2=0 then .two else .three
  | _ => .three

theorem step_single_increment (s : State) (l : Local) :
    (step s l).2-s.2=-1 ∨ (step s l).2-s.2=0 ∨ (step s l).2-s.2=1 := by
  obtain ⟨m,z⟩ := s
  cases m <;> cases l <;> simp [step]

theorem step_mode_depends_zero (m : Mode) (z z' : ℤ) (l : Local) (h : z=0 ↔ z'=0) :
    (step (m,z) l).1=(step (m,z') l).1 := by
  cases m <;> cases l <;> simp [step,h]

theorem step_increment_independent (m : Mode) (z z' : ℤ) (l : Local) :
    (step (m,z) l).2-z=(step (m,z') l).2-z' := by
  cases m <;> cases l <;> simp [step]

theorem run_append (s : State) (w v : List Local) : run s (w++v)=run (run s w) v := by
  induction w generalizing s with
  | nil => rfl
  | cons l w ih => exact ih (step s l)

theorem run_bad (z : ℤ) (w : List Local) : run (.bad,z) w=(.bad,z) := by
  induction w with
  | nil => rfl
  | cons l w ih => cases l <;> exact ih


@[simp] theorem tailWord_nil : tailWord [] := by simp [tailWord]
@[simp] theorem tailWord_cons (l : Local) (w : List Local) :
    tailWord (l::w) ↔ l=.tail ∧ tailWord w := by simp [tailWord]

theorem run_one_tail (z : ℤ) (w : List Local) :
    (tailWord w → run (.one,z) w=(.one,z)) ∧
    (¬tailWord w → (run (.one,z) w).1=.bad) := by
  induction w with
  | nil => simp [run]
  | cons l w ih =>
    cases l <;> simp [run,step,run_bad] at ih ⊢
    exact ih

theorem run_candidate_tail (z : ℤ) (seen : Bool) (w : List Local) :
    (tailWord w → run (.candidate seen,z) w=(.candidate (seen || !w.isEmpty),z-(tails w:ℤ))) ∧
    (¬tailWord w → (run (.candidate seen,z) w).1=.bad) := by
  induction w generalizing z seen with
  | nil => simp [run,tails]
  | cons l w ih =>
    cases l <;> simp [run,step,run_bad,tails]
    constructor
    · intro ht
      have h := (ih (z-1) true).1 ht
      simp at h
      rw [h]
      congr 1
      unfold tails
      omega
    · exact (ih (z-1) true).2

theorem valid_plus_cons (w : List Local) : Valid (.plus::w) ↔ Valid w := by
  constructor
  · rintro ⟨x,y,hx,hy,he⟩
    cases x with
    | nil => simp at he
    | cons l x =>
      simp only [List.cons_append,List.cons.injEq] at he
      exact ⟨x,y,fun a ha=>hx a (by simp [ha]),hy,he.2⟩
  · rintro ⟨x,y,hx,hy,rfl⟩
    exact ⟨.plus::x,y,by intro l hl; rcases List.mem_cons.mp hl with rfl|hl; exact Or.inl rfl; exact hx _ hl,hy,rfl⟩

theorem valid_minus_cons (w : List Local) : Valid (.minus::w) ↔ Valid w := by
  constructor
  · rintro ⟨x,y,hx,hy,he⟩
    cases x with
    | nil => simp at he
    | cons l x =>
      simp only [List.cons_append,List.cons.injEq] at he
      exact ⟨x,y,fun a ha=>hx a (by simp [ha]),hy,he.2⟩
  · rintro ⟨x,y,hx,hy,rfl⟩
    exact ⟨.minus::x,y,by intro l hl; rcases List.mem_cons.mp hl with rfl|hl; exact Or.inr rfl; exact hx _ hl,hy,rfl⟩

theorem valid_mark_cons (w : List Local) : Valid (.mark::w) ↔ tailWord w := by
  constructor
  · rintro ⟨x,y,hx,hy,he⟩
    cases x with
    | nil =>
      have h : w=y := by simpa using he
      exact h.symm ▸ hy
    | cons l x =>
      have hl := hx l (by simp)
      simp only [List.cons_append,List.cons.injEq] at he
      rw [←he.1] at hl
      cases hl <;> contradiction
  · intro h; exact ⟨[],w,by simp [preWord],h,rfl⟩

theorem invalid_tail_cons (w : List Local) : ¬Valid (.tail::w) := by
  rintro ⟨x,y,hx,hy,he⟩
  cases x with
  | nil => simp at he
  | cons l x =>
    have hl := hx l (by simp)
    simp only [List.cons_append,List.cons.injEq] at he
    rw [←he.1] at hl
    cases hl <;> contradiction

theorem tail_counts (w : List Local) (h : tailWord w) : delta w=0 ∧ tails w=w.length := by
  induction w with
  | nil => simp [delta,tails]
  | cons l w ih =>
    have he := h l (by simp)
    subst l
    obtain ⟨h1,h2⟩ := ih (fun l hl=>h l (by simp [hl]))
    simp [delta,tails] at h1 h2 ⊢
    omega

theorem source_pre_classification (z : ℤ) (w : List Local) :
    (endKind (run (.pre,z) w)=.one ↔ Valid w ∧ z+delta w=0) ∧
    (endKind (run (.pre,z) w)=.two ↔ Valid w ∧ 0<tails w ∧ z+delta w=tails w) := by
  classical
  induction w generalizing z with
  | nil => simp [run,endKind,Valid]
  | cons l w ih =>
    cases l with
    | plus =>
      simp only [run,step,ih,valid_plus_cons,delta,tails]
      simp
      omega
    | minus =>
      simp only [run,step,ih,valid_minus_cons,delta,tails]
      simp
      omega
    | mark =>
      have hdelta : delta (.mark::w)=delta w := by simp [delta]
      have htail : tails (.mark::w)=tails w := by simp [tails]
      rw [hdelta,htail,valid_mark_cons]
      change (endKind (run ((if z=0 then Mode.one else Mode.candidate false),z) w)=.one ↔ _) ∧
        (endKind (run ((if z=0 then Mode.one else Mode.candidate false),z) w)=.two ↔ _)
      by_cases ht : tailWord w
      · obtain ⟨hz,he⟩ := tail_counts w ht
        by_cases h0 : z=0
        · subst z
          rw [if_pos rfl,(run_one_tail 0 w).1 ht]
          simp [endKind,ht,hz]
          omega
        · rw [if_neg h0,(run_candidate_tail z false w).1 ht]
          by_cases hw : w=[]
          · subst w; simp [endKind,h0,delta,tails]
          · cases w with
            | nil => contradiction
            | cons l w =>
              simp only [List.isEmpty_cons,Bool.not_false,Bool.false_or,endKind,if_pos ht,hz,add_zero,ht,true_and]
              have hp : 0<tails (l::w) := by rw [he,List.length_cons]; omega
              simp [h0,hp,sub_eq_zero]
              split <;> simp
      · by_cases h0 : z=0
        · rw [if_pos h0]
          have hr := (run_one_tail z w).2 ht
          simp [endKind,hr,ht]
        · rw [if_neg h0]
          have hr := (run_candidate_tail z false w).2 ht
          simp [endKind,hr,ht]
    | tail => simp [run,step,run_bad,endKind,invalid_tail_cons]

theorem success_zero_pre (z : ℤ) (w : List Local) (h : endKind (run (.pre,z) w)≠.three) :
    (run (.pre,z) w).2=0 := by
  induction w generalizing z with
  | nil => simp [run,endKind] at h
  | cons l w ih =>
    cases l with
    | plus => exact ih _ h
    | minus => exact ih _ h
    | tail => simp [run,step,run_bad,endKind] at h
    | mark =>
      change endKind (run ((if z=0 then Mode.one else Mode.candidate false),z) w)≠.three at h
      change (run ((if z=0 then Mode.one else Mode.candidate false),z) w).2=0
      by_cases h0 : z=0
      · rw [if_pos h0]
        by_cases ht : tailWord w
        · rw [(run_one_tail z w).1 ht,h0]
        · have hr := (run_one_tail z w).2 ht
          rw [if_pos h0] at h
          simp [endKind,hr] at h
      · rw [if_neg h0] at h ⊢
        by_cases ht : tailWord w
        · have hr := (run_candidate_tail z false w).1 ht
          rw [hr] at h ⊢
          by_cases he : w=[]
          · simp [he,endKind] at h
          · cases w with
            | nil => contradiction
            | cons l w => simpa [endKind] using h
        · have hr := (run_candidate_tail z false w).2 ht
          simp [endKind,hr] at h

theorem source_success_zero (w : List Local) (h : endKind (run initial w)≠.three) :
    (run initial w).2=0 := success_zero_pre 0 w h

def stepWord (s : Side) (st : State) (l : Sym) : State :=
  match readLocal s l with | none=>st | some c=>step st c
def runWord (s : Side) : State→Word→State
| st,[]=>st
| st,l::w=>runWord s (stepWord s st l) w

theorem runWord_projection (s : Side) (st : State) (w : Word) :
    runWord s st w=run st (projection s w) := by
  induction w generalizing st with
  | nil => rfl
  | cons l w ih =>
    cases h : readLocal s l <;> simp [runWord,stepWord,projection,h,run,ih]

def computeType (s : Side) (w : Word) : Kind := endKind (runWord s initial w)

theorem source_type_correct (s : Side) (w : Word) :
    (computeType s w=.one ↔ Type1 s w) ∧
    (computeType s w=.two ↔ Type2 s w) ∧
    (computeType s w=.three ↔ Type3 s w) := by
  unfold computeType Type3
  unfold Type1 Type2
  rw [runWord_projection]
  obtain ⟨h1,h2⟩ := source_pre_classification 0 (projection s w)
  obtain ⟨hd,he⟩ := projection_counts s w
  simp only [zero_add,hd,he] at h1 h2
  refine ⟨h1,h2,?_⟩
  change endKind (run initial (projection s w))=.three ↔ ¬(Valid (projection s w) ∧ d s w=0) ∧ ¬(Valid (projection s w) ∧ 0<e s w ∧ d s w=e s w)
  rw [←h1,←h2]
  change endKind (run (.pre,0) (projection s w))=.three ↔ ¬endKind (run (.pre,0) (projection s w))=.one ∧ ¬endKind (run (.pre,0) (projection s w))=.two
  cases endKind (run (.pre,0) (projection s w)) <;> simp

theorem source_selected_zero (s : Side) (w : Word) (h : computeType s w≠.three) :
    (runWord s initial w).2=0 := by
  rw [runWord_projection]
  apply source_success_zero
  simpa [computeType,runWord_projection] using h


#print axioms QCounter.step_single_increment
#print axioms QCounter.step_mode_depends_zero
#print axioms QCounter.step_increment_independent
#print axioms QCounter.run_append
#print axioms QCounter.run_bad
#print axioms QCounter.tailWord_nil
#print axioms QCounter.tailWord_cons
#print axioms QCounter.run_one_tail
#print axioms QCounter.run_candidate_tail
#print axioms QCounter.valid_plus_cons
#print axioms QCounter.valid_minus_cons
#print axioms QCounter.valid_mark_cons
#print axioms QCounter.invalid_tail_cons
#print axioms QCounter.tail_counts
#print axioms QCounter.source_pre_classification
#print axioms QCounter.success_zero_pre
#print axioms QCounter.source_success_zero
#print axioms QCounter.runWord_projection
#print axioms QCounter.source_type_correct
#print axioms QCounter.source_selected_zero

end QCounter
