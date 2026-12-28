import RankOnePrime
import TreeCutSupport
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Data.Finsupp.Order
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.EquivFin
import Mathlib.RingTheory.Ideal.Colon

namespace ColumnPartition
open MvPolynomial Finset TreePairCapacity RankOnePrime
variable {V B K : Type*} [DecidableEq V] [Fintype V] [DecidableEq B] [Fintype B] [Field K]

abbrev Param (V B : Type*) := V ⊕ (B × Fin 2)
abbrev PExp (V B : Type*) := Param V B →₀ ℕ

noncomputable def paramWeight (p : V → B) (z : V × Fin 2) : PExp V B :=
  Finsupp.single (.inl z.1) 1 + Finsupp.single (.inr (p z.1,z.2)) 1

noncomputable def paramDegree (p : V → B) : Exp V →+ PExp V B :=
  Finsupp.weight (paramWeight p)

noncomputable def partitionMap (p : V → B) : Poly V K →+* MvPolynomial (Param V B) K :=
  AddMonoidAlgebra.mapDomainRingHom K (paramDegree p)

omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem partitionMap_monomial (p : V → B) (m : Exp V) (c : K) :
    partitionMap p (monomial m c) = monomial (paramDegree p m) c :=
  AddMonoidAlgebra.mapDomain_single

omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem partitionMap_X (p : V → B) (v : V) (r : Fin 2) :
    partitionMap p (X (v,r) : Poly V K) = X (.inl v) * X (.inr (p v,r)) := by
  change partitionMap p (monomial (Finsupp.single (v,r) 1) 1) = _
  rw [partitionMap_monomial]
  simp only [paramDegree,Finsupp.weight_single,one_smul,paramWeight,monomial_add_single,pow_one]
  rfl

omit [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem paramDegree_apply (p : V → B) (m : Exp V) (z : Param V B) :
    paramDegree p m z = ∑ w : V × Fin 2, m w * paramWeight p w z := by
  classical
  unfold paramDegree
  rw [Finsupp.weight_apply,Finsupp.sum_fintype]
  · simp [Finsupp.finset_sum_apply]
  · simp

omit [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem paramDegree_col (p : V → B) (m : Exp V) (v : V) :
    paramDegree p m (.inl v) = m (v,0)+m (v,1) := by
  rw [paramDegree_apply,Fintype.sum_prod_type,Finset.sum_eq_single v]
  · rw [Fin.sum_univ_two]
    simp [paramWeight]
  · intro w _ hw
    simp [paramWeight,hw]
  · simp

def block (p : V → B) (b : B) : Finset V := univ.filter (fun v => p v = b)

omit [Fintype B] [DecidableEq V] in
theorem mem_block (p : V → B) (b : B) (v : V) :
    v ∈ block p b ↔ p v = b := by simp [block]

omit [Fintype B] [DecidableEq V] in
theorem paramDegree_row (p : V → B) (m : Exp V) (b : B) (r : Fin 2) :
    paramDegree p m (.inr (b,r)) = ∑ v ∈ block p b, m (v,r) := by
  rw [paramDegree_apply,Fintype.sum_prod_type]
  calc
    _ = ∑ v : V, if p v=b then m (v,r) else 0 := by
      apply Finset.sum_congr rfl
      intro v _
      by_cases hv : p v=b
      · rw [if_pos hv,Finset.sum_eq_single r]
        · simp [paramWeight,hv]
        · intro r' _ h
          simp [paramWeight,hv,h]
        · simp
      · rw [if_neg hv]
        simp [paramWeight,hv]
    _ = _ := by rw [← Finset.sum_filter]; rfl

def PartitionFiber (p : V → B) (m n : Exp V) : Prop :=
    (∀ v, m (v,0)+m (v,1)=n (v,0)+n (v,1)) ∧
    ∀ b, (∑ v ∈ block p b, m (v,0)) = ∑ v ∈ block p b, n (v,0)

omit [Fintype B] [DecidableEq V] in
theorem paramDegree_fiber {p : V → B} {m n : Exp V}
    (h : paramDegree p m = paramDegree p n) : PartitionFiber p m n := by
  refine ⟨?_,?_⟩
  · intro v
    rw [← paramDegree_col p m v,h,paramDegree_col p n v]
  · intro b
    rw [← paramDegree_row p m b 0,h,paramDegree_row p n b 0]

def blockGenerators (p : V → B) : Set (Poly V K) :=
  {F | ∃ a b, p a = p b ∧ F = det a b}

noncomputable def blockIdeal (p : V → B) : Ideal (Poly V K) := Ideal.span (blockGenerators p)

omit [Fintype B] [DecidableEq V] in
theorem detIdeal_block_le (p : V → B) (b : B) : detIdeal (K:=K) (block p b) ≤ blockIdeal p := by
  apply Ideal.span_le.mpr
  rintro F ⟨i,hi,j,hj,rfl⟩
  exact Ideal.subset_span ⟨i,j,(mem_block p b i |>.mp hi).trans (mem_block p b j |>.mp hj).symm,rfl⟩

noncomputable def restrictTo (S : Finset V) (m n : Exp V) : Exp V :=
    m.filter (fun z => z.1 ∉ S) + n.filter (fun z => z.1 ∈ S)

omit [Fintype V] in
theorem restrictTo_apply (S : Finset V) (m n : Exp V) (z : V × Fin 2) :
    restrictTo S m n z = if z.1 ∈ S then n z else m z := by
  simp only [restrictTo,Finsupp.add_apply,Finsupp.filter_apply]
  split <;> simp_all

omit [Fintype B] in
theorem restrictTo_fiber {p : V → B} {m n : Exp V} (h : PartitionFiber p m n) (b : B) :
    Fiber (block p b) m (restrictTo (block p b) m n) := by
  refine ⟨?_,?_,?_⟩
  · intro i hi r
    rw [restrictTo_apply,if_neg hi]
  · intro i hi
    rw [restrictTo_apply,restrictTo_apply,if_pos hi,if_pos hi]
    exact h.1 i
  · rw [h.2 b]
    apply Finset.sum_congr rfl
    intro v hv
    rw [restrictTo_apply,if_pos hv]

omit [Fintype B] in
theorem restrictTo_partitionFiber {p : V → B} {m n : Exp V}
    (h : PartitionFiber p m n) (b : B) :
    PartitionFiber p (restrictTo (block p b) m n) n := by
  refine ⟨?_,?_⟩
  · intro v
    by_cases hv : v ∈ block p b
    · rw [restrictTo_apply,restrictTo_apply,if_pos hv,if_pos hv]
    · rw [restrictTo_apply,restrictTo_apply,if_neg hv,if_neg hv]
      exact h.1 v
  · intro c
    by_cases hbc : c=b
    · subst c
      apply Finset.sum_congr rfl
      intro v hv
      rw [restrictTo_apply,if_pos hv]
    · rw [← h.2 c]
      apply Finset.sum_congr rfl
      intro v hv
      have hn : v ∉ block p b := fun he => hbc ((mem_block p c v |>.mp hv).symm.trans (mem_block p b v |>.mp he))
      rw [restrictTo_apply,if_neg hn]

def badBlocks (p : V → B) (m n : Exp V) : Finset B := by
  classical
  exact univ.filter fun b => ∃ v ∈ block p b, ∃ r, m (v,r) ≠ n (v,r)

omit [DecidableEq V] in
theorem badBlocks_empty_iff (p : V → B) (m n : Exp V) :
    badBlocks p m n = ∅ ↔ m=n := by
  classical
  constructor
  · intro h
    ext z
    by_contra hn
    have he : p z.1 ∈ badBlocks p m n := by
      simp only [badBlocks,Finset.mem_filter,Finset.mem_univ,true_and]
      exact ⟨z.1,by simp [mem_block],z.2,hn⟩
    simp [h] at he
  · rintro rfl
    simp [badBlocks]

theorem badBlocks_restrict (p : V → B) (m n : Exp V) (b : B) :
    badBlocks p (restrictTo (block p b) m n) n = (badBlocks p m n).erase b := by
  classical
  ext c
  simp only [badBlocks,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_erase]
  constructor
  · rintro ⟨v,hv,r,hne⟩
    have hcb : c ≠ b := by
      intro he
      subst c
      exact hne (by rw [restrictTo_apply,if_pos hv])
    have hn : v ∉ block p b := fun he => hcb ((mem_block p c v |>.mp hv).symm.trans (mem_block p b v |>.mp he))
    exact ⟨hcb,v,hv,r,by simpa [restrictTo_apply,hn] using hne⟩
  · rintro ⟨hcb,v,hv,r,hne⟩
    have hn : v ∉ block p b := fun he => hcb ((mem_block p c v |>.mp hv).symm.trans (mem_block p b v |>.mp he))
    exact ⟨v,hv,r,by simpa [restrictTo_apply,hn] using hne⟩

theorem partitionFiber_binomial {p : V → B} {m n : Exp V} (h : PartitionFiber p m n) :
    (monomial m 1 : Poly V K) - monomial n 1 ∈ blockIdeal p := by
  classical
  induction hN : (badBlocks p m n).card using Nat.strong_induction_on generalizing m with
  | h N ih =>
    by_cases he : m=n
    · subst m
      simp
    · have hb : (badBlocks p m n).Nonempty := Finset.nonempty_iff_ne_empty.mpr (fun hh => he ((badBlocks_empty_iff p m n).mp hh))
      obtain ⟨b,hb⟩ := hb
      have hm1 := detIdeal_block_le (K:=K) p b (fiber_binomial (K:=K) (restrictTo_fiber h b))
      have hh := badBlocks_restrict p m n b
      have hlt : (badBlocks p (restrictTo (block p b) m n) n).card < N := by
        rw [hh,← hN]
        exact Finset.card_erase_lt_of_mem hb
      have hm2 := ih _ hlt (restrictTo_partitionFiber h b) rfl
      have hsum : (monomial m 1 : Poly V K) - monomial n 1 =
          (monomial m 1 - monomial (restrictTo (block p b) m n) 1) +
            (monomial (restrictTo (block p b) m n) 1 - monomial n 1) := by abel
      rw [hsum]
      exact (blockIdeal p).add_mem hm1 hm2


omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem det_partitionMap_zero {p : V → B} {a b : V} (h : p a=p b) :
    partitionMap p (det a b : Poly V K) = 0 := by
  simp only [det,map_sub,map_mul,partitionMap_X,h]
  ring

omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem blockIdeal_le_ker (p : V → B) :
    blockIdeal (K:=K) p ≤ RingHom.ker (partitionMap p : Poly V K →+* _) := by
  apply Ideal.span_le.mpr
  rintro F ⟨a,b,hab,rfl⟩
  exact det_partitionMap_zero hab

noncomputable def paramRep (p : V → B) : PExp V B → Exp V :=
  Function.invFun (paramDegree p)

omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem paramRep_grade (p : V → B) (m : Exp V) :
    paramDegree p (paramRep p (paramDegree p m)) = paramDegree p m :=
  Function.apply_invFun_apply

noncomputable def paramRepMap (p : V → B) : MvPolynomial (Param V B) K →+ Poly V K where
  toFun := AddMonoidAlgebra.mapDomain (paramRep p)
  map_zero' := AddMonoidAlgebra.mapDomain_zero _
  map_add' := AddMonoidAlgebra.mapDomain_add _

omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem paramRepMap_monomial (p : V → B) (m : PExp V B) (c : K) :
    paramRepMap p (monomial m c) = monomial (paramRep p m) c :=
  AddMonoidAlgebra.mapDomain_single

theorem partition_monomial_difference (p : V → B) (m : Exp V) (c : K) :
    (monomial m c : Poly V K) - paramRepMap p (partitionMap p (monomial m c)) ∈ blockIdeal p := by
  rw [partitionMap_monomial,paramRepMap_monomial]
  have h := partitionFiber_binomial (K:=K) (paramDegree_fiber (paramRep_grade p m).symm)
  have he : (monomial m c : Poly V K) - monomial (paramRep p (paramDegree p m)) c =
      C c * (monomial m 1 - monomial (paramRep p (paramDegree p m)) 1) := by
    rw [mul_sub,C_mul_monomial,C_mul_monomial,mul_one]
  rw [he]
  exact (blockIdeal p).mul_mem_left _ h

theorem partition_polynomial_difference (p : V → B) (F : Poly V K) :
    F - paramRepMap p (partitionMap p F) ∈ blockIdeal p := by
  have h := MvPolynomial.as_sum F
  nth_rw 1 [h]
  rw [show partitionMap p F = ∑ m ∈ F.support, partitionMap p (monomial m (coeff m F)) by rw [← map_sum,← h]]
  rw [map_sum,← Finset.sum_sub_distrib]
  apply (blockIdeal p).sum_mem
  intro m hm
  exact partition_monomial_difference p m (coeff m F)

theorem partition_kernel (p : V → B) : blockIdeal (K:=K) p = RingHom.ker (partitionMap p : Poly V K →+* _) := by
  apply le_antisymm (blockIdeal_le_ker p)
  intro F h
  have hz : partitionMap p F = 0 := h
  simpa [hz] using partition_polynomial_difference p F

noncomputable def kill (T : Finset V) : Poly V K →ₐ[K] Poly V K :=
  aeval fun z => if z.1 ∈ T then 0 else X z

def CutFree (T : Finset V) (m : Exp V) : Prop := ∀ z, z.1 ∈ T → m z=0

omit [Fintype V] in
theorem kill_X (T : Finset V) (z : V × Fin 2) :
    kill T (X z : Poly V K) = if z.1 ∈ T then 0 else X z := by simp [kill]

omit [Fintype V] in
theorem kill_monomial_free {T : Finset V} {m : Exp V} (hm : CutFree T m) (c : K) :
    kill T (monomial m c) = monomial m c := by
  classical
  rw [kill,aeval_monomial,monomial_eq]
  congr 1
  unfold Finsupp.prod
  apply Finset.prod_congr rfl
  intro z hz
  have hfree : z.1 ∉ T := fun h => Finsupp.mem_support_iff.mp hz (hm z h)
  simp [hfree]

omit [Fintype V] in
theorem kill_monomial_occupied {T : Finset V} {m : Exp V} {z : V × Fin 2}
    (hzT : z.1 ∈ T) (hm : m z ≠ 0) (c : K) :
    kill T (monomial m c) = 0 := by
  classical
  rw [kill,aeval_monomial]
  have hz : z ∈ m.support := Finsupp.mem_support_iff.mpr hm
  have hzero : (∏ a ∈ m.support, (if a.1 ∈ T then (0 : Poly V K) else X a) ^ m a) = 0 :=
    Finset.prod_eq_zero hz (by simp [hzT,hm])
  change C c * (∏ a ∈ m.support, (if a.1 ∈ T then (0 : Poly V K) else X a) ^ m a) = 0
  rw [hzero,mul_zero]

def cutGenerators (T : Finset V) : Set (Poly V K) :=
  {F | ∃ z : V × Fin 2, z.1 ∈ T ∧ F = X z}

noncomputable def cutIdeal (T : Finset V) : Ideal (Poly V K) := Ideal.span (cutGenerators T)

noncomputable def cutPartitionIdeal (T : Finset V) (p : V → B) : Ideal (Poly V K) :=
  cutIdeal T ⊔ blockIdeal p

noncomputable def cutParamMap (T : Finset V) (p : V → B) :
    Poly V K →+* MvPolynomial (Param V B) K :=
  (partitionMap p).comp (kill T).toRingHom

omit [Fintype V] [DecidableEq V] in
theorem monomial_cut_mem {T : Finset V} {m : Exp V} {z : V × Fin 2}
    (hzT : z.1 ∈ T) (hm : m z ≠ 0) (c : K) : (monomial m c : Poly V K) ∈ cutIdeal T := by
  have he := Finsupp.sub_add_single_one_cancel hm
  rw [← he,monomial_add_single,pow_one]
  exact (cutIdeal T).mul_mem_left _ (Ideal.subset_span ⟨z,hzT,rfl⟩)

omit [Fintype V] in
theorem monomial_kill_difference (T : Finset V) (m : Exp V) (c : K) :
    (monomial m c : Poly V K) - kill T (monomial m c) ∈ cutIdeal T := by
  classical
  by_cases h : CutFree T m
  · rw [kill_monomial_free h,sub_self]
    exact (cutIdeal T).zero_mem
  · unfold CutFree at h
    push Not at h
    obtain ⟨z,hz,hm⟩ := h
    rw [kill_monomial_occupied hz hm,sub_zero]
    exact monomial_cut_mem hz hm c

omit [Fintype V] in
theorem polynomial_kill_difference (T : Finset V) (F : Poly V K) :
    F - kill T F ∈ cutIdeal T := by
  have h := MvPolynomial.as_sum F
  nth_rw 1 [h]
  rw [show kill T F = ∑ m ∈ F.support, kill T (monomial m (coeff m F)) by rw [← map_sum,← h]]
  rw [← Finset.sum_sub_distrib]
  apply (cutIdeal T).sum_mem
  intro m hm
  exact monomial_kill_difference T m (coeff m F)

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem cutParamMap_X (T : Finset V) (p : V → B) (v : V) (r : Fin 2) :
    cutParamMap T p (X (v,r) : Poly V K) =
      if v ∈ T then 0 else X (.inl v) * X (.inr (p v,r)) := by
  change partitionMap p (kill T (X (v,r) : Poly V K)) = _
  rw [kill_X]
  split <;> simp [partitionMap_X]

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem cutIdeal_le_ker (T : Finset V) (p : V → B) :
    cutIdeal (K:=K) T ≤ RingHom.ker (cutParamMap T p : Poly V K →+* _) := by
  apply Ideal.span_le.mpr
  rintro F ⟨⟨v,r⟩,hv,rfl⟩
  change cutParamMap T p (X (v,r) : Poly V K)=0
  simp [cutParamMap_X,hv]

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem blockIdeal_le_cutker (T : Finset V) (p : V → B) :
    blockIdeal (K:=K) p ≤ RingHom.ker (cutParamMap T p : Poly V K →+* _) := by
  apply Ideal.span_le.mpr
  rintro F ⟨a,b,hab,rfl⟩
  change cutParamMap T p (det a b : Poly V K)=0
  simp only [det,map_sub,map_mul,cutParamMap_X,hab]
  by_cases ha : a ∈ T <;> by_cases hb : b ∈ T <;> simp [ha,hb]
  ring

theorem cutPartition_kernel (T : Finset V) (p : V → B) :
    cutPartitionIdeal (K:=K) T p = RingHom.ker (cutParamMap T p : Poly V K →+* _) := by
  apply le_antisymm
  · exact sup_le (cutIdeal_le_ker T p) (blockIdeal_le_cutker T p)
  · intro F h
    have hzero : partitionMap p (kill T F) = 0 := h
    have hblock : kill T F ∈ blockIdeal p := by
      rw [partition_kernel]
      exact hzero
    have hcut := polynomial_kill_difference T F
    have he : F = (F-kill T F)+kill T F := by simp
    rw [he]
    exact (cutPartitionIdeal T p).add_mem ((show cutIdeal (K:=K) T ≤ cutPartitionIdeal T p from le_sup_left) hcut)
      ((show blockIdeal (K:=K) p ≤ cutPartitionIdeal T p from le_sup_right) hblock)

theorem cutPartition_prime (T : Finset V) (p : V → B) :
    (cutPartitionIdeal (K:=K) T p).IsPrime := by
  rw [cutPartition_kernel]
  exact RingHom.ker_isPrime (cutParamMap T p : Poly V K →+* _)


omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem cutPartition_span (T : Finset V) (p : V → B) :
    cutPartitionIdeal (K:=K) T p = Ideal.span (cutGenerators T ∪ blockGenerators p) := by
  exact (Ideal.span_union _ _).symm

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem generator_hom {T : Finset V} {p : V → B} {F : Poly V K}
    (h : F ∈ cutGenerators T ∪ blockGenerators p) :
    ∃ d : V → ℕ, IsWeightedHomogeneous blockWeight F d := by
  rcases h with ⟨z,hz,rfl⟩ | ⟨a,b,hab,rfl⟩
  · exact ⟨blockWeight z,isWeightedHomogeneous_X K blockWeight z⟩
  · exact ⟨pairWeight a b,det_homogeneous a b⟩

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem component_mul_mem (J : Ideal (Poly V K)) (F q : Poly V K) (a b : V → ℕ)
    (hF : IsWeightedHomogeneous blockWeight F a) (hJ : F ∈ J) :
    weightedHomogeneousComponent blockWeight b (F*q) ∈ J := by
  classical
  by_cases h : a ≤ b
  · have he : a+(b-a)=b := by
      funext i
      have hi : a i ≤ b i := h i
      simp only [Pi.add_apply,Pi.sub_apply]
      omega
    rw [component_mul_grade _ _ _ _ _ hF he]
    exact J.mul_mem_right _ hJ
  · rw [component_mul_impossible _ _ _ _ hF h]
    exact J.zero_mem

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem projection_preserves_cutPartition (T : Finset V) (p : V → B)
    (F : Poly V K) (b : V → ℕ) (h : F ∈ cutPartitionIdeal T p) :
    weightedHomogeneousComponent blockWeight b F ∈ cutPartitionIdeal T p := by
  let J := cutPartitionIdeal (K:=K) T p
  have haux : ∀ P ∈ Ideal.span (cutGenerators T ∪ blockGenerators p), ∀ q : Poly V K,
      weightedHomogeneousComponent blockWeight b (P*q) ∈ J := by
    intro P hP
    induction hP using Submodule.span_induction with
    | mem P hP =>
      intro q
      obtain ⟨a,ha⟩ := generator_hom hP
      have hj : P ∈ J := by rw [show J = _ from cutPartition_span (K:=K) T p]; exact Ideal.subset_span hP
      exact component_mul_mem J P q a b ha hj
    | zero => simp
    | add P Q _ _ ihP ihQ =>
      intro q
      rw [add_mul,map_add]
      exact J.add_mem (ihP q) (ihQ q)
    | smul c P _ ih =>
      intro q
      rw [smul_eq_mul,mul_comm c P,mul_assoc]
      exact ih (c*q)
  simpa using haux F ((cutPartition_span (K:=K) T p) ▸ h) 1

omit [Fintype V] in
theorem nonmember_component (J : Ideal (Poly V K)) (F : Poly V K) (h : F ∉ J) :
    ∃ b : V → ℕ, weightedHomogeneousComponent blockWeight b F ∉ J := by
  classical
  by_contra hn
  push Not at hn
  apply h
  rw [← sum_weightedHomogeneousComponent blockWeight F,
    finsum_eq_sum _ (weightedHomogeneousComponent_finsupp F)]
  exact J.sum_mem (fun b _ => hn b)

omit [Fintype V] [Fintype B] [DecidableEq B] in
theorem simultaneous_separator_component {A : Type*} (C : A → Finset V)
    (p : A → V → B) (t : A) (F : Poly V K)
    (hn : F ∉ cutPartitionIdeal (C t) (p t))
    (hm : ∀ u, u ≠ t → F ∈ cutPartitionIdeal (C u) (p u)) :
    ∃ d : V → ℕ, ∃ f : Poly V K, f ≠ 0 ∧ IsWeightedHomogeneous blockWeight f d ∧
      f ∉ cutPartitionIdeal (C t) (p t) ∧
      ∀ u, u ≠ t → f ∈ cutPartitionIdeal (C u) (p u) := by
  obtain ⟨d,hd⟩ := nonmember_component (cutPartitionIdeal (C t) (p t)) F hn
  refine ⟨d,weightedHomogeneousComponent blockWeight d F,fun he => hd (he ▸ (cutPartitionIdeal (C t) (p t)).zero_mem),
    weightedHomogeneousComponent_isWeightedHomogeneous _ _,hd,?_⟩
  intro u hu
  exact projection_preserves_cutPartition (C u) (p u) F d (hm u hu)

omit [Fintype B] [DecidableEq B] in
theorem blockWeight_apply (m : Exp V) (v : V) :
    Finsupp.weight blockWeight m v = m (v,0)+m (v,1) := by
  classical
  rw [Finsupp.weight_apply,Finsupp.sum_fintype]
  · simp only [Finset.sum_apply,nsmul_eq_mul]
    rw [Fintype.sum_prod_type,Finset.sum_eq_single v]
    · rw [Fin.sum_univ_two]
      simp [blockWeight]
    · intro w _ hw
      simp [blockWeight,hw]
    · simp
  · simp

omit [Fintype B] [DecidableEq B] in
theorem homogeneous_cutFree {T : Finset V} {m : Exp V} {d : V → ℕ}
    (hm : Finsupp.weight blockWeight m = d) (hd : ∀ v ∈ T,d v=0) :
    CutFree T m := by
  intro z hz
  obtain ⟨v,r⟩ := z
  have h := congrFun hm v
  rw [blockWeight_apply,hd v hz] at h
  have hr : r=0 ∨ r=1 := by omega
  rcases hr with rfl|rfl <;> omega

omit [Fintype B] [DecidableEq B] in
theorem homogeneous_kill_free {T : Finset V} {F : Poly V K} {d : V → ℕ}
    (hF : IsWeightedHomogeneous blockWeight F d) (hd : ∀ v ∈ T,d v=0) :
    kill T F = F := by
  nth_rw 1 [MvPolynomial.as_sum F]
  rw [map_sum]
  conv_rhs => rw [MvPolynomial.as_sum F]
  apply Finset.sum_congr rfl
  intro m hm
  exact kill_monomial_free (homogeneous_cutFree (hF (mem_support_iff.mp hm)) hd) _

omit [Fintype B] [DecidableEq B] in
theorem homogeneous_kill_positive {T : Finset V} {F : Poly V K} {d : V → ℕ}
    (hF : IsWeightedHomogeneous blockWeight F d) {v : V} (hv : v ∈ T) (hd : d v ≠ 0) :
    kill T F = 0 := by
  rw [MvPolynomial.as_sum F,map_sum]
  apply Finset.sum_eq_zero
  intro m hm
  have h := congrFun (hF (mem_support_iff.mp hm)) v
  rw [blockWeight_apply] at h
  by_cases h0 : m (v,0)=0
  · have h1 : m (v,1) ≠ 0 := by omega
    exact kill_monomial_occupied hv h1 _
  · exact kill_monomial_occupied hv h0 _

theorem nonmember_cut_degrees_zero {T : Finset V} {p : V → B} {F : Poly V K} {d : V → ℕ}
    (hF : IsWeightedHomogeneous blockWeight F d) (hn : F ∉ cutPartitionIdeal T p) :
    ∀ v ∈ T, d v=0 := by
  intro v hv
  by_contra h
  apply hn
  rw [cutPartition_kernel]
  change partitionMap p (kill T F)=0
  rw [homogeneous_kill_positive hF hv h,map_zero]


noncomputable def colExp (d : V → ℕ) : PExp V B :=
  Finsupp.mapDomain Sum.inl (Finsupp.equivFunOnFinite.symm d)

noncomputable def directionExp (p : V → B) (m : Exp V) : (B × Fin 2) →₀ ℕ :=
  Finsupp.mapDomain (fun z => (p z.1,z.2)) m

noncomputable def directionMap (p : V → B) : Poly V K →ₐ[K] Poly B K :=
  rename (fun z => (p z.1,z.2))

omit [Fintype B] [DecidableEq B] [DecidableEq V] in
theorem colExp_col (d : V → ℕ) (v : V) : colExp (B:=B) d (.inl v) = d v := by
  simp [colExp,Finsupp.mapDomain_apply Sum.inl_injective]

omit [Fintype B] [DecidableEq B] [DecidableEq V] in
theorem colExp_dir (d : V → ℕ) (z : B × Fin 2) : colExp d (.inr z) = 0 := by
  classical
  unfold colExp
  simp [Finsupp.mapDomain,Finsupp.sum,Finsupp.finset_sum_apply]

omit [Fintype B] [DecidableEq V] in
theorem directionExp_apply (p : V → B) (m : Exp V) (b : B) (r : Fin 2) :
    directionExp p m (b,r) = ∑ v ∈ block p b, m (v,r) := by
  classical
  unfold directionExp Finsupp.mapDomain
  rw [Finsupp.sum_fintype]
  · simp only [Finsupp.finset_sum_apply,Finsupp.single_apply,Fintype.sum_prod_type]
    calc
      _ = ∑ v : V, if p v=b then m (v,r) else 0 := by
        apply Finset.sum_congr rfl
        intro v _
        by_cases hv : p v=b
        · rw [if_pos hv,Finset.sum_eq_single r]
          · simp [hv]
          · intro r' _ h
            simp [hv,h]
          · simp
        · simp [hv]
      _ = _ := by rw [← Finset.sum_filter]; rfl
  · simp

omit [Fintype B] [DecidableEq V] [Fintype V] [DecidableEq B] in
theorem directionExp_embed_dir (q : (B × Fin 2) →₀ ℕ) (z : B × Fin 2) :
    (Finsupp.mapDomain (Sum.inr : B × Fin 2 → Param V B) q) (.inr z) = q z := by
  exact Finsupp.mapDomain_apply Sum.inr_injective _ _

omit [Fintype V] [Fintype B] [DecidableEq V] [DecidableEq B] in
theorem directionExp_embed_col (q : (B × Fin 2) →₀ ℕ) (v : V) :
    (Finsupp.mapDomain (Sum.inr : B × Fin 2 → Param V B) q) (.inl v) = 0 := by
  classical
  simp [Finsupp.mapDomain,Finsupp.sum,Finsupp.finset_sum_apply]

omit [Fintype B] in
theorem paramDegree_split (p : V → B) (m : Exp V) (d : V → ℕ)
    (hm : Finsupp.weight blockWeight m = d) :
    paramDegree p m = colExp d + Finsupp.mapDomain Sum.inr (directionExp p m) := by
  ext z
  cases z with
  | inl v =>
    rw [Finsupp.add_apply,colExp_col,directionExp_embed_col,add_zero,paramDegree_col]
    have hh := congrFun hm v
    rwa [blockWeight_apply] at hh
  | inr z =>
    obtain ⟨b,r⟩ := z
    rw [Finsupp.add_apply,colExp_dir,zero_add,directionExp_embed_dir,directionExp_apply,paramDegree_row]

noncomputable def colFactor (d : V → ℕ) : MvPolynomial (Param V B) K :=
  monomial (colExp d) 1

omit [Fintype B] in
theorem partitionMap_factor_monomial (p : V → B) (m : Exp V) (d : V → ℕ)
    (hm : Finsupp.weight blockWeight m = d) (c : K) :
    partitionMap p (monomial m c) = colFactor d * rename Sum.inr (directionMap p (monomial m c)) := by
  rw [partitionMap_monomial,paramDegree_split p m d hm,directionMap,rename_monomial,rename_monomial]
  change monomial (colExp d + Finsupp.mapDomain Sum.inr (directionExp p m)) c =
    monomial (colExp d) 1 * monomial (Finsupp.mapDomain Sum.inr (directionExp p m)) c
  rw [monomial_mul,one_mul]

omit [Fintype B] in
theorem partitionMap_factor (p : V → B) (F : Poly V K) (d : V → ℕ)
    (hF : IsWeightedHomogeneous blockWeight F d) :
    partitionMap p F = colFactor d * rename Sum.inr (directionMap p F) := by
  rw [MvPolynomial.as_sum F,map_sum,map_sum,map_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro m hm
  exact partitionMap_factor_monomial p m d (hF (mem_support_iff.mp hm)) _

omit [DecidableEq B] [Fintype B] in
theorem colFactor_nonzero (d : V → ℕ) : (colFactor (B:=B) d : MvPolynomial (Param V B) K) ≠ 0 :=
  by
    classical
    intro h
    have hh := congrArg (coeff (colExp (B:=B) d)) h
    simp [colFactor,coeff_monomial] at hh

omit [Fintype B] in
theorem homogeneous_partition_nonzero_iff (p : V → B) (F : Poly V K) (d : V → ℕ)
    (hF : IsWeightedHomogeneous blockWeight F d) :
    partitionMap p F ≠ 0 ↔ directionMap p F ≠ 0 := by
  rw [partitionMap_factor p F d hF]
  constructor
  · intro h he
    apply h
    rw [he,map_zero,mul_zero]
  · intro h
    exact mul_ne_zero (colFactor_nonzero d) (fun hz => h ((rename_injective _ Sum.inr_injective) (hz.trans (map_zero _).symm)))

theorem cut_free_direction_nonzero_iff (T : Finset V) (p : V → B) (F : Poly V K) (d : V → ℕ)
    (hF : IsWeightedHomogeneous blockWeight F d) (hd : ∀ v ∈ T,d v=0) :
    F ∉ cutPartitionIdeal T p ↔ directionMap p F ≠ 0 := by
  rw [cutPartition_kernel]
  change partitionMap p (kill T F) ≠ 0 ↔ _
  rw [homogeneous_kill_free hF hd,homogeneous_partition_nonzero_iff p F d hF]


def blockDegrees (p : V → B) (d : V → ℕ) : B → ℕ :=
  fun b => ∑ v ∈ block p b, d v

theorem directionExp_degree (p : V → B) (m : Exp V) (d : V → ℕ)
    (h : Finsupp.weight blockWeight m=d) :
    Finsupp.weight blockWeight (directionExp p m) = blockDegrees p d := by
  funext b
  rw [blockWeight_apply,directionExp_apply,directionExp_apply,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v hv
  have he := congrFun h v
  rwa [blockWeight_apply] at he

theorem directionMap_homogeneous (p : V → B) (F : Poly V K) (d : V → ℕ)
    (hF : IsWeightedHomogeneous blockWeight F d) :
    IsWeightedHomogeneous blockWeight (directionMap p F) (blockDegrees p d) := by
  rw [MvPolynomial.as_sum F,map_sum]
  apply IsWeightedHomogeneous.sum
  intro m hm
  rw [directionMap,rename_monomial]
  change IsWeightedHomogeneous blockWeight (monomial (directionExp p m) (coeff m F)) _
  exact isWeightedHomogeneous_monomial _ _ _ (directionExp_degree p m d (hF (mem_support_iff.mp hm)))

def supportColumns (d : V → ℕ) : Finset V :=
  univ.filter fun v => 0 < d v

omit [DecidableEq V] in
theorem mem_supportColumns (d : V → ℕ) (v : V) :
    v ∈ supportColumns d ↔ 0 < d v := by simp [supportColumns]

theorem vars_supportColumns {F : Poly V K} {d : V → ℕ} (hF : IsWeightedHomogeneous blockWeight F d)
    {z : V × Fin 2} (hz : z ∈ F.vars) : z.1 ∈ supportColumns d := by
  obtain ⟨m,hm,hzm⟩ := (mem_vars z).mp hz
  have h := congrFun (hF (mem_support_iff.mp hm)) z.1
  rw [blockWeight_apply] at h
  rw [mem_supportColumns]
  have hz' := Finsupp.mem_support_iff.mp hzm
  obtain ⟨v,r⟩ := z
  change m (v,0)+m (v,1)=d v at h
  change 0<d v
  have hr : r=0 ∨ r=1 := by omega
  rcases hr with rfl|rfl <;> omega

omit [DecidableEq V] in
theorem supportColumns_avoids {T : Finset V} {d : V → ℕ} (hd : ∀ v ∈ T,d v=0) :
    Disjoint T (supportColumns d) := by
  rw [Finset.disjoint_left]
  intro v hv ha
  have h := mem_supportColumns d v |>.mp ha
  rw [hd v hv] at h
  omega

omit [DecidableEq V] in
theorem supportColumns_cut_zero {T : Finset V} {d : V → ℕ}
    (hd : Disjoint T (supportColumns d)) : ∀ v ∈ T,d v=0 := by
  intro v hv
  by_contra hn
  exact Finset.disjoint_left.mp hd hv (mem_supportColumns d v |>.mpr (Nat.pos_of_ne_zero hn))

section Factor
variable {C : Type*} [DecidableEq C] [Fintype C] [Nonempty C]

omit [Fintype B] [DecidableEq C] [Fintype C] [Nonempty C] in
theorem factor_on_support (p : V → B) (q : V → C) (g : C → B) (F : Poly V K)
    (d : V → ℕ) (hF : IsWeightedHomogeneous blockWeight F d)
    (hg : ∀ v ∈ supportColumns d, g (q v)=p v) :
    directionMap p F = directionMap g (directionMap q F) := by
  unfold directionMap
  apply MvPolynomial.hom_congr_vars (f₁:=(rename _).toRingHom)
    (f₂:=((rename (fun z : C × Fin 2 => (g z.1,z.2))).comp (rename (fun z : V × Fin 2 => (q z.1,z.2)))).toRingHom)
  · ext c
    simp
  · intro z hz _
    simp [hg z.1 (vars_supportColumns hF hz)]
  · rfl

omit [DecidableEq V] [Fintype V] [DecidableEq B] [Fintype B] [Fintype C] [Nonempty C] in
theorem exists_factor_on_support [Nonempty B] (p : V → B) (q : V → C) (A : Finset V)
    (h : ∀ v ∈ A, ∀ w ∈ A, q v=q w → p v=p w) :
    ∃ g : C → B, ∀ v ∈ A, g (q v)=p v := by
  classical
  let g : C → B := fun c => if hh : ∃ v ∈ A,q v=c then p (Classical.choose hh) else Classical.choice inferInstance
  refine ⟨g,?_⟩
  intro v hv
  have hh : ∃ w ∈ A,q w=q v := ⟨v,hv,rfl⟩
  unfold g
  rw [dif_pos hh]
  exact h (Classical.choose hh) (Classical.choose_spec hh).1 v hv (Classical.choose_spec hh).2

omit [Fintype B] [Fintype C] [Nonempty C] in
theorem support_refinement_zero [Nonempty B] (p : V → B) (q : V → C) (F : Poly V K)
    (d : V → ℕ) (hF : IsWeightedHomogeneous blockWeight F d)
    (h : ∀ v ∈ supportColumns d, ∀ w ∈ supportColumns d, q v=q w → p v=p w)
    (hz : directionMap q F=0) : directionMap p F=0 := by
  obtain ⟨g,hg⟩ := exists_factor_on_support p q (supportColumns d) h
  rw [factor_on_support p q g F d hF hg,hz,map_zero]

end Factor

def collapse (S : Finset B) (b : B) : Option B :=
  if b∈S then none else some b

omit [Fintype B] in
theorem collapse_eq_iff (S : Finset B) (i j : B) :
    collapse S i=collapse S j ↔ i=j ∨ (i∈S ∧ j∈S) := by
  by_cases hi : i∈S <;> by_cases hj : j∈S <;> simp [collapse,hi,hj]
  · exact fun he => hj (he ▸ hi)
  · exact fun he => hi (he.symm ▸ hj)

omit [Fintype B] in
theorem collapse_blockIdeal (S : Finset B) : blockIdeal (K:=K) (collapse S)=detIdeal S := by
  apply le_antisymm
  · apply Ideal.span_le.mpr
    rintro F ⟨a,b,hab,rfl⟩
    rcases (collapse_eq_iff S a b).mp hab with rfl|⟨ha,hb⟩
    · simp
    · exact Ideal.subset_span ⟨a,ha,b,hb,rfl⟩
  · apply Ideal.span_le.mpr
    rintro F ⟨a,ha,b,hb,rfl⟩
    exact Ideal.subset_span ⟨a,b,(collapse_eq_iff S a b).mpr (Or.inr ⟨ha,hb⟩),rfl⟩

theorem homogeneous_collapse_zero_iff (S : Finset B) (F : Poly B K) (d : B → ℕ)
    (hF : IsWeightedHomogeneous blockWeight F d) :
    directionMap (collapse S) F=0 ↔ F ∈ detIdeal S := by
  rw [← collapse_blockIdeal S,partition_kernel]
  change directionMap (collapse S) F=0 ↔ partitionMap (collapse S) F=0
  have h := homogeneous_partition_nonzero_iff (collapse S) F d hF
  simpa only [not_not] using not_congr h.symm

theorem support_localization_mem [Nonempty B] (p q : V → B) (F : Poly V K)
    (d : V → ℕ) (hF : IsWeightedHomogeneous blockWeight F d) (S : Finset B)
    (h : ∀ v ∈ supportColumns d, ∀ w ∈ supportColumns d, q v=q w →
      p v=p w ∨ (p v ∈ S ∧ p w ∈ S))
    (hz : directionMap q F=0) : directionMap p F ∈ detIdeal S := by
  apply (homogeneous_collapse_zero_iff S (directionMap p F) (blockDegrees p d) (directionMap_homogeneous p F d hF)).mp
  have h' : ∀ v ∈ supportColumns d, ∀ w ∈ supportColumns d, q v=q w →
      (collapse S ∘ p) v=(collapse S ∘ p) w := by
    intro v hv w hw he
    exact (collapse_eq_iff S (p v) (p w)).mpr (h v hv w hw he)
  have hz' := support_refinement_zero (collapse S ∘ p) q F d hF h' hz
  unfold directionMap at *
  rw [rename_rename]
  exact hz'


section Graph
open SimpleGraph TreeCutSupport
variable (G : SimpleGraph V) [DecidableRel G.Adj]

def outsideSetoid (T : Finset V) : Setoid V where
  r a b := a=b ∨ ConnectedOutside G T a b
  iseqv := {
    refl := fun a => Or.inl rfl
    symm := by
      intro a b h
      rcases h with h|h
      · exact Or.inl h.symm
      · exact Or.inr (conn_symm G h)
    trans := by
      intro a b c h1 h2
      rcases h1 with rfl|h1
      · exact h2
      rcases h2 with rfl|h2
      · exact Or.inr h1
      · exact Or.inr (conn_trans G h1 h2) }

noncomputable def graphLabel (T : Finset V) : V → V :=
  fun v => Quotient.out (Quotient.mk (outsideSetoid G T) v)

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphLabel_eq_iff (T : Finset V) (a b : V) :
    graphLabel G T a=graphLabel G T b ↔ a=b ∨ ConnectedOutside G T a b := by
  constructor
  · intro h
    have hq : Quotient.mk (outsideSetoid G T) a = Quotient.mk (outsideSetoid G T) b := by
      rw [← Quotient.out_eq (Quotient.mk (outsideSetoid G T) a),
        ← Quotient.out_eq (Quotient.mk (outsideSetoid G T) b)]
      exact congrArg (Quotient.mk (outsideSetoid G T)) h
    exact Quotient.exact hq
  · intro h
    exact congrArg Quotient.out (Quotient.sound (s:=outsideSetoid G T) h)

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphLabel_representative (T : Finset V) (v : V) :
    v=graphLabel G T v ∨ ConnectedOutside G T v (graphLabel G T v) := by
  apply Quotient.exact (s:=outsideSetoid G T)
  exact (Quotient.out_eq (Quotient.mk (outsideSetoid G T) v)).symm

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphLabel_survives {T : Finset V} {v : V} (hv : v ∉ T) :
    graphLabel G T v ∉ T := by
  rcases graphLabel_representative G T v with h|h
  · exact h ▸ hv
  · exact (conn_endpoints G h).2

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphLabel_conn {T : Finset V} {a b : V} (ha : a ∉ T)
    (h : graphLabel G T a=graphLabel G T b) : ConnectedOutside G T a b := by
  rcases (graphLabel_eq_iff G T a b).mp h with rfl|h
  · exact conn_refl G ha
  · exact h

noncomputable def graphPrime (T : Finset V) : Ideal (Poly V K) :=
  cutPartitionIdeal T (graphLabel G T)

def graphDetGenerators (T : Finset V) : Set (Poly V K) :=
  {F | ∃ a b, ConnectedOutside G T a b ∧ F = det a b}

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphPrime_generators (T : Finset V) :
    graphPrime (K:=K) G T = cutIdeal T ⊔ Ideal.span (graphDetGenerators G T) := by
  unfold graphPrime cutPartitionIdeal
  congr 1
  apply le_antisymm
  · apply Ideal.span_le.mpr
    rintro F ⟨a,b,hab,rfl⟩
    rcases (graphLabel_eq_iff G T a b).mp hab with rfl|h
    · simp
    · exact Ideal.subset_span ⟨a,b,h,rfl⟩
  · apply Ideal.span_le.mpr
    rintro F ⟨a,b,hab,rfl⟩
    exact Ideal.subset_span ⟨a,b,(graphLabel_eq_iff G T a b).mpr (Or.inr hab),rfl⟩

omit [DecidableRel G.Adj] in
theorem graphPrime_isPrime (T : Finset V) :
    (graphPrime (K:=K) G T).IsPrime := cutPartition_prime T (graphLabel G T)

def Separator (T : Finset V) (F : Poly V K) : Prop :=
  F ∉ graphPrime G T ∧ ∀ U, Cutset G U → U ≠ T → F ∈ graphPrime G U

theorem homogeneous_graph_separator (T : Finset V) (F : Poly V K)
    (h : Separator G T F) :
    ∃ d : V → ℕ, ∃ f : Poly V K, f ≠ 0 ∧ IsWeightedHomogeneous blockWeight f d ∧
      Separator G T f ∧ Disjoint T (supportColumns d) := by
  obtain ⟨d,hd⟩ := nonmember_component (graphPrime G T) F h.1
  let f := weightedHomogeneousComponent blockWeight d F
  have hf : IsWeightedHomogeneous blockWeight f d := weightedHomogeneousComponent_isWeightedHomogeneous _ _
  refine ⟨d,f,fun he => hd (by change f ∈ graphPrime G T; rw [he]; exact (graphPrime G T).zero_mem),hf,⟨hd,?_⟩,?_⟩
  · intro U hU hne
    exact projection_preserves_cutPartition U (graphLabel G U) F d (h.2 U hU hne)
  · exact supportColumns_avoids (nonmember_cut_degrees_zero hf hd)

theorem homogeneous_separator_core {T : Finset V} {F : Poly V K} {d : V → ℕ}
    (hG : G.IsAcyclic) (hT : Cutset G T)
    (hF : IsWeightedHomogeneous blockWeight F d) (hSep : Separator G T F) :
    Core G T ⊆ supportColumns d := by
  classical
  intro w hw
  by_contra hwa
  let A := supportColumns d
  have hTd : ∀ v∈T,d v=0 := nonmember_cut_degrees_zero hF hSep.1
  have hTA : Disjoint T A := supportColumns_avoids hTd
  obtain ⟨U,hU,hne,hUA,hconn⟩ := core_forcing_witness G hG hT hTA hw hwa
  have hUd : ∀ v∈U,d v=0 := supportColumns_cut_zero hUA
  have hz : directionMap (graphLabel G U) F=0 := by
    by_contra hn
    exact (cut_free_direction_nonzero_iff U (graphLabel G U) F d hF hUd).mpr hn (hSep.2 U hU hne)
  have hnonempty : Nonempty V := ⟨w⟩
  letI := hnonempty
  have hr : ∀ v∈A,∀ z∈A,graphLabel G U v=graphLabel G U z →
      graphLabel G T v=graphLabel G T z := by
    intro v hv z hz he
    rcases (graphLabel_eq_iff G U v z).mp he with he|he
    · exact congrArg (graphLabel G T) he
    · exact (graphLabel_eq_iff G T v z).mpr (Or.inr (hconn v hv z hz he))
  have hzero := support_refinement_zero (graphLabel G T) (graphLabel G U) F d hF hr hz
  exact (cut_free_direction_nonzero_iff T (graphLabel G T) F d hF hTd).mp hSep.1 hzero

noncomputable def attachedBlocks (T A : Finset V) (t : V) : Finset V :=
  (outsideNeighbors G T t ∩ A).image (graphLabel G T)

theorem mem_attachedBlocks {T A : Finset V} {t i : V} :
    i ∈ attachedBlocks G T A t ↔ ∃ v ∈ outsideNeighbors G T t, v ∈ A ∧ graphLabel G T v=i := by
  simp [attachedBlocks,and_assoc]

theorem homogeneous_separator_localization {T : Finset V} {F : Poly V K} {d : V → ℕ}
    (hG : G.IsAcyclic) (hT : Cutset G T) (hF : IsWeightedHomogeneous blockWeight F d)
    (hSep : Separator G T F) (t : V) (ht : t∈T) :
    directionMap (graphLabel G T) F ∈ detIdeal (attachedBlocks G T (supportColumns d) t) := by
  classical
  letI : Nonempty V := ⟨t⟩
  let A := supportColumns d
  have hTd : ∀ v∈T,d v=0 := nonmember_cut_degrees_zero hF hSep.1
  have hTA : Disjoint T A := supportColumns_avoids hTd
  have hcore := homogeneous_separator_core G hG hT hF hSep
  obtain ⟨U,hU,hne,hUA,hconn⟩ := local_isolation_witness G hG hT ht hTA hcore
  have hUd : ∀ v∈U,d v=0 := supportColumns_cut_zero hUA
  have hz : directionMap (graphLabel G U) F=0 := by
    by_contra hn
    exact (cut_free_direction_nonzero_iff U (graphLabel G U) F d hF hUd).mpr hn (hSep.2 U hU hne)
  apply support_localization_mem (graphLabel G T) (graphLabel G U) F d hF _ _ hz
  intro v hv w hw he
  rcases (graphLabel_eq_iff G U v w).mp he with he|he
  · exact Or.inl (congrArg (graphLabel G T) he)
  rcases hconn v hv w hw he with hc|⟨a,ha,b,hb,hta,htb,hab,hva,hwb⟩
  · exact Or.inl ((graphLabel_eq_iff G T v w).mpr (Or.inr hc))
  · right
    have haT := (conn_endpoints G hva).2
    have hbT := (conn_endpoints G hwb).2
    exact ⟨mem_attachedBlocks G |>.mpr ⟨a,mem_outsideNeighbors G |>.mpr ⟨hta,haT⟩,ha,
      ((graphLabel_eq_iff G T v a).mpr (Or.inr hva)).symm⟩,
      mem_attachedBlocks G |>.mpr ⟨b,mem_outsideNeighbors G |>.mpr ⟨htb,hbT⟩,hb,
      ((graphLabel_eq_iff G T w b).mpr (Or.inr hwb)).symm⟩⟩


theorem attached_neighbor_unique {T : Finset V} {t u v : V}
    (hG : G.IsAcyclic) (ht : t∈T)
    (hu : u∈outsideNeighbors G T t) (hv : v∈outsideNeighbors G T t)
    (he : graphLabel G T u=graphLabel G T v) : u=v := by
  by_contra hn
  exact distinct_neighbor_components G hG ht hu hv hn (graphLabel_conn G (mem_outsideNeighbors G |>.mp hu).2 he)

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem attached_block_conn {T : Finset V} {w i : V} (hw : w∉T)
    (he : graphLabel G T w=i) : ConnectedOutside G T w i := by
  rw [← he]
  rcases graphLabel_representative G T w with h|h
  · rw [← h]
    exact conn_refl G hw
  · exact h

def interpretIncidence (v : V ⊕ V) : V := Sum.elim id id v

theorem lift_incidence_edge_avoids {T A : Finset V} {t w : V}
    (ht : t∈T) (_hw : w∉T)
    {u v : V ⊕ V}
    (hadj : (incidence (attachedBlocks G T A) T).Adj u v)
    (hno : s(u,v) ≠ s(Sum.inl t,Sum.inr (graphLabel G T w))) :
    ∃ p : G.Walk (interpretIncidence u) (interpretIncidence v), s(t,w) ∉ p.edges := by
  cases u with
  | inl t' =>
    cases v with
    | inl v' => contradiction
    | inr c =>
      change t'∈T ∧ c∈attachedBlocks G T A t' at hadj
      obtain ⟨ht',hc⟩ := hadj
      obtain ⟨a,ha,haA,hea⟩ := mem_attachedBlocks G |>.mp hc
      obtain ⟨ht'a,haT⟩ := mem_outsideNeighbors G |>.mp ha
      obtain ⟨p,hp⟩ := attached_block_conn G haT hea
      refine ⟨Walk.cons ht'a p,?_⟩
      simp only [Walk.edges_cons,List.mem_cons,not_or]
      refine ⟨?_,fun h => hp t (p.fst_mem_support_of_mem_edges h) ht⟩
      intro he
      rw [Sym2.eq_iff] at he
      rcases he with ⟨rfl,rfl⟩|⟨he1,he2⟩
      · exact hno (by rw [hea])
      · exact haT (he1 ▸ ht)
  | inr c =>
    cases v with
    | inr v' => contradiction
    | inl t' =>
      change t'∈T ∧ c∈attachedBlocks G T A t' at hadj
      obtain ⟨ht',hc⟩ := hadj
      obtain ⟨a,ha,haA,hea⟩ := mem_attachedBlocks G |>.mp hc
      obtain ⟨ht'a,haT⟩ := mem_outsideNeighbors G |>.mp ha
      obtain ⟨p,hp⟩ := attached_block_conn G haT hea
      refine ⟨(Walk.cons ht'a p).reverse,?_⟩
      change s(t,w) ∉ (Walk.cons ht'a p).reverse.edges
      simp only [Walk.edges_reverse,List.mem_reverse,Walk.edges_cons,List.mem_cons,not_or]
      refine ⟨?_,fun h => hp t (p.fst_mem_support_of_mem_edges h) ht⟩
      intro he
      rw [Sym2.eq_iff] at he
      rcases he with ⟨rfl,rfl⟩|⟨he1,he2⟩
      · exact hno (by rw [hea,Sym2.eq_swap])
      · exact haT (he1 ▸ ht)

theorem lift_incidence_walk_avoids {T A : Finset V} {t w : V} (ht : t∈T) (hw : w∉T)
    {u v : V ⊕ V} (p : (incidence (attachedBlocks G T A) T).Walk u v)
    (hno : s(Sum.inl t,Sum.inr (graphLabel G T w)) ∉ p.edges) :
    ∃ q : G.Walk (interpretIncidence u) (interpretIncidence v), s(t,w) ∉ q.edges := by
  induction p with
  | nil => exact ⟨.nil,by simp⟩
  | @cons u v z hadj p ih =>
    have hn : s(Sum.inl t,Sum.inr (graphLabel G T w)) ≠ s(u,v) ∧
        s(Sum.inl t,Sum.inr (graphLabel G T w)) ∉ p.edges := by
      simpa [Walk.edges_cons] using hno
    obtain ⟨q,hq⟩ := lift_incidence_edge_avoids G ht hw hadj (Ne.symm hn.1)
    obtain ⟨r,hr⟩ := ih hn.2
    exact ⟨q.append r,by simp [Walk.edges_append,hq,hr]⟩

theorem incidence_bridge {T A : Finset V} {t i : V} (hG : G.IsAcyclic)
    (ht : t∈T) (hi : i∈attachedBlocks G T A t) :
    (incidence (attachedBlocks G T A) T).IsBridge s(Sum.inl t,Sum.inr i) := by
  obtain ⟨w,hw,hwA,he⟩ := mem_attachedBlocks G |>.mp hi
  obtain ⟨htw,hwT⟩ := mem_outsideNeighbors G |>.mp hw
  apply isBridge_iff_adj_and_forall_walk_mem_edges.mpr
  refine ⟨⟨ht,hi⟩,?_⟩
  intro p
  by_contra hn
  have hp : s(Sum.inl t,Sum.inr (graphLabel G T w)) ∉ p.edges := by simpa [he] using hn
  obtain ⟨q,hq⟩ := lift_incidence_walk_avoids G ht hwT p hp
  obtain ⟨r,hr⟩ := attached_block_conn G hwT he
  change G.Walk t i at q
  have hbridge := (isAcyclic_iff_forall_adj_isBridge.mp hG htw)
  have hb := (isBridge_iff_adj_and_forall_walk_mem_edges.mp hbridge).2 (q.append r.reverse)
  rw [Walk.edges_append,List.mem_append,Walk.edges_reverse,List.mem_reverse] at hb
  rcases hb with hb|hb
  · exact hq hb
  · exact hr t (r.fst_mem_support_of_mem_edges hb) ht

theorem incidence_attached_acyclic (T A : Finset V) (hG : G.IsAcyclic) :
    (incidence (attachedBlocks G T A) T).IsAcyclic := by
  apply isAcyclic_iff_forall_adj_isBridge.mpr
  intro u v h
  cases u with
  | inl t =>
    cases v with
    | inl t' => contradiction
    | inr i =>
      exact incidence_bridge G hG h.1 h.2
  | inr i =>
    cases v with
    | inl t =>
      rw [Sym2.eq_swap]
      exact incidence_bridge G hG h.1 h.2
    | inr i' => contradiction

theorem homogeneous_separator_capacity {T : Finset V} {F : Poly V K} {d : V → ℕ}
    (hG : G.IsAcyclic) (hT : Cutset G T) (hF : IsWeightedHomogeneous blockWeight F d)
    (hSep : Separator G T F) :
    ∃ P : V → Finset V, Selected (attachedBlocks G T (supportColumns d)) T P ∧
      ∀ i, useCount T P i ≤ blockDegrees (graphLabel G T) d i := by
  have hTd := nonmember_cut_degrees_zero hF hSep.1
  have hFn := (cut_free_direction_nonzero_iff T (graphLabel G T) F d hF hTd).mp hSep.1
  apply (acyclic_determinantal_iff_unconditional (K:=K) (attachedBlocks G T (supportColumns d)) T
    (incidence_attached_acyclic G T (supportColumns d) hG) (blockDegrees (graphLabel G T) d)).mp
  exact ⟨directionMap (graphLabel G T) F,hFn,directionMap_homogeneous _ _ _ hF,
    fun t ht => homogeneous_separator_localization G hG hT hF hSep t ht⟩


noncomputable def fullAttached (T : Finset V) : V → Finset V := attachedBlocks G T univ

noncomputable def chosenNeighbors (T : Finset V) (P : V → Finset V) : Finset V := by
  classical
  exact univ.filter fun v => ∃ t∈T, v∈outsideNeighbors G T t ∧ graphLabel G T v∈P t

noncomputable def requiredSupport (T : Finset V) (P : V → Finset V) : Finset V :=
  Core G T ∪ chosenNeighbors G T P

noncomputable def requiredIn (T : Finset V) (P : V → Finset V) (i : V) : Finset V :=
  requiredSupport G T P ∩ block (graphLabel G T) i

noncomputable def objective (T : Finset V) (P : V → Finset V) : ℕ :=
  ∑ i : V, max (requiredIn G T P i).card (useCount T P i)

theorem attached_mono {T A D : Finset V} (h : A⊆D) (t : V) :
    attachedBlocks G T A t ⊆ attachedBlocks G T D t := by
  intro i hi
  obtain ⟨v,hv,ha,he⟩ := mem_attachedBlocks G |>.mp hi
  exact mem_attachedBlocks G |>.mpr ⟨v,hv,h ha,he⟩

theorem selected_full {T A : Finset V} {P : V → Finset V}
    (hP : Selected (attachedBlocks G T A) T P) : Selected (fullAttached G T) T P := by
  intro t ht
  exact ⟨(hP t ht).1.trans (attached_mono G (subset_univ A) t),(hP t ht).2⟩

theorem mem_chosenNeighbors {T : Finset V} {P : V → Finset V} {v : V} :
    v ∈ chosenNeighbors G T P ↔ ∃ t∈T, v∈outsideNeighbors G T t ∧ graphLabel G T v∈P t := by
  classical
  simp [chosenNeighbors]

theorem requiredSupport_outside (T : Finset V) (P : V → Finset V) :
    Disjoint T (requiredSupport G T P) := by
  rw [Finset.disjoint_left]
  intro v hv h
  rcases Finset.mem_union.mp h with h|h
  · exact (mem_Core G |>.mp h).1 hv
  · obtain ⟨t,ht,hv',hi⟩ := mem_chosenNeighbors G |>.mp h
    exact (mem_outsideNeighbors G |>.mp hv').2 hv

theorem requiredSupport_subset {T A : Finset V} {P : V → Finset V}
    (hG : G.IsAcyclic) (hc : Core G T ⊆ A) (hP : Selected (attachedBlocks G T A) T P) :
    requiredSupport G T P ⊆ A := by
  intro v hv
  rcases Finset.mem_union.mp hv with hv|hv
  · exact hc hv
  · obtain ⟨t,ht,hv',hvi⟩ := mem_chosenNeighbors G |>.mp hv
    obtain ⟨w,hw,hwa,he⟩ := mem_attachedBlocks G |>.mp ((hP t ht).1 hvi)
    have he' := attached_neighbor_unique G hG ht hv' hw he.symm
    exact he'.symm ▸ hwa

theorem objective_le_degree {T : Finset V} {d : V → ℕ} {P : V → Finset V}
    (hA : requiredSupport G T P ⊆ supportColumns d)
    (hcap : ∀ i,useCount T P i ≤ blockDegrees (graphLabel G T) d i) :
    objective G T P ≤ ∑ v : V, d v := by
  classical
  unfold objective
  calc
    _ ≤ ∑ i : V, blockDegrees (graphLabel G T) d i := by
      apply Finset.sum_le_sum
      intro i _
      apply max_le _ (hcap i)
      have hsub : requiredIn G T P i ⊆ block (graphLabel G T) i := inter_subset_right
      calc
        (requiredIn G T P i).card = ∑ v ∈ requiredIn G T P i, 1 := by simp
        _ ≤ ∑ v ∈ requiredIn G T P i,d v := by
          apply Finset.sum_le_sum
          intro v hv
          exact mem_supportColumns d v |>.mp (hA (Finset.mem_inter.mp hv).1)
        _ ≤ blockDegrees (graphLabel G T) d i := by
          exact Finset.sum_le_sum_of_subset hsub
    _ = ∑ v : V,d v := by
      unfold blockDegrees block
      rw [Finset.sum_fiberwise Finset.univ (graphLabel G T) d]

omit [DecidableRel G.Adj] in
theorem total_block_degree (d : V → ℕ) (m : Exp V)
    (hm : Finsupp.weight blockWeight m=d) : ∑ v : V,d v = m.degree := by
  have hh : ∀ v, d v=m (v,0)+m (v,1) := fun v => (congrFun hm v).symm.trans (blockWeight_apply m v)
  calc
    _ = ∑ v : V, (m (v,0)+m (v,1)) := Finset.sum_congr rfl (fun v _ => hh v)
    _ = ∑ z : V × Fin 2,m z := by rw [Fintype.sum_prod_type]; simp [Fin.sum_univ_two]
    _ = m.degree := by
      rw [Finsupp.degree_eq_weight_one,Finsupp.weight_apply,Finsupp.sum_fintype]
      · simp
      · simp

theorem homogeneous_total_degree {F : Poly V K} {d : V → ℕ}
    (hF : IsWeightedHomogeneous blockWeight F d) (hne : F ≠ 0) :
    F.totalDegree = ∑ v : V,d v := by
  have hhom : F.IsHomogeneous (∑ v : V,d v) := by
    intro m hm
    change Finsupp.weight (fun _ : V × Fin 2 => (1 : ℕ)) m = _
    rw [← Finsupp.degree_eq_weight_one]
    exact (total_block_degree d m (hF hm)).symm
  exact hhom.totalDegree hne

theorem separator_degree_lower {T : Finset V} {F : Poly V K}
    (hG : G.IsAcyclic) (hT : Cutset G T) (hSep : Separator G T F) :
    ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P ≤ F.totalDegree := by
  obtain ⟨b,hb⟩ := nonmember_component (graphPrime G T) F hSep.1
  -- Choose the actual component once, so its degree is bounded by the original total degree.
  let Q := weightedHomogeneousComponent blockWeight b F
  have hQne : Q ≠ 0 := fun he => hb (by change Q∈graphPrime G T; rw [he]; exact (graphPrime G T).zero_mem)
  have hQh : IsWeightedHomogeneous blockWeight Q b := weightedHomogeneousComponent_isWeightedHomogeneous _ _
  have hQsep : Separator G T Q := ⟨hb,fun U hU hneq =>
    projection_preserves_cutPartition _ _ _ _ (hSep.2 U hU hneq)⟩
  obtain ⟨P,hP,hcap⟩ := homogeneous_separator_capacity G hG hT hQh hQsep
  have hcore := homogeneous_separator_core G hG hT hQh hQsep
  have hA := requiredSupport_subset G hG hcore hP
  have hobj := objective_le_degree G hA hcap
  have hd : ∑ v : V,b v ≤ F.totalDegree := by
    obtain ⟨m,hm⟩ := exists_coeff_ne_zero hQne
    have hmb := hQh hm
    have hmF : coeff m F ≠ 0 := by
      change coeff m (weightedHomogeneousComponent blockWeight b F) ≠ 0 at hm
      classical
      rwa [coeff_weightedHomogeneousComponent,if_pos hmb] at hm
    rw [total_block_degree b m hmb]
    exact le_totalDegree (mem_support_iff.mpr hmF)
  exact ⟨P,selected_full G hP,le_trans hobj hd⟩


noncomputable def allocate (D A : Finset V) (ha : 0<A.card) : D → A :=
  fun t => A.equivFin.symm (endpointAllocation ha (D.equivFin t))

omit [Fintype V] [DecidableRel G.Adj] in
theorem allocate_image_card (D A : Finset V) (ha : 0<A.card) :
    (D.attach.image fun t => (allocate D A ha t).val).card = min A.card D.card := by
  classical
  let f : Fin A.card → V := fun i => (A.equivFin.symm i).val
  have hf : Function.Injective f := fun i j h => A.equivFin.symm.injective (Subtype.ext h)
  have hD : D.attach.image D.equivFin = (univ : Finset (Fin D.card)) := by
    ext i
    simp only [Finset.mem_image,Finset.mem_attach,true_and,Finset.mem_univ,iff_true]
    exact D.equivFin.surjective i
  have he : D.attach.image (fun t => (allocate D A ha t).val) =
      ((univ : Finset (Fin D.card)).image (endpointAllocation ha)).image f := by
    rw [← hD,Finset.image_image,Finset.image_image]
    rfl
  rw [he,Finset.card_image_of_injective _ hf,endpointAllocation_image]
  have hcount := endpointAllocation_degree (d:=D.card) ha
  rw [endpointAllocation_image] at hcount
  have hsum := Finset.card_sdiff_add_card_eq_card
    (Finset.subset_univ (Finset.univ.filter fun i : Fin A.card => i.val < D.card))
  rw [Finset.card_univ,Fintype.card_fin] at hsum
  omega

noncomputable def occurrenceIn (T : Finset V) (P : V → Finset V) (i : V) : Finset V :=
  T.filter fun t => i ∈ P t

omit [Fintype V] in
theorem mem_occurrenceIn {T : Finset V} {P : V → Finset V} {i t : V} :
    t∈occurrenceIn T P i ↔ t∈T ∧ i∈P t := by simp [occurrenceIn]

omit [Fintype V] in
theorem occurrenceIn_card (T : Finset V) (P : V → Finset V) (i : V) :
    (occurrenceIn T P i).card = useCount T P i := by
  rw [occurrenceIn,Finset.card_filter,useCount]

theorem occurrence_required_nonempty {T : Finset V} {P : V → Finset V} {i t : V}
    (hP : Selected (fullAttached G T) T P) (ht : t ∈ occurrenceIn T P i) :
    0 < (requiredIn G T P i).card := by
  obtain ⟨htT,hti⟩ := mem_occurrenceIn.mp ht
  obtain ⟨v,hv,hvA,he⟩ := mem_attachedBlocks G |>.mp ((hP t htT).1 hti)
  have hchosen : v∈chosenNeighbors G T P :=
    mem_chosenNeighbors G |>.mpr ⟨t,htT,hv,he.symm ▸ hti⟩
  exact Finset.card_pos.mpr ⟨v,Finset.mem_inter.mpr ⟨Finset.mem_union_right _ hchosen,(mem_block _ _ _).mpr he⟩⟩

noncomputable def endAt {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (i : V)
    (t : occurrenceIn T P i) : requiredIn G T P i :=
  allocate _ _ (occurrence_required_nonempty G hP t.property) t

noncomputable def endImage {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (i : V) : Finset V :=
  (occurrenceIn T P i).attach.image (fun t => (endAt G hP i t).val)

theorem endImage_subset {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (i : V) :
    endImage G hP i ⊆ requiredIn G T P i := by
  intro v hv
  obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hv
  exact (endAt G hP i t).property

theorem endImage_card {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (i : V) :
    (endImage G hP i).card = min (requiredIn G T P i).card (useCount T P i) := by
  classical
  rw [← occurrenceIn_card]
  by_cases h : (occurrenceIn T P i).Nonempty
  · obtain ⟨t,ht⟩ := h
    exact allocate_image_card _ _ (occurrence_required_nonempty G hP ht)
  · have hh : occurrenceIn T P i = ∅ := Finset.not_nonempty_iff_eq_empty.mp h
    simp [endImage,hh]

-- Choose an ordered representation of the genuinely unordered selected pair.
structure OrderedPairs (T : Finset V) (P : V → Finset V) where
  left : T → V
  right : T → V
  pair_eq : ∀ t, P t.val = {left t,right t}
  ne : ∀ t,left t ≠ right t

omit [Fintype V] [DecidableRel G.Adj] in
theorem exists_orderedPairs {T : Finset V} {P : V → Finset V}
    (h : ∀ t∈T,(P t).card=2) : Nonempty (OrderedPairs T P) := by
  classical
  have hp : ∀ t : T, ∃ a b : V, P t.val={a,b} ∧ a≠b := by
    intro t
    obtain ⟨a,b,hab,he⟩ := Finset.card_eq_two.mp (h t.val t.property)
    exact ⟨a,b,he,hab⟩
  choose a b hp using hp
  exact ⟨⟨a,b,fun t => (hp t).1,fun t => (hp t).2⟩⟩

omit [DecidableRel G.Adj] [Fintype V] in
theorem ordered_left_mem {T : Finset V} {P : V → Finset V} (O : OrderedPairs T P) (t : T) :
    O.left t ∈ P t.val := by rw [O.pair_eq]; simp

omit [DecidableRel G.Adj] [Fintype V] in
theorem ordered_right_mem {T : Finset V} {P : V → Finset V} (O : OrderedPairs T P) (t : T) :
    O.right t ∈ P t.val := by rw [O.pair_eq]; simp

noncomputable def leftEnd {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) (t : T) : V :=
  (endAt G hP (O.left t) ⟨t.val,mem_occurrenceIn.mpr ⟨t.property,ordered_left_mem O t⟩⟩).val

noncomputable def rightEnd {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) (t : T) : V :=
  (endAt G hP (O.right t) ⟨t.val,mem_occurrenceIn.mpr ⟨t.property,ordered_right_mem O t⟩⟩).val

theorem leftEnd_mem {T : Finset V} {P : V → Finset V} (hP : Selected (fullAttached G T) T P)
    (O : OrderedPairs T P) (t : T) : leftEnd G hP O t ∈ requiredIn G T P (O.left t) :=
  (endAt G hP _ _).property

theorem rightEnd_mem {T : Finset V} {P : V → Finset V} (hP : Selected (fullAttached G T) T P)
    (O : OrderedPairs T P) (t : T) : rightEnd G hP O t ∈ requiredIn G T P (O.right t) :=
  (endAt G hP _ _).property

noncomputable def usedEndpoints {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) : Finset V :=
  (univ.image (leftEnd G hP O)) ∪ (univ.image (rightEnd G hP O))

theorem usedEndpoints_subset {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) :
    usedEndpoints G hP O ⊆ requiredSupport G T P := by
  intro v hv
  rcases Finset.mem_union.mp hv with h|h
  · obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp h
    exact (Finset.mem_inter.mp (leftEnd_mem G hP O t)).1
  · obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp h
    exact (Finset.mem_inter.mp (rightEnd_mem G hP O t)).1


theorem endAt_congr {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) {i j : V} (he : i=j)
    (t : occurrenceIn T P i) (u : occurrenceIn T P j) (ht : t.val=u.val) :
    (endAt G hP i t).val = (endAt G hP j u).val := by
  subst j
  have htu : t=u := Subtype.ext ht
  subst u
  rfl

theorem usedEndpoints_block {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) (i : V) :
    usedEndpoints G hP O ∩ block (graphLabel G T) i = endImage G hP i := by
  classical
  ext v
  constructor
  · rintro hv
    obtain ⟨hu,hv⟩ := Finset.mem_inter.mp hv
    have hvi := (mem_block _ _ _).mp hv
    rcases Finset.mem_union.mp hu with h|h
    · obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp h
      have hi := ((mem_block _ _ _).mp (Finset.mem_inter.mp (leftEnd_mem G hP O t)).2).symm.trans hvi
      have hocc : t.val ∈ occurrenceIn T P i := mem_occurrenceIn.mpr ⟨t.property,hi ▸ ordered_left_mem O t⟩
      refine Finset.mem_image.mpr ⟨⟨t.val,hocc⟩,Finset.mem_attach _ _,?_⟩
      exact endAt_congr G hP hi.symm _ _ rfl
    · obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp h
      have hi := ((mem_block _ _ _).mp (Finset.mem_inter.mp (rightEnd_mem G hP O t)).2).symm.trans hvi
      have hocc : t.val ∈ occurrenceIn T P i := mem_occurrenceIn.mpr ⟨t.property,hi ▸ ordered_right_mem O t⟩
      refine Finset.mem_image.mpr ⟨⟨t.val,hocc⟩,Finset.mem_attach _ _,?_⟩
      exact endAt_congr G hP hi.symm _ _ rfl
  · intro hv
    have hvi := (Finset.mem_inter.mp (endImage_subset G hP i hv)).2
    obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hv
    have hocc := mem_occurrenceIn.mp t.property
    let t' : T := ⟨t.val,hocc.1⟩
    have hpair : i=O.left t' ∨ i=O.right t' := by
      have h := hocc.2
      change i∈P t'.val at h
      rw [O.pair_eq] at h
      simpa using h
    refine Finset.mem_inter.mpr ⟨?_,hvi⟩
    rcases hpair with hi|hi
    · apply Finset.mem_union_left
      exact Finset.mem_image.mpr ⟨t',Finset.mem_univ _,endAt_congr G hP hi.symm _ _ rfl⟩
    · apply Finset.mem_union_right
      exact Finset.mem_image.mpr ⟨t',Finset.mem_univ _,endAt_congr G hP hi.symm _ _ rfl⟩


theorem sum_card_block (S : Finset V) (p : V → V) :
    (∑ i : V, (S ∩ block p i).card) = S.card := by
  classical
  have he (i : V) : S ∩ block p i = S.filter fun v => p v=i := by
    ext v
    simp [block]
  simp only [he,Finset.card_filter]
  rw [Finset.sum_comm]
  have hh (v : V) : (∑ i : V, if p v=i then 1 else 0) = 1 := by
    rw [Finset.sum_eq_single (p v)]
    · simp
    · intro i _ hi
      simp [Ne.symm hi]
    · simp
  simp [hh]

theorem sum_useCount_of_pairs {T : Finset V} {P : V → Finset V}
    (hP : ∀ t∈T,(P t).card=2) : (∑ i : V,useCount T P i) = 2*T.card := by
  classical
  unfold useCount
  rw [Finset.sum_comm]
  have he (t : V) (ht : t∈T) : (∑ i : V, if i∈P t then 1 else 0) = 2 := by
    rw [← Finset.card_filter]
    simp [hP t ht]
  rw [Finset.sum_congr rfl he,Finset.sum_const,smul_eq_mul,mul_comm]

theorem objective_exact_factorcount {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) :
    objective G T P = 2*T.card + (requiredSupport G T P \ usedEndpoints G hP O).card := by
  classical
  have he (i : V) : requiredIn G T P i \ (usedEndpoints G hP O ∩ block (graphLabel G T) i) =
      (requiredSupport G T P \ usedEndpoints G hP O) ∩ block (graphLabel G T) i := by
    ext v
    simp [requiredIn]
    aesop
  have hsubset (i : V) : usedEndpoints G hP O ∩ block (graphLabel G T) i ⊆ requiredIn G T P i := by
    rw [usedEndpoints_block G hP O]
    exact endImage_subset G hP i
  have hcard (i : V) : ((requiredSupport G T P \ usedEndpoints G hP O) ∩ block (graphLabel G T) i).card +
      min (requiredIn G T P i).card (useCount T P i) = (requiredIn G T P i).card := by
    rw [← he,usedEndpoints_block G hP O]
    have h := Finset.card_sdiff_add_card_eq_card (hsubset i)
    rw [usedEndpoints_block G hP O,endImage_card G hP] at h
    exact h
  unfold objective
  calc
    _ = ∑ i : V, (useCount T P i +
        ((requiredSupport G T P \ usedEndpoints G hP O) ∩ block (graphLabel G T) i).card) := by
      apply Finset.sum_congr rfl
      intro i _
      have h := hcard i
      omega
    _ = _ := by
      rw [Finset.sum_add_distrib,sum_useCount_of_pairs (fun t ht => (hP t ht).2),sum_card_block]

noncomputable def separatorProduct {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) : Poly V K :=
  (∏ t : T, det (leftEnd G hP O t) (rightEnd G hP O t)) *
    ∏ v ∈ requiredSupport G T P \ usedEndpoints G hP O, X (v,0)

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphPrime_X_mem (T : Finset V) {v : V} (hv : v∈T) (r : Fin 2) :
    (X (v,r) : Poly V K) ∈ graphPrime G T :=
  (show cutIdeal T ≤ graphPrime G T from le_sup_left) (Ideal.subset_span ⟨(v,r),hv,rfl⟩)

omit [DecidableRel G.Adj] in
theorem graphPrime_det_cut_mem (T : Finset V) {a b : V} (h : a∈T ∨ b∈T) :
    (det a b : Poly V K) ∈ graphPrime G T := by
  unfold graphPrime
  rw [cutPartition_kernel]
  change cutParamMap T (graphLabel G T) (det a b : Poly V K)=0
  simp only [det,map_sub,map_mul,cutParamMap_X]
  rcases h with ha|hb
  · simp [ha]
  · simp [hb]

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem graphPrime_det_conn_mem (T : Finset V) {a b : V} (h : ConnectedOutside G T a b) :
    (det a b : Poly V K) ∈ graphPrime G T := by
  rw [graphPrime_generators]
  exact (show Ideal.span (graphDetGenerators G T) ≤ cutIdeal T ⊔ Ideal.span (graphDetGenerators G T) from le_sup_right)
    (Ideal.subset_span ⟨a,b,h,rfl⟩)

omit [Fintype V] [DecidableEq B] [Fintype B] in
theorem cutParamMap_X_nonzero (T : Finset V) (p : V → B) {a : V} (ha : a∉T) (r : Fin 2) :
    cutParamMap T p (X (a,r) : Poly V K) ≠ 0 := by
  rw [cutParamMap_X,if_neg ha]
  exact mul_ne_zero (X_ne_zero _) (X_ne_zero _)

omit [Fintype V] [Fintype B] in
theorem cutParamMap_det_nonzero (T : Finset V) (p : V → B) {a b : V}
    (ha : a∉T) (hb : b∉T) (hne : p a≠p b) :
    cutParamMap T p (det a b : Poly V K) ≠ 0 := by
  have he : cutParamMap T p (det a b : Poly V K) =
      (X (.inl a)*X (.inl b)) * rename (Sum.inr : B × Fin 2 → Param V B) (det (p a) (p b) : Poly B K) := by
    simp [det,cutParamMap_X,ha,hb]
    ring
  rw [he]
  have hd : (det (p a) (p b) : Poly B K) ≠ 0 := det_nonzero hne
  have hr : rename (Sum.inr : B × Fin 2 → Param V B) (det (p a) (p b) : Poly B K) ≠ 0 := by
    intro h
    apply hd
    exact (rename_injective _ Sum.inr_injective) (h.trans (map_zero _).symm)
  exact mul_ne_zero (mul_ne_zero (X_ne_zero _) (X_ne_zero _)) hr

theorem separatorProduct_nonmember {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) :
    (separatorProduct G hP O : Poly V K) ∉ graphPrime G T := by
  classical
  unfold graphPrime
  rw [cutPartition_kernel]
  change cutParamMap T (graphLabel G T) (separatorProduct G hP O : Poly V K) ≠ 0
  rw [separatorProduct,map_mul,map_prod,map_prod]
  have hdis := requiredSupport_outside G T P
  have hno : ∀ v ∈ requiredSupport G T P,v∉T := fun v hv ht => Finset.disjoint_left.mp hdis ht hv
  apply mul_ne_zero
  · apply Finset.prod_ne_zero_iff.mpr
    intro t _
    have hl := Finset.mem_inter.mp (leftEnd_mem G hP O t)
    have hr := Finset.mem_inter.mp (rightEnd_mem G hP O t)
    exact cutParamMap_det_nonzero T (graphLabel G T) (hno _ hl.1) (hno _ hr.1)
      (fun he => O.ne t (((mem_block _ _ _).mp hl.2).symm.trans (he.trans ((mem_block _ _ _).mp hr.2))))
  · apply Finset.prod_ne_zero_iff.mpr
    intro v hv
    exact cutParamMap_X_nonzero T (graphLabel G T) (hno _ (Finset.mem_sdiff.mp hv).1) 0

theorem separatorProduct_member_of_meets {T U : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P)
    {v : V} (hv : v∈requiredSupport G T P) (hU : v∈U) :
    (separatorProduct G hP O : Poly V K) ∈ graphPrime G U := by
  classical
  unfold separatorProduct
  by_cases hu : v∈usedEndpoints G hP O
  · apply (graphPrime G U).mul_mem_right
    rcases Finset.mem_union.mp hu with h|h
    · obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp h
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ t)]
      exact (graphPrime G U).mul_mem_right _ (graphPrime_det_cut_mem G U (Or.inl hU))
    · obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp h
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ t)]
      exact (graphPrime G U).mul_mem_right _ (graphPrime_det_cut_mem G U (Or.inr hU))
  · apply (graphPrime G U).mul_mem_left
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_sdiff.mpr ⟨hv,hu⟩)]
    exact (graphPrime G U).mul_mem_right _ (graphPrime_X_mem G U hU 0)


theorem pairChoice_from_ordered {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) :
    ∃ Q : PairChoices G T (requiredSupport G T P),
      (∀ t,Q.leftEnd t=leftEnd G hP O t) ∧ (∀ t,Q.rightEnd t=rightEnd G hP O t) := by
  classical
  have hl : ∀ t : T, ∃ v∈outsideNeighbors G T t.val, graphLabel G T v=O.left t := by
    intro t
    obtain ⟨v,hv,_,he⟩ := mem_attachedBlocks G |>.mp ((hP t.val t.property).1 (ordered_left_mem O t))
    exact ⟨v,hv,he⟩
  have hr : ∀ t : T, ∃ v∈outsideNeighbors G T t.val, graphLabel G T v=O.right t := by
    intro t
    obtain ⟨v,hv,_,he⟩ := mem_attachedBlocks G |>.mp ((hP t.val t.property).1 (ordered_right_mem O t))
    exact ⟨v,hv,he⟩
  choose a ha hla using hl
  choose b hb hlb using hr
  let Q : PairChoices G T (requiredSupport G T P) := {
    left := a
    right := b
    leftEnd := leftEnd G hP O
    rightEnd := rightEnd G hP O
    leftNeighbor := ha
    rightNeighbor := hb
    distinct := by
      intro t he
      exact O.ne t ((hla t).symm.trans ((congrArg (graphLabel G T) he).trans (hlb t)))
    leftSupport := by
      intro t
      exact Finset.mem_union_right _ (mem_chosenNeighbors G |>.mpr
        ⟨t.val,t.property,ha t,(hla t).symm ▸ ordered_left_mem O t⟩)
    rightSupport := by
      intro t
      exact Finset.mem_union_right _ (mem_chosenNeighbors G |>.mpr
        ⟨t.val,t.property,hb t,(hlb t).symm ▸ ordered_right_mem O t⟩)
    leftEndSupport := fun t => (Finset.mem_inter.mp (leftEnd_mem G hP O t)).1
    rightEndSupport := fun t => (Finset.mem_inter.mp (rightEnd_mem G hP O t)).1
    leftConnected := by
      intro t
      apply conn_symm G
      exact graphLabel_conn G (mem_outsideNeighbors G |>.mp (ha t)).2
        ((hla t).trans ((mem_block _ _ _ |>.mp (Finset.mem_inter.mp (leftEnd_mem G hP O t)).2).symm))
    rightConnected := by
      intro t
      apply conn_symm G
      exact graphLabel_conn G (mem_outsideNeighbors G |>.mp (hb t)).2
        ((hlb t).trans ((mem_block _ _ _ |>.mp (Finset.mem_inter.mp (rightEnd_mem G hP O t)).2).symm)) }
  exact ⟨Q,fun _ => rfl,fun _ => rfl⟩

theorem separatorProduct_member_of_avoids {T U : Finset V} {P : V → Finset V}
    (hG : G.IsAcyclic) (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P)
    (hU : Cutset G U) (hne : U≠T) (hdis : Disjoint U (requiredSupport G T P)) :
    (separatorProduct G hP O : Poly V K) ∈ graphPrime G U := by
  classical
  obtain ⟨Q,hL,hR⟩ := pairChoice_from_ordered G hP O
  obtain ⟨t,ht,_,hconn⟩ := pairChoices_separate G hG hU hne
    (Finset.subset_union_left) hdis Q
  rw [hL t,hR t] at hconn
  unfold separatorProduct
  apply (graphPrime G U).mul_mem_right
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ t)]
  exact (graphPrime G U).mul_mem_right _ (graphPrime_det_conn_mem G U hconn)

theorem separatorProduct_separator {T : Finset V} {P : V → Finset V}
    (hG : G.IsAcyclic) (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) :
    Separator G T (separatorProduct G hP O : Poly V K) := by
  refine ⟨separatorProduct_nonmember G hP O,?_⟩
  intro U hU hne
  by_cases hd : Disjoint U (requiredSupport G T P)
  · exact separatorProduct_member_of_avoids G hG hP O hU hne hd
  · rw [Finset.disjoint_left] at hd
    push Not at hd
    obtain ⟨v,hvU,hvA⟩ := hd
    exact separatorProduct_member_of_meets G hP O hvA hvU

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem det_total_hom (a b : V) : (det a b : Poly V K).IsHomogeneous 2 := by
  unfold det
  exact ((isHomogeneous_X K (a,0)).mul (isHomogeneous_X K (b,1))).sub
    ((isHomogeneous_X K (a,1)).mul (isHomogeneous_X K (b,0)))

theorem separatorProduct_hom {T : Finset V} {P : V → Finset V}
    (hP : Selected (fullAttached G T) T P) (O : OrderedPairs T P) :
    (separatorProduct G hP O : Poly V K).IsHomogeneous (objective G T P) := by
  classical
  rw [objective_exact_factorcount G hP O,separatorProduct]
  have h1 : (∏ t : T, det (leftEnd G hP O t) (rightEnd G hP O t) : Poly V K).IsHomogeneous (2*T.card) := by
    have hh := IsHomogeneous.prod (univ : Finset T)
      (fun t => det (leftEnd G hP O t) (rightEnd G hP O t) : T → Poly V K)
      (fun _ => 2) (fun t _ => det_total_hom _ _)
    simpa [mul_comm] using hh
  have h2 : (∏ v ∈ requiredSupport G T P \ usedEndpoints G hP O, X (v,0) : Poly V K).IsHomogeneous
      (requiredSupport G T P \ usedEndpoints G hP O).card := by
    have hh := IsHomogeneous.prod (requiredSupport G T P \ usedEndpoints G hP O)
      (fun v => X (v,0) : V → Poly V K) (fun _ => 1)
      (fun v _ => isHomogeneous_X K (v,0))
    simpa using hh
  exact h1.mul h2

theorem separator_degree_upper {T : Finset V} {P : V → Finset V}
    (hG : G.IsAcyclic) (hP : Selected (fullAttached G T) T P) :
    ∃ F : Poly V K, F.IsHomogeneous (objective G T P) ∧
      Separator G T F ∧ F.totalDegree=objective G T P := by
  obtain ⟨O⟩ := exists_orderedPairs (fun t ht => (hP t ht).2)
  let F : Poly V K := separatorProduct G hP O
  have hsep := separatorProduct_separator (K:=K) G hG hP O
  have hhom := separatorProduct_hom (K:=K) G hP O
  have hne : F≠0 := fun he => hsep.1 (by change F∈graphPrime G T; rw [he]; exact (graphPrime G T).zero_mem)
  exact ⟨F,hhom,hsep,hhom.totalDegree hne⟩

theorem local_separator_threshold {T : Finset V}
    (hG : G.IsAcyclic) (hT : Cutset G T) (D : ℕ) :
    (∃ F : Poly V K, Separator G T F ∧ F.totalDegree ≤ D) ↔
      ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P ≤ D := by
  constructor
  · rintro ⟨F,hsep,hdeg⟩
    obtain ⟨P,hP,hobj⟩ := separator_degree_lower G hG hT hsep
    exact ⟨P,hP,le_trans hobj hdeg⟩
  · rintro ⟨P,hP,hobj⟩
    obtain ⟨F,_,hsep,hdeg⟩ := separator_degree_upper (K:=K) G hG hP
    exact ⟨F,hsep,hdeg ▸ hobj⟩


theorem feasible_pairs_exist (T : Finset V) (hG : G.IsAcyclic) (hT : Cutset G T) :
    ∃ P : V → Finset V, Selected (fullAttached G T) T P := by
  classical
  have hex : ∀ t∈T, ∃ a b, a ∈ outsideNeighbors G T t ∧ b ∈ outsideNeighbors G T t ∧ a≠b := by
    intro t ht
    exact Finset.one_lt_card_iff.mp (hT t ht)
  choose a b hab using hex
  let P : V → Finset V := fun t => if ht : t∈T then {graphLabel G T (a t ht),graphLabel G T (b t ht)} else ∅
  refine ⟨P,?_⟩
  intro t ht
  obtain ⟨ha,hb,hne⟩ := hab t ht
  have hlabel : graphLabel G T (a t ht) ≠ graphLabel G T (b t ht) :=
    fun he => hne (attached_neighbor_unique G hG ht ha hb he)
  change P t ⊆ fullAttached G T t ∧ (P t).card=2
  unfold P
  rw [dif_pos ht]
  refine ⟨?_,Finset.card_pair hlabel⟩
  simp only [Finset.insert_subset_iff,Finset.singleton_subset_iff,fullAttached]
  exact ⟨mem_attachedBlocks G |>.mpr ⟨a t ht,ha,mem_univ _,rfl⟩,
    mem_attachedBlocks G |>.mpr ⟨b t ht,hb,mem_univ _,rfl⟩⟩

theorem graph_separator_exists (T : Finset V) (hG : G.IsAcyclic) (hT : Cutset G T) :
    ∃ F : Poly V K, Separator G T F := by
  obtain ⟨P,hP⟩ := feasible_pairs_exist G T hG hT
  obtain ⟨F,_,hs,_⟩ := separator_degree_upper (K:=K) G hG hP
  exact ⟨F,hs⟩

noncomputable def decomposedIdeal : Ideal (Poly V K) :=
  ⨅ T : {T : Finset V // Cutset G T}, graphPrime G T.val

theorem mem_decomposedIdeal {F : Poly V K} :
    F∈decomposedIdeal G ↔ ∀ T,Cutset G T → F∈graphPrime G T := by
  rw [decomposedIdeal,Ideal.mem_iInf]
  constructor
  · intro h T hT
    exact h ⟨T,hT⟩
  · intro h T
    exact h T.val T.property

theorem colon_iff_separator (T : Finset V) (hG : G.IsAcyclic) (hT : Cutset G T)
    (F : Poly V K) :
    (decomposedIdeal G).colon {F} = graphPrime G T ↔ Separator G T F := by
  classical
  constructor
  · intro he
    refine ⟨?_,?_⟩
    · intro hF
      obtain ⟨E,hE⟩ := graph_separator_exists (K:=K) G T hG hT
      have hEF : E*F ∈ decomposedIdeal G := by
        apply mem_decomposedIdeal G |>.mpr
        intro U hU
        by_cases hUT : U=T
        · subst U
          exact (graphPrime G T).mul_mem_left E hF
        · exact (graphPrime G U).mul_mem_right F (hE.2 U hU hUT)
      have hEC : E ∈ (decomposedIdeal G).colon {F} := Submodule.mem_colon_singleton.mpr hEF
      exact hE.1 (he ▸ hEC)
    · intro U hU hne
      by_contra hn
      obtain ⟨E,hE⟩ := graph_separator_exists (K:=K) G U hG hU
      have hET := hE.2 T hT hne.symm
      have hEC : E ∈ (decomposedIdeal G).colon {F} := he.symm ▸ hET
      have hEF : E*F ∈ decomposedIdeal G := Submodule.mem_colon_singleton.mp hEC
      have hEFU := (mem_decomposedIdeal G |>.mp hEF) U hU
      exact hE.1 (((graphPrime_isPrime G U).mem_or_mem hEFU).resolve_right hn)
  · intro h
    ext E
    rw [Submodule.mem_colon_singleton]
    change E*F∈decomposedIdeal G ↔ E∈graphPrime G T
    constructor
    · intro hEF
      have hEFT := (mem_decomposedIdeal G |>.mp hEF) T hT
      exact ((graphPrime_isPrime G T).mem_or_mem hEFT).resolve_right h.1
    · intro hE
      apply mem_decomposedIdeal G |>.mpr
      intro U hU
      by_cases hUT : U=T
      · subst U
        exact (graphPrime G T).mul_mem_right F hE
      · exact (graphPrime G U).mul_mem_left E (h.2 U hU hUT)

theorem graphPrimes_incomparable {T U : Finset V} (hG : G.IsAcyclic)
    (hT : Cutset G T) (hU : Cutset G U) (hne : T≠U) :
    ¬graphPrime (K:=K) G T ≤ graphPrime G U := by
  intro h
  obtain ⟨F,hF⟩ := graph_separator_exists (K:=K) G U hG hU
  exact hF.1 (h (hF.2 T hT hne))

theorem local_colon_threshold {T : Finset V}
    (hG : G.IsAcyclic) (hT : Cutset G T) (D : ℕ) :
    (∃ F : Poly V K, F.IsHomogeneous F.totalDegree ∧
      (decomposedIdeal G).colon {F}=graphPrime G T ∧ F.totalDegree≤D) ↔
    ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P≤D := by
  constructor
  · rintro ⟨F,hF,hC,hD⟩
    exact (local_separator_threshold (K:=K) G hG hT D).mp
      ⟨F,(colon_iff_separator G T hG hT F).mp hC,hD⟩
  · rintro ⟨P,hP,hD⟩
    obtain ⟨F,hhom,hsep,hdeg⟩ := separator_degree_upper (K:=K) G hG hP
    exact ⟨F,hdeg.symm ▸ hhom,(colon_iff_separator G T hG hT F).mpr hsep,hdeg ▸ hD⟩

noncomputable def edgeIdeal : Ideal (Poly V K) :=
  Ideal.span {F | ∃ a b, G.Adj a b ∧ F = det a b}

theorem local_v_number_threshold_of_decomposition {T : Finset V}
    (hG : G.IsAcyclic) (hT : Cutset G T)
    (hDecomp : edgeIdeal (K:=K) G = decomposedIdeal G) (D : ℕ) :
    (∃ F : Poly V K, F.IsHomogeneous F.totalDegree ∧
      (edgeIdeal G).colon {F}=graphPrime G T ∧ F.totalDegree≤D) ↔
    ∃ P : V → Finset V, Selected (fullAttached G T) T P ∧ objective G T P≤D := by
  rw [hDecomp]
  exact local_colon_threshold G hG hT D

end Graph
end ColumnPartition

#print axioms ColumnPartition.Param
#print axioms ColumnPartition.PExp
#print axioms ColumnPartition.paramWeight
#print axioms ColumnPartition.paramDegree
#print axioms ColumnPartition.partitionMap
#print axioms ColumnPartition.partitionMap_monomial
#print axioms ColumnPartition.partitionMap_X
#print axioms ColumnPartition.paramDegree_apply
#print axioms ColumnPartition.paramDegree_col
#print axioms ColumnPartition.block
#print axioms ColumnPartition.mem_block
#print axioms ColumnPartition.paramDegree_row
#print axioms ColumnPartition.PartitionFiber
#print axioms ColumnPartition.paramDegree_fiber
#print axioms ColumnPartition.blockGenerators
#print axioms ColumnPartition.blockIdeal
#print axioms ColumnPartition.detIdeal_block_le
#print axioms ColumnPartition.restrictTo
#print axioms ColumnPartition.restrictTo_apply
#print axioms ColumnPartition.restrictTo_fiber
#print axioms ColumnPartition.restrictTo_partitionFiber
#print axioms ColumnPartition.badBlocks
#print axioms ColumnPartition.badBlocks_empty_iff
#print axioms ColumnPartition.badBlocks_restrict
#print axioms ColumnPartition.partitionFiber_binomial
#print axioms ColumnPartition.det_partitionMap_zero
#print axioms ColumnPartition.blockIdeal_le_ker
#print axioms ColumnPartition.paramRep
#print axioms ColumnPartition.paramRep_grade
#print axioms ColumnPartition.paramRepMap
#print axioms ColumnPartition.paramRepMap_monomial
#print axioms ColumnPartition.partition_monomial_difference
#print axioms ColumnPartition.partition_polynomial_difference
#print axioms ColumnPartition.partition_kernel
#print axioms ColumnPartition.kill
#print axioms ColumnPartition.CutFree
#print axioms ColumnPartition.kill_X
#print axioms ColumnPartition.kill_monomial_free
#print axioms ColumnPartition.kill_monomial_occupied
#print axioms ColumnPartition.cutGenerators
#print axioms ColumnPartition.cutIdeal
#print axioms ColumnPartition.cutPartitionIdeal
#print axioms ColumnPartition.cutParamMap
#print axioms ColumnPartition.monomial_cut_mem
#print axioms ColumnPartition.monomial_kill_difference
#print axioms ColumnPartition.polynomial_kill_difference
#print axioms ColumnPartition.cutParamMap_X
#print axioms ColumnPartition.cutIdeal_le_ker
#print axioms ColumnPartition.blockIdeal_le_cutker
#print axioms ColumnPartition.cutPartition_kernel
#print axioms ColumnPartition.cutPartition_prime
#print axioms ColumnPartition.cutPartition_span
#print axioms ColumnPartition.generator_hom
#print axioms ColumnPartition.component_mul_mem
#print axioms ColumnPartition.projection_preserves_cutPartition
#print axioms ColumnPartition.nonmember_component
#print axioms ColumnPartition.simultaneous_separator_component
#print axioms ColumnPartition.blockWeight_apply
#print axioms ColumnPartition.homogeneous_cutFree
#print axioms ColumnPartition.homogeneous_kill_free
#print axioms ColumnPartition.homogeneous_kill_positive
#print axioms ColumnPartition.nonmember_cut_degrees_zero
#print axioms ColumnPartition.colExp
#print axioms ColumnPartition.directionExp
#print axioms ColumnPartition.directionMap
#print axioms ColumnPartition.colExp_col
#print axioms ColumnPartition.colExp_dir
#print axioms ColumnPartition.directionExp_apply
#print axioms ColumnPartition.directionExp_embed_dir
#print axioms ColumnPartition.directionExp_embed_col
#print axioms ColumnPartition.paramDegree_split
#print axioms ColumnPartition.colFactor
#print axioms ColumnPartition.partitionMap_factor_monomial
#print axioms ColumnPartition.partitionMap_factor
#print axioms ColumnPartition.colFactor_nonzero
#print axioms ColumnPartition.homogeneous_partition_nonzero_iff
#print axioms ColumnPartition.cut_free_direction_nonzero_iff
#print axioms ColumnPartition.blockDegrees
#print axioms ColumnPartition.directionExp_degree
#print axioms ColumnPartition.directionMap_homogeneous
#print axioms ColumnPartition.supportColumns
#print axioms ColumnPartition.mem_supportColumns
#print axioms ColumnPartition.vars_supportColumns
#print axioms ColumnPartition.supportColumns_avoids
#print axioms ColumnPartition.supportColumns_cut_zero
#print axioms ColumnPartition.factor_on_support
#print axioms ColumnPartition.exists_factor_on_support
#print axioms ColumnPartition.support_refinement_zero
#print axioms ColumnPartition.collapse
#print axioms ColumnPartition.collapse_eq_iff
#print axioms ColumnPartition.collapse_blockIdeal
#print axioms ColumnPartition.homogeneous_collapse_zero_iff
#print axioms ColumnPartition.support_localization_mem
#print axioms ColumnPartition.outsideSetoid
#print axioms ColumnPartition.graphLabel
#print axioms ColumnPartition.graphLabel_eq_iff
#print axioms ColumnPartition.graphLabel_representative
#print axioms ColumnPartition.graphLabel_survives
#print axioms ColumnPartition.graphLabel_conn
#print axioms ColumnPartition.graphPrime
#print axioms ColumnPartition.graphDetGenerators
#print axioms ColumnPartition.graphPrime_generators
#print axioms ColumnPartition.graphPrime_isPrime
#print axioms ColumnPartition.Separator
#print axioms ColumnPartition.homogeneous_graph_separator
#print axioms ColumnPartition.homogeneous_separator_core
#print axioms ColumnPartition.attachedBlocks
#print axioms ColumnPartition.mem_attachedBlocks
#print axioms ColumnPartition.homogeneous_separator_localization
#print axioms ColumnPartition.attached_neighbor_unique
#print axioms ColumnPartition.attached_block_conn
#print axioms ColumnPartition.interpretIncidence
#print axioms ColumnPartition.lift_incidence_edge_avoids
#print axioms ColumnPartition.lift_incidence_walk_avoids
#print axioms ColumnPartition.incidence_bridge
#print axioms ColumnPartition.incidence_attached_acyclic
#print axioms ColumnPartition.homogeneous_separator_capacity
#print axioms ColumnPartition.fullAttached
#print axioms ColumnPartition.chosenNeighbors
#print axioms ColumnPartition.requiredSupport
#print axioms ColumnPartition.requiredIn
#print axioms ColumnPartition.objective
#print axioms ColumnPartition.attached_mono
#print axioms ColumnPartition.selected_full
#print axioms ColumnPartition.mem_chosenNeighbors
#print axioms ColumnPartition.requiredSupport_outside
#print axioms ColumnPartition.requiredSupport_subset
#print axioms ColumnPartition.objective_le_degree
#print axioms ColumnPartition.total_block_degree
#print axioms ColumnPartition.homogeneous_total_degree
#print axioms ColumnPartition.separator_degree_lower
#print axioms ColumnPartition.allocate
#print axioms ColumnPartition.allocate_image_card
#print axioms ColumnPartition.occurrenceIn
#print axioms ColumnPartition.mem_occurrenceIn
#print axioms ColumnPartition.occurrenceIn_card
#print axioms ColumnPartition.occurrence_required_nonempty
#print axioms ColumnPartition.endAt
#print axioms ColumnPartition.endImage
#print axioms ColumnPartition.endImage_subset
#print axioms ColumnPartition.endImage_card
#print axioms ColumnPartition.OrderedPairs
#print axioms ColumnPartition.exists_orderedPairs
#print axioms ColumnPartition.ordered_left_mem
#print axioms ColumnPartition.ordered_right_mem
#print axioms ColumnPartition.leftEnd
#print axioms ColumnPartition.rightEnd
#print axioms ColumnPartition.leftEnd_mem
#print axioms ColumnPartition.rightEnd_mem
#print axioms ColumnPartition.usedEndpoints
#print axioms ColumnPartition.usedEndpoints_subset
#print axioms ColumnPartition.endAt_congr
#print axioms ColumnPartition.usedEndpoints_block
#print axioms ColumnPartition.sum_card_block
#print axioms ColumnPartition.sum_useCount_of_pairs
#print axioms ColumnPartition.objective_exact_factorcount
#print axioms ColumnPartition.separatorProduct
#print axioms ColumnPartition.graphPrime_X_mem
#print axioms ColumnPartition.graphPrime_det_cut_mem
#print axioms ColumnPartition.graphPrime_det_conn_mem
#print axioms ColumnPartition.cutParamMap_X_nonzero
#print axioms ColumnPartition.cutParamMap_det_nonzero
#print axioms ColumnPartition.separatorProduct_nonmember
#print axioms ColumnPartition.separatorProduct_member_of_meets
#print axioms ColumnPartition.pairChoice_from_ordered
#print axioms ColumnPartition.separatorProduct_member_of_avoids
#print axioms ColumnPartition.separatorProduct_separator
#print axioms ColumnPartition.det_total_hom
#print axioms ColumnPartition.separatorProduct_hom
#print axioms ColumnPartition.separator_degree_upper
#print axioms ColumnPartition.local_separator_threshold
#print axioms ColumnPartition.feasible_pairs_exist
#print axioms ColumnPartition.graph_separator_exists
#print axioms ColumnPartition.decomposedIdeal
#print axioms ColumnPartition.mem_decomposedIdeal
#print axioms ColumnPartition.colon_iff_separator
#print axioms ColumnPartition.graphPrimes_incomparable
#print axioms ColumnPartition.local_colon_threshold
#print axioms ColumnPartition.edgeIdeal
#print axioms ColumnPartition.local_v_number_threshold_of_decomposition
