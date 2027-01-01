import Schedule
namespace Compact.Packed

theorem restore_add (x k y : Nat) : (min x k + y) + (x-k) = x+y := by omega

theorem cube (r : Nat) : (r+1)^3 ≤ 64*2^r := by
  induction r with
  | zero => decide
  | succ r ih =>
    by_cases h : 3 ≤ r
    · have p := Nat.pow_le_pow_left (show 4*(r+1+1) ≤ 5*(r+1) by omega) 3
      rw [Nat.mul_pow,Nat.mul_pow] at p
      rw [Nat.pow_succ 2]
      rw [show (4:Nat)^3=64 by decide,show (5:Nat)^3=125 by decide] at p
      omega
    · have a := Nat.pow_le_pow_left (show r+1+1 ≤ 4 by omega) 3
      have b : 0 < 2^(r+1) := Nat.pow_pos (by decide)
      omega

/-- A depth-limited forest of disjoint parallel parts, with a separate
local cost at a sequential step. Used twice, for paths and priorities. -/
inductive Layers (localCost : Nat → Nat → Prop) : Nat → Nat → Nat → Prop
| empty (h n) : Layers localCost h n 0
| beside {h n m a b} : Layers localCost h n a → Layers localCost h m b →
    Layers localCost h (n+m) (a+b)
| descend {h n a b} : localCost n a → Layers localCost h n b →
    Layers localCost (h+1) n (a+b)

theorem layers {p : Nat → Nat → Prop} {d n a k z : Nat}
    (rate : ∀ n c, p n c → z*c ≤ k*n)
    (t : Layers p d n a) : z*a ≤ d*(k*n) := by
  induction t with
  | empty => simp
  | beside _ _ ih ii =>
    rw [Nat.mul_add,Nat.mul_add k,Nat.mul_add];omega
  | descend h _ ih =>
    have := rate _ _ h
    rw [Nat.mul_add,Nat.succ_mul]
    omega

def short (w A : Nat) := A*(rank w + 1)
def Region (w A g q : Nat) :=
  Layers (Layers (fun n c => (g*q)*c ≤ short w A*n) (short w A)) (short w A)

theorem region_cost {w A g q n c : Nat} (hw : 0 < w) (hq : w ≤ 128*q)
    (t : Region w A g q n c) :
    g*c ≤ 8192*A^3*n := by
  have b := cube (rank w)
  have r : (rank w+1)^3 ≤ 8192*q := by
    have e : 2^(rank w) ≤ w := Nat.log2_self_le (by omega)
    omega
  have a : (g*q)*c ≤ short w A * (short w A * short w A * n) := by
    apply layers _ t
    intro l u h
    rw [Nat.mul_assoc (short w A)]
    exact layers (fun _ _ x => x) h
  apply Nat.le_of_mul_le_mul_left _ (show 0 < q by omega)
  rw [show q*(g*c)=(g*q)*c by ac_rfl]
  refine Nat.le_trans a ?_
  rw [show short w A * (short w A * short w A * n) = (rank w+1)^3*(A^3*n) by
    unfold short; simp only [Nat.pow_succ,Nat.pow_zero,Nat.mul_one]; ac_rfl]
  exact Nat.le_trans (Nat.mul_le_mul_right _ r) (Nat.le_of_eq (by ac_rfl))

-- The table construction budget includes the whole page at every digit.
theorem tables {w n keys per k b : Nat} (width : 2^w ≤ 4*n)
    (code : keys ≤ 2^k) (page : per ≤ 2^b) (bits : k+b ≤ w) :
    keys * per ≤ 4*n := by
  apply Nat.le_trans (Nat.mul_le_mul code page)
  rw [←Nat.pow_add]
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide) bits) width

theorem boundary {w n B m : Nat} (pos : 0 < w) (size : w^4 ≤ 1024*B)
    (charge : m*B ≤ n) : w*(m*w^2) ≤ 1024*n := by
  have b : w^3 ≤ 1024*B := Nat.le_trans (Nat.pow_le_pow_right pos (by decide : 3 ≤ 4)) size
  rw [show w*(m*w^2)=m*w^3 by rw [Nat.pow_succ w 2]; ac_rfl]
  apply Nat.le_trans (Nat.mul_le_mul_left m b)
  rw [Nat.mul_left_comm]
  exact Nat.mul_le_mul_left _ charge
end Compact.Packed
#print axioms Compact.Packed.restore_add
#print axioms Compact.Packed.region_cost
#print axioms Compact.Packed.tables
#print axioms Compact.Packed.boundary
