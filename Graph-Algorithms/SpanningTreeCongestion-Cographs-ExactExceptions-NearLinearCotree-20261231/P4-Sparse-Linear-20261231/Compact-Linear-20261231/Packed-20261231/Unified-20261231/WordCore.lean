import Concise
import Lookup
namespace Compact.Machine
open List Packed
/-- The remaining gamma payload is kept with its own leading one. -/
def pop (a : Nat) : Pair :=
  let k := a.log2
  let z := a - 2^k
  let r := k - (2 * (k-1-z.log2)+1)
  (z / 2^r - 1, 2^r + z % 2^r)

theorem pop_cons (x : Nat) (xs : List Nat) :
    pop (pack (x::xs)) = (x,pack xs) := by
  have l : (payload (x::xs)).log2 = Packed.span xs+(x+1).log2 := by
    rw [payload];exact log_shift _ _ _ (data_small _) (by omega)
  have e : pack (x::xs)-2^Packed.span (x::xs) = payload (x::xs) := by unfold pack;omega
  have d : Packed.span (x::xs)-(2*(Packed.span (x::xs)-1-(payload (x::xs)).log2)+1)=Packed.span xs := by
    rw [l,Packed.span,width];omega
  simp only [pop,sentinel,e,d]
  simp only [payload,Nat.mul_add_div (Nat.pow_pos (by decide : 0 < 2)),
    Nat.mul_add_mod,Nat.div_eq_of_lt (data_small xs),Nat.mod_eq_of_lt (data_small xs)]
  simp [pack]

def pushWord (a x : Nat) := a * 2^(width x) + (x+1)
theorem push_cons (xs : List Nat) (x : Nat) :
    pushWord (pack xs) x = pack (xs++[x]) := by
  rw [concatenate];simp [pushWord,Packed.span,payload]

/-- One field transition uses two pops, saturating PAY, and one append.
The fuel is a hard cap even for an invalid table index. -/
def kernel : Nat → Nat → Nat → Nat → Nat → Pair
| 0,_,_,c,out => (out,c)
| fuel+1,a,b,c,out =>
  if a≤1 || b≤1 then (out,c) else
    let x := pop a
    let y := pop b
    let k := c+y.1
    kernel fuel x.2 y.2 (k-x.1) (pushWord out (x.1-k))

theorem one_lt (x : Nat) (s : List Nat) : 1 < pack (x::s) := by
  have h := sentinel (x::s)
  rw [Packed.span,width] at h
  have e := Nat.log2_self_le (by
    unfold pack
    have : 0 < 2^Packed.span (x::s) := Nat.pow_pos (by decide)
    omega : pack (x::s) ≠ 0)
  exact Nat.lt_of_lt_of_le (Nat.lt_of_lt_of_le (by decide : 1 < 2^1)
    (Nat.pow_le_pow_right (by decide) (by omega))) e

theorem kernel_ok' (n : Nat) (x y s : List Nat) (c : Nat)
    (room : x.length ≤ n) (len : x.length=y.length) :
    kernel n (pack x) (pack y) c (pack s) =
      (pack (s++(scalar pay (x.zip y) c).1),(scalar pay (x.zip y) c).2) := by
  induction x generalizing n y s c with
  | nil =>
    cases n <;> simp [kernel,pack,Packed.span,payload,scalar]
  | cons i x ih =>
    cases n with
    | zero => simp at room
    | succ n =>
      cases y with
      | nil => simp at len
      | cons j y =>
        simp only [length_cons] at room len
        have a := one_lt i x
        have b := one_lt j y
        simp only [kernel,decide_eq_true_eq,Bool.or_eq_true,
          Nat.not_le.mpr a,Nat.not_le.mpr b,or_self,if_false,pop_cons,push_cons,zip_cons_cons,scalar,pay]
        rw [ih n y _ _ (by omega) (by omega)]
        simp

def splitReg : Nat → Nat → Nat → Pair
| 0,s,a => (s,a)
| n+1,s,a =>
  if a≤1 then (s,a) else
    let u := pop a
    splitReg n (pushWord s u.1) u.2

theorem cut_eq (n : Nat) (s x : List Nat) :
    splitReg n (pack s) (pack x) = (pack (s++x.take n),pack (x.drop n)) := by
  induction n generalizing s x with
  | zero => simp [splitReg]
  | succ n ih =>
    cases x with
    | nil => simp [splitReg,pack,Packed.span,payload]
    | cons a x =>
      rw [splitReg,if_neg (Nat.not_le.mpr (one_lt a x)),pop_cons];simp only [push_cons,ih]
      simp

def countReg : Nat → Nat → Nat
| 0,_ => 0
| n+1,a => if a ≤ 1 then 0 else countReg n (pop a).2+1

theorem count_eq (n : Nat) (x : List Nat) (h : x.length ≤ n) :
    countReg n (pack x)=x.length := by
  induction x generalizing n with
  | nil => cases n <;> simp [countReg,pack,Packed.span,payload]
  | cons a s ih =>
    cases n with
    | zero => simp at h
    | succ n =>
      rw [countReg,if_neg (Nat.not_le.mpr (one_lt a s)),pop_cons,ih]
      · rfl
      · simp_all

def radix (q : Nat) := 2^(q+1)
theorem small_ready {q a : Nat} (h : ready q a) (s : a < radix q) :
    Packed.span (unpack a) ≤ q := by
  rw [h.1] at s
  exact Nat.le_of_lt_succ ((word_fits _ _).mp s)

theorem wide_ready {q a : Nat} (h : ready q a) (s : ¬a < radix q) :
    (unpack a).length = 1 := by
  have r : q < Packed.span (unpack a) := by
    apply Nat.lt_of_not_ge
    intro k;apply s
    exact h.1.symm ▸ (word_fits _ _).mpr (Nat.lt_succ_of_le k)
  have z := h.2
  by_cases e : (unpack a).length = 0
  · rw [length_eq_zero_iff.mp e,Packed.span] at r;omega
  omega
end Compact.Machine
#print axioms Compact.Machine.kernel_ok'
#print axioms Compact.Machine.cut_eq
