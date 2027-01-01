import CompileTree
namespace Compact.Engine
open Packed
structure Finish where
  ticks : Nat
  keep : Bool
  state : Tail

/-- The cursor is built once. Its length is reported and those same
aligned words feed the actual PAY operation. -/
def dispatch (q : Nat) (d : Bool) (A : Bag) (j : Job) : Finish :=
  let cuts := order j.points
  let xs := stream q (bins j.a j.h cuts)
  let ys := stream q (bins j.b j.h cuts)
  let requests := cursor xs ys
  let out := decode (applyBlocks q pay requests 0).1
  let v := j.a j.h-j.b j.h
  let z := turn d (fun t => max (j.a t-j.b t) (probe cuts out v t))
  ⟨requests.length, d || decide (0 ≤ z j.h), if d then z else White (qty A) z⟩

def Finish.resume (f : Finish) (k : Tail → Log) := if f.keep then k f.state else zero
def collect (a b : Finish) (x y : Log) : Log :=
  ⟨x.hits++y.hits,a.ticks+b.ticks+x.ticks+y.ticks,
    max (a.ticks-2) (b.ticks-2)+x.bulk+y.bulk,1+x.forks+y.forks⟩

def measure (q : Nat) (T : Int) : Tree → Nat → Tail → Log
| .tip x c s,base,u =>
  ⟨if test x (White (qty (x++c::s)) u) then [base] else [],0,0,0⟩
| .fork d l r,base,u =>
  let a := dispatch q d (labels l) (side d true T (labels l) (labels r) u)
  let b := dispatch q d (labels r) (side d false T (labels r) (labels l) u)
  collect a b (a.resume (measure q T l base)) (b.resume (measure q T r (base+size l)))

theorem measured_eq (q : Nat) (T : Int) (t : Tree) :
    measure q T t = evaluate q T t := by
  induction t with
  | tip => rfl
  | fork d l r il ir =>
    funext base u
    rw [measure,il,ir,evaluate]
    rfl

def interpret (x : Input) (T : Int) :=
  let t := compileTree T x 0
  measure (widthQ x) T t 0 (qty (labels t))

theorem interpretation (x : Input) (T : Int) : interpret x T = checkTree x T := by
  unfold interpret
  simp only [measured_eq];rfl

def checked (x : Input) (T : Int) :
    { z : Log // (∀ i, i ∈ z.hits ↔
       ∃ p, RouteAt T (compileTree T x 0) 0 i p ∧ Run false p.2 []) ∧
       Evidence (widthQ x) (vertices x) (vertices x) z ∧ z.ticks ≤ 20484*vertices x } :=
  ⟨interpret x T,by rw [interpretation];exact compiled_decision x T⟩
end Compact.Engine
#print axioms Compact.Engine.measured_eq
#print axioms Compact.Engine.checked
