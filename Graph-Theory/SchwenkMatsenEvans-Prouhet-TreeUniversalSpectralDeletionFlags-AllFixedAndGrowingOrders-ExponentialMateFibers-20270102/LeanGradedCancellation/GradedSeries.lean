import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace TreeSeries
open PowerSeries Polynomial Finset
open scoped PowerSeries Polynomial BigOperators fwdDiff
noncomputable section

def unitOfOne {A : Type*} [CommRing A] (U : PowerSeries A) (h:PowerSeries.constantCoeff U=1) : (PowerSeries A)ˣ :=
  ⟨U,PowerSeries.invOfUnit U 1,PowerSeries.mul_invOfUnit U 1 h,PowerSeries.invOfUnit_mul U 1 h⟩

def logDeriv {A : Type*} [CommRing A] (u : (PowerSeries A)ˣ) : PowerSeries A :=
    PowerSeries.derivative A (↑u : PowerSeries A)*↑u⁻¹

theorem logDeriv_mul {A : Type*} [CommRing A] (u v : (PowerSeries A)ˣ) :
    logDeriv (u*v)=logDeriv u+logDeriv v := by
  unfold logDeriv
  rw [Units.val_mul,Derivation.leibniz]
  simp only [smul_eq_mul]
  simp only [mul_inv_rev,Units.val_mul]
  calc
    _ = (↑u⁻¹ * ↑u)*(PowerSeries.derivative A (↑v:PowerSeries A)*↑v⁻¹)+
      (↑v⁻¹ * ↑v)*(PowerSeries.derivative A (↑u:PowerSeries A)*↑u⁻¹) := by ring
    _ = _ := by simp [add_comm]

theorem logDeriv_one {A : Type*} [CommRing A] : logDeriv (1:(PowerSeries A)ˣ)=0 := by
  simp [logDeriv]

theorem logDeriv_inv {A : Type*} [CommRing A] (u : (PowerSeries A)ˣ) : logDeriv u⁻¹= -logDeriv u := by
  have h:=logDeriv_mul u u⁻¹
  rw [mul_inv_cancel,logDeriv_one] at h
  exact eq_neg_of_add_eq_zero_right h.symm

theorem logDeriv_pow {A : Type*} [CommRing A] (u : (PowerSeries A)ˣ) (n : ℕ) :
    logDeriv (u^n)=n • logDeriv u := by
  induction n with
  | zero=>simp [logDeriv_one]
  | succ n ih=>rw [pow_succ,logDeriv_mul,ih,succ_nsmul]

theorem logDeriv_zpow {A : Type*} [CommRing A] (u : (PowerSeries A)ˣ) (n : ℤ) :
    logDeriv (u^n)=n • logDeriv u := by
  cases n with
  | ofNat n=>simpa using logDeriv_pow u n
  | negSucc n=>
    change logDeriv (u ^ (-((n+1:ℕ):ℤ)))=(-((n+1:ℕ):ℤ)) • logDeriv u
    rw [zpow_neg,zpow_natCast,logDeriv_inv,logDeriv_pow,neg_smul]
    simp

theorem logDeriv_prod {A I : Type*} [CommRing A] (s : Finset I) (u : I→(PowerSeries A)ˣ) :
    logDeriv (∏i∈s,u i)=∑i∈s,logDeriv (u i) := by
  classical
  induction s using Finset.induction_on with
  | empty=>simp [logDeriv_one]
  | @insert a s ha ih=>rw [Finset.prod_insert ha,Finset.sum_insert ha,logDeriv_mul,ih]

theorem inverse_coeff_degree {A : Type*} [CommRing A] (U : PowerSeries A[X])
    (hdeg:∀n,(PowerSeries.coeff n U).natDegree≤n) (n : ℕ) :
    (PowerSeries.coeff n (PowerSeries.invOfUnit U 1)).natDegree≤n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [PowerSeries.coeff_invOfUnit]
    by_cases hn:n=0
    · subst n; simp
    · simp only [if_neg hn,inv_one,Units.val_one,neg_one_mul,Polynomial.natDegree_neg]
      apply Polynomial.natDegree_sum_le_of_forall_le
      intro x hx
      by_cases h:x.2<n
      · rw [if_pos h]
        have hh:=Finset.mem_antidiagonal.mp hx
        exact (Polynomial.natDegree_mul_le_of_le (hdeg x.1) (ih x.2 h)).trans (by omega)
      · simp [h]

theorem logDeriv_coeff_degree {A : Type*} [CommRing A] (U : PowerSeries A[X])
    (h0:PowerSeries.constantCoeff U=1) (hdeg:∀n,(PowerSeries.coeff n U).natDegree≤n) (n : ℕ) :
    (PowerSeries.coeff n (logDeriv (unitOfOne U h0))).natDegree≤n+1 := by
  unfold logDeriv unitOfOne
  rw [PowerSeries.coeff_mul]
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro x hx
  have hh:=Finset.mem_antidiagonal.mp hx
  change (PowerSeries.coeff x.1 (PowerSeries.derivative A[X] U)*PowerSeries.coeff x.2 (PowerSeries.invOfUnit U 1)).natDegree≤n+1
  rw [PowerSeries.coeff_derivative]
  change ((PowerSeries.coeff (x.1+1) U*((x.1:A[X])+1))*PowerSeries.coeff x.2 (PowerSeries.invOfUnit U 1)).natDegree≤n+1
  have hc : ((x.1:A[X])+1).natDegree≤0 := by
    rw [←Nat.cast_succ,Polynomial.natDegree_natCast]
  exact (Polynomial.natDegree_mul_le_of_le
    (Polynomial.natDegree_mul_le_of_le (hdeg (x.1+1)) hc)
    (inverse_coeff_degree U hdeg x.2)).trans (by omega)

#print axioms logDeriv_mul
#print axioms logDeriv_one
#print axioms logDeriv_inv
#print axioms logDeriv_pow
#print axioms logDeriv_zpow
#print axioms logDeriv_prod
#print axioms inverse_coeff_degree
#print axioms logDeriv_coeff_degree

theorem map_deriv {A B : Type*} [CommRing A] [CommRing B] (f : A→+*B) (u : PowerSeries A) :
    PowerSeries.map f (PowerSeries.derivative A u)=PowerSeries.derivative B (PowerSeries.map f u) := by
  ext n
  simp [PowerSeries.coeff_derivative]

theorem logDeriv_map {A B : Type*} [CommRing A] [CommRing B] (f : A→+*B) (u : (PowerSeries A)ˣ) :
    logDeriv (Units.map (PowerSeries.map f).toMonoidHom u)=PowerSeries.map f (logDeriv u) := by
  unfold logDeriv
  change PowerSeries.derivative B (PowerSeries.map f (u:PowerSeries A)) *
    PowerSeries.map f (↑u⁻¹ : PowerSeries A) = _
  rw [map_mul,map_deriv]

def evalUnit {A : Type*} [CommRing A] (s : A) (u : (PowerSeries A[X])ˣ) : (PowerSeries A)ˣ :=
  Units.map (PowerSeries.map (Polynomial.evalRingHom s)).toMonoidHom u

def ratio {A : Type*} [CommRing A] (u : (PowerSeries A[X])ˣ) (M : ℕ) : (PowerSeries A)ˣ :=
    ∏s∈range (M+1), (evalUnit (s:A) u)^(((-1:ℤ)^(M-s))*M.choose s)

theorem alternating_polynomial {R : Type*} [CommRing R] (P : R[X]) (M : ℕ) (h:P.natDegree<M) :
    (∑s∈range (M+1), ((-1:ℤ)^(M-s)*M.choose s) • P.eval (s:R))=0 := by
  have hh := congrFun (Polynomial.fwdDiff_iter_eq_zero_of_degree_lt h) (0:R)
  rw [fwdDiff_iter_eq_sum_shift (1:R)] at hh
  simpa using hh

theorem ratio_logDeriv_zero {A : Type*} [CommRing A] (U : PowerSeries A[X])
    (h0:PowerSeries.constantCoeff U=1) (hdeg:∀n,(PowerSeries.coeff n U).natDegree≤n)
    (M n : ℕ) (hn:n+1<M) :
    PowerSeries.coeff n (logDeriv (ratio (unitOfOne U h0) M))=0 := by
  unfold ratio
  rw [logDeriv_prod,map_sum]
  simp_rw [logDeriv_zpow,map_zsmul,evalUnit,logDeriv_map,PowerSeries.coeff_map]
  exact alternating_polynomial _ M ((logDeriv_coeff_degree U h0 hdeg n).trans_lt hn)

#print axioms map_deriv
#print axioms logDeriv_map
#print axioms alternating_polynomial
#print axioms ratio_logDeriv_zero

theorem const_evalUnit {A : Type*} [CommRing A] (U : PowerSeries A[X]) (h0:PowerSeries.constantCoeff U=1) (s : A) :
    Units.map (PowerSeries.constantCoeff : PowerSeries A→+*A).toMonoidHom
      (evalUnit s (unitOfOne U h0))=1 := by
  apply Units.ext
  change PowerSeries.constantCoeff (PowerSeries.map (Polynomial.evalRingHom s) U)=1
  rw [←PowerSeries.coeff_zero_eq_constantCoeff,PowerSeries.coeff_map,PowerSeries.coeff_zero_eq_constantCoeff,h0,map_one]

theorem ratio_const {A : Type*} [CommRing A] (U : PowerSeries A[X]) (h0:PowerSeries.constantCoeff U=1)
    (M : ℕ) :
    PowerSeries.constantCoeff (↑(ratio (unitOfOne U h0) M):PowerSeries A)=1 := by
  have hh : Units.map (PowerSeries.constantCoeff : PowerSeries A→+*A).toMonoidHom
      (ratio (unitOfOne U h0) M)=1 := by
    unfold ratio
    rw [map_prod]
    apply Finset.prod_eq_one
    intro s hs
    rw [map_zpow,const_evalUnit,one_zpow]
  exact congrArg (fun u:Aˣ=>(u:A)) hh

theorem deriv_eq_mul_logDeriv {A : Type*} [CommRing A] (u : (PowerSeries A)ˣ) :
    PowerSeries.derivative A (↑u:PowerSeries A)=logDeriv u*(↑u:PowerSeries A) := by
  unfold logDeriv
  rw [mul_assoc,←Units.val_mul,inv_mul_cancel]
  simp

theorem ratio_coeff_one_or_zero {A : Type*} [CommRing A] [Algebra ℚ A]
    (U : PowerSeries A[X]) (h0:PowerSeries.constantCoeff U=1)
    (hdeg:∀n,(PowerSeries.coeff n U).natDegree≤n) (M n : ℕ) (hn:n<M) :
    PowerSeries.coeff n (↑(ratio (unitOfOne U h0) M):PowerSeries A)=if n=0 then 1 else 0 := by
  cases n with
  | zero=>rw [if_pos rfl,PowerSeries.coeff_zero_eq_constantCoeff,ratio_const]
  | succ n=>
    rw [if_neg (by omega)]
    let u:=ratio (unitOfOne U h0) M
    have hzero : PowerSeries.coeff n (PowerSeries.derivative A (u:PowerSeries A))=0 := by
      rw [deriv_eq_mul_logDeriv,PowerSeries.coeff_mul]
      apply Finset.sum_eq_zero
      intro x hx
      have hh:=Finset.mem_antidiagonal.mp hx
      rw [ratio_logDeriv_zero U h0 hdeg M x.1 (by omega),zero_mul]
    rw [PowerSeries.coeff_derivative] at hzero
    have hunit : IsUnit ((n:A)+1) := by
      have hq : IsUnit ((n:ℚ)+1) := isUnit_iff_ne_zero.mpr (by positivity)
      simpa using hq.map (algebraMap ℚ A)
    apply hunit.mul_right_cancel
    simpa using hzero

#print axioms const_evalUnit
#print axioms ratio_const
#print axioms deriv_eq_mul_logDeriv
#print axioms ratio_coeff_one_or_zero

def positiveProduct {A : Type*} [CommRing A] (u : (PowerSeries A[X])ˣ) (M : ℕ) : (PowerSeries A)ˣ :=
  ∏s∈(range (M+1)).filter (fun s=>Even (M-s)), (evalUnit (s:A) u)^(M.choose s)

def negativeProduct {A : Type*} [CommRing A] (u : (PowerSeries A[X])ˣ) (M : ℕ) : (PowerSeries A)ˣ :=
  ∏s∈(range (M+1)).filter (fun s=>¬Even (M-s)), (evalUnit (s:A) u)^(M.choose s)

theorem ratio_split {A : Type*} [CommRing A] (u : (PowerSeries A[X])ˣ) (M : ℕ) :
    ratio u M=positiveProduct u M*(negativeProduct u M)⁻¹ := by
  unfold ratio positiveProduct negativeProduct
  rw [←Finset.prod_filter_mul_prod_filter_not (range (M+1)) (fun s=>Even (M-s))]
  congr 1
  · apply Finset.prod_congr rfl
    intro s hs
    rw [(Finset.mem_filter.mp hs).2.neg_one_pow,one_mul,zpow_natCast]
  · rw [←Finset.prod_inv_distrib]
    apply Finset.prod_congr rfl
    intro s hs
    rw [neg_one_pow_eq_ite,if_neg (Finset.mem_filter.mp hs).2,neg_one_mul,zpow_neg,zpow_natCast]

theorem graded_product_cancellation {A : Type*} [CommRing A] [Algebra ℚ A]
    (U : PowerSeries A[X]) (h0:PowerSeries.constantCoeff U=1)
    (hdeg:∀n,(PowerSeries.coeff n U).natDegree≤n) (M n : ℕ) (hn:n<M) :
    PowerSeries.coeff n (↑(positiveProduct (unitOfOne U h0) M):PowerSeries A)=
      PowerSeries.coeff n (↑(negativeProduct (unitOfOne U h0) M):PowerSeries A) := by
  have he : positiveProduct (unitOfOne U h0) M=
      ratio (unitOfOne U h0) M*negativeProduct (unitOfOne U h0) M := by
    rw [ratio_split,mul_assoc,inv_mul_cancel,mul_one]
  rw [he,Units.val_mul,PowerSeries.coeff_mul]
  rw [Finset.sum_eq_single (0,n)]
  · rw [ratio_coeff_one_or_zero U h0 hdeg M 0 (by omega),if_pos rfl,one_mul]
  · intro x hx hne
    have hh:=Finset.mem_antidiagonal.mp hx
    have hpos:x.1≠0 := by
      intro h
      apply hne
      apply Prod.ext <;> omega
    rw [ratio_coeff_one_or_zero U h0 hdeg M x.1 (by omega),if_neg hpos,zero_mul]
  · intro hh
    exfalso
    exact hh (Finset.mem_antidiagonal.mpr (Nat.zero_add n))

#print axioms ratio_split
#print axioms graded_product_cancellation


end
end TreeSeries
