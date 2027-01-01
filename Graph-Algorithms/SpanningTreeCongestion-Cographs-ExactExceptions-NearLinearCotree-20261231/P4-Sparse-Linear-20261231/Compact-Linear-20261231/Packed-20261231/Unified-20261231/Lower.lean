import TileRAM
namespace Compact.Machine
open Engine Packed List
-- Count the small forks visited on the heavy path alone. The guard
-- is the one controlling the right continuation of drive.
def heavy (tab : Array Data) (j q : Nat) (T : Int) : Tree → Tail → Nat
| .tip ..,_ => 0
| .fork d l r,u =>
  let big := decide (2^j ≤ size l)
  let c := applyJob tab big q d (labels r) (side d false T (labels r) (labels l) u)
  (if big then 0 else 1) + (if c.keep then heavy tab j q T r c.state else 0)

theorem heavy_clique (n : Nat) (tab : Array Data) (j q : Nat) (p T : Int)
    (f : Rate) (u : Tail) (hj : 0 < j) :
    heavy tab j q T (quoted f T (complete n) p) u = n := by
  have e : ¬ 2^j ≤ 1 := by have := Nat.lt_two_pow_self (n:=j);omega
  induction n generalizing p f u with
  | zero => rfl
  | succ n ih =>
    rw [complete,quoted,branch]
    have h : size (quoted (sub f false) T .v (if true = true then p+vertices (complete n) else p)) ≤
        size (quoted (sub f true) T (complete n) (if true=true then p+vertices .v else p)) :=
      positive _
    rw [if_pos h,heavy]
    have z (x : Bag) (a : Job) : (applyJob tab false q true x a).keep = true := by
      simp [applyJob,fire]
    have one (f : Rate) (k : Int) : size (quoted f T .v k) = 1 := rfl
    simp only [one,decide_eq_false e,Bool.false_eq_true,if_false,z,if_true,ih]
    omega

def confirmations (x : Input) (tab : Array Data) : Nat → Shelf → Nat → Nat → Nat
| 0,_,_,_ => 0
| j+1,s,l,h =>
  let book := s.headD []
  let k := (askR (issue tab x (j+1) book) 4 l h).limit
  let t := quoted (indexRate x (j+1) book) k x 0
  heavy tab (j+1) (widthQ x) k t (qty (labels t)) +
    confirmations x tab j s.tail (2*k-6) (2*k+8)

theorem confirmation_cost (n : Nat) (tab : Array Data) (j : Nat) (s : Shelf) (l h : Nat) :
    confirmations (complete n) tab j s l h = j*n := by
  induction j generalizing s l h with
  | zero => simp [confirmations]
  | succ j ih =>
    rw [confirmations]
    simp only [heavy_clique _ _ _ _ _ _ _ _ (Nat.succ_pos j),ih,Nat.succ_mul]
    omega

theorem scalar_obstruction (n : Nat) :
    let x := complete n
    let j := firstLevel x
    confirmations x (init (widthQ x)) j (tower x j) 0 6 = (n+1).log2*n := by
  simp only [confirmation_cost,firstLevel,rank,complete_size]
end Compact.Machine
#print axioms Compact.Machine.scalar_obstruction
