import Resources
namespace Compact.Packed
/- Normalized charges for the model, in units of one bounded collection
of RAM primitives. Nothing here assigns costs to a C++ program. -/
structure Machine (n w q B K : Nat) : Prop where
  positive : 0 < w
  bits : w ≤ 128*q
  index : rank n ≤ w
  ceiling : 2^w ≤ 4*n
  macroSize : w^4 ≤ 1024*B

variable {n w q B K j J : Nat}
def price (K : Nat) := 1280*K + 8192*K^3 + K
-- Pair adjacent short groups or records before charging their mass.
-- The constant absorbs the unpaired first/end records by charging them
-- to the root or to a fork of at least that scale.
inductive Call (n w q B K j : Nat) : Nat → Nat → Prop
| make {x y records portions boundaries : Nat}
    (walk : Walk j K q n n x)
    (small : Region w K (2^j) q n y)
    (recSize : 2^j * records ≤ K*n)
    (pieces : w*portions ≤ K*n)
    (groups : boundaries*B ≤ K*n) :
    Call n w q B K j (x+y+records) (portions+boundaries*w^2)

theorem call_cost {a b : Nat} (m : Machine n w q B K) (h : Call n w q B K j a b) :
    2^j*a ≤ (j+2)*(price K*n) ∧ w*b ≤ 1025*(K*n) := by
  have wp := m.positive
  have large := m.bits
  cases h with
  | @make x y r p d walk small sz pieces groups =>
    have u := decision walk (Nat.le_trans m.index large) (by omega)
    have v := region_cost wp large small
    have z := boundary wp m.macroSize groups
    constructor
    · have e := Nat.mul_le_mul_right (8192*K^3*n+K*n) (show 1 ≤ j+2 by omega)
      rw [Nat.one_mul,Nat.mul_add] at e
      unfold price
      rw [Nat.mul_add,Nat.mul_add (2^j), Nat.add_mul _ K n,Nat.add_mul _ _ n,
          Nat.mul_add (j+2),Nat.mul_add (j+2)]
      omega
    · rw [Nat.mul_add];omega

inductive Calls (n w q B K j : Nat) : Nat → Nat → Nat → Prop
| stop : Calls n w q B K j 0 0 0
| more {a b c d k} : Call n w q B K j a b → Calls n w q B K j k c d →
    Calls n w q B K j (k+1) (a+c) (b+d)

theorem calls_cost {k a b : Nat} (m : Machine n w q B K)
    (h : Calls n w q B K j k a b) :
    2^j*a ≤ (j+2)*(k*(price K*n)) ∧ w*b ≤ k*(1025*(K*n)) := by
  induction h with
  | stop => simp
  | @more a b c d k h _ ih =>
    have := call_cost m h
    rw [Nat.mul_add, Nat.succ_mul k,Nat.mul_add (j+2),Nat.mul_add w,Nat.succ_mul k]
    omega

inductive Refinements (n w q B K J : Nat) : Nat → Nat → Nat → Prop
| stop : Refinements n w q B K J J 0 0
| next {a b c d j k} : k ≤ K → Calls n w q B K j k a b →
    Refinements n w q B K J (j+1) c d →
    Refinements n w q B K J j (a+c) (b+d)

theorem refinements_cost {a b : Nat} (m : Machine n w q B K)
    (h : Refinements n w q B K J j a b) :
    2^j*a ≤ 2*((j+3)*(K*(price K*n))) ∧ w*b ≤ (J-j)*(K*(1025*(K*n))) ∧ j ≤ J := by
  induction h with
  | stop => simp
  | @next a b c d j k small t _ ih =>
    obtain ⟨z,r⟩ := calls_cost m t
    have p := Nat.le_trans z (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ small))
    have u := Nat.le_trans r (Nat.mul_le_mul_right _ small)
    obtain ⟨v,s,l⟩ := ih
    rw [Nat.pow_succ,Nat.mul_right_comm] at v
    rw [show j+1+3=j+3+1 by omega,Nat.succ_mul (j+3),Nat.succ_mul (j+2)] at v
    rw [Nat.mul_add,Nat.succ_mul (j+2),Nat.mul_add w,show J-j=J-(j+1)+1 by omega,
      Nat.succ_mul (J-(j+1))]
    omega

-- K is a fixed structural constant, independent of the input size.
def factor (K : Nat) :=
  134*K*price K + 2*K*(1025*K) + 4 + K

theorem linear_time {a b c d k keys per i t : Nat}
    (m : Machine n w q B K) (height : J ≤ w) (scale : w*(J+2) ≤ 128*2^J)
    (count0 : k ≤ K*w) (top : Calls n w q B K J k a b)
    (fine : Refinements n w q B K J 0 c d)
    (code : keys ≤ 2^i) (page : per ≤ 2^t) (bits : i+t ≤ w) :
    a+b+c+d+keys*per+K*n ≤ factor K*n := by
  have h := tables m.ceiling code page bits
  obtain ⟨x,y⟩ := calls_cost m top
  obtain ⟨f,r,_⟩ := refinements_cost m fine
  simp only [Nat.pow_zero,Nat.one_mul,Nat.sub_zero] at f r
  have a0 : a ≤ 128*K*(price K*n) := by
    have p := Nat.le_trans x (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ count0))
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^J from Nat.pow_pos (by decide))
    apply Nat.le_trans p
    rw [show (J+2)*(K*w*(price K*n)) = w*(J+2)*(K*(price K*n)) by ac_rfl]
    exact Nat.le_trans (Nat.mul_le_mul_right _ scale) (Nat.le_of_eq (by ac_rfl))
  have b0 : b ≤ K*(1025*(K*n)) := by
    apply Nat.le_of_mul_le_mul_left _ m.positive
    exact Nat.le_trans y (Nat.le_trans (Nat.mul_le_mul_right _ count0) (Nat.le_of_eq (by ac_rfl)))
  have d0 := Nat.le_of_mul_le_mul_left (Nat.le_trans r (Nat.mul_le_mul_right _ height)) m.positive
  unfold factor
  simp only [Nat.add_mul,Nat.mul_assoc] at a0 ⊢
  omega
end Compact.Packed
#print axioms Compact.Packed.linear_time
