import Uniform
namespace Compact.Jump
open List Engine

inductive Code where
| slot (s : Slot)
| terminal (d l : Int) (e : Nat) (thick : Bool) (head : Bag)
| fork (join : Bool) (a b : Code)
deriving Repr

def view (T : Int) : Code → Tree
| .slot s => model s T
| .terminal d l e thick h =>
  let m := if d+l ≤ T then 0 else if thick then 1 else e+1
  .tip (replicate m l) d (replicate (e+1) d ++ replicate (e+2-m) l ++ h)
| .fork d a b => .fork d (view T a) (view T b)

def storeSide (d : Bool) (s : Slot) (r : Code) : Code :=
  match r with
  | .slot t =>
    if t.cost=s.cost then .slot (combine d s t) else .fork d (.slot s) r
  | .fork k (.slot t) u =>
    if k=d ∧ t.cost=s.cost then .fork d (.slot (combine d s t)) u else .fork d (.slot s) r
  | _ => .fork d (.slot s) r

def node (d : Bool) (a b : Code) : Code :=
  match a,b with
  | .slot s,r => storeSide d s r
  | r,.slot s => storeSide d s r
  | _,_ => .fork d a b

theorem store_ok (d : Bool) (s : Slot) (r : Code) (T : Int) :
    Same T (.fork d (model s T) (view T r)) (view T (storeSide d s r)) := by
  unfold storeSide
  split
  · next t =>
    split
    · next h => exact fuse d s t h T
    · exact sameTree _ _
  · next k t u =>
    split
    · next h =>
      obtain ⟨rfl,h⟩ := h
      exact (rotate k T _ _ _).trans (pair k (fuse k s t h T) (sameTree _ _))
    · exact sameTree _ _
  · exact sameTree _ _

theorem node_ok (d : Bool) (a b : Code) (T : Int) :
    Same T (.fork d (view T a) (view T b)) (view T (node d a b)) := by
  unfold node
  split
  · exact store_ok _ _ _ _
  · exact (swap _ _ _ _).trans (store_ok _ _ _ _)
  · exact sameTree _ _

def spider (d l : Int) (e : Nat) (thick : Bool) (h : Bag) : Code :=
  if d=l ∧ h=replicate h.length d then
    .slot ⟨d,2*(e+2)+h.length,0,if thick then 1 else e+1,by split <;> constructor <;> omega⟩
  else .terminal d l e thick h

theorem spider_ok (d l : Int) (e : Nat) (thick : Bool) (h : Bag) (T : Int) :
    Same T (view T (.terminal d l e thick h)) (view T (spider d l e thick h)) := by
  unfold spider;split
  · next p =>
    obtain ⟨rfl,f⟩ := p
    constructor
    · rw [view,view,mass,labels]
      refine (terminal_perm _ _ _ _ _ (by repeat' first | split | omega)).trans ?_
      dsimp only
      rw [show 2*(e+2)+h.length=(e+2)+(e+2)+h.length by omega,←rep (e+2+(e+2)) h.length,←rep (e+2) (e+2)]
      exact (Perm.refl _).append (Perm.of_eq f)
    · intro i j R
      rw [view,view,tip_routes,uniform_needs,accepts]
      rfl
  · exact sameTree _ _

def build (f : Rate) : Input → Int → Code
| .v,p => .slot ⟨f [] p,1,0,0,by decide⟩
| .split d a b,p =>
  let A := build (sub f false) a (if d then p+vertices b else p)
  let B := build (sub f true) b (if d then p+vertices a else p)
  node d A B
| .spider thick e b a,p =>
  let k := e+2
  let head := if b then degrees a (p+k) else []
  spider (f [] (bodies p k thick head)) (f [] (legs p k thick)) e thick (head.map (f []))

theorem compile_ok (f : Rate) (x : Input) (p T : Int) :
    Same T (quoted f T x p) (view T (build f x p)) := by
  induction x generalizing f p with
  | v =>
    rw [quoted,build,view]
    have k : need ⟨f [] p,1,0,0,by decide⟩ T = 0 := by simp [need]
    rw [model,k]
    exact sameTree _ _
  | spider => exact spider_ok _ _ _ _ _ _
  | split d a b ia ib =>
    rw [quoted,branch,build]
    cases d <;> simp only [if_true,Bool.false_eq_true,if_false] <;> split
    all_goals first
      | exact (pair _ (ia _ _) (ib _ _)).trans (node_ok _ _ _ _)
      | exact (swap _ _ _ _).trans ((pair _ (ia _ _) (ib _ _)).trans (node_ok _ _ _ _))

end Compact.Jump
#print axioms Compact.Jump.compile_ok
