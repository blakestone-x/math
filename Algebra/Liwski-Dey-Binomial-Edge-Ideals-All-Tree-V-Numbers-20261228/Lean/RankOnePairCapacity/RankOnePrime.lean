import TreePairCapacity
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Data.Finsupp.Order
import Mathlib.Algebra.BigOperators.Fin

namespace RankOnePrime
open MvPolynomial Finset TreePairCapacity
variable {I K : Type*} [DecidableEq I] [Fintype I] [Field K]

abbrev Exp (I : Type*) := (I × Fin 2) →₀ ℕ
abbrev Target (I : Type*) := (I × Fin 2) ⊕ (I ⊕ Fin 2)
abbrev TExp (I : Type*) := Target I →₀ ℕ

noncomputable def rankWeight (S : Finset I) (z : I × Fin 2) : TExp I :=
  if z.1 ∈ S then Finsupp.single (.inr (.inl z.1)) 1 +
    Finsupp.single (.inr (.inr z.2)) 1
  else Finsupp.single (.inl z) 1

noncomputable def rankDegree (S : Finset I) : Exp I →+ TExp I :=
  Finsupp.weight (rankWeight S)

noncomputable def rankMap (S : Finset I) : Poly I K →+* MvPolynomial (Target I) K :=
  AddMonoidAlgebra.mapDomainRingHom K (rankDegree S)

omit [Fintype I] in
theorem rankMap_monomial (S : Finset I) (m : Exp I) (c : K) :
    rankMap S (monomial m c) = monomial (rankDegree S m) c := by
  unfold rankMap
  exact AddMonoidAlgebra.mapDomain_single

theorem rankDegree_apply (S : Finset I) (m : Exp I) (v : Target I) :
    rankDegree S m v = ∑ z : I × Fin 2, m z * rankWeight S z v := by
  classical
  unfold rankDegree
  rw [Finsupp.weight_apply,Finsupp.sum_fintype]
  · simp [Finsupp.finset_sum_apply]
  · simp

theorem rankDegree_outside (S : Finset I) (m : Exp I) (z : I × Fin 2) (hz : z.1 ∉ S) :
    rankDegree S m (.inl z) = m z := by
  rw [rankDegree_apply,Finset.sum_eq_single z]
  · simp [rankWeight,hz]
  · intro w _ hw
    by_cases h : w.1 ∈ S <;> simp [rankWeight,h,hw]
  · simp

theorem rankDegree_block (S : Finset I) (m : Exp I) (i : I) (hi : i ∈ S) :
    rankDegree S m (.inr (.inl i)) = m (i,0)+m (i,1) := by
  rw [rankDegree_apply,Fintype.sum_prod_type,Finset.sum_eq_single i]
  · rw [Fin.sum_univ_two]
    simp [rankWeight,hi]
  · intro j _ hj
    by_cases h : j ∈ S <;> simp [rankWeight,h,hj]
  · simp

theorem rankDegree_row (S : Finset I) (m : Exp I) (r : Fin 2) :
    rankDegree S m (.inr (.inr r)) = ∑ i ∈ S, m (i,r) := by
  rw [rankDegree_apply,Fintype.sum_prod_type]
  calc
    _ = ∑ i : I, if i ∈ S then m (i,r) else 0 := by
      apply Finset.sum_congr rfl
      intro i _
      by_cases his : i ∈ S
      · rw [if_pos his,Finset.sum_eq_single r]
        · simp [rankWeight,his]
        · intro r' _ h
          simp [rankWeight,his,h]
        · simp
      · rw [if_neg his]
        simp [rankWeight,his]
    _ = ∑ i ∈ S, m (i,r) := by rw [← Finset.sum_filter]; simp

def Fiber (S : Finset I) (m n : Exp I) : Prop :=
  (∀ i ∉ S, ∀ r, m (i,r) = n (i,r)) ∧
  (∀ i ∈ S, m (i,0)+m (i,1)=n (i,0)+n (i,1)) ∧
  (∑ i ∈ S, m (i,0)) = ∑ i ∈ S, n (i,0)

theorem rankDegree_fiber {S : Finset I} {m n : Exp I} (h : rankDegree S m = rankDegree S n) :
    Fiber S m n := by
  refine ⟨?_,?_,?_⟩
  · intro i hi r
    rw [← rankDegree_outside S m (i,r) hi,h,rankDegree_outside S n (i,r) hi]
  · intro i hi
    rw [← rankDegree_block S m i hi,h,rankDegree_block S n i hi]
  · rw [← rankDegree_row S m 0,h,rankDegree_row S n 0]


def surplus (S : Finset I) (m n : Exp I) : ℕ :=
  ∑ i ∈ S, (m (i,0)-n (i,0))

omit [Fintype I] in
theorem fiber_eq_of_row {S : Finset I} {m n : Exp I} (h : Fiber S m n)
    (hrow : ∀ i ∈ S, m (i,0)=n (i,0)) : m=n := by
  ext z
  obtain ⟨i,r⟩ := z
  by_cases hi : i ∈ S
  · have h0 := hrow i hi
    have h1 := h.2.1 i hi
    have hf : r=0 ∨ r=1 := by omega
    rcases hf with rfl|rfl <;> omega
  · exact h.1 i hi r

omit [Fintype I] in
theorem fiber_surplus_deficit {S : Finset I} {m n : Exp I} (h : Fiber S m n)
    (hne : m ≠ n) :
    ∃ i ∈ S, ∃ j ∈ S, n (i,0) < m (i,0) ∧ m (j,0) < n (j,0) := by
  classical
  have hs := h.2.2
  have hx : ∃ i ∈ S, n (i,0)<m (i,0) := by
    by_contra hn
    push Not at hn
    apply hne
    apply fiber_eq_of_row h
    intro i hi
    by_contra hne'
    have hi' : m (i,0)<n (i,0) := by have := hn i hi; omega
    have hlt : (∑ j ∈ S,m (j,0)) < ∑ j ∈ S,n (j,0) :=
      Finset.sum_lt_sum (fun j hj => hn j hj) ⟨i,hi,hi'⟩
    omega
  obtain ⟨i,hi,hmi⟩ := hx
  have hy : ∃ j ∈ S, m (j,0)<n (j,0) := by
    by_contra hn
    push Not at hn
    have hlt : (∑ j ∈ S,n (j,0)) < ∑ j ∈ S,m (j,0) :=
      Finset.sum_lt_sum (fun j hj => hn j hj) ⟨i,hi,hmi⟩
    omega
  obtain ⟨j,hj,hmj⟩ := hy
  exact ⟨i,hi,j,hj,hmi,hmj⟩

noncomputable def downExp (i j : I) : Exp I :=
  Finsupp.single (i,0) 1 + Finsupp.single (j,1) 1

noncomputable def upExp (i j : I) : Exp I :=
  Finsupp.single (i,1) 1 + Finsupp.single (j,0) 1

noncomputable def swapExp (m : Exp I) (i j : I) : Exp I :=
  m - downExp i j + upExp i j

omit [Fintype I] in
theorem downExp_le {S : Finset I} {m n : Exp I} {i j : I}
    (h : Fiber S m n) (hj : j ∈ S)
    (hi0 : n (i,0)<m (i,0)) (hj0 : m (j,0)<n (j,0)) :
    downExp i j ≤ m := by
  intro z
  have hj1 := h.2.1 j hj
  by_cases h0 : z = (i,0)
  · subst z
    simp [downExp]
    omega
  · by_cases h1 : z = (j,1)
    · subst z
      simp [downExp]
      omega
    · simp [downExp,h0,h1]

omit [Fintype I] in
theorem swapExp_row0 (m : Exp I) {i j k : I} (hne : i ≠ j) :
    swapExp m i j (k,0) = if k=i then m (k,0)-1 else if k=j then m (k,0)+1 else m (k,0) := by
  by_cases hi : k=i
  · subst k
    simp [swapExp,downExp,upExp,hne]
  · by_cases hj : k=j
    · subst k
      simp [swapExp,downExp,upExp,Ne.symm hne]
    · simp [swapExp,downExp,upExp,hi,hj]

omit [Fintype I] in
theorem swapExp_row1 (m : Exp I) {i j k : I} (hne : i ≠ j) :
    swapExp m i j (k,1) = if k=i then m (k,1)+1 else if k=j then m (k,1)-1 else m (k,1) := by
  by_cases hi : k=i
  · subst k
    simp [swapExp,downExp,upExp,hne]
  · by_cases hj : k=j
    · subst k
      simp [swapExp,downExp,upExp,Ne.symm hne]
    · simp [swapExp,downExp,upExp,hi,hj]

omit [Fintype I] in
theorem swap_fiber {S : Finset I} {m n : Exp I} {i j : I}
    (h : Fiber S m n) (hi : i ∈ S) (hj : j ∈ S)
    (hi0 : n (i,0)<m (i,0)) (hj0 : m (j,0)<n (j,0)) :
    Fiber S (swapExp m i j) n := by
  have hne : i ≠ j := by intro he; subst j; omega
  have hj1 := h.2.1 j hj
  refine ⟨?_,?_,?_⟩
  · intro k hk r
    have hki : k ≠ i := fun he => hk (he ▸ hi)
    have hkj : k ≠ j := fun he => hk (he ▸ hj)
    have hr : r=0 ∨ r=1 := by omega
    rcases hr with rfl|rfl
    · rw [swapExp_row0 m hne,if_neg hki,if_neg hkj]
      exact h.1 k hk 0
    · rw [swapExp_row1 m hne,if_neg hki,if_neg hkj]
      exact h.1 k hk 1
  · intro k hk
    rw [swapExp_row0 m hne,swapExp_row1 m hne]
    have hk' := h.2.1 k hk
    by_cases hki : k=i
    · subst k
      simp
      omega
    · by_cases hkj : k=j
      · subst k
        simp [hne.symm] at *
        omega
      · simp [hki,hkj,hk']
  · rw [← h.2.2]
    have hiE : i ∈ S.erase j := Finset.mem_erase.mpr ⟨hne,hi⟩
    rw [← Finset.sum_erase_add _ _ hj,← Finset.sum_erase_add _ _ hj]
    rw [← Finset.sum_erase_add _ _ hiE,← Finset.sum_erase_add _ _ hiE]
    have he : (∑ k ∈ (S.erase j).erase i, swapExp m i j (k,0)) =
        ∑ k ∈ (S.erase j).erase i,m (k,0) := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [swapExp_row0 m hne,if_neg (Finset.mem_erase.mp hk).1,
        if_neg (Finset.mem_erase.mp (Finset.mem_erase.mp hk).2).1]
    rw [he,swapExp_row0 m hne,swapExp_row0 m hne]
    simp [hne.symm]
    omega

omit [Fintype I] in
theorem swap_surplus_lt {S : Finset I} {m n : Exp I} {i j : I}
    (hi : i ∈ S) (hj : j ∈ S)
    (hi0 : n (i,0)<m (i,0)) (hj0 : m (j,0)<n (j,0)) :
    surplus S (swapExp m i j) n < surplus S m n := by
  have hne : i ≠ j := by intro he; subst j; omega
  have hiE : i ∈ S.erase j := Finset.mem_erase.mpr ⟨hne,hi⟩
  unfold surplus
  rw [← Finset.sum_erase_add _ _ hj,← Finset.sum_erase_add _ _ hj]
  rw [← Finset.sum_erase_add _ _ hiE,← Finset.sum_erase_add _ _ hiE]
  have he : (∑ k ∈ (S.erase j).erase i, (swapExp m i j (k,0)-n (k,0))) =
      ∑ k ∈ (S.erase j).erase i,(m (k,0)-n (k,0)) := by
    apply Finset.sum_congr rfl
    intro k hk
    rw [swapExp_row0 m hne,if_neg (Finset.mem_erase.mp hk).1,
      if_neg (Finset.mem_erase.mp (Finset.mem_erase.mp hk).2).1]
  rw [he,swapExp_row0 m hne,swapExp_row0 m hne]
  simp [hne.symm]
  omega


omit [Fintype I] [DecidableEq I] in
theorem monomial_down (i j : I) :
    (monomial (downExp i j) 1 : Poly I K) = X (i,0)*X (j,1) := by
  rw [downExp,monomial_add_single,pow_one]
  rfl

omit [Fintype I] [DecidableEq I] in
theorem monomial_up (i j : I) :
    (monomial (upExp i j) 1 : Poly I K) = X (i,1)*X (j,0) := by
  rw [upExp,monomial_add_single,pow_one]
  rfl

omit [Fintype I] [DecidableEq I] in
theorem swap_monomial_mem {S : Finset I} {m : Exp I} {i j : I}
    (hi : i ∈ S) (hj : j ∈ S) (hm : downExp i j ≤ m) :
    (monomial m 1 : Poly I K) - monomial (swapExp m i j) 1 ∈ detIdeal S := by
  have he : m-downExp i j + downExp i j=m := tsub_add_cancel_of_le hm
  have h1 : (monomial m 1 : Poly I K) =
      monomial (m-downExp i j) 1 * monomial (downExp i j) 1 := by
    rw [monomial_mul,mul_one,he]
  have h2 : (monomial (swapExp m i j) 1 : Poly I K) =
      monomial (m-downExp i j) 1 * monomial (upExp i j) 1 := by
    rw [monomial_mul,mul_one]
    rfl
  rw [h1,h2,← mul_sub,monomial_down,monomial_up]
  exact (detIdeal S).mul_mem_left _ (Ideal.subset_span ⟨i,hi,j,hj,rfl⟩)

omit [Fintype I] in
theorem fiber_binomial {S : Finset I} {m n : Exp I} (h : Fiber S m n) :
    (monomial m 1 : Poly I K) - monomial n 1 ∈ detIdeal S := by
  induction hN : surplus S m n using Nat.strong_induction_on generalizing m with
  | h N ih =>
    by_cases he : m=n
    · subst m
      simp
    · obtain ⟨i,hi,j,hj,hmi,hmj⟩ := fiber_surplus_deficit h he
      have hle := downExp_le h hj hmi hmj
      have hm1 := swap_monomial_mem (K:=K) hi hj hle
      have hlt := swap_surplus_lt hi hj hmi hmj
      have hm2 := ih (surplus S (swapExp m i j) n) (by omega)
        (swap_fiber h hi hj hmi hmj) rfl
      have he' : (monomial m 1 : Poly I K) - monomial n 1 =
          (monomial m 1 - monomial (swapExp m i j) 1) +
            (monomial (swapExp m i j) 1 - monomial n 1) := by abel
      rw [he']
      exact (detIdeal S).add_mem hm1 hm2

theorem rankDegree_binomial {S : Finset I} {m n : Exp I} (h : rankDegree S m = rankDegree S n) :
    (monomial m 1 : Poly I K) - monomial n 1 ∈ detIdeal S :=
  fiber_binomial (rankDegree_fiber h)


omit [Fintype I] in
theorem rankDegree_swap_pair {S : Finset I} {i j : I} (hi : i ∈ S) (hj : j ∈ S) :
    rankDegree S (downExp i j) = rankDegree S (upExp i j) := by
  simp only [rankDegree,downExp,upExp,map_add,Finsupp.weight_single,one_smul]
  unfold rankWeight
  simp only [hi,hj,if_pos]
  abel

omit [Fintype I] in
theorem det_rankMap_zero {S : Finset I} {i j : I} (hi : i ∈ S) (hj : j ∈ S) :
    rankMap S (det i j : Poly I K) = 0 := by
  rw [det,← monomial_down,← monomial_up,map_sub,rankMap_monomial,rankMap_monomial,
    rankDegree_swap_pair hi hj,sub_self]

omit [Fintype I] in
theorem ideal_le_ker (S : Finset I) : detIdeal (K:=K) S ≤ RingHom.ker (rankMap S : Poly I K →+* _) := by
  apply Ideal.span_le.mpr
  rintro p ⟨i,hi,j,hj,rfl⟩
  exact det_rankMap_zero hi hj

noncomputable def representative (S : Finset I) : TExp I → Exp I :=
  Function.invFun (rankDegree S)

omit [Fintype I] in
theorem representative_grade (S : Finset I) (m : Exp I) :
    rankDegree S (representative S (rankDegree S m)) = rankDegree S m :=
  Function.apply_invFun_apply

noncomputable def repMap (S : Finset I) : MvPolynomial (Target I) K →+ Poly I K where
  toFun := AddMonoidAlgebra.mapDomain (representative S)
  map_zero' := AddMonoidAlgebra.mapDomain_zero _
  map_add' := AddMonoidAlgebra.mapDomain_add _

omit [Fintype I] in
theorem repMap_monomial (S : Finset I) (m : TExp I) (c : K) :
    repMap S (monomial m c) = monomial (representative S m) c := by
  exact AddMonoidAlgebra.mapDomain_single

theorem monomial_rep_difference (S : Finset I) (m : Exp I) (c : K) :
    (monomial m c : Poly I K) - repMap S (rankMap S (monomial m c)) ∈ detIdeal S := by
  rw [rankMap_monomial,repMap_monomial]
  have h := rankDegree_binomial (K:=K) (representative_grade S m).symm
  have he : (monomial m c : Poly I K) - monomial (representative S (rankDegree S m)) c =
      C c * (monomial m 1 - monomial (representative S (rankDegree S m)) 1) := by
    rw [mul_sub,C_mul_monomial,C_mul_monomial,mul_one]
  rw [he]
  exact (detIdeal S).mul_mem_left _ h

theorem polynomial_rep_difference (S : Finset I) (F : Poly I K) :
    F - repMap S (rankMap S F) ∈ detIdeal S := by
  have h := MvPolynomial.as_sum F
  nth_rw 1 [h]
  rw [show rankMap S F = ∑ m ∈ F.support, rankMap S (monomial m (coeff m F)) by rw [← map_sum,← h]]
  rw [map_sum,← Finset.sum_sub_distrib]
  apply (detIdeal S).sum_mem
  intro m hm
  exact monomial_rep_difference S m (coeff m F)

theorem ker_le_ideal (S : Finset I) : RingHom.ker (rankMap S : Poly I K →+* _) ≤ detIdeal S := by
  intro F h
  have hz : rankMap S F = 0 := h
  simpa [hz] using polynomial_rep_difference S F

theorem rankOne_kernel (S : Finset I) :
    detIdeal (K:=K) S = RingHom.ker (rankMap S : Poly I K →+* _) :=
  le_antisymm (ideal_le_ker S) (ker_le_ideal S)

theorem detIdeal_isPrime (S : Finset I) : (detIdeal (K:=K) S).IsPrime := by
  rw [rankOne_kernel]
  exact RingHom.ker_isPrime (rankMap S : Poly I K →+* _)

theorem acyclic_determinantal_iff_unconditional {H : Type*} [Fintype H] [DecidableEq H]
    (N : H → Finset I) (S : Finset H) (hG : (incidence N S).IsAcyclic) (d : I → ℕ) :
    (∃ F : Poly I K, F ≠ 0 ∧ IsWeightedHomogeneous blockWeight F d ∧
      ∀ h ∈ S, F ∈ detIdeal (N h)) ↔
    (∃ P : H → Finset I, Selected N S P ∧ ∀ i, useCount S P i ≤ d i) :=
  acyclic_determinantal_iff N S hG (fun h _ => detIdeal_isPrime (N h)) d

end RankOnePrime

#print axioms RankOnePrime.Exp
#print axioms RankOnePrime.Target
#print axioms RankOnePrime.TExp
#print axioms RankOnePrime.rankWeight
#print axioms RankOnePrime.rankDegree
#print axioms RankOnePrime.rankMap
#print axioms RankOnePrime.rankMap_monomial
#print axioms RankOnePrime.rankDegree_apply
#print axioms RankOnePrime.rankDegree_outside
#print axioms RankOnePrime.rankDegree_block
#print axioms RankOnePrime.rankDegree_row
#print axioms RankOnePrime.Fiber
#print axioms RankOnePrime.rankDegree_fiber
#print axioms RankOnePrime.surplus
#print axioms RankOnePrime.fiber_eq_of_row
#print axioms RankOnePrime.fiber_surplus_deficit
#print axioms RankOnePrime.downExp
#print axioms RankOnePrime.upExp
#print axioms RankOnePrime.swapExp
#print axioms RankOnePrime.downExp_le
#print axioms RankOnePrime.swapExp_row0
#print axioms RankOnePrime.swapExp_row1
#print axioms RankOnePrime.swap_fiber
#print axioms RankOnePrime.swap_surplus_lt
#print axioms RankOnePrime.monomial_down
#print axioms RankOnePrime.monomial_up
#print axioms RankOnePrime.swap_monomial_mem
#print axioms RankOnePrime.fiber_binomial
#print axioms RankOnePrime.rankDegree_binomial
#print axioms RankOnePrime.rankDegree_swap_pair
#print axioms RankOnePrime.det_rankMap_zero
#print axioms RankOnePrime.ideal_le_ker
#print axioms RankOnePrime.representative
#print axioms RankOnePrime.representative_grade
#print axioms RankOnePrime.repMap
#print axioms RankOnePrime.repMap_monomial
#print axioms RankOnePrime.monomial_rep_difference
#print axioms RankOnePrime.polynomial_rep_difference
#print axioms RankOnePrime.ker_le_ideal
#print axioms RankOnePrime.rankOne_kernel
#print axioms RankOnePrime.detIdeal_isPrime
#print axioms RankOnePrime.acyclic_determinantal_iff_unconditional
