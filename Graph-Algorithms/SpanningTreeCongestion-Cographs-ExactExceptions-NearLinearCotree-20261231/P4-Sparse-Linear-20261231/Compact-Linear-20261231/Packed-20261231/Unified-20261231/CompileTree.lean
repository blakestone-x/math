import Charges
namespace Compact.Engine
open List Packed
/- The head is another decomposition. With hasHead=false its argument
is ignored. The graph order counts all represented bodies and legs. -/
inductive Input where
| v
| split (join : Bool) (left right : Input)
| spider (thick : Bool) (extra : Nat) (hasHead : Bool) (head : Input)
deriving Repr

def vertices : Input → Nat
| .v => 1
| .split _ x y => vertices x + vertices y
| .spider _ e b x => 2*(e+2) + (if b then vertices x else 0)

def bodies (p : Int) (k : Nat) (thick : Bool) (head : Bag) : Int :=
  p + (k:Int) - 1 + head.length + (if thick then (k:Int)-1 else 1)
def legs (p : Int) (k : Nat) (thick : Bool) : Int :=
  p + (if thick then (k:Int)-1 else 1)

/-- Independent degree list in input order, before orientation. -/
def degrees : Input → Int → Bag
| .v,p => [p]
| .split j a b,p =>
  degrees a (if j then p + vertices b else p) ++
  degrees b (if j then p + vertices a else p)
| .spider thick e b a,p =>
  let k := e+2
  let head := if b then degrees a (p+k) else []
  replicate k (bodies p k thick head) ++ replicate k (legs p k thick) ++ head

theorem degree_count (x : Input) (p : Int) : (degrees x p).length = vertices x := by
  induction x generalizing p with
  | v => rfl
  | split j a b ia ib => simp [degrees,vertices,ia,ib]
  | spider thick e b a ih =>
    cases b <;> simp [degrees,vertices,ih] <;> omega

def terminal (T p : Int) (thick : Bool) (e : Nat) (head : Bag) :=
  let k := e+2
  let D := bodies p k thick head
  let l := legs p k thick
  let m := if D+l ≤ T then 0 else if thick then 1 else e+1
  Tree.tip (replicate m l) D (replicate (e+1) D ++ replicate (k-m) l ++ head)

def compileTree (T : Int) : Input → Int → Tree
| .v,p => .tip [] p []
| .split j x y,p =>
  branch j (compileTree T x (if j then p+vertices y else p))
    (compileTree T y (if j then p+vertices x else p))
| .spider thick e b a,p =>
  terminal T p thick e (if b then degrees a (p+(e+2:Nat)) else [])

theorem orientation (T : Int) (x : Input) (p : Int) :
    Oriented (compileTree T x p) := by
  induction x generalizing p with
  | v | spider => trivial
  | split j a b ia ib =>
    cases j <;> simp only [compileTree,branch,if_false,if_true,Bool.false_eq_true] <;> split <;> rw [Oriented] <;> exact ⟨by omega,by first | apply ia | apply ib,by first | apply ia | apply ib⟩

theorem terminal_perm (D l : Int) (e m : Nat) (head : Bag) (h : m ≤ e+2) :
    (replicate m l ++ D::(replicate (e+1) D ++ replicate (e+2-m) l ++ head)).Perm
    (replicate (e+2) D ++ replicate (e+2) l ++ head) := by
  let w := replicate (e+2) D
  let z := replicate (e+2-m) l
  have k := (perm_append_comm (l₁:=replicate m l) (l₂:=w)).append_right (z++head)
  have r : replicate m l ++ z = replicate (e+2) l := by
    have cat (a b : Nat) : replicate a l ++ replicate b l = replicate (a+b) l := by
      induction a with
      | zero => simp
      | succ a ih => rw [replicate_succ,cons_append,ih,Nat.succ_add,replicate_succ]
    unfold z;rw [cat,Nat.add_sub_of_le h]
  rw [show replicate (e+2) l = replicate m l ++ z from r.symm]
  simp only [append_assoc] at *
  unfold w at k
  exact k

theorem compile_perm (T : Int) (x : Input) (p : Int) :
    (labels (compileTree T x p)).Perm (degrees x p) := by
  induction x generalizing p with
  | v => exact .refl _
  | split j a b ia ib =>
    cases j <;> simp only [compileTree,branch,degrees,if_false,if_true,Bool.false_eq_true] <;> split <;> rw [labels] <;> first | exact (ia _).append (ib _) | exact perm_append_comm.trans ((ia _).append (ib _))
  | spider thick e b a ih =>
    simp only [compileTree,degrees,terminal,labels]
    apply terminal_perm
    cases b <;> cases thick <;> simp only [Bool.false_eq_true,if_false,if_true] <;> split <;> omega

theorem compile_size (T : Int) (x : Input) (p : Int) :
    size (compileTree T x p) = vertices x :=
  (compile_perm T x p).length_eq.trans (degree_count x p)

def widthQ (x : Input) := max 12 ((rank (vertices x)+1)/64)

theorem q_fits (x : Input) : rank (vertices x) ≤ 128*widthQ x ∧ 0 < widthQ x := by
  unfold widthQ;omega

def checkTree (x : Input) (T : Int) := execute (widthQ x) T (compileTree T x 0)

theorem compiled_decision (x : Input) (T : Int) :
    let z := checkTree x T
    (∀ i, i ∈ z.hits ↔
      ∃ p, RouteAt T (compileTree T x 0) 0 i p ∧ Run false p.2 []) ∧
    Evidence (widthQ x) (vertices x) (vertices x) z ∧ z.ticks ≤ 20484*vertices x := by
  have v := simultaneous (orientation T x 0) T (widthQ x)
    (by rw [compile_size];exact (q_fits x).1) (q_fits x).2
  dsimp only at v
  rw [compile_size] at v
  exact v

/-- The program computes the result and evidence together. The
dependent proof is erased by Lean's code generator. -/
def certified (x : Input) (T : Int) :
    { z : Log // (∀ i, i ∈ z.hits ↔
       ∃ p, RouteAt T (compileTree T x 0) 0 i p ∧ Run false p.2 []) ∧
       Evidence (widthQ x) (vertices x) (vertices x) z ∧ z.ticks ≤ 20484*vertices x } :=
  ⟨checkTree x T,compiled_decision x T⟩
end Compact.Engine
#print axioms Compact.Engine.compile_perm
#print axioms Compact.Engine.compiled_decision
#print axioms Compact.Engine.certified
