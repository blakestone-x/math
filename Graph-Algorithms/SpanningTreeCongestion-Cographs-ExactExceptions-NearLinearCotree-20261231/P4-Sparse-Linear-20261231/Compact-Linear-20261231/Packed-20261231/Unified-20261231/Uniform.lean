import Fuse
namespace Compact.Jump
open List Engine

structure Slot where
  cost : Int
  n : Nat
  cheap : Nat
  dear : Nat
  ok : cheap < n ∧ dear < n
deriving Repr

def need (a : Slot) (T : Int) :=
  if a.cost+a.cost ≤ T then a.cheap else a.dear

def model (a : Slot) (T : Int) : Tree :=
  .tip (replicate (need a T) a.cost) a.cost (replicate (a.n-1-need a T) a.cost)

theorem room (a : Slot) (T : Int) : need a T < a.n := by
  unfold need;split <;> have := a.ok <;> omega

theorem rep (m n : Nat) (c : Int) : replicate m c ++ replicate n c = replicate (m+n) c := by
  exact eq_replicate_iff.mpr ⟨by simp,by simp⟩

theorem mass (a : Slot) (T : Int) :
    labels (model a T) = replicate a.n a.cost := by
  simp only [model,labels,←replicate_succ,rep]
  rw [show need a T+(a.n-1-need a T+1)=a.n by have := room a T;omega]

theorem accepts (a : Slot) (T : Int) (i : Nat) (R : Bag) :
    someRoute T (model a T) i R ↔ (need a T:Int) ≤ qty R a.cost := by
  unfold model;rw [tip_routes,uniform_needs]

def combine (d : Bool) (a b : Slot) : Slot :=
  ⟨a.cost,a.n+b.n,
   if d then min (a.cheap-b.n) (b.cheap-a.n) else min (a.cheap+b.n) (b.cheap+a.n),
   if d then min a.dear b.dear else min (a.dear+b.n) (b.dear+a.n),
   by have := a.ok;have := b.ok;split <;> constructor <;> omega⟩

theorem leave (a : Slot) (T : Int) (i : Nat) (R : Bag) (n : Nat) :
    useSide T false (replicate n a.cost) R (someRoute T (model a T) i) ↔
      (n:Int)+need a T ≤ qty R a.cost := by
  simp only [useSide,Bool.false_eq_true,if_false,model,tip_routes]
  rw [paid_then,rep,uniform_needs,Int.natCast_add]

theorem fuse (d : Bool) (a b : Slot) (e : b.cost=a.cost) (T : Int) :
    Same T (.fork d (model a T) (model b T)) (model (combine d a b) T) := by
  refine ⟨by rw [labels,mass,mass,mass,e,rep];exact .refl _,?_⟩
  intro i j R
  rw [fork_routes,mass,mass,accepts]
  have := nonneg R a.cost
  cases d with
  | false =>
    rw [e,leave,←e,leave]
    simp only [need,combine,e,Bool.false_eq_true,if_false]
    split <;> omega
  | true =>
    simp only [useSide,if_true,accepts,offers,map_replicate,qplus,constant_qty,need,combine,e]
    by_cases h : a.cost+a.cost ≤ T
    · simp only [if_pos h,if_pos (by omega : a.cost ≤ T-a.cost)]
      omega
    · simp only [if_neg h,if_neg (by omega : ¬a.cost ≤ T-a.cost)]
      omega

end Compact.Jump
#print axioms Compact.Jump.fuse
