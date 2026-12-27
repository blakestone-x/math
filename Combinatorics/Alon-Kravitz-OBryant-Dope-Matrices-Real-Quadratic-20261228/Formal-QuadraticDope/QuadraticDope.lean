import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic
open Polynomial Function
namespace QuadraticDope
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
variable {K : Type*} [Field K] [CharZero K]
def vanished (p : K[X]) (x : K) (j : ℕ) : Prop := (derivative^[j] p).eval x = 0
noncomputable def dp (n : ℕ) : K[X] := C ((n.factorial : K)⁻¹) * X ^ n
noncomputable def sparse (m : ℕ) (a b c : K) : K[X] :=
  C a * dp m + C b * dp (m-1) + C c * dp (m-2)
theorem deriv_dp (n k : ℕ) (h : k ≤ n) :
    derivative^[k] (dp n : K[X]) = dp (n-k) := by
  unfold dp
  rw [iterate_derivative_C_mul, iterate_derivative_X_pow_eq_C_mul, ← mul_assoc, ← C_mul]
  congr 2
  have hp : ((n-k).factorial : K) * (n.descFactorial k : K) = n.factorial := by
    exact_mod_cast Nat.factorial_mul_descFactorial h
  have hn : (n.factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have ht : ((n-k).factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  field_simp
  linear_combination hp
theorem deriv_add (p q : K[X]) (j : ℕ) :
    derivative^[j] (p+q) = derivative^[j] p + derivative^[j] q := by
  induction j with
  | zero => simp
  | succ j ih => rw [Function.iterate_succ_apply', ih, derivative_add, Function.iterate_succ_apply', Function.iterate_succ_apply']
theorem eval_dp (n : ℕ) (x : K) : (dp n).eval x = x^n / (n.factorial : K) := by
  simp only [dp, eval_mul, eval_C, eval_pow, eval_X, div_eq_mul_inv]
  ring
theorem fact_succ_cast (n : ℕ) : (((n+1).factorial : ℕ) : K) = (n+1 : ℕ) * (n.factorial : K) := by
  exact_mod_cast Nat.factorial_succ n
theorem factor_eval (m t : ℕ) (ht : 2 ≤ t) (hm : t ≤ m) (a b c x : K) :
  (derivative^[m-t] (sparse m a b c)).eval x =
    (x^(t-2) / (t.factorial : K)) * (a*x^2+b*(t:K)*x+c*(t:K)*((t:K)-1)) := by
  unfold sparse
  simp only [deriv_add, iterate_derivative_C_mul]
  rw [deriv_dp m (m-t) (by omega), deriv_dp (m-1) (m-t) (by omega), deriv_dp (m-2) (m-t) (by omega)]
  rw [show m-(m-t)=t by omega, show m-1-(m-t)=t-1 by omega, show m-2-(m-t)=t-2 by omega]
  simp only [eval_add, eval_mul, eval_C, eval_dp]
  obtain ⟨q,rfl⟩ : ∃ q, t=q+2 := ⟨t-2,by omega⟩
  rw [show q+2-1=q+1 by omega, show q+2-2=q by omega]
  rw [pow_add x q 2, pow_add x q 1]
  simp only [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat]
  have hq : (q.factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have h1 : (q:K)+1 ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero q)
  have h2 : (q:K)+2 ≠ 0 := by exact_mod_cast (show q+2 ≠ 0 by omega)
  have h2' : (2:K)+(q:K) ≠ 0 := by simpa [add_comm] using h2
  field_simp [h2']
  <;> ring_nf
  <;> field_simp [h2']
  <;> ring
theorem vanished_zero (p : K[X]) (j : ℕ) :
    vanished p 0 j ↔ p.coeff j = 0 := by
  unfold vanished
  rw [← coeff_zero_eq_eval_zero, coeff_iterate_derivative, zero_add, Nat.descFactorial_self, nsmul_eq_mul]
  have hn : (j.factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  simp [hn] 
theorem coeff_dp (n j : ℕ) : (dp n : K[X]).coeff j =
    if j=n then (n.factorial : K)⁻¹ else 0 := by
  simp [dp, coeff_C_mul, coeff_X_pow]
theorem sparse_of_coeff (p : K[X]) (m : ℕ) (hm : 2 ≤ m)
    (h : ∀ j, j ≠ m → j ≠ m-1 → j ≠ m-2 → p.coeff j = 0) :
    p = sparse m ((m.factorial : K)*p.coeff m)
      (((m-1).factorial : K)*p.coeff (m-1))
      (((m-2).factorial : K)*p.coeff (m-2)) := by
  ext j
  simp only [sparse, coeff_add, coeff_C_mul, coeff_dp]
  have h0 : (m.factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have h1 : ((m-1).factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have h2 : ((m-2).factorial : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  by_cases hj0 : j=m
  · subst j
    simp [show m ≠ m-1 by omega, show m ≠ m-2 by omega, mul_assoc, mul_comm, h0]
  by_cases hj1 : j=m-1
  · subst j
    simp [show m-1 ≠ m by omega, show m-1 ≠ m-2 by omega, mul_assoc, mul_comm, h1]
  by_cases hj2 : j=m-2
  · subst j
    simp [show m-2 ≠ m by omega, show m-2 ≠ m-1 by omega, mul_assoc, mul_comm, h2]
  · simp [hj0,hj1,hj2,h j hj0 hj1 hj2]
theorem van_sparse (m t : ℕ) (ht : 2 ≤ t) (hm : t ≤ m) (a b c x : K) (hx : x ≠ 0) :
    vanished (sparse m a b c) x (m-t) ↔
      a*x^2+b*(t:K)*x+c*(t:K)*((t:K)-1)=0 := by
  unfold vanished
  rw [factor_eval m t ht hm]
  have h : x^(t-2) / (t.factorial : K) ≠ 0 :=
    div_ne_zero (pow_ne_zero _ hx) (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _))
  simp [h]
theorem two_roots (a b c U V : K) (hU : U ≠ 0) (hV : V ≠ 0) (hUV : U ≠ V)
    (hu : a+b*U+c*U*(U-1)=0) (hv : a+b*V+c*V*(V-1)=0) :
    a = c*U*V ∧ b = c*(1-U-V) := by
  have hh : (U-V)*(b-c*(1-U-V))=0 := by linear_combination hu-hv
  have hb := (mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hUV)
  have hb' : b=c*(1-U-V) := sub_eq_zero.mp hb
  constructor
  · rw [hb'] at hu
    linear_combination hu
  · exact hb'
noncomputable def witness (m u v : ℕ) : K[X] :=
  sparse m ((u:K)*(v:K)) (1-(u:K)-(v:K)) 1
theorem witness_coeff (m u v : ℕ) (hm : 2 ≤ m) :
    (witness m u v : K[X]).coeff m = ((u:K)*(v:K))*(m.factorial : K)⁻¹ := by
  simp only [witness, sparse, coeff_add, coeff_C_mul, coeff_dp]
  simp [show m ≠ m-1 by omega, show m ≠ m-2 by omega]
theorem witness_off (m u v j : ℕ) (h0 : j ≠ m) (h1 : j ≠ m-1) (h2 : j ≠ m-2) :
    (witness m u v : K[X]).coeff j = 0 := by
  simp only [witness, sparse, coeff_add, coeff_C_mul, coeff_dp]
  simp [h0,h1,h2]
theorem witness_at_one (m u v : ℕ) (hu : 2 ≤ u) (hv : 2 ≤ v)
    (hum : u ≤ m) (hvm : v ≤ m) :
    vanished (witness m u v : K[X]) 1 (m-u) ∧
    vanished (witness m u v : K[X]) 1 (m-v) := by
  unfold witness
  constructor
  · apply (van_sparse m u hu hum _ _ _ 1 one_ne_zero).mpr
    ring
  · apply (van_sparse m v hv hvm _ _ _ 1 one_ne_zero).mpr
    ring
theorem witness_at_lambda (m u v w : ℕ) (hw : 2 ≤ w) (hwm : w ≤ m) (z : K) (hz : z ≠ 0) :
    vanished (witness m u v : K[X]) z (m-w) ↔
       (u:K)*(v:K)*z^2 - (w:K)*((u:K)+(v:K)-1)*z+(w:K)*((w:K)-1)=0 := by
  unfold witness
  rw [van_sparse m w hw hwm _ _ _ z hz]
  constructor <;> intro h <;> linear_combination h

/-- The entire derivative-zero pattern at 0, 1 and lambda forces its quadratic
    relation, even for an arbitrary competitor polynomial over the field. -/
theorem dope_forces_quadratic (m u v w : ℕ) (hu : 2 ≤ u) (hv : 2 ≤ v)
    (hw : 2 ≤ w) (hum : u ≤ m) (hvm : v ≤ m) (hwm : w ≤ m) (huv : u ≠ v)
    (z z' : K) (hz : z ≠ 0) (hz' : z' ≠ 0)
    (hroot : (u:K)*(v:K)*z^2 - (w:K)*((u:K)+(v:K)-1)*z+(w:K)*((w:K)-1)=0)
    (p : K[X])
    (h0 : ∀ j, vanished p 0 j ↔ vanished (witness m u v : K[X]) 0 j)
    (h1 : ∀ j, vanished p 1 j ↔ vanished (witness m u v : K[X]) 1 j)
    (h2 : ∀ j, vanished p z' j ↔ vanished (witness m u v) z j) :
    (u:K)*(v:K)*z'^2 - (w:K)*((u:K)+(v:K)-1)*z'+(w:K)*((w:K)-1)=0 := by
  have hu0 : (u:K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hv0 : (v:K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hpc : p.coeff m ≠ 0 := by
    intro h
    have hh := (vanished_zero _ _).mp ((h0 m).mp ((vanished_zero _ _).mpr h))
    rw [witness_coeff m u v (by omega)] at hh
    exact (mul_ne_zero (mul_ne_zero hu0 hv0) (inv_ne_zero (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)))) hh
  have hpcOff : ∀ j, j ≠ m → j ≠ m-1 → j ≠ m-2 → p.coeff j = 0 := by
    intro j j0 j1 j2
    exact (vanished_zero _ _).mp ((h0 j).mpr ((vanished_zero _ _).mpr (witness_off m u v j j0 j1 j2)))
  let a : K := (m.factorial : K)*p.coeff m
  let b : K := ((m-1).factorial : K)*p.coeff (m-1)
  let c : K := ((m-2).factorial : K)*p.coeff (m-2)
  have hp : p = sparse m a b c := sparse_of_coeff p m (by omega) hpcOff
  have ha : a ≠ 0 := mul_ne_zero (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)) hpc
  obtain ⟨hwu,hwv⟩ := witness_at_one (K:=K) m u v hu hv hum hvm
  have hpu := (h1 (m-u)).mpr hwu
  have hpv := (h1 (m-v)).mpr hwv
  rw [hp, van_sparse m u hu hum _ _ _ 1 one_ne_zero] at hpu
  rw [hp, van_sparse m v hv hvm _ _ _ 1 one_ne_zero] at hpv
  simp only [one_pow,mul_one] at hpu hpv
  obtain ⟨hac,hbc⟩ := two_roots a b c (u:K) (v:K) hu0 hv0 (by exact_mod_cast huv) hpu hpv
  have hc : c ≠ 0 := by
    intro he
    apply ha
    simp [hac,he]
  have hlast := (h2 (m-w)).mpr ((witness_at_lambda m u v w hw hwm z hz).mpr hroot)
  rw [hp, van_sparse m w hw hwm _ _ _ z' hz', hac,hbc] at hlast
  apply (mul_eq_zero.mp (show c*((u:K)*(v:K)*z'^2 - (w:K)*((u:K)+(v:K)-1)*z'+(w:K)*((w:K)-1))=0 by linear_combination hlast)).resolve_left hc

theorem witness_natDegree (m u v : ℕ) (hu : 2 ≤ u) (hv : 2 ≤ v) (hm : 2 ≤ m) :
    (witness m u v : K[X]).natDegree = m := by
  apply le_antisymm
  · apply natDegree_le_iff_coeff_eq_zero.mpr
    intro j hj
    exact witness_off m u v j (by omega) (by omega) (by omega)
  · apply le_natDegree_of_ne_zero
    rw [witness_coeff m u v hm]
    exact mul_ne_zero (mul_ne_zero (Nat.cast_ne_zero.mpr (by omega)) (Nat.cast_ne_zero.mpr (by omega))) (inv_ne_zero (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)))

def rowMatch (m : ℕ) (p q : K[X]) (x y : K) : Prop :=
  ∀ j ≤ m, vanished p x j ↔ vanished q y j

/-- Actual finite degree-m dope rows distinguish every nonroot of the given
    monic quadratic once the source Pell parameters satisfy the two relations. -/
theorem finite_dope_witness (m u v w : ℕ) (hu : 2 ≤ u) (hv : 2 ≤ v)
    (hw : 2 ≤ w) (hum : u ≤ m) (hvm : v ≤ m) (hwm : w ≤ m) (huv : u ≠ v)
    (S P z : K) (hz : z ≠ 0)
    (hS : (w:K)*((u:K)+(v:K)-1)=S*(u:K)*(v:K))
    (hP : (w:K)*((w:K)-1)=P*(u:K)*(v:K))
    (hroot : z^2-S*z+P=0) :
    ∃ q : K[X], q.natDegree=m ∧
      ∀ (p : K[X]) (z' : K), p.natDegree=m → z' ≠ 0 →
        rowMatch m p q 0 0 → rowMatch m p q 1 1 → rowMatch m p q z' z →
        z'^2-S*z'+P=0 := by
  let q : K[X] := witness m u v
  have hq : q.natDegree=m := witness_natDegree m u v hu hv (by omega)
  refine ⟨q,hq,?_⟩
  intro p z' hp hz' h0 h1 h2
  have allRows (x y : K) (h : rowMatch m p q x y) :
      ∀ j, vanished p x j ↔ vanished q y j := by
    intro j
    by_cases hj : j ≤ m
    · exact h j hj
    · have hpz : derivative^[j] p = 0 := by
        apply iterate_derivative_eq_zero
        omega 
      have hqz : derivative^[j] q = 0 := by
        apply iterate_derivative_eq_zero
        omega
      simp [vanished,hpz,hqz]
  have hr : (u:K)*(v:K)*z^2 - (w:K)*((u:K)+(v:K)-1)*z+(w:K)*((w:K)-1)=0 := by
    rw [hS,hP]
    linear_combination (u:K)*(v:K)*hroot
  have h := dope_forces_quadratic m u v w hu hv hw hum hvm hwm huv z z' hz hz' hr p
    (allRows 0 0 h0) (allRows 1 1 h1) (allRows z' z h2)
  rw [hS,hP] at h
  have hzmul : (u:K)*(v:K)*(z'^2-S*z'+P)=0 := by linear_combination h
  exact (mul_eq_zero.mp hzmul).resolve_left (mul_ne_zero (Nat.cast_ne_zero.mpr (by omega)) (Nat.cast_ne_zero.mpr (by omega)))
end QuadraticDope

#print axioms QuadraticDope.vanished
#print axioms QuadraticDope.dp
#print axioms QuadraticDope.sparse
#print axioms QuadraticDope.deriv_dp
#print axioms QuadraticDope.deriv_add
#print axioms QuadraticDope.eval_dp
#print axioms QuadraticDope.fact_succ_cast
#print axioms QuadraticDope.factor_eval
#print axioms QuadraticDope.vanished_zero
#print axioms QuadraticDope.coeff_dp
#print axioms QuadraticDope.sparse_of_coeff
#print axioms QuadraticDope.van_sparse
#print axioms QuadraticDope.two_roots
#print axioms QuadraticDope.witness
#print axioms QuadraticDope.witness_coeff
#print axioms QuadraticDope.witness_off
#print axioms QuadraticDope.witness_at_one
#print axioms QuadraticDope.witness_at_lambda
#print axioms QuadraticDope.dope_forces_quadratic
#print axioms QuadraticDope.witness_natDegree
#print axioms QuadraticDope.rowMatch
#print axioms QuadraticDope.finite_dope_witness
