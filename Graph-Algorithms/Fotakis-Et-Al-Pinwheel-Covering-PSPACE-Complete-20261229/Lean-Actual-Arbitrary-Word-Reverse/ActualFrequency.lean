import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Tiling
import Frequencies
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
open scoped BigOperators
namespace PinwheelGap
variable {A : Type*} [DecidableEq A]

def freq (word : ℤ→A) (P : ℕ) (i : A) : ℚ := ((Occ word P i).card:ℚ)/P

theorem freq_nonneg (word : ℤ→A) (P : ℕ) (i : A) : 0≤freq word P i := by unfold freq; positivity

theorem freq_present {word : ℤ→A} {P : ℕ} {i : A} (h : 0<freq word P i) : (Occ word P i).Nonempty := by
  by_contra hn
  have he := Finset.not_nonempty_iff_eq_empty.mp hn
  simp [freq,he] at h

theorem gap_minimum (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (d : ℤ)
    (hmin : ∀ n m,n<m→word n=i→word m=i→d≤m-n) (r : ℤ) (hr : r∈Occ word P i) : d≤(gap word P hP hp i r:ℤ) := by
  have hri := (occ_mem.mp hr).2.2
  rw [gap_eq_next word P hP hp i r hri]
  have hspec := next_gap_spec word P hP hp i r hri
  have hh := hmin r (r+(nextGap word P hP hp i r hri:ℤ)) (by have h:=hspec.1; omega) hri hspec.2
  omega

theorem frequency_cap (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (d : ℤ) (hd : 0<d)
    (hmin : ∀ n m,n<m→word n=i→word m=i→d≤m-n) : freq word P i≤1/(d:ℚ) := by
  have hPq : 0<(P:ℚ) := by exact_mod_cast hP
  have hdq : 0<(d:ℚ) := by exact_mod_cast hd
  by_cases h : (Occ word P i).Nonempty
  · have hsum := gaps_sum_period word P hP hp i h
    have hh : ∑ r∈Occ word P i,d≤∑ r∈Occ word P i,(gap word P hP hp i r:ℤ) := Finset.sum_le_sum (fun r hr=>gap_minimum word P hP hp i d hmin r hr)
    simp only [Finset.sum_const,nsmul_eq_mul,←Nat.cast_sum] at hh
    rw [hsum] at hh
    unfold freq
    apply (div_le_div_iff₀ hPq hdq).mpr
    simp only [one_mul]
    exact_mod_cast (by simpa using hh : ((Occ word P i).card:ℤ)*d≤P)
  · have he := Finset.not_nonempty_iff_eq_empty.mp h
    simp [freq,he,le_of_lt hdq]

theorem frequencies_sum [Fintype A] (word : ℤ→A) (P : ℕ) (hP : 0<P) : ∑ i,freq word P i=1 := by
  have hcnt : ∑ i,(Occ word P i).card=P := by
    unfold Occ
    simp_rw [Finset.card_filter]
    rw [Finset.sum_comm]
    have hh : ∀ n:ℤ,(∑ i:A,(if word n=i then (1:ℕ) else 0))=1 := by intro n; simp
    simp_rw [hh]
    simp [Int.card_Ico]
  unfold freq
  simp_rw [div_eq_mul_inv]
  rw [←Finset.sum_mul,←Nat.cast_sum,hcnt]
  exact mul_inv_cancel₀ (by exact_mod_cast hP.ne')

theorem period_deviation (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (B δ : ℚ) (hδ : 0≤δ)
    (hmin : ∀ r∈Occ word P i,B-δ≤(gap word P hP hp i r:ℚ)) (h : (Occ word P i).Nonempty) :
    (∑ r∈Occ word P i,|(gap word P hP hp i r:ℚ)-B|)/P ≤1-freq word P i*(B-δ)+δ*freq word P i := by
  have hsum := gaps_sum_period word P hP hp i h
  have hPq : 0<(P:ℚ) := by exact_mod_cast hP
  have hh : (∑ r∈Occ word P i,|(gap word P hP hp i r:ℚ)-B|)≤∑ r∈Occ word P i,((gap word P hP hp i r:ℚ)-(B-δ)+δ) :=
    Finset.sum_le_sum (fun r hr=>PinwheelDyadic.deviation_term _ _ _ hδ (hmin r hr))
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,←Nat.cast_sum,hsum] at hh
  simp only [Finset.sum_const,nsmul_eq_mul] at hh
  apply (div_le_iff₀ hPq).mpr
  unfold freq
  field_simp [ne_of_gt hPq]
  linarith

variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

def payloadFreq (word : ℤ→I⊕(Fin k×Fin w)) (P : ℕ) (i : I) : ℚ := freq word P (Sum.inl i)

def covering (word : ℤ→I⊕(Fin k×Fin w)) (b δ : I→ℤ) : Prop := ∀ n m,n<m→word n=word m→PinwheelDyadic.minGap (w:=w) k b δ (word n)≤m-n

theorem payload_frequency_lower (word : ℤ→I⊕(Fin k×Fin w)) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (hw : 0<w)
    (b δ : I→ℤ) (hcov : covering word b δ) :
    (w:ℚ)/((w:ℚ)*2^k)≤∑ i,payloadFreq word P i := by
  have hall := frequencies_sum word P hP
  rw [Fintype.sum_sum_type] at hall
  have hclock : ∑ j:Fin k×Fin w,freq word P (Sum.inr j)≤1-1/(2:ℚ)^k := by
    rw [←PinwheelDyadic.exact_clock_density w k hw]
    apply Finset.sum_le_sum
    intro j _
    have hh := frequency_cap word P hP hp (Sum.inr j) (PinwheelDyadic.clockGap w k j) (PinwheelDyadic.clockGap_pos hw k j)
      (fun n m hnm hn hm=>by
        have h:=hcov n m hnm (hn.trans hm.symm)
        rw [hn] at h
        exact h)
    simpa [PinwheelDyadic.clockGap] using hh
  change (w:ℚ)/((w:ℚ)*2^k)≤∑ i,freq word P (Sum.inl i)
  have hwq : (w:ℚ)≠0 := by exact_mod_cast hw.ne'
  have he : (w:ℚ)/((w:ℚ)*2^k)=1/(2:ℚ)^k := by field_simp [hwq,pow_ne_zero _ (by decide : (2:ℚ)≠0)]
  rw [he]
  linarith
end PinwheelGap

#print axioms PinwheelGap.freq
#print axioms PinwheelGap.freq_nonneg
#print axioms PinwheelGap.freq_present
#print axioms PinwheelGap.gap_minimum
#print axioms PinwheelGap.frequency_cap
#print axioms PinwheelGap.frequencies_sum
#print axioms PinwheelGap.period_deviation
#print axioms PinwheelGap.payloadFreq
#print axioms PinwheelGap.covering
#print axioms PinwheelGap.payload_frequency_lower
