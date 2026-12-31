import Sharp.Radix
import Sharp.ValidatorGreedy
namespace Sharp
variable {b : ℕ}
inductive Direction where
  | V | H | R | L
deriving DecidableEq
def rowMode : Direction → Mode
  | .H => .equal
  | _ => .increment
def colMode : Direction → Mode
  | .V => .equal
  | .L => .decrement
  | _ => .increment
def modeRelation (mode : Mode) (xs ps : List (Fin b)) : Prop :=
  match mode with
  | .equal => xs=ps
  | .increment => LFMIS.rank xs=LFMIS.rank ps+1
  | .decrement => LFMIS.rank ps=LFMIS.rank xs+1
theorem run_mode_exact (hb : 0<b) (mode : Mode) (xs ps : List (Fin b)) (hl : xs.length=ps.length) :
    accepts mode (runBlock mode .prefix xs ps) ↔ modeRelation mode xs ps := by
  cases mode
  · exact run_equal xs ps hl
  · exact run_inc_exact hb xs ps hl
  · exact run_dec_exact hb xs ps hl
theorem runBlock_fold (mode : Mode) (s : State) (xs ps : List (Fin b)) :
    runBlock mode s xs ps = (List.zipWith category xs ps).foldl (transition mode) s := by
  induction xs generalizing ps s with
  | nil => rfl
  | cons x xs ih =>
    cases ps with
    | nil => rfl
    | cons p ps => exact ih _ ps
abbrev ScanState := Bool × State
inductive Tag where
  | row | rowEnd | col
deriving DecidableEq
def acceptedBool (mode : Mode) (s : State) : Bool :=
  match mode with
  | .equal => decide (s=State.prefix)
  | _ => decide (s=State.suffix)
theorem acceptedBool_iff (mode : Mode) (s : State) : acceptedBool mode s = true ↔ accepts mode s := by
  cases mode <;> simp [acceptedBool,accepts]
def update (D : Direction) (q : ScanState) (input : Tag × Mask) : ScanState :=
  match input.1 with
  | .row => (q.1,transition (rowMode D) q.2 input.2)
  | .rowEnd => (acceptedBool (rowMode D) (transition (rowMode D) q.2 input.2),.prefix)
  | .col => (q.1,transition (colMode D) q.2 input.2)
def scanAccept (D : Direction) (q : ScanState) : Prop :=
  q.1=true ∧ accepts (colMode D) q.2
theorem fold_row (D : Direction) (ms : List Mask) (q : ScanState) :
    (ms.map (fun β => (Tag.row,β))).foldl (update D) q =
      (q.1,ms.foldl (transition (rowMode D)) q.2) := by
  induction ms generalizing q with
  | nil => rfl
  | cons β ms ih => simpa [update] using ih (q.1,transition (rowMode D) q.2 β)
theorem fold_col (D : Direction) (ms : List Mask) (q : ScanState) :
    (ms.map (fun β => (Tag.col,β))).foldl (update D) q =
      (q.1,ms.foldl (transition (colMode D)) q.2) := by
  induction ms generalizing q with
  | nil => rfl
  | cons β ms ih => simpa [update] using ih (q.1,transition (colMode D) q.2 β)
def taggedScan (row col : List Mask) : List (Tag × Mask) :=
  (row.dropLast.map (fun β => (Tag.row,β))) ++ (row.getLast?.toList.map (fun β => (Tag.rowEnd,β))) ++
    (col.map (fun β => (Tag.col,β)))
theorem taggedScan_exact (D : Direction) (row col : List Mask) (hrow : row≠[]) :
    scanAccept D ((taggedScan row col).foldl (update D) (true,.prefix)) ↔
      accepts (rowMode D) (row.foldl (transition (rowMode D)) .prefix) ∧
        accepts (colMode D) (col.foldl (transition (colMode D)) .prefix) := by
  have he : row.dropLast ++ [row.getLast hrow] = row := List.dropLast_append_getLast hrow
  have hlast : row.getLast? = some (row.getLast hrow) := List.getLast?_eq_some_getLast hrow
  unfold taggedScan
  rw [hlast]
  simp only [Option.toList, List.map_cons,List.map_nil,List.foldl_append,fold_row,List.foldl_cons,update,
    List.foldl_nil,fold_col,scanAccept,acceptedBool_iff]
  have hh := congrArg (List.foldl (transition (rowMode D)) State.prefix) he
  simp only [List.foldl_append,List.foldl_cons,List.foldl_nil] at hh
  rw [hh]
theorem predecessor_scan_exact (hb : 2≤b) (D : Direction)
    (r r' c c' : List (Fin b)) (hr : r≠[]) (hrr : r.length=r'.length) (hcc : c.length=c'.length) :
    scanAccept D ((taggedScan (List.zipWith category r r') (List.zipWith category c c')).foldl
      (update D) (true,.prefix)) ↔
    match D with
    | .V => LFMIS.rank r=LFMIS.rank r'+1 ∧ c=c'
    | .H => r=r' ∧ LFMIS.rank c=LFMIS.rank c'+1
    | .R => LFMIS.rank r=LFMIS.rank r'+1 ∧ LFMIS.rank c=LFMIS.rank c'+1
    | .L => LFMIS.rank r=LFMIS.rank r'+1 ∧ LFMIS.rank c'=LFMIS.rank c+1 := by
  have hrow : List.zipWith category r r' ≠ [] := by
    intro he
    have hlen := congrArg List.length he
    simp [List.length_zipWith,hrr] at hlen
    exact hr (List.length_eq_zero_iff.1 (by simpa [hlen] using hrr))
  rw [taggedScan_exact D _ _ hrow,← runBlock_fold,← runBlock_fold,
    run_mode_exact (by omega : 0<b) _ _ _ hrr,run_mode_exact (by omega : 0<b) _ _ _ hcc]
  cases D <;> rfl
end Sharp

#print axioms Sharp.Direction
#print axioms Sharp.rowMode
#print axioms Sharp.colMode
#print axioms Sharp.modeRelation
#print axioms Sharp.run_mode_exact
#print axioms Sharp.runBlock_fold
#print axioms Sharp.ScanState
#print axioms Sharp.Tag
#print axioms Sharp.acceptedBool
#print axioms Sharp.acceptedBool_iff
#print axioms Sharp.update
#print axioms Sharp.scanAccept
#print axioms Sharp.fold_row
#print axioms Sharp.fold_col
#print axioms Sharp.taggedScan
#print axioms Sharp.taggedScan_exact
#print axioms Sharp.predecessor_scan_exact
