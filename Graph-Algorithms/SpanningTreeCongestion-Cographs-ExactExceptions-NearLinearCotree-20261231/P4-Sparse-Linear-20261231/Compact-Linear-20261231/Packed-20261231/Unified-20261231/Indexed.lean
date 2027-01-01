import Book
namespace Compact.Engine
open List Packed

abbrev Shelf := List (List HeadR)
def tower (x : Input) : Nat → Shelf
| 0 => [catalog x 0]
| j+1 =>
  let s := tower x j
  advanceR j (s.headD []) :: s

theorem top_book (x : Input) (j : Nat) :
    (tower x j).headD [] = catalog x j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change advanceR j ((tower x j).headD []) = _
    rw [ih,incremental]

def stored (s : Shelf) := (s.map slots).sum

theorem tower_cost (x : Input) (j : Nat) (e : 2^j ≤ vertices x) :
    2^j*stored (tower x j)+8*vertices x ≤ 2^j*(16*vertices x) := by
  induction j with
  | zero =>
    have k := catalog_price 0 x e
    simp only [tower,stored,map_cons,sum_cons,map_nil,sum_nil,Nat.pow_zero] at *
    omega
  | succ j ih =>
    have u := ih (by rw [Nat.pow_succ] at e;omega)
    have k := catalog_price (j+1) x e
    rw [Nat.mul_comm] at k
    rw [tower]
    simp only [stored,map_cons,sum_cons,top_book,incremental] at u ⊢
    rw [Nat.mul_add]
    rw [Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm _ 2,Nat.mul_assoc,Nat.mul_left_comm _ 2,
      Nat.mul_assoc,Nat.mul_left_comm _ 2]
    rw [Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm _ 2] at k
    omega

def askR (run : Nat → Report) : Nat → Nat → Nat → RowR
| 0,l,_ => ⟨l,[(l,run l)]⟩
| f+1,l,h =>
  if l < h then
    let k := (l+h)/2
    let z := run k
    let a := if z.hits.isEmpty then askR run f (k+1) h else askR run f l k
    ⟨a.limit,(k,z)::a.trace⟩
  else ⟨l,[(l,run l)]⟩


theorem ask_eq (x : Input) (j f l h : Nat) :
    askR (probeR x j) f l h = seek x j f l h := by
  induction f generalizing l h with
  | zero => rfl
  | succ n ih =>
    rw [askR,seek]
    simp only [ih]

def booked (x : Input) (j : Nat) (b : List HeadR) :=
  let f := indexRate x j b
  fun k : Nat =>
    let t := quoted f k x 0
    survey j (portionR x j) (widthQ x) k t 0 (qty (labels t))

theorem booked_eq (x : Input) (j : Nat) :
    booked x j ((tower x j).headD []) = probeR x j := by
  unfold booked
  rw [top_book,index_eq];rfl

def loopR (x : Input) : Nat → Shelf → Nat → Nat → Runs
| 0,s,l,h => [(0,askR (booked x 0 (s.headD [])) 4 l h)]
| j+1,s,l,h =>
  let a := askR (booked x (j+1) (s.headD [])) 4 l h
  (j+1,a)::loopR x j s.tail (2*a.limit-6) (2*a.limit+8)

theorem loop_eq (x : Input) (j l h : Nat) :
    loopR x j (tower x j) l h = downR x j (seek x j 4 l h) := by
  induction j generalizing l h with
  | zero => rw [loopR,booked_eq,ask_eq];rfl
  | succ j ih =>
    have a : (tower x (j+1)).tail = tower x j := rfl
    rw [loopR,booked_eq,ask_eq,a,ih];rfl

structure Transcript where
  storage : Nat
  rows : Runs
deriving Repr

def runAll (x : Input) : Transcript :=
  let j := firstLevel x
  let s := tower x j
  ⟨stored s,loopR x j s 0 6⟩

def charge (t : Transcript) := 2*t.storage + workR t.rows

theorem indexed_schedule (x : Input) (ok : ConnectedRoot x) :
    let t := runAll x
    let a := lastR t.rows
    yes x a.limit ∧ (∀ i, yes x i → a.limit ≤ i) ∧
    (∃ z, (a.limit,z) ∈ a.trace ∧ z.hits ≠ []) ∧
    GoodRun x t.rows ∧ t.rows.map Prod.fst = levelsR (firstLevel x) ∧
    countsR t.rows ≤ 5*bitsR x ∧ t.storage ≤ 16*vertices x ∧ charge t ≤ 1843557*vertices x := by
  have p : 2^firstLevel x ≤ vertices x := Nat.log2_self_le (Nat.ne_of_gt (order_pos x))
  have u := tower_cost x _ p
  have s := Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.le_add_right _ _) u)
    (Nat.pow_pos (by decide))
  have e : (runAll x).rows = rounded x := loop_eq x _ _ _
  have c : (runAll x).storage ≤ 16*vertices x := s
  obtain ⟨v,m,f,y,l,n,w⟩ := full_schedule x ok
  simp only [charge,e]
  exact ⟨v,m,f,y,l,n,c,by omega⟩
end Compact.Engine
#print axioms Compact.Engine.indexed_schedule
