import WordJump
namespace Compact.Jump
open Engine Machine

-- Instrument the actual traversal which constructs the floor candidate.
-- One tick per record read, including all forks and terminal records.
def meter : Code → Code × Nat
| .slot s => (.slot (priced half s),1)
| .terminal d l e b h => (spider (half d) (half l) e b (h.map half),1)
| .fork d a b =>
  let x := meter a
  let y := meter b
  (node d x.1 y.1,x.2+y.2+1)

theorem meter_eq (t : Code) : meter t = (coarsen t,nodes t) := by
  induction t <;> simp only [meter,coarsen,nodes, *]

def selectMeter (t : Code) :=
  let x := meter t
  let y := shrinkBy true t
  (if nodes y < nodes x.1 then (true,y) else (false,x.1),x.2)

theorem select_eq (t : Code) : selectMeter t = (choose t,nodes t) := by
  unfold selectMeter
  rw [meter_eq];rfl

def measureTape {w : Nat} (tab : Array Data) (q : Nat) : Nat → Nat → Tape w → Result × Nat
| 0,j,t => (checkTwo tab q (load t) j 0 ⟨0,[],0⟩,0)
| _+1,_,.atom a => (⟨solveSlot (readWord w a),[],1⟩,0)
| n+1,j,t =>
  let p := selectMeter (load t)
  let r := measureTape tab q n (j+1) (save w p.1.2)
  (checkTwo tab q (load t) j (bottom p.1.1 r.1.limit) r.1,p.2+r.2)

theorem measured_levels {x : Input} {t : Code} {f : Int → Int} {w : Nat}
    (a : vertices x < 2^w) (tab : Array Data) (q n j : Nat)
    (c : Correct x f t) (h : SafePrice (vertices x) f) :
    measureTape tab q n j (save w t) = (lower tab q n j t,phases n t) := by
  induction n generalizing t f j with
  | zero => rw [measureTape,lower,reload a t (generated c h),phases]
  | succ n ih =>
    have v := valid c (choose t).1
    rw [←(chosen t).1] at v
    have k := ih (j+1) v (safe_next h _)
    have r := reload a t (generated c h)
    cases t with
    | slot s =>
      rw [save,load] at r
      rw [save,measureTape,lower,phases,Code.slot.inj r]
    | terminal | fork =>
      rw [measureTape,lower,phases,r,select_eq]
      all_goals first | (simp only [k]) | simp [save]

def metered (x : Input) :=
  if pivot x then (Result.mk (vertices x) [] 1,0) else
    let a := compile x
    let w := a.1.log2+1
    let q := max 12 (w/64)
    measureTape (init q) q (w+1) 0 (save w a.2)

theorem execution (x : Input) :
    metered x = (wordSolver x,rebuild x) := by
  rw [full_log]
  unfold metered solver rebuild
  split
  · rfl
  · have p : vertices x < 2^((compile x).1.log2+1) := by
      rw [show (compile x).1=vertices x from (make_ok x).1]
      exact Nat.lt_log2_self
    have c : Correct x id (compile x).2 := by
      simp only [compile,(make_ok _).2.2.2]
      exact fun p T => reprice p x 0 T
    have e : bitsR x = (compile x).1.log2+1 := by
      rw [show (compile x).1=vertices x from (make_ok x).1];rfl
    rw [e]
    exact measured_levels p _ _ _ _ c (fun _ a b => ⟨a,b⟩)

theorem execution_bound (x : Input) :
    (metered x).2 ≤ (bitsR x+1)*(2*vertices x) := by
  rw [execution]
  simp only [rebuild,compile,(make_ok _).2.2.2]
  split
  · omega
  · exact Nat.le_trans (phase_bound _ _) (Nat.mul_le_mul_left _ (Nat.le_of_succ_le (initial x 0)))

theorem exact_but_superlinear (K : Nat) :
    ∃ x, ConnectedRoot x ∧ yes x (metered x).1.limit ∧
      (∀ i, yes x i → (metered x).1.limit ≤ i) ∧ K * vertices x < (metered x).2 := by
  obtain ⟨x,c,v⟩ := no_constant K
  refine ⟨x,c,?_⟩
  rw [execution]
  exact ⟨(word_optimal x c).1,(word_optimal x c).2,v⟩

end Compact.Jump
#print axioms Compact.Jump.execution
#print axioms Compact.Jump.execution_bound
#print axioms Compact.Jump.exact_but_superlinear
