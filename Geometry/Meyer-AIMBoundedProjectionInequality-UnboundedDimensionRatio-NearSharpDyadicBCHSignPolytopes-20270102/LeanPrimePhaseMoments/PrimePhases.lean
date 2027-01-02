import Mathlib.Analysis.Fourier.ZMod
import Mathlib.Tactic

noncomputable section
open scoped BigOperators ComplexConjugate
open AddChar
namespace MeyerPrime

theorem equal_sum_square_pair {K : Type*} [Field K] (h2:(2:K)≠0)
    (x y z w : K) (hs:x+y=z+w) (hq:x^2+y^2=z^2+w^2) :
    (x=z ∧ y=w) ∨ (x=w ∧ y=z) := by
  have hh:=congrArg (fun t:K=>t^2) hs
  have hp' : (2:K)*(x*y-z*w)=0:=by linear_combination hh-hq
  have hp : x*y=z*w:=sub_eq_zero.mp ((mul_eq_zero.mp hp').resolve_left h2)
  have hroot : (x-z)*(x-w)=0 := by linear_combination x*hs-hp
  rcases mul_eq_zero.mp hroot with h|h
  · have hz:=sub_eq_zero.mp h
    exact Or.inl ⟨hz,by rw [hz] at hs; exact add_left_cancel hs⟩
  · have hw:=sub_eq_zero.mp h
    exact Or.inr ⟨hw,by rw [hw,add_comm z w] at hs; exact add_left_cancel hs⟩

theorem equal_sum_square_pair_iff {K : Type*} [Field K] (h2:(2:K)≠0)
    (x y z w : K) :
    (x+y=z+w ∧ x^2+y^2=z^2+w^2) ↔ (x=z ∧ y=w) ∨ (x=w ∧ y=z) := by
  constructor
  · rintro ⟨hs,hq⟩; exact equal_sum_square_pair h2 x y z w hs hq
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · simp
    · simp [add_comm]

variable (p : Nat) [Fact p.Prime]

def phase (a b x : ZMod p) : ℂ := ZMod.stdAddChar (a*x^2+b*x)

theorem char_sum (t : ZMod p) :
    (∑ a:ZMod p,ZMod.stdAddChar (t*a))=if t=0 then (p:ℂ) else 0 := by
  split_ifs with h
  · simp [h,ZMod.card]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar p h)

theorem char_conj (x : ZMod p) : conj (ZMod.stdAddChar x)=ZMod.stdAddChar (-x) := by
  rw [ZMod.stdAddChar_apply,ZMod.stdAddChar_apply,← Circle.coe_inv_eq_conj,AddChar.map_neg_eq_inv]

theorem char_double_sum (u v : ZMod p) :
    (∑ a:ZMod p,∑ b:ZMod p,ZMod.stdAddChar (a*u+b*v))=
      if u=0 ∧ v=0 then (p:ℂ)^2 else 0 := by
  simp_rw [AddChar.map_add_eq_mul,← Finset.mul_sum,mul_comm _ u,mul_comm _ v,char_sum]
  rw [← Finset.sum_mul,char_sum]
  split_ifs <;> simp_all [pow_two]

theorem phase_pair_correlation (x y : ZMod p) :
    (∑ a:ZMod p,∑ b:ZMod p,phase p a b x*conj (phase p a b y))=
      if x=y then (p:ℂ)^2 else 0 := by
  unfold phase
  simp_rw [char_conj,← AddChar.map_add_eq_mul]
  have he (a b : ZMod p) : a*x^2+b*x + -(a*y^2+b*y)=a*(x^2-y^2)+b*(x-y):=by ring
  simp_rw [he]
  rw [char_double_sum]
  by_cases h:x=y
  · simp [h]
  · rw [if_neg (fun hh=>h (sub_eq_zero.mp hh.2)),if_neg h]

theorem oddPrime_two_ne_zero (hp : 2<p) : (2:ZMod p) ≠0 := by
  intro h
  have hd : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp h
  exact (not_le_of_gt hp) (Nat.le_of_dvd (by decide) hd)

theorem phase_four_correlation (h2:(2:ZMod p)≠0) (x y z w : ZMod p) :
    (∑ a:ZMod p,∑ b:ZMod p,phase p a b x*phase p a b y*conj (phase p a b z)*conj (phase p a b w))=
      if (x=z ∧ y=w) ∨ (x=w ∧ y=z) then (p:ℂ)^2 else 0 := by
  unfold phase
  simp_rw [char_conj,← AddChar.map_add_eq_mul]
  have he (a b : ZMod p) :
      a*x^2+b*x + (a*y^2+b*y) + -(a*z^2+b*z) + -(a*w^2+b*w)=
        a*(x^2+y^2-z^2-w^2)+b*(x+y-z-w):=by ring
  simp_rw [he]
  rw [char_double_sum]
  have h : (x^2+y^2-z^2-w^2=0 ∧ x+y-z-w=0) ↔ (x=z ∧ y=w) ∨ (x=w ∧ y=z) := by
    rw [sub_sub,sub_sub,sub_eq_zero,sub_eq_zero,and_comm,equal_sum_square_pair_iff h2]
  by_cases hh:(x=z ∧ y=w) ∨ (x=w ∧ y=z)
  · rw [if_pos (h.mpr hh),if_pos hh]
  · rw [if_neg (fun h'=>hh (h.mp h')),if_neg hh]

end MeyerPrime

namespace MeyerPrime
open scoped BigOperators ComplexConjugate
open AddChar
variable (p : Nat) [Fact p.Prime]

abbrev PhaseParam := ZMod p×ZMod p
def phaseSample (q : PhaseParam p) (x : ZMod p) : ℂ:=phase p q.1 q.2 x
def phaseLinear (v : ZMod p→ℂ) (q : PhaseParam p) : ℂ:=∑ x,v x*phaseSample p q x

theorem phaseSample_pair (x y : ZMod p) :
    (∑ q:PhaseParam p,phaseSample p q x*conj (phaseSample p q y))=if x=y then (p:ℂ)^2 else 0 := by
  rw [Fintype.sum_prod_type]
  exact phase_pair_correlation p x y

theorem phaseSample_four (h2:(2:ZMod p)≠0) (x y z w : ZMod p) :
    (∑ q:PhaseParam p,phaseSample p q x*phaseSample p q y*conj (phaseSample p q z)*conj (phaseSample p q w))=
      if (x=z ∧ y=w) ∨ (x=w ∧ y=z) then (p:ℂ)^2 else 0 := by
  rw [Fintype.sum_prod_type]
  exact phase_four_correlation p h2 x y z w

theorem prime_second_complex (v : ZMod p→ℂ) :
    (∑ q:PhaseParam p,phaseLinear p v q*conj (phaseLinear p v q))=
        (p:ℂ)^2*(∑ x,v x*conj (v x)) := by
  classical
  let S:=ZMod p
  have he (q:PhaseParam p) : phaseLinear p v q*conj (phaseLinear p v q)=
      ∑ r:S×S, (v r.1*conj (v r.2))*(phaseSample p q r.1*conj (phaseSample p q r.2)) := by
    unfold phaseLinear
    rw [map_sum,Finset.sum_mul,Fintype.sum_prod_type]
    simp_rw [Finset.mul_sum,map_mul]
    apply Finset.sum_congr rfl; intro x _
    apply Finset.sum_congr rfl; intro y _
    ring
  simp_rw [he]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum,phaseSample_pair]
  rw [Fintype.sum_prod_type,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  simp only [mul_ite,mul_zero]
  rw [Finset.sum_eq_single x]
  · simp; ring
  · intro y _ hy; simp [Ne.symm hy]
  · simp

def primePairCoeff {I : Type*} [DecidableEq I] (x y z w : I) : ℂ :=
  if (x=z ∧ y=w) ∨ (x=w ∧ y=z) then 1 else 0

theorem prime_pairCoeff_expand {I : Type*} [DecidableEq I] (x y z w : I) :
    primePairCoeff x y z w =
    (if x=z ∧ y=w then 1 else 0)+(if x=w ∧ y=z then 1 else 0)-
      (if x=y ∧ y=z ∧ z=w then 1 else 0) := by
  have he : (x=z ∧ y=w)∧(x=w ∧ y=z) ↔ x=y ∧ y=z ∧ z=w := by aesop
  unfold primePairCoeff
  by_cases h1:x=z ∧ y=w <;> by_cases h2:x=w ∧ y=z
  · rw [if_pos (Or.inl h1),if_pos h1,if_pos h2,if_pos (he.mp ⟨h1,h2⟩)]
    ring
  · rw [if_pos (Or.inl h1),if_pos h1,if_neg h2,if_neg (fun hh=>h2 (he.mpr hh).2)]
    ring
  · rw [if_pos (Or.inr h2),if_neg h1,if_pos h2,if_neg (fun hh=>h1 (he.mpr hh).1)]
    ring
  · rw [if_neg (fun h=>h.elim h1 h2),if_neg h1,if_neg h2,if_neg (fun hh=>h1 (he.mpr hh).1)]
    ring

theorem prime_pairing_sum {I : Type*} [Fintype I] [DecidableEq I] (v : I→ℂ) :
    (∑ x:I,∑ y:I,∑ z:I,∑ w:I,v x*v y*conj (v z)*conj (v w)*primePairCoeff x y z w)=
    2*(∑ x,v x*conj (v x))^2-∑ x,(v x*conj (v x))^2 := by
  classical
  let A:ℂ:=∑ x,v x*conj (v x)
  have h1 : (∑ x:I,∑ y:I,∑ z:I,∑ w:I,v x*v y*conj (v z)*conj (v w)*(if x=z ∧ y=w then 1 else 0))=A^2 := by
    have he (x y z:I) : (∑ w:I,v x*v y*conj (v z)*conj (v w)*(if x=z ∧ y=w then 1 else 0))=
        if x=z then v x*v y*conj (v z)*conj (v y) else 0 := by
      by_cases h:x=z <;> simp [h,mul_ite]
    simp_rw [he]
    have hz (x y:I) : (∑ z:I,if x=z then v x*v y*conj (v z)*conj (v y) else 0)=
        (v x*conj (v x))*(v y*conj (v y)) := by simp; ring
    simp_rw [hz,← Finset.mul_sum,← Finset.sum_mul]
    rw [pow_two]
  have h2 : (∑ x:I,∑ y:I,∑ z:I,∑ w:I,v x*v y*conj (v z)*conj (v w)*(if x=w ∧ y=z then 1 else 0))=A^2 := by
    rw [← h1]
    apply Finset.sum_congr rfl; intro x _
    apply Finset.sum_congr rfl; intro y _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro z _
    apply Finset.sum_congr rfl; intro w _
    ring
  have h3 : (∑ x:I,∑ y:I,∑ z:I,∑ w:I,v x*v y*conj (v z)*conj (v w)*(if x=y ∧ y=z ∧ z=w then 1 else 0))=
      ∑ x,(v x*conj (v x))^2 := by
    apply Finset.sum_congr rfl
    intro x _
    have he (y z:I) : (∑ w:I,v x*v y*conj (v z)*conj (v w)*(if x=y ∧ y=z ∧ z=w then 1 else 0)) = (if x=y ∧ y=z then v x*v y*conj (v z)*conj (v z) else 0) := by
      by_cases h : x=y ∧ y=z
      · simp [h,mul_ite]
      · simp [show ∀ w:I, ¬(x=y ∧ y=z ∧ z=w) from fun w hh=>h ⟨hh.1,hh.2.1⟩,h]
    simp_rw [he]
    have hz (y:I) : (∑ z:I,if x=y ∧ y=z then v x*v y*conj (v z)*conj (v z) else 0)=if x=y then v x*v y*conj (v y)*conj (v y) else 0 := by
      by_cases h:x=y <;> simp [h]
    simp_rw [hz]
    rw [Finset.sum_eq_single x]
    · simp; ring
    · intro y _ hy; simp [Ne.symm hy]
    · simp
  simp_rw [prime_pairCoeff_expand,mul_sub,mul_add,Finset.sum_sub_distrib,Finset.sum_add_distrib]
  rw [h1,h2,h3]
  change A^2+A^2-_=2*A^2-_
  ring

theorem prime_fourth_complex (h2:(2:ZMod p)≠0) (v : ZMod p→ℂ) :
    (∑ q:PhaseParam p,(phaseLinear p v q*conj (phaseLinear p v q))^2)=
        (p:ℂ)^2*(2*(∑ x,v x*conj (v x))^2-∑ x,(v x*conj (v x))^2) := by
  classical
  let S:=ZMod p
  have he (q:PhaseParam p) : (phaseLinear p v q*conj (phaseLinear p v q))^2=
      ∑ r:S×S×S×S, (v r.1*v r.2.1*conj (v r.2.2.1)*conj (v r.2.2.2))*
        (phaseSample p q r.1*phaseSample p q r.2.1*conj (phaseSample p q r.2.2.1)*conj (phaseSample p q r.2.2.2)) := by
    unfold phaseLinear
    rw [mul_pow]
    simp only [map_sum,map_mul]
    have sq (f:S→ℂ) : (∑ x,f x)^2=∑ x,∑ y,f x*f y := by rw [pow_two,Finset.sum_mul]; simp_rw [Finset.mul_sum]
    rw [sq,sq]
    simp_rw [Finset.sum_mul,Finset.mul_sum]
    simp_rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl; intro x _
    apply Finset.sum_congr rfl; intro y _
    apply Finset.sum_congr rfl; intro z _
    apply Finset.sum_congr rfl; intro w _
    ring
  simp_rw [he]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum,phaseSample_four p h2]
  simp_rw [Fintype.sum_prod_type]
  rw [← prime_pairing_sum v]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro x _
  apply Finset.sum_congr rfl; intro y _
  apply Finset.sum_congr rfl; intro z _
  apply Finset.sum_congr rfl; intro w _
  unfold primePairCoeff
  split <;> ring

end MeyerPrime

#print axioms MeyerPrime.equal_sum_square_pair
#print axioms MeyerPrime.equal_sum_square_pair_iff
#print axioms MeyerPrime.phase
#print axioms MeyerPrime.char_sum
#print axioms MeyerPrime.char_conj
#print axioms MeyerPrime.char_double_sum
#print axioms MeyerPrime.phase_pair_correlation
#print axioms MeyerPrime.oddPrime_two_ne_zero
#print axioms MeyerPrime.phase_four_correlation
#print axioms MeyerPrime.PhaseParam
#print axioms MeyerPrime.phaseSample
#print axioms MeyerPrime.phaseLinear
#print axioms MeyerPrime.phaseSample_pair
#print axioms MeyerPrime.phaseSample_four
#print axioms MeyerPrime.prime_second_complex
#print axioms MeyerPrime.primePairCoeff
#print axioms MeyerPrime.prime_pairCoeff_expand
#print axioms MeyerPrime.prime_pairing_sum
#print axioms MeyerPrime.prime_fourth_complex
