import Mathlib.Tactic

namespace Factored

abbrev Digits (B L : ℕ) := Fin L → Fin B

def value {B : ℕ} : {L : ℕ} → Digits B L → ℕ
  | 0,_ => 0
  | _+1,x => (x 0).val + B * value (Fin.tail x)

theorem value_lt {B L : ℕ} (_hB : 0 < B) (x : Digits B L) : value x < B^L := by
  induction L with
  | zero => simp [value]
  | succ L ih =>
    simp only [value,pow_succ]
    have h₁ := (x 0).isLt
    have h₂ := ih (Fin.tail x)
    nlinarith

def encode (B : ℕ) (hB : 0 < B) : (L n : ℕ) → Digits B L
  | 0,_ => Fin.elim0
  | L+1,n => Fin.cons ⟨n % B,Nat.mod_lt _ hB⟩ (encode B hB L (n/B))

theorem encode_value {B L : ℕ} (hB : 0 < B) (n : ℕ) (hn : n < B^L) :
    value (encode B hB L n) = n := by
  induction L generalizing n with
  | zero =>
    simp only [pow_zero] at hn
    simp [value,show n = 0 by omega]
  | succ L ih =>
    have H : n/B < B^L := (Nat.div_lt_iff_lt_mul hB).2 (by simpa [pow_succ] using hn)
    simp only [value,encode,Fin.cons_zero,Fin.tail_cons,ih _ H]
    exact Nat.mod_add_div n B

theorem value_injective {B L : ℕ} (hB : 0 < B) :
    Function.Injective (value (B := B) (L := L)) := by
  induction L with
  | zero =>
    intro x y _; funext i; exact Fin.elim0 i
  | succ L ih =>
    intro x y h
    simp only [value] at h
    have hh := congrArg (fun n => n % B) h
    simp only [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (x 0).isLt,
      Nat.mod_eq_of_lt (y 0).isLt] at hh
    have ht : value (Fin.tail x) = value (Fin.tail y) :=
      Nat.mul_left_cancel hB (by omega)
    rw [← Fin.cons_self_tail x,← Fin.cons_self_tail y,show x 0 = y 0 from Fin.ext hh,ih ht]

-- Every recursive step is one explicit bounded-arity digit constraint, with
-- an extra existential bounded carry; the base is the final carry equation.
def Carry {B C : ℕ} (d e : ℕ) : {L : ℕ} → Fin C → Fin C →
    Digits B L → Digits B L → Digits B L → Prop
  | 0,c,q,_,_,_ => c = q
  | _+1,c,q,x,y,z =>
    ∃ k : Fin C, d*(x 0).val + e*(y 0).val + c.val = (z 0).val + B*k.val ∧
      Carry d e k q (Fin.tail x) (Fin.tail y) (Fin.tail z)

theorem carry_exact {B C L d e : ℕ} (c q : Fin C) (x y z : Digits B L)
    (h : Carry d e c q x y z) :
    d*value x + e*value y + c.val = value z + B^L*q.val := by
  induction L generalizing c with
  | zero =>
    simp only [Carry] at h
    simp [value,h]
  | succ L ih =>
    obtain ⟨k,hk,hr⟩ := h
    have ht := ih k (Fin.tail x) (Fin.tail y) (Fin.tail z) hr
    simp only [value,pow_succ]
    calc
      _ = d*(x 0).val+e*(y 0).val+c.val+B*(d*value (Fin.tail x)+e*value (Fin.tail y)) := by ring
      _ = (z 0).val+B*(d*value (Fin.tail x)+e*value (Fin.tail y)+k.val) := by rw [hk]; ring
      _ = _ := by rw [ht]; ring

theorem carry_complete {B C L d e : ℕ} (hB : 0 < B) (hde : d+e ≤ C)
    (c q : Fin C) (x y z : Digits B L)
    (h : d*value x + e*value y + c.val = value z + B^L*q.val) :
    Carry d e c q x y z := by
  induction L generalizing c with
  | zero =>
    exact Fin.ext (by simpa [value] using h)
  | succ L ih =>
    let s := d*(x 0).val + e*(y 0).val + c.val
    have hs : s < C*B := by
      dsimp [s]
      have hx := (x 0).isLt
      have hy := (y 0).isLt
      have hc := c.isLt
      have hx' : d*(x 0).val+d ≤ d*B := by
        have H := Nat.mul_le_mul_left d (show (x 0).val+1 ≤ B by omega)
        simpa [Nat.mul_add] using H
      have hy' : e*(y 0).val+e ≤ e*B := by
        have H := Nat.mul_le_mul_left e (show (y 0).val+1 ≤ B by omega)
        simpa [Nat.mul_add] using H
      have hd := Nat.mul_le_mul_right (B-1) hde
      nlinarith
    let k : Fin C := ⟨s/B,(Nat.div_lt_iff_lt_mul hB).2 hs⟩
    have heq : s + B*(d*value (Fin.tail x)+e*value (Fin.tail y)) =
        (z 0).val + B*(value (Fin.tail z)+B^L*q.val) := by
      simp only [value,pow_succ] at h
      dsimp [s]
      linear_combination h
    have hm := congrArg (fun v => v%B) heq
    simp only [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (z 0).isLt] at hm
    have hk : s = (z 0).val+B*k.val := by
      rw [← hm]
      exact (Nat.mod_add_div s B).symm
    have htail : d*value (Fin.tail x)+e*value (Fin.tail y)+k.val =
        value (Fin.tail z)+B^L*q.val := by
      apply Nat.mul_left_cancel hB
      rw [hk] at heq
      linear_combination heq
    exact ⟨k,hk,ih k _ _ _ htail⟩

theorem carry_iff {B C L d e : ℕ} (hB : 0 < B) (hde : d+e ≤ C)
    (c q : Fin C) (x y z : Digits B L) :
    Carry d e c q x y z ↔ d*value x+e*value y+c.val = value z+B^L*q.val :=
  ⟨carry_exact c q x y z,carry_complete hB hde c q x y z⟩


def CarryArray {B C L : ℕ} (d e : ℕ) (c q : Fin C)
    (x y z : Digits B L) : Prop :=
  ∃ a : Fin (L+1) → Fin C, a 0 = c ∧ a (Fin.last L) = q ∧
    ∀ i : Fin L, d*(x i).val+e*(y i).val+(a i.castSucc).val =
      (z i).val+B*(a i.succ).val

theorem carry_array_iff {B C L d e : ℕ} (c q : Fin C) (x y z : Digits B L) :
    Carry d e c q x y z ↔ CarryArray d e c q x y z := by
  induction L generalizing c with
  | zero =>
    constructor
    · intro h
      exact ⟨fun _ => c,rfl,h,fun i => Fin.elim0 i⟩
    · rintro ⟨a,hc,hq,_⟩
      have he : Fin.last 0 = 0 := by apply Fin.ext; rfl
      rw [he,hc] at hq
      exact hq
  | succ L ih =>
    constructor
    · rintro ⟨k,hk,hr⟩
      obtain ⟨a,ha,hq,ht⟩ := (ih k _ _ _).1 hr
      refine ⟨Fin.cons c a,by simp,?_,?_⟩
      · rw [← Fin.succ_last]; simpa using hq
      · intro i
        refine Fin.cases ?_ (fun j => ?_) i
        · simpa [ha] using hk
        · simpa [Fin.castSucc_succ,Fin.tail] using ht j
    · rintro ⟨a,ha,hq,ht⟩
      refine ⟨a (0 : Fin (L+1)).succ,?_,(ih _ _ _ _).2 ?_⟩
      · simpa [ha] using ht 0
      · refine ⟨Fin.tail a,rfl,?_,?_⟩
        · simpa [Fin.tail,Fin.succ_last] using hq
        · intro j
          simpa [Fin.tail,Fin.castSucc_succ] using ht j.succ

theorem digit_add_iff {B L : ℕ} (hB : 0 < B) (x y z : Digits B L) :
    CarryArray (C := 2) 1 1 0 0 x y z ↔ value x + value y = value z := by
  rw [← carry_array_iff,carry_iff hB (by decide : 1+1 ≤ 2)]
  simp

theorem digit_multiply_add_iff {B L : ℕ} (hB : 0 < B) (a d : Fin B)
    (x y z : Digits B L) :
    CarryArray d.val 0 a ⟨0,hB⟩ x y z ↔ d.val*value x+a.val = value z := by
  rw [← carry_array_iff,carry_iff hB (show d.val+0 ≤ B by have := d.isLt; omega)]
  simp

end Factored

#print axioms Factored.value_lt
#print axioms Factored.encode_value
#print axioms Factored.value_injective
#print axioms Factored.carry_exact
#print axioms Factored.carry_complete
#print axioms Factored.carry_iff
#print axioms Factored.carry_array_iff
#print axioms Factored.digit_add_iff
#print axioms Factored.digit_multiply_add_iff
