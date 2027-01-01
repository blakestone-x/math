import Optimize
namespace Compact.Engine
open Packed List
/- Count two costs outside the cursor model. Count one site list per
dispatch, with repetitions. Count wall by the number of nonempty
cases in the recursion on B ++ A ++ offers T B. -/
def wallItems (A B : Bag) (T : Int) := (B ++ A ++ offers T B).length
def volume (q : Nat) (T : Int) : Tree → Tail → Nat × Nat
| .tip ..,_ => (0,0)
| .fork d l r,u =>
  let L := labels l
  let R := labels r
  let a := side d true T L R u
  let b := side d false T R L u
  let x := if pass q d a then volume q T l (child q d L a) else (0,0)
  let y := if pass q d b then volume q T r (child q d R b) else (0,0)
  (a.points.length+b.points.length+x.1+y.1,
    wallItems L R T+wallItems R L T+x.2+y.2)

theorem site_width (d : Bool) (T : Int) (L R : Bag) (u : Tail) :
    (side d true T L R u).points.length + (side d false T R L u).points.length ≤
      3 * L.length := by
  cases d <;> simp [side,sparse,sites,offers] <;> omega

theorem wall_width (T : Int) (L R : Bag) :
    wallItems L R T + wallItems R L T = 3*(L.length+R.length) := by
  simp [wallItems,offers];omega

theorem budget_split {l r : Nat} (p : 0 < l) (h : l ≤ r) :
    3*l + 3*(l*rank l) + 3*(r*rank r) ≤ 3*((l+r)*rank (l+r)) := by
  have a := Nat.mul_le_mul_left l (dropRank p (show 2*l ≤ l+r by omega))
  have b := Nat.mul_le_mul_left r (monoRank (by omega : 0 < r) (show r ≤ l+r by omega))
  rw [Nat.mul_add,Nat.mul_one] at a
  rw [Nat.add_mul];omega

theorem site_total {t : Tree} (o : Oriented t) (q : Nat) (T : Int) (u : Tail) :
    (volume q T t u).1 ≤ 3*(size t * rank (size t)) := by
  induction t generalizing u with
  | tip => exact Nat.zero_le _
  | fork d l r il ir =>
    obtain ⟨e,ol,orr⟩ := o
    have x := il ol (child q d (labels l) (side d true T (labels l) (labels r) u))
    have y := ir orr (child q d (labels r) (side d false T (labels r) (labels l) u))
    rw [show size (.fork d l r) = size l+size r from length_append]
    refine Nat.le_trans ?_ (budget_split (positive l) e)
    have w := site_width d T (labels l) (labels r) u
    unfold size at *
    simp only [volume]
    split <;> split <;> omega

def comb (c : Int) : Nat → Tree
| 0 => .tip [] c []
| n+1 => .fork true (.tip [] c []) (comb c n)

theorem comb_size (c : Int) (n : Nat) : size (comb c n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [comb,show size (.fork true (.tip [] c []) (comb c n)) = 1+size (comb c n)
      from length_append]
    omega

theorem comb_oriented (c : Int) (n : Nat) : Oriented (comb c n) := by
  induction n with
  | zero => trivial
  | succ n ih => exact ⟨positive (comb c n),True.intro,ih⟩

theorem comb_wall (c : Int) (q n : Nat) (T : Int) (u : Tail) :
    2*(volume q T (comb c n) u).2 = 3*n*(n+3) := by
  induction n generalizing u with
  | zero => rfl
  | succ n ih =>
    rw [comb,volume]
    simp only [pass,Bool.true_or,if_true,volume,wall_width]
    have z := ih (child q true (labels (comb c n))
      (side true false T (labels (comb c n)) (labels (.tip [] c [])) u))
    have b : (labels (comb c n)).length = n+1 := comb_size c n
    have one : (labels (.tip [] c [])).length = 1 := rfl
    rw [b,one]
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul] at z ⊢
    omega

def complete : Nat → Input
| 0 => .v
| n+1 => .split true .v (complete n)

theorem complete_size (n : Nat) : vertices (complete n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [complete,vertices,vertices,ih];omega

theorem complete_comb (n : Nat) (p T : Int) :
    compileTree T (complete n) p = comb (p+n) n := by
  induction n generalizing p with
  | zero => simp [complete,compileTree,comb]
  | succ n ih =>
    simp only [complete,compileTree,vertices,if_true,complete_size,branch,comb,ih]
    rw [if_pos (show _ ≤ _ from positive _)]
    rw [show p+↑(n+1:Nat) = p+1+n by omega]
    rfl

theorem separation (q n : Nat) (T : Int) (u : Tail) :
    2*(volume q T (compileTree T (complete n) 0) u).2 = 3*n*(n+3) := by
  rw [complete_comb,comb_wall]
end Compact.Engine
#print axioms Compact.Engine.site_total
#print axioms Compact.Engine.separation
