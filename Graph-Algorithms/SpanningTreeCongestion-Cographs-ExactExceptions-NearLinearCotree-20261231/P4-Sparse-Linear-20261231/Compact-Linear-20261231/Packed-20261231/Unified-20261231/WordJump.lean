import SlotWord
namespace Compact.Jump
open Engine Machine

inductive Tape (w : Nat) where
| atom (x : BitVec (4*w))
| leaf (d l : Int) (e : Nat) (thick : Bool) (head : Bag)
| fork (d : Bool) (a b : Tape w)

def save (w : Nat) : Code → Tape w
| .slot a => .atom (word w a)
| .terminal d l e b h => .leaf d l e b h
| .fork d a b => .fork d (save w a) (save w b)

def load {w : Nat} : Tape w → Code
| .atom x => .slot (readWord w x)
| .leaf d l e b h => .terminal d l e b h
| .fork d a b => .fork d (load a) (load b)

theorem reload {w N : Nat} (p : N < 2^w) (t : Code) (h : fitsCode N t) :
    load (save w t)=t := by
  induction t with
  | slot => rw [save,load,read_ok p _ h]
  | terminal => rfl
  | fork d a b ia ib => rw [save,load,ia h.1,ib h.2]

theorem safe_next {N : Nat} {p : Int → Int} (h : SafePrice N p) (b : Bool) :
    SafePrice N (roundBy b ∘ p) := by
  intro i a z
  have := h i a z
  cases b <;> simp only [Function.comp_apply,roundBy,half,bias,if_false,if_true,
    Bool.false_eq_true] <;> constructor <;> omega

-- Store inter-level programs on tapes with four w-bit lanes per slot.
-- On return from a coarser search, read the saved tape for refinement.
def descendTape {w : Nat} (tab : Array Data) (q : Nat) : Nat → Nat → Tape w → Result
| 0,j,t => checkTwo tab q (load t) j 0 ⟨0,[],0⟩
| _+1,_,.atom a => ⟨solveSlot (readWord w a),[],1⟩
| n+1,j,t =>
  let p := choose (load t)
  let r := descendTape tab q n (j+1) (save w p.2)
  checkTwo tab q (load t) j (bottom p.1 r.limit) r

theorem tape_eq {x : Input} {t : Code} {f : Int → Int} {w : Nat}
    (a : vertices x < 2^w) (tab : Array Data) (q n j : Nat)
    (c : Correct x f t) (h : SafePrice (vertices x) f) :
    descendTape tab q n j (save w t) = lower tab q n j t := by
  induction n generalizing t f j with
  | zero => rw [descendTape,lower,reload a t (generated c h)]
  | succ n ih =>
    have v := valid c (choose t).1
    rw [←(chosen t).1] at v
    have k := ih (j+1) v (safe_next h _)
    have r := reload a t (generated c h)
    cases t with
    | slot s =>
      rw [save,load] at r
      rw [save,descendTape,lower,Code.slot.inj r]
    | terminal | fork =>
      rw [descendTape,lower,r,k]
      all_goals simp [save]

def wordSolver (x : Input) :=
  if pivot x then Result.mk (vertices x) [] 1 else
    let a := compile x
    let w := a.1.log2+1
    let q := max 12 (w/64)
    descendTape (init q) q (w+1) 0 (save w a.2)

theorem full_log (x : Input) : wordSolver x = solver x := by
  unfold wordSolver solver
  split
  · rfl
  · have p : vertices x < 2^((compile x).1.log2+1) := by
      rw [show (compile x).1=vertices x from (make_ok x).1]
      exact Nat.lt_log2_self
    have c : Correct x id (compile x).2 := by
      simp only [compile,(make_ok _).2.2.2]
      exact fun p T => reprice p x 0 T
    exact tape_eq p _ _ _ _ c (fun _ a b => ⟨a,b⟩)

theorem word_optimal (x : Input) (ok : ConnectedRoot x) :
    yes x (wordSolver x).limit ∧ ∀ i, yes x i → (wordSolver x).limit ≤ i := by
  rw [full_log];exact solved_jump x ok

end Compact.Jump
#print axioms Compact.Jump.full_log
#print axioms Compact.Jump.word_optimal
