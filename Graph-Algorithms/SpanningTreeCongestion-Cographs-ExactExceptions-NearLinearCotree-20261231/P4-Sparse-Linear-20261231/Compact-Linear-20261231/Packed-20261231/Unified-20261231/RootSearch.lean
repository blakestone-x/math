import RootMemo
namespace Compact.Jump
open List Engine Machine
variable {b : Nat}
abbrev RowP := Nat × List (Nat × Bool)
abbrev BookP := List (Nat × RowP)

def decideRow (tab : Array Data) (q : Nat) (t : Code) :
    Nat → Nat → Nat → Memo b → RowP × Memo b
| 0,l,_,m =>
  let a := cached tab q l t m
  ((l,[(l,a.1)]),a.2)
| n+1,l,h,m =>
  if l<h then
    let k := (l+h)/2
    let a := cached tab q k t m
    let z := if a.1 then decideRow tab q t n l k a.2 else decideRow tab q t n (k+1) h a.2
    ((z.1.1,(k,a.1)::z.1.2),z.2)
  else
    let a := cached tab q l t m
    ((l,[(l,a.1)]),a.2)

theorem row_exact (q : Nat) (t : Code) (n l h : Nat) (m : Memo b) :
    let a := ask (query (init q) q t) n l h
    (decideRow (init q) q t n l h m).1 = (a.limit,calls a) := by
  induction n generalizing l h m with
  | zero => simp [ask,decideRow,cached_ok,calls]
  | succ n ih =>
    simp only [ask,decideRow,cached_ok]
    split
    · split <;> simp only [calls,map_cons] <;>
        first | (rw [ih];rfl) | rfl
    · rfl

def collect (tab : Array Data) (x : Input) :
    Nat → Shelf → Nat → Nat → Memo b → BookP × Memo b
| 0,s,l,h,m =>
  let a := decideRow tab (widthQ x) (cache x 0 (s.headD [])) 4 l h m
  ([(0,a.1)],a.2)
| j+1,s,l,h,m =>
  let a := decideRow tab (widthQ x) (cache x (j+1) (s.headD [])) 4 l h m
  let r := collect tab x j s.tail (2*a.1.1-6) (2*a.1.1+8) a.2
  ((j+1,a.1)::r.1,r.2)

theorem book_exact (x : Input) (j l h : Nat) (s : Shelf) (m : Memo b) :
    (collect (init (widthQ x)) x j s l h m).1 =
      trace (search (init (widthQ x)) x j s l h) := by
  induction j generalizing s l h m with
  | zero => simp only [collect,search,row_exact,trace,map_cons,map_nil]
  | succ j ih =>
    rw [collect,search]
    simp only [row_exact,ih,trace,map_cons]

def memoSearch (x : Input) (b : Nat) (multi : Bool) :=
  let j := firstLevel x
  collect (init (widthQ x)) x j (tower x j) 0 6 (blank b multi)

def answerP (s : BookP) : Nat := ((s.getLast?).getD (0,0,[])).2.1

theorem verified (x : Input) (ok : ConnectedRoot x) (b : Nat) (multi : Bool) :
    let s := (memoSearch x b multi).1
    s = legacy (rounded x) ∧ yes x (answerP s) ∧ (∀ i, yes x i → answerP s ≤ i) := by
  have e : (memoSearch x b multi).1 = trace (adaptive x) := book_exact _ _ _ _ _ _
  dsimp only
  rw [e]
  obtain ⟨a,v,h⟩ := adaptive_ok x ok
  have p : answerP (trace (adaptive x)) = value (adaptive x) := by
    simp only [answerP,trace,value,getLast?_map]
    cases (adaptive x).getLast? <;> rfl
  rw [p]
  exact ⟨h,a,v⟩

end Compact.Jump
#print axioms Compact.Jump.verified

