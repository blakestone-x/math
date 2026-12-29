import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators
namespace ConfluentRoots
open Polynomial
variable {K : Type*} [Field K] [DecidableEq K]
theorem double_root_bound (Q : K[X]) (S : Finset K) (hQ : Q≠0)
    (h : ∀ b∈S, Q.eval b=0 ∧ Q.derivative.eval b=0) :
    2*S.card≤Q.natDegree := by
  have hm : ∀ b ∈ S, 2≤Q.roots.count b := by
    intro b hb
    rw [Polynomial.count_roots]
    exact (Polynomial.one_lt_rootMultiplicity_iff_isRoot hQ).mpr (h b hb)
  have hs : S.val+S.val≤Q.roots := by
    apply Multiset.le_iff_count.mpr
    intro b
    rw [Multiset.count_add]
    by_cases hb : b∈S
    · have hc : S.val.count b=1 := Multiset.count_eq_one_of_mem S.nodup hb
      rw [hc]
      exact hm b hb
    · have hc : S.val.count b=0 := Multiset.count_eq_zero.mpr hb
      simp [hc]
  have hcard := Multiset.card_le_card hs
  simp only [Multiset.card_add,Finset.card_val] at hcard
  have H := hcard.trans (Polynomial.card_roots' Q)
  omega
theorem confluent_zero (Q : K[X]) (S : Finset K)
    (hdegree : Q.natDegree<2*S.card)
    (h : ∀ b∈S, b≠0 ∧ Q.eval b=0 ∧ b*Q.derivative.eval b+(1/2)*Q.eval b=0) :
    Q=0 := by
  by_contra hn
  have H := double_root_bound Q S hn (by
    intro b hb
    obtain ⟨hbn,h0,h1⟩ := h b hb
    rw [h0,mul_zero,add_zero] at h1
    exact ⟨h0,(mul_eq_zero.mp h1).resolve_left hbn⟩)
  omega
noncomputable def rowPoly {n : ℕ} (c : Fin n→K) : K[X] :=
  ∑ i : Fin n, monomial i.val (c i)
omit [DecidableEq K] in
theorem row_degree {n : ℕ} (hn : 0<n) (c : Fin n→K) : (rowPoly c).natDegree<n := by
  unfold rowPoly
  apply lt_of_le_of_lt (natDegree_sum_le_of_forall_le _ _ ?_) (show n-1<n by omega)
  intro i _
  exact (natDegree_monomial_le (c i)).trans (by omega)
omit [DecidableEq K] in
theorem row_coeff {n : ℕ} (c : Fin n→K) (i : Fin n) : (rowPoly c).coeff i.val=c i := by
  unfold rowPoly
  rw [finset_sum_coeff,Finset.sum_eq_single i]
  · simp
  · intro j _ hji
    rw [coeff_monomial]
    have he : j.val≠i.val := fun h=>hji (Fin.ext h)
    simp [he]
  · simp
omit [DecidableEq K] in
theorem row_eval {n : ℕ} (c : Fin n→K) (b : K) :
    (rowPoly c).eval b = ∑ k : Fin n, c k*b^k.val := by
  rw [rowPoly,eval_finset_sum]
  simp
omit [DecidableEq K] in
theorem row_deriv_eval {n : ℕ} (c : Fin n→K) (b : K) :
    b*(rowPoly c).derivative.eval b = ∑ k : Fin n, (k.val:K)*c k*b^k.val := by
  rw [rowPoly,derivative_sum,eval_finset_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [derivative_monomial,eval_monomial]
  by_cases hk : k.val=0
  · simp [hk]
  · have he : k.val-1+1=k.val := by omega
    conv_rhs => rw [← he,pow_succ]
    push_cast
    rw [Nat.cast_sub (by omega : 1≤k.val)]
    ring
theorem confluent_row_independent {n : ℕ} (S : Finset K) (hn : 0<n)
    (hcard : n=2*S.card) (c : Fin n→K)
    (h : ∀ b∈S, b≠0 ∧ (∑ k : Fin n, c k*b^k.val)=0 ∧
      (∑ k : Fin n, ((k.val:K)+1/2)*c k*b^k.val)=0) :
    c=0 := by
  have hP : rowPoly c=0 := by
    apply confluent_zero _ S
    · rw [←hcard]
      exact row_degree hn c
    · intro b hb
      obtain ⟨hbn,h0,h1⟩ := h b hb
      refine ⟨hbn,?_ ,?_⟩
      · rwa [row_eval]
      · rw [row_deriv_eval,row_eval,h0,mul_zero,add_zero]
        have H : (∑ k : Fin n, ((k.val:K)+1/2)*c k*b^k.val) =
            (∑ k : Fin n, (k.val:K)*c k*b^k.val)+(1/2)*(∑ k : Fin n, c k*b^k.val) := by
          rw [Finset.mul_sum,← Finset.sum_add_distrib]
          apply Finset.sum_congr rfl
          intro k _
          ring
        rw [H,h0,mul_zero,add_zero] at h1
        exact h1
  funext i
  have H := row_coeff c i
  rw [hP,coeff_zero] at H
  exact H.symm
end ConfluentRoots


namespace RealComplexRank
open BigOperators
theorem real_independent_complex {I J : Type*} [Fintype I] (v : I→J→ℝ)
    (h : LinearIndependent ℝ v) :
    LinearIndependent ℂ (fun i j => (v i j : ℂ)) := by
  rw [Fintype.linearIndependent_iff] at h ⊢
  intro c hc i
  have hr : ∑ k, (c k).re • v k = 0 := by
    funext j
    have hj := congrFun hc j
    have H := congrArg Complex.re hj
    simpa [Finset.sum_apply,Complex.mul_re] using H
  have hi : ∑ k, (c k).im • v k = 0 := by
    funext j
    have hj := congrFun hc j
    have H := congrArg Complex.im hj
    simpa [Finset.sum_apply,Complex.mul_im] using H
  exact Complex.ext (h _ hr i) (h _ hi i)
theorem real_vectors_in_complex_range_bound (n r m : ℕ)
    (L : (Fin n→ℂ)→ₗ[ℂ](Fin r→ℂ)) (v : Fin m→Fin r→ℝ)
    (h : LinearIndependent ℝ v)
    (hm : ∀ i, (fun j => (v i j:ℂ))∈LinearMap.range L) : m≤n := by
  classical
  have hc := real_independent_complex v h
  choose w hw using hm
  have hi : LinearIndependent ℂ w := by
    rw [Fintype.linearIndependent_iff] at hc ⊢
    intro c hsum i
    apply hc c _ i
    have H := congrArg L hsum
    simp only [map_sum,map_smul,map_zero,hw] at H
    exact H
  have H := hi.fintype_card_le_finrank
  simpa [Module.finrank_pi] using H
end RealComplexRank
#print axioms ConfluentRoots.double_root_bound
#print axioms ConfluentRoots.confluent_zero
#print axioms ConfluentRoots.row_degree
#print axioms ConfluentRoots.row_coeff
#print axioms ConfluentRoots.row_eval
#print axioms ConfluentRoots.row_deriv_eval
#print axioms ConfluentRoots.confluent_row_independent
#print axioms RealComplexRank.real_independent_complex
#print axioms RealComplexRank.real_vectors_in_complex_range_bound
