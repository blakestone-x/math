import Quadratic.Diagonal
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def spike (a s : F) : ℚ := if s= -a then 1 else 0

theorem spike_sum (a : F) : ∑ s : F,spike F a s=1 := by simp [spike]

theorem spike_product_sum (a c : F) :
    ∑ s : F,spike F a s*spike F c s=(if a=c then 1 else 0) := by
  by_cases h : a=c
  · subst c
    have he (s : F) : spike F a s*spike F a s=spike F a s := by unfold spike;split_ifs <;> norm_num
    simp_rw [he]
    simp [spike_sum]
  · rw [if_neg h]
    apply Finset.sum_eq_zero
    intro s _
    unfold spike
    by_cases ha : s= -a
    · have hc : s≠ -c := by intro hh;apply h; simpa [ha] using hh
      simp [ha,h]
    · simp [ha]

theorem spike_pair_sum (a c : F) (A B J L : ℚ) :
    ∑ s : F,(A+J*spike F a s)*(B+L*spike F c s)=
      (Fintype.card F:ℚ)*A*B+J*B+A*L+J*L*(if a=c then 1 else 0) := by
  have h (s : F) : (A+J*spike F a s)*(B+L*spike F c s)=
      A*B+(J*B)*spike F a s+(A*L)*spike F c s+(J*L)*(spike F a s*spike F c s) := by ring
  simp_rw [h,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,←Finset.mul_sum,spike_sum,spike_product_sum,mul_one]
  ring

def oddBase (alpha : F) : ℚ := if alpha=0 then Fintype.card F else Kakeya.b F
def oddJump (alpha : F) : ℚ := if alpha=0 then 1-(Fintype.card F:ℚ) else 0

def evenBase (alpha : F) : ℚ := if alpha=0 then Fintype.card F else (Fintype.card F:ℚ)/2
def evenJump (alpha : F) : ℚ := if alpha=0 then 1-(Fintype.card F:ℚ) else (Fintype.card F:ℚ)/2

theorem uni_odd_spike (alpha a s : F) (hodd : Fintype.card F%2=1) :
    (uniCard F alpha a s:ℚ)=oddBase F alpha+oddJump F alpha*spike F a s := by
  by_cases h : alpha=0
  · subst alpha
    rw [uni_linear]
    simp only [oddBase,oddJump,spike]
    by_cases hs : s= -a <;> simp [hs]
  · simp [oddBase,oddJump,h,uni_odd_quad F alpha a s h hodd]

theorem uni_even_spike (alpha a s : F) (h2 : (2:F)=0) :
    (uniCard F alpha a s:ℚ)=evenBase F alpha+evenJump F alpha*spike F a s := by
  by_cases h : alpha=0
  · subst alpha
    rw [uni_linear]
    simp only [evenBase,evenJump,spike]
    by_cases hs : s= -a <;> simp [hs]
  · rw [uni_even_quad F alpha a s h h2]; unfold evenBase evenJump spike; simp [h]; split_ifs <;> ring

theorem odd_diagonal_formula (alpha beta a c : F) (hodd : Fintype.card F%2=1) :
    ((K F (diagonal F alpha beta a c)).card:ℚ)=
      (Fintype.card F:ℚ)*oddBase F alpha*oddBase F beta+
      oddJump F alpha*oddBase F beta+oddBase F alpha*oddJump F beta+
      oddJump F alpha*oddJump F beta*(if a=c then 1 else 0) := by
  rw [diagonal_card,Nat.cast_sum]
  push_cast
  simp_rw [uni_odd_spike F _ _ _ hodd]
  exact spike_pair_sum F a c _ _ _ _

theorem even_diagonal_formula (alpha beta a c : F) (h2 : (2:F)=0) :
    ((K F (diagonal F alpha beta a c)).card:ℚ)=
      (Fintype.card F:ℚ)*evenBase F alpha*evenBase F beta+
      evenJump F alpha*evenBase F beta+evenBase F alpha*evenJump F beta+
      evenJump F alpha*evenJump F beta*(if a=c then 1 else 0) := by
  rw [diagonal_card,Nat.cast_sum]
  push_cast
  simp_rw [uni_even_spike F _ _ _ h2]
  exact spike_pair_sum F a c _ _ _ _

theorem odd_diagonal_lower (alpha beta a c : F) (hodd : Fintype.card F%2=1) :
    Fintype.card F*(Kakeya.b F)^2≤(K F (diagonal F alpha beta a c)).card := by
  have hq : 3≤Fintype.card F := by have h : 1<Fintype.card F := Fintype.one_lt_card;omega
  have hq' : (3:ℚ)≤Fintype.card F := by exact_mod_cast hq
  apply_mod_cast (show (Fintype.card F:ℚ)*(Kakeya.b F:ℚ)^2≤((K F (diagonal F alpha beta a c)).card:ℚ) by
    rw [odd_diagonal_formula F _ _ _ _ hodd]
    unfold oddBase oddJump
    by_cases ha : alpha=0 <;> by_cases hb : beta=0 <;> by_cases hc : a=c <;>
      simp [ha,hb,hc,Kakeya.b_formula F hodd] <;>
      nlinarith [mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-3 by linarith) (sq_nonneg (Fintype.card F:ℚ)),
        mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-3 by linarith) (show (0:ℚ)≤(Fintype.card F:ℚ) by positivity)])

theorem even_diagonal_lower (alpha beta a c : F) (h2 : (2:F)=0) :
    (Fintype.card F)^2*(Fintype.card F+2)≤4*(K F (diagonal F alpha beta a c)).card := by
  have hq : 2≤Fintype.card F := Fintype.one_lt_card
  have hq' : (2:ℚ)≤Fintype.card F := by exact_mod_cast hq
  apply_mod_cast (show (Fintype.card F:ℚ)^2*((Fintype.card F:ℚ)+2)≤4*((K F (diagonal F alpha beta a c)).card:ℚ) by
    rw [even_diagonal_formula F _ _ _ _ h2]
    unfold evenBase evenJump
    by_cases ha : alpha=0 <;> by_cases hb : beta=0 <;> by_cases hc : a=c <;>
      simp [ha,hb,hc] <;>
      nlinarith [mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-2 by linarith) (sq_nonneg (Fintype.card F:ℚ)),
        mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-2 by linarith) (show (0:ℚ)≤(Fintype.card F:ℚ) by positivity)])

end Quadratic

#print axioms Quadratic.spike
#print axioms Quadratic.spike_sum
#print axioms Quadratic.spike_product_sum
#print axioms Quadratic.spike_pair_sum
#print axioms Quadratic.oddBase
#print axioms Quadratic.oddJump
#print axioms Quadratic.evenBase
#print axioms Quadratic.evenJump
#print axioms Quadratic.uni_odd_spike
#print axioms Quadratic.uni_even_spike
#print axioms Quadratic.odd_diagonal_formula
#print axioms Quadratic.even_diagonal_formula
#print axioms Quadratic.odd_diagonal_lower
#print axioms Quadratic.even_diagonal_lower
