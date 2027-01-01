import Classification
open scoped BigOperators
open Finset Filter
namespace Erdos783
noncomputable section
def fullTail (N:ℕ) : Finset ℕ := primeTail (sample N) N
theorem primeTail_inter (A:Finset ℕ) (N:ℕ) (C:ℝ)
    (hA:Admissible A N C) : primeTail A N=A∩fullTail N := by
  ext a
  simp only [primeTail,fullTail,mem_inter,mem_filter,sample,mem_Ioc]
  exact ⟨fun H=>⟨H.1,⟨by have := (hA.1 a H.1).1; omega,(hA.1 a H.1).2⟩,H.2⟩,
    fun H=>⟨H.1,H.2.2⟩⟩
theorem log_two_gt_half : (1:ℝ)/2<Real.log 2 := by
  have H := Real.log_lt_sub_one_of_pos (by norm_num : 0<(2:ℝ)⁻¹) (by norm_num : (2:ℝ)⁻¹≠1)
  rw [Real.log_inv] at H
  norm_num at H ⊢
  linarith
theorem no_singleton_critical (A:Finset ℕ) : ¬singletonBranch A (Real.log 2) := by
  rintro ⟨a,ha,h,rfl⟩
  have ha' : (2:ℝ)≤a := by exact_mod_cast ha
  have hle := inv_anti₀ (by norm_num : 0<(2:ℝ)) ha'
  linarith [log_two_gt_half]
theorem critical_full_tail (K0:ℝ) (hK0:0≤K0) (N1:ℕ)
    (hMertens:∀ N≥N1, mass (fullTail N)≤Real.log 2+K0*logError N) :
    ∃ K:ℝ, 0<K ∧ ∃ N0:ℕ, ∀ N≥N0, ∀ A:Finset ℕ,
      Admissible A N (Real.log 2) →
      mass (A \ fullTail N)+mass (fullTail N \ A)≤
        K*(Real.sqrt (deficit A N (Real.log 2))+logError N) := by
  have hc : 0<Real.log 2 := Real.log_pos (by norm_num)
  obtain ⟨K,d,hK,hd,N0,H⟩ := small_budget_theorem1 (Real.log 2) hc le_rfl
  refine ⟨2*K+K0,by positivity,max 2 (max N0 N1),?_⟩
  intro N hN A hA
  have hN0 : N0≤N := by omega
  have hN1 : N1≤N := by omega
  rcases H N hN0 A hA with H'|H'
  · have hE := primeTail_inter A N _ hA
    have he : A \ fullTail N = A \ primeTail A N := by rw [hE]; ext a; simp
    have hf : fullTail N \ A = fullTail N \ primeTail A N := by rw [hE]; ext a; simp
    have hpart : mass (fullTail N \ primeTail A N)+mass (primeTail A N)=mass (fullTail N) := by
      unfold mass
      exact sum_sdiff (by rw [hE]; exact inter_subset_right)
    have hb := hMertens N hN1
    rw [he,hf]
    have h0 := Real.sqrt_nonneg (deficit A N (Real.log 2))
    nlinarith [H'.1,H'.2.2,mul_nonneg hK0 h0]
  · exact (no_singleton_critical A H'.2).elim
end
end Erdos783

#print axioms Erdos783.fullTail
#print axioms Erdos783.primeTail_inter
#print axioms Erdos783.log_two_gt_half
#print axioms Erdos783.no_singleton_critical
#print axioms Erdos783.critical_full_tail
