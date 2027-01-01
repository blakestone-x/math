import Aligned
namespace Compact.Packed
def rank (a : Nat) := a.log2
theorem monoRank {l h : Nat} (hl : 0 < l) (le : l ≤ h) : rank l ≤ rank h :=
  (Nat.le_log2 (by omega : h ≠ 0)).mpr (Nat.le_trans (Nat.log2_self_le (by omega)) le)
theorem dropRank {l h : Nat} (hl : 0 < l) (le : 2*l ≤ h) : rank l+1 ≤ rank h := by
  apply (Nat.le_log2 (by omega : h ≠ 0)).mpr
  rw [Nat.pow_succ]
  have := Nat.log2_self_le (by omega : l ≠ 0)
  unfold rank; omega

theorem density_rank {l H : Nat} (hl : 0 < l) (h : l ≤ H) (j : Nat) :
    2^j * H ≤ 2^(j+(rank H-rank l)+1)*l := by
  have := monoRank hl h
  have a := Nat.mul_le_mul_left (2^(j+(rank H-rank l)+1)) (Nat.log2_self_le (by omega : l ≠ 0))
  apply Nat.le_trans _ a
  rw [←Nat.pow_add,show j+(rank H-rank l)+1+l.log2=j+(H.log2+1) by unfold rank at *;omega,Nat.pow_add]
  exact Nat.mul_le_mul_left _ (Nat.le_of_lt Nat.lt_log2_self)

-- A stream pair may read the entire head mass, including repeated
-- reflections. Only the coordinate count is bounded by light weight.
def Fits (j K H l : Nat) (x y : List Nat) :=
  2^j * (x.length+y.length) ≤ K*l ∧ x.sum+y.sum ≤ K*H

def excess (q : Nat) (x y : List Nat) := rounds q x y - 2
theorem window_cost {j K H l : Nat} {x y : List Nat} (q : Nat)
    (hl : 0 < l) (h : l ≤ H) (p : Fits j K H l x y) :
    2^j * (excess q x y * q) ≤ 10*K*((j+1+(rank H-rank l))*l) := by
  let r := j+(rank H-rank l)+1
  let k := x.length+y.length
  have m := Nat.mul_le_mul_left K (density_rank hl h j)
  rw [Nat.mul_left_comm K, Nat.mul_left_comm K] at m
  have mass : 2^j * (x.sum+y.sum) ≤ 2^r*(K*l) :=
    Nat.le_trans (Nat.mul_le_mul_left _ p.2) m
  have b := (packed_scan q r pay x y 0).2
  have a : 2^r * (excess q x y * q) ≤
      2*(2^r*(2*r+1)*k+2*(x.sum+y.sum)) := by
    unfold excess k
    rw [Nat.sub_mul,Nat.mul_sub,Nat.mul_left_comm (2^r) 2 q]
    omega
  have s := Nat.mul_le_mul_left (2^r*(2*r+1)) p.1
  rw [←Nat.mul_assoc _ (2^j),Nat.mul_comm _ (2^j),Nat.mul_assoc (2^j)] at s
  have w := Nat.mul_le_mul_left (2^j) a
  rw [Nat.mul_left_comm (2^j) (2^r), Nat.mul_left_comm (2^j) 2, Nat.mul_add,
      Nat.mul_left_comm (2^j) 2] at w
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^r from Nat.pow_pos (by decide))
  have z : 2^r*(2*r+1)*(K*l) = 2*(2^r*(K*(r*l))) + 2^r*(K*l) := by
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one]
    ac_rfl
  rw [show j+1+(rank H-rank l)=r by unfold r;omega]
  rw [Nat.mul_assoc 10, Nat.mul_left_comm (2^r) 10]
  have g := Nat.mul_le_mul_left (2^r) (Nat.mul_le_mul_left K
    (show l ≤ r*l by simpa using Nat.mul_le_mul_right l (show 1 ≤ r by unfold r;omega)))
  unfold k at w
  omega

/-- Each fork selects arbitrary input words via its two lists of counts.
A collapsed subtree can be charged zero. Head sizes reset on light edges. -/
inductive Walk (j K q : Nat) : Nat → Nat → Nat → Prop
| stop (H n) : Walk j K q H n 0
| fork {H l b u v : Nat} {x y : List Nat}
    (pos : 0 < l) (light : l ≤ b) (fit : Fits j K H l x y)
    (left : Walk j K q l l u) (right : Walk j K q H b v) :
    Walk j K q H (l+b) (excess q x y + u + v)

def potential (j H n : Nat) := (rank H + (j+1)*rank n)*n
theorem fork_cost {H l b : Nat} (j : Nat)
    (pos : 0 < l) (light : l ≤ b) (le : l+b ≤ H) :
    (j+1+(rank H-rank l))*l + potential j l l + potential j H b ≤
      potential j H (l+b) := by
  have d := dropRank pos (show 2*l ≤ l+b by omega)
  have s := monoRank pos (show l ≤ H by omega)
  have a := Nat.mul_le_mul_right l (Nat.mul_le_mul_left (j+1) d)
  have c := Nat.mul_le_mul_right b (Nat.mul_le_mul_left (j+1)
    (monoRank (show 0<b by omega) (show b ≤ l+b by omega)))
  have e := Nat.mul_le_mul_right l s
  unfold potential
  rw [Nat.mul_add _ (rank l),Nat.mul_one,Nat.add_mul] at a
  rw [Nat.mul_add _ l b]
  simp only [Nat.add_mul,Nat.sub_mul] at *
  omega

theorem walk_cost {j K q H n u : Nat} (t : Walk j K q H n u) (h : n ≤ H) :
    2^j * (u*q) ≤ 10*K*potential j H n := by
  induction t with
  | stop => simp
  | @fork H l b u v x y p f m _ _ ih iz =>
    have a := ih (Nat.le_refl _)
    have c := iz (by omega)
    have d := window_cost q p (show l ≤ H by omega) m
    have w := Nat.mul_le_mul_left (10*K) (fork_cost j p f h)
    rw [Nat.mul_add,Nat.mul_add (10*K)] at w
    rw [Nat.add_mul,Nat.add_mul,Nat.mul_add,Nat.mul_add (2^j)]
    omega

theorem decision {j K q n u : Nat} (t : Walk j K q n n u)
    (large : rank n ≤ 128*q) (pos : q > 0) :
    2^j*u ≤ (j+2)*(1280*K*n) := by
  have h := walk_cost t (Nat.le_refl _)
  unfold potential at h
  rw [show rank n + (j+1)*rank n = (j+2)*rank n by rw [Nat.succ_mul (j+1)];omega] at h
  have s := Nat.mul_le_mul_left (10*K)
    (Nat.mul_le_mul_right n (Nat.mul_le_mul_left (j+2) large))
  apply Nat.le_of_mul_le_mul_left _ pos
  rw [show q*(2^j*u)=2^j*(u*q) by ac_rfl]
  apply Nat.le_trans h
  apply Nat.le_trans s
  rw [show 1280=10*128 by decide]
  exact Nat.le_of_eq (by ac_rfl)
end Compact.Packed
#print axioms Compact.Packed.window_cost
#print axioms Compact.Packed.walk_cost
#print axioms Compact.Packed.decision
