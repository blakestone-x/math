import ABPReverse
open Nat Finset BigOperators Polynomial
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace ABP
def periodLength (m d : ℕ) : ℕ := m * ∏ p ∈ m.primeFactors, p^(Nat.log p (d+1))
lemma periodLength_pos (m d : ℕ) (hm : 0 < m) : 0 < periodLength m d := by
  unfold periodLength
  apply Nat.mul_pos hm
  apply Finset.prod_pos
  intro p hp
  exact Nat.pow_pos (Nat.prime_of_mem_primeFactors hp).pos
theorem periodLength_polynomial_bound (m d : ℕ) : periodLength m d ≤ m*(d+1)^m.primeFactors.card := by
  unfold periodLength
  gcongr
  calc
    _  ≤  ∏ p ∈ m.primeFactors, (d+1) := by
      apply Finset.prod_le_prod'
      intro p hp
      exact Nat.pow_log_le_self p (by omega)
    _ = _ := by simp
lemma periodLength_factorization (m d p : ℕ) (hm : m≠0) (hp : p∈m.primeFactors) :
    m.factorization p + Nat.log p (d+1)  ≤  (periodLength m d).factorization p := by
  have hP := Nat.prime_of_mem_primeFactors hp
  let U := ∏ q ∈ m.primeFactors, q^(Nat.log q (d+1))
  have hU : U≠0 := by
    apply (Nat.ne_of_gt _)
    apply Finset.prod_pos
    intro q hq
    exact Nat.pow_pos (Nat.prime_of_mem_primeFactors hq).pos
  have hdiv : p^(Nat.log p (d+1)) ∣ U := Finset.dvd_prod_of_mem _ hp
  have hlog := (hP.pow_dvd_iff_le_factorization hU).mp hdiv
  unfold periodLength
  change m.factorization p + Nat.log p (d+1)  ≤  (m*U).factorization p
  rw [Nat.factorization_mul hm hU,Finsupp.add_apply]
  omega
theorem periodLength_choose_dvd (m d j : ℕ) (hm : 0 < m) (hj : 0 < j) (hjd : j ≤ d) :
    m ∣ (periodLength m d).choose j := by
  let L := periodLength m d
  have hL : 0 < L := periodLength_pos m d hm
  by_cases hc : j ≤ L
  · have hC : 0 < L.choose j := Nat.choose_pos hc
    have hC' : 0 < (L-1).choose (j-1) := Nat.choose_pos (by omega)
    have he : L*(L-1).choose (j-1)=L.choose j*j := by
      have h := Nat.add_one_mul_choose_eq (L-1) (j-1)
      simpa [show L-1+1=L by omega,show j-1+1=j by omega] using h
    apply (Nat.factorization_le_iff_dvd hm.ne' hC.ne').mp
    intro p
    change m.factorization p ≤ (L.choose j).factorization p
    by_cases hp : p∈m.primeFactors
    · have hP := Nat.prime_of_mem_primeFactors hp
      have hJdvd : p^(j.factorization p) ∣ j := (hP.pow_dvd_iff_le_factorization hj.ne').mpr le_rfl
      have hJ : j.factorization p ≤ Nat.log p (d+1) :=
        Nat.le_log_of_pow_le hP.one_lt ((Nat.le_of_dvd hj hJdvd).trans (by omega))
      have hLfac := periodLength_factorization m d p hm.ne' hp
      have hh := congrArg (fun v : ℕ => v.factorization p) he
      dsimp only at hh
      rw [Nat.factorization_mul hL.ne' hC'.ne',Nat.factorization_mul hC.ne' hj.ne',
          Finsupp.add_apply,Finsupp.add_apply] at hh
      change m.factorization p+Nat.log p (d+1) ≤ L.factorization p at hLfac
      omega
    · have hz : m.factorization p=0 := by
        apply Finsupp.notMem_support_iff.mp
        simpa [Nat.support_factorization] using hp
      simp [hz]
  · have he : L.choose j=0 := Nat.choose_eq_zero_of_lt (by omega)
    simp [L,he]
variable {R : Type*} [CommRing R] [DecidableEq R]
theorem periodLength_coeff (m d : ℕ) [CharP R m] (hm : 0 < m) (i : ℕ) (hi : i ≤ d) :
    (((1+X:R[X])^(periodLength m d)).coeff i)=if i=0 then 1 else 0 := by
  rw [Polynomial.coeff_one_add_X_pow]
  split_ifs with h
  · subst i; simp
  · exact (CharP.cast_eq_zero_iff R m _).2 (periodLength_choose_dvd m d i hm (by omega) hi)
theorem periodLength_mul_prefix (m d : ℕ) [CharP R m] (hm : 0 < m)
    (f : R[X]) (i : ℕ) (hi : i ≤ d) :
    (((1+X:R[X])^(periodLength m d))*f).coeff i=f.coeff i := by
  rw [Polynomial.coeff_mul]
  rw [Finset.sum_eq_single (0,i)]
  · simp [periodLength_coeff m d hm 0 (by omega)]
  · intro k hk hki
    rcases k with ⟨a,b⟩
    have hab : a+b=i := by simpa using hk
    have ha : a ≤ d := by omega
    have h0 : a≠0 := by
      intro h
      subst a
      have hbi : b=i := by omega
      exact hki (Prod.ext rfl hbi)
    simp [periodLength_coeff m d hm a ha,h0]
  · simp
theorem run_steps_balance (n : ℕ) (a : R) (ha : a≠0) (f : Coeffs R)
    (hf : degreeTop n a f) (t : ℕ) :
    (run n f t).1+t=n+(run n f t).2.1 := by
  induction t with
  | zero => simp [run]
  | succ t ih =>
    have hh := reverse_state_family n a ha f hf t
    rw [run]
    generalize he : run n f t = s at hh ih ⊢
    rcases s with ⟨d,k,g⟩
    dsimp only at hh ih
    unfold next
    dsimp only
    split_ifs with hz
    · have hd := (zero_step_degreeTop d a ha g hh.2.1 hz).1
      dsimp only
      omega
    · dsimp only
      omega
theorem periodLength_no_drop_return (m d : ℕ) [CharP R m] (hm : 0 < m)
    (a : R) (ha : a≠0) (f : R[X]) (hf : degreeTop d a f.coeff)
    (hd : (run d f.coeff (periodLength m d)).1=d) :
    (polyStep^[periodLength m d] f)=f := by
  let L := periodLength m d
  have hb := run_steps_balance d a ha f.coeff hf L
  change (run d f.coeff L).1=d at hd
  have hk : (run d f.coeff L).2.1=L := by omega
  have hh := actual_polynomial_reverse_state_family d a ha f hf L
  dsimp only at hh
  rw [hd,hk] at hh
  ext i
  by_cases hi : i ≤ d
  · have h := hh.2.2 (d-i) (by omega)
    rw [periodLength_mul_prefix m d hm (revPoly d f) (d-i) (by omega)] at h
    simp [revPoly_coeff,reverse,show d-i ≤ d by omega,show d-(d-i)=i by omega] at h
    exact h
  · rw [hh.2.1.2 i (by omega),hf.2 i (by omega)]
#print axioms periodLength_polynomial_bound
#print axioms periodLength_choose_dvd
#print axioms periodLength_coeff
#print axioms periodLength_mul_prefix
#print axioms run_steps_balance
#print axioms periodLength_no_drop_return
end ABP

namespace ABP
open Nat Finset BigOperators Polynomial
variable {R : Type*} [CommRing R] [DecidableEq R]
def timeBound (m n : ℕ) : ℕ := ∑ d ∈ range (n+1), periodLength m d
lemma timeBound_polynomial (m n : ℕ) :
    timeBound m n ≤ m*(n+1)^(m.primeFactors.card+1) := by
  unfold timeBound
  calc
    _  ≤  ∑ _d ∈ range (n+1), m*(n+1)^m.primeFactors.card := by
      apply Finset.sum_le_sum
      intro d hd
      exact (periodLength_polynomial_bound m d).trans (Nat.mul_le_mul_left m (Nat.pow_le_pow_left (by simp at hd; omega) _))
    _ = _ := by simp [pow_succ,Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
lemma timeBound_add (m n d : ℕ) (hd : d < n) : periodLength m n+timeBound m d ≤ timeBound m n := by
  unfold timeBound
  calc
    _ ≤ periodLength m n + ∑ i ∈ range n, periodLength m i := by
      apply Nat.add_le_add_left
      exact Finset.sum_le_sum_of_subset (Finset.range_subset_range.mpr (by omega))
    _ = _ := by rw [Finset.sum_range_succ]; omega
theorem accelerated_stopping_time_bound (m n : ℕ) [CharP R m] (hm : 0 < m)
    (a : R) (ha : a≠0) (f : R[X]) (hf : degreeTop n a f.coeff) :
    ∃ j ≤ timeBound m n, ∃ ℓ>0, (polyStep^[ℓ] ((polyStep^[j] f)))=(polyStep^[j] f) := by
  induction n using Nat.strong_induction_on generalizing f with
  | h n ih =>
    let L := periodLength m n
    have hL : 0 < L := periodLength_pos m n hm
    let d := (run n f.coeff L).1
    have hh := actual_polynomial_reverse_state_family n a ha f hf L
    dsimp only at hh
    change d ≤ n ∧ degreeTop d a (polyStep^[L] f).coeff ∧ _ at hh
    by_cases hd : d=n
    · refine ⟨0,by omega,L,hL,?_⟩
      simpa using periodLength_no_drop_return m n hm a ha f hf hd
    · have hd' : d < n := lt_of_le_of_ne hh.1 hd
      obtain ⟨j,hj,ℓ,hℓ,hper⟩ := ih d hd' (polyStep^[L] f) hh.2.1
      have hbound := timeBound_add m n d hd'
      change L+timeBound m d ≤ timeBound m n at hbound
      refine ⟨j+L,by omega,ℓ,hℓ,?_⟩
      simpa only [Function.iterate_add_apply] using hper
#print axioms timeBound_polynomial
#print axioms accelerated_stopping_time_bound
end ABP
