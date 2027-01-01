import VisitTree
namespace Compact.Inside
open List Engine Jump Machine

variable {b : Nat} {B : Store b}

def testI (k : Nat) (t : Code) (s : State B) :=
  visitTree B k (weight k t) t (cost k t) s

theorem testI_ok (q k : Nat) (t : Code) (s : State B) :
    (testI k t s).1 = (query (init q) q t k).yes := by
  rw [Bool.eq_iff_iff,top_ok]
  have h := (solvedTree B k (weight k t) t (Nat.le_refl _) (cost k t) (root_state _) s).1
  rw [solution,show White (cost k t) (cost k t) = qty [] from by funext i;simp [White,qty],asBag] at h;exact h

def rowI (t : Code) :
    Nat → Nat → Nat → State B → RowP × State B
| 0,l,_,m =>
  let a := testI l t m
  ((l,[(l,a.1)]),a.2)
| n+1,l,h,m =>
  if l<h then
    let k := (l+h)/2
    let a := testI k t m
    let z := if a.1 then rowI t n l k a.2 else rowI t n (k+1) h a.2
    ((z.1.1,(k,a.1)::z.1.2),z.2)
  else
    let a := testI l t m
    ((l,[(l,a.1)]),a.2)

theorem row_exact (q : Nat) (t : Code) (n l h : Nat) (m : State B) :
    let a := ask (query (init q) q t) n l h
    (rowI t n l h m).1 = (a.limit,calls a) := by
  induction n generalizing l h m with
  | zero => simp [ask,rowI,testI_ok q,calls]
  | succ n ih =>
    simp only [ask,rowI,testI_ok q]
    split
    · split <;> simp only [calls,map_cons] <;>
        first | (rw [ih];rfl) | rfl
    · rfl

def bookI (x : Input) :
    Nat → Shelf → Nat → Nat → State B → BookP × State B
| 0,s,l,h,m =>
  let a := rowI (cache x 0 (s.headD [])) 4 l h m
  ([(0,a.1)],a.2)
| j+1,s,l,h,m =>
  let a := rowI (cache x (j+1) (s.headD [])) 4 l h m
  let r := bookI x j s.tail (2*a.1.1-6) (2*a.1.1+8) a.2
  ((j+1,a.1)::r.1,r.2)

theorem book_exact (x : Input) (j l h : Nat) (s : Shelf) (m : State B) :
    (bookI x j s l h m).1 =
      trace (search (init (widthQ x)) x j s l h) := by
  induction j generalizing s l h m with
  | zero => simp only [bookI,Jump.search,row_exact (widthQ x),trace,map_cons,map_nil]
  | succ j ih =>
    rw [bookI,Jump.search]
    simp only [row_exact (widthQ x),ih,trace,map_cons]

def solveI (x : Input) (B : Store b) :=
  let j := firstLevel x
  bookI x j (tower x j) 0 6 (blankState B)

theorem exactI (x : Input) (ok : ConnectedRoot x) (B : Store b) :
    let s := (solveI x B).1
    s = legacy (rounded x) ∧ yes x (answerP s) ∧ (∀ i, yes x i → answerP s ≤ i) := by
  have e : (solveI x B).1 = trace (adaptive x) := book_exact _ _ _ _ _ _
  dsimp only
  rw [e]
  obtain ⟨a,v,h⟩ := adaptive_ok x ok
  have p : answerP (trace (adaptive x)) = value (adaptive x) := by
    simp only [answerP,trace,value,getLast?_map]
    cases (adaptive x).getLast? <;> rfl
  rw [p]
  exact ⟨h,a,v⟩

end Compact.Inside
#print axioms Compact.Inside.exactI
