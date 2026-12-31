import QCounter.L1
namespace QCounter
set_option linter.unusedSimpArgs false
set_option linter.constructorNameAsVariable false
attribute [local instance] Classical.propDecidable

inductive Label
| d | e
deriving DecidableEq, Fintype, Repr
inductive Input
| base : Sym→Input
| sep
| label : Label→Input
deriving DecidableEq, Fintype, Repr

abbrev Block := Word×Label

def required : Side→Label→Kind
| .A,.d => .one
| .B,.d => .two
| .A,.e => .two
| .B,.e => .one

def Pass (s : Side) (b : Block) : Prop := computeType s b.1=required s b.2
def Good (b : Block) : Prop := Pass .A b ∧ Pass .B b

def encodeBlock (b : Block) : List Input := b.1.map Input.base ++ [.sep,.label b.2]
def encode : List Block→List Input
| [] => []
| b::bs => encodeBlock b++encode bs

def Format (w : List Input) : Prop := ∃ bs : List Block,bs≠[] ∧ w=encode bs
def L2 (w : List Input) : Prop := ∃ bs : List Block,bs≠[] ∧ w=encode bs ∧ ∀ b∈bs,Good b

theorem source_label_semantics (b : Block) :
    Good b ↔ (b.2=.d ∧ Type1 .A b.1 ∧ Type2 .B b.1) ∨
      (b.2=.e ∧ Type2 .A b.1 ∧ Type1 .B b.1) := by
  obtain ⟨w,l⟩ := b
  cases l <;> simp [Good,Pass,required,(source_type_correct .A w).1,(source_type_correct .A w).2.1,
    (source_type_correct .B w).1,(source_type_correct .B w).2.1]

inductive Phase
| collect (side : Side) (mode : Mode) (dirty completed : Bool)
| wait (side : Side) (kind : Kind)
| sink
deriving DecidableEq, Fintype, Repr
abbrev GlobalState := Phase×ℤ

def fresh (s : Side) (done : Bool) : GlobalState := (.collect s .pre false done,0)

def update (next : Side) (st : GlobalState) (l : Input) : GlobalState :=
  match st.1,l with
  | .collect s m _ done,.base a =>
    let r := stepWord s (m,st.2) a
    (.collect s r.1 true done,r.2)
  | .collect s m _ _,.sep =>
    let k := endKind (m,st.2)
    if k=.three then (.sink,st.2) else (.wait s k,st.2)
  | .wait s k,.label l =>
    if k=required s l then (.collect next .pre false true,st.2) else (.sink,st.2)
  | _,_ => (.sink,st.2)

def accepted (st : GlobalState) : Prop :=
  match st.1 with
  | .collect _ _ false true => True
  | _ => False

theorem update_increment (next : Side) (st : GlobalState) (l : Input) :
    (update next st l).2-st.2=-1 ∨ (update next st l).2-st.2=0 ∨ (update next st l).2-st.2=1 := by
  obtain ⟨ph,z⟩ := st
  cases ph with
  | sink => cases l <;> simp [update]
  | wait s k => cases l <;> simp [update]; split <;> simp
  | collect s m dr dn =>
    cases l with
    | base a =>
      simp only [update]
      unfold stepWord
      cases h : readLocal s a with
      | none => simp
      | some c => exact step_single_increment (m,z) c
    | sep => simp [update]; split <;> simp
    | label l => simp [update]

theorem update_sink (s : Side) (z : ℤ) (l : Input) : update s (.sink,z) l=(.sink,z) := by cases l <;> rfl

def runBase (s : GlobalState) (w : Word) : GlobalState :=
  w.foldl (fun st l=>update .A st (.base l)) s

theorem runBase_actual (s : Side) (m : Mode) (z : ℤ) (dirty done : Bool) (w : Word) :
    runBase (.collect s m dirty done,z) w=
      (.collect s (runWord s (m,z) w).1 (dirty || !w.isEmpty) done,(runWord s (m,z) w).2) := by
  induction w generalizing m z dirty with
  | nil => simp [runBase,runWord]
  | cons l w ih =>
    rw [runBase,List.foldl_cons]
    change runBase (.collect s (stepWord s (m,z) l).1 true done,(stepWord s (m,z) l).2) w=_
    rw [ih,runWord]
    obtain ⟨m',z'⟩ := stepWord s (m,z) l
    simp

theorem source_block_update (s next : Side) (done : Bool) (b : Block) :
    let st := runBase (fresh s done) b.1
    let finish := update next (update .A st .sep) (.label b.2)
    (Pass s b → finish=fresh next true) ∧
    (¬Pass s b → finish.1=.sink) := by
  obtain ⟨w,l⟩ := b
  simp only [fresh,runBase_actual,Bool.false_or,Pass,computeType]
  let r := runWord s (.pre,0) w
  have hReq : required s l≠.three := by cases s <;> cases l <;> decide
  change (Pass s (w,l) → update next (update .A (.collect s r.1 (!w.isEmpty) done,r.2) .sep) (.label l)=fresh next true) ∧
    (¬Pass s (w,l) → (update next (update .A (.collect s r.1 (!w.isEmpty) done,r.2) .sep) (.label l)).1=.sink)
  have hsep : update .A (.collect s r.1 (!w.isEmpty) done,r.2) .sep =
      if endKind r=.three then (.sink,r.2) else (.wait s (endKind r),r.2) := by
    simp only [update,Prod.eta]
  rw [hsep]
  constructor
  · intro h
    change endKind r=required s l at h
    have hgood : computeType s w≠.three := h.trans_ne hReq
    have hz := source_selected_zero s w hgood
    change r.2=0 at hz
    simp [h,hReq,update,hz,fresh]
  · intro h
    change endKind r≠required s l at h
    by_cases h3 : endKind r=.three
    · simp [h3,update]
    · simp [h3,update,h]

noncomputable def acceptProbability : GlobalState→List Input→ℚ
| st,[] => if accepted st then 1 else 0
| st,l::w =>
    match l with
    | .label _ => (acceptProbability (update .A st l) w+acceptProbability (update .B st l) w)/2
    | _ => acceptProbability (update .A st l) w

noncomputable def L2Accept (w : List Input) : ℚ :=
  (acceptProbability (fresh .A false) w+acceptProbability (fresh .B false) w)/2

theorem probability_sink (z : ℤ) (w : List Input) : acceptProbability (.sink,z) w=0 := by
  induction w with
  | nil => simp [acceptProbability,accepted]
  | cons l w ih => cases l <;> simp [acceptProbability,update_sink,ih]

theorem probability_base_append (st : GlobalState) (w : Word) (v : List Input) :
    acceptProbability st (w.map Input.base++v)=acceptProbability (runBase st w) v := by
  induction w generalizing st with
  | nil => rfl
  | cons l w ih =>
    simp only [List.map_cons,List.cons_append,acceptProbability,runBase,List.foldl_cons]
    exact ih _

theorem source_probability_block (s : Side) (done : Bool) (b : Block) (v : List Input) :
    acceptProbability (fresh s done) (encodeBlock b++v)=
      if Pass s b then (acceptProbability (fresh .A true) v+acceptProbability (fresh .B true) v)/2 else 0 := by
  classical
  unfold encodeBlock
  rw [List.append_assoc,probability_base_append]
  simp only [List.cons_append,List.nil_append,acceptProbability]
  have hA := source_block_update s .A done b
  have hB := source_block_update s .B done b
  by_cases hp : Pass s b
  · rw [if_pos hp,hA.1 hp,hB.1 hp]
  · rw [if_neg hp]
    have h1 := hA.2 hp
    have h2 := hB.2 hp
    have hs (st : GlobalState) (h : st.1=.sink) : acceptProbability st v=0 := by
      obtain ⟨p,z⟩ := st; change p=.sink at h; subst p; exact probability_sink z v
    rw [hs _ h1,hs _ h2]
    norm_num

noncomputable def blockP (b : Block) : ℚ :=
  ((if Pass .A b then 1 else 0)+(if Pass .B b then 1 else 0))/2

theorem blockP_bounds (b : Block) : 0≤blockP b ∧ blockP b≤1 := by
  unfold blockP; split <;> split <;> norm_num

theorem blockP_good (b : Block) : Good b → blockP b=1 := by
  intro h; unfold Good at h; simp [blockP,h.1,h.2]

theorem blockP_bad (b : Block) : ¬Good b → blockP b≤1/2 := by
  intro h; unfold Good at h
  unfold blockP
  by_cases ha : Pass .A b <;> by_cases hb : Pass .B b <;> simp [ha,hb] at h ⊢

noncomputable def blockProduct : List Block→ℚ
| [] => 1
| b::bs => blockP b*blockProduct bs

theorem source_probability_blocks (bs : List Block) :
    (acceptProbability (fresh .A true) (encode bs)+acceptProbability (fresh .B true) (encode bs))/2=blockProduct bs := by
  induction bs with
  | nil => norm_num [encode,acceptProbability,fresh,accepted,blockProduct]
  | cons b bs ih =>
    rw [encode,source_probability_block,source_probability_block,ih]
    rw [blockProduct]
    unfold blockP
    by_cases hA : Pass .A b <;> by_cases hB : Pass .B b <;> simp [hA,hB] <;> ring

theorem source_L2_encoded_probability (b : Block) (bs : List Block) :
    L2Accept (encode (b::bs))=blockProduct (b::bs) := by
  rw [L2Accept,encode,source_probability_block,source_probability_block,source_probability_blocks]
  rw [blockProduct]
  unfold blockP
  by_cases hA : Pass .A b <;> by_cases hB : Pass .B b <;> simp [hA,hB] <;> ring


#print axioms QCounter.source_label_semantics
#print axioms QCounter.update_increment
#print axioms QCounter.update_sink
#print axioms QCounter.runBase_actual
#print axioms QCounter.source_block_update
#print axioms QCounter.probability_sink
#print axioms QCounter.probability_base_append
#print axioms QCounter.source_probability_block
#print axioms QCounter.blockP_bounds
#print axioms QCounter.blockP_good
#print axioms QCounter.blockP_bad
#print axioms QCounter.source_probability_blocks
#print axioms QCounter.source_L2_encoded_probability

end QCounter
