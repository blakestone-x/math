import Source
namespace Ising
open Finset Real
open scoped BigOperators
noncomputable def sourceP (k:ℕ) (a b z:ℝ):ℝ:=∑ t∈range (k+2),wExt k a b t*z^t
noncomputable def sourceShiftQ (k:ℕ) (a b z:ℝ):ℝ:=∑ t∈range (k+2),wExt k a b (k+1-t)*z^t
def lower (k:ℕ):Finset ℕ:=(range (k+2)).filter (fun t=>2*t<k+1)

theorem reflect_index (k t:ℕ) (ht:t≤k+1):k+1-(k+1-t)=t:=by omega
theorem reflect_coeff (k t:ℕ) (a b:ℝ) (ht:t≤k+1):
    coeff k a b (k+1-t)= -coeff k a b t:=by
  simp [coeff,reflect_index k t ht]
theorem reflect_freq (k t:ℕ) (ht:t≤k+1):freq k (k+1-t)= -freq k t:=by
  unfold freq M
  rw [Nat.cast_sub ht]
  push_cast
  ring

theorem lower_sum (k:ℕ) (a b u:ℝ):
    (∑ t∈lower k,coeff k a b t*exp (freq k t*u)) =
    ∑ t∈upper k,-coeff k a b t*exp (-freq k t*u):=by
  symm
  apply Finset.sum_bij (fun t _=>k+1-t)
  · intro t ht
    have h:=mem_filter.mp ht
    have hh:=mem_range.mp h.1
    exact mem_filter.mpr ⟨mem_range.mpr (by omega),by omega⟩
  · intro t ht j hj he
    have ht':=(upper_facts k t ht).2.1
    have hj':=(upper_facts k j hj).2.1
    omega
  · intro j hj
    have h:=mem_filter.mp hj
    have h1:=mem_range.mp h.1
    exact ⟨k+1-j,mem_filter.mpr ⟨mem_range.mpr (by omega),by omega⟩,by omega⟩
  · intro t ht
    have hh:=(upper_facts k t ht).2.1
    rw [reflect_coeff k t a b hh,reflect_freq k t hh]

theorem full_sum (k:ℕ) (a b u:ℝ):
    (∑ t∈range (k+2),coeff k a b t*exp (freq k t*u))=2*signal k a b u:=by
  let g (t:ℕ):ℝ:=coeff k a b t*exp (freq k t*u)
  have hjoin:((upper k) ∪ (lower k))⊆range (k+2):=by
    intro t ht
    rcases mem_union.mp ht with ht|ht
    · exact (mem_filter.mp ht).1
    · exact (mem_filter.mp ht).1
  have hsum:(∑ t∈ upper k ∪ lower k,g t)=(∑ t∈range (k+2),g t):=by
    apply sum_subset hjoin
    intro t ht hn
    have hr:=mem_range.mp ht
    have he:2*t=k+1:=by
      by_contra hh
      apply hn
      rcases lt_or_gt_of_ne hh with h|h
      · exact mem_union.mpr (Or.inr (mem_filter.mpr ⟨ht,h⟩))
      · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨ht,h⟩))
    have hzero:k+1-t=t:=by omega
    simp [g,coeff,hzero]
  have hdis:Disjoint (upper k) (lower k):=by
    apply disjoint_left.mpr
    intro t ht hj
    have h1:=(mem_filter.mp ht).2
    have h2:=(mem_filter.mp hj).2
    omega
  change (∑ t∈range (k+2),g t)=_
  rw [←hsum,sum_union hdis]
  dsimp [g]
  rw [lower_sum,←sum_add_distrib]
  unfold signal D
  rw [mul_sum]
  apply sum_congr rfl
  intro t ht
  rw [sinh_eq,neg_mul]
  ring

theorem polynomial_signal (k:ℕ) (a b u:ℝ):
    sourceP k a b (exp (2*u))-sourceShiftQ k a b (exp (2*u)) =
    2*exp (((k:ℝ)+1)*u)*signal k a b u :=by
  unfold sourceP sourceShiftQ
  rw [←sum_sub_distrib]
  rw [show 2*exp (((k:ℝ)+1)*u)*signal k a b u =
    exp (((k:ℝ)+1)*u)*(2*signal k a b u) by ring,←full_sum,mul_sum]
  apply sum_congr rfl
  intro t ht
  rw [←sub_mul,←Real.exp_nat_mul]
  unfold coeff freq M
  have he:exp (((t:ℝ)*(2*u))) = exp (((k:ℝ)+1)*u)*exp ((2*(t:ℝ)-k-1)*u):=by
    rw [←Real.exp_add]
    congr 1
    ring
  rw [he]
  ring
end Ising

#print axioms Ising.reflect_index
#print axioms Ising.reflect_coeff
#print axioms Ising.reflect_freq
#print axioms Ising.lower_sum
#print axioms Ising.full_sum
#print axioms Ising.polynomial_signal
