import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic

open scoped BigOperators RealInnerProductSpace
noncomputable section
namespace MagnitudeGrade

private theorem inner_real_eq (x y : ℝ) : ⟪x,y⟫ = y*x := rfl

def weight (k : ℕ) (a : Fin (k+1)) : ℝ := (k.choose a : ℝ) / 2^k

theorem weight_nonneg (k : ℕ) (a : Fin (k+1)) : 0 ≤ weight k a := by
  unfold weight
  positivity

theorem sum_weight (k : ℕ) : ∑ a : Fin (k+1), weight k a = 1 := by
  simp only [weight, ← Finset.sum_div, ← Nat.cast_sum]
  rw [Fin.sum_univ_eq_sum_range, Nat.sum_range_choose]
  push_cast
  exact div_self (by positivity)

variable {I : Type*} [Fintype I]

def lift (k : ℕ) (T : EuclideanSpace ℝ I) : EuclideanSpace ℝ (Fin (k+1) × I) :=
  WithLp.toLp 2 (fun a => Real.sqrt (weight k a.1) * T a.2)

def block (k : ℕ) (a : Fin (k+1)) (T : EuclideanSpace ℝ I) :
    EuclideanSpace ℝ (Fin (k+1) × I) :=
  WithLp.toLp 2 (fun b => if b.1 = a then T b.2 else 0)

theorem lift_norm_sq (k : ℕ) (T : EuclideanSpace ℝ I) :
    ‖lift k T‖^2 = ‖T‖^2 := by
  rw [EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq]
  rw [Fintype.sum_prod_type]
  simp only [lift, WithLp.ofLp_toLp, mul_pow, Real.sq_sqrt (weight_nonneg _ _)]
  simp_rw [← Finset.mul_sum]
  rw [← Finset.sum_mul, sum_weight, one_mul]

theorem block_norm_sq (k : ℕ) (a : Fin (k+1)) (T : EuclideanSpace ℝ I) :
    ‖block k a T‖^2 = ‖T‖^2 := by
  classical
  rw [EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq]
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  simp [block, apply_ite (fun x : ℝ => x^2)]

theorem inner_block_lift (k : ℕ) (a : Fin (k+1)) (P T : EuclideanSpace ℝ I) :
    ⟪block k a P, lift k T⟫ = Real.sqrt (weight k a) * ⟪P,T⟫ := by
  classical
  simp only [PiLp.inner_apply, inner_real_eq, block, lift]
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem projection_bound (k : ℕ) (a : Fin (k+1)) (P : EuclideanSpace ℝ I)
    (W : Submodule ℝ (EuclideanSpace ℝ (Fin (k+1) × I)))
    (hW : ∀ G ∈ W, ∃ T : EuclideanSpace ℝ I, G = lift k T) :
    ‖W.starProjection (block k a P)‖^2 ≤ weight k a * ‖P‖^2 := by
  let G := W.starProjection (block k a P)
  have hG : G ∈ W := W.starProjection_apply_mem _
  obtain ⟨T,hT⟩ := hW G hG
  have h1 : ‖G‖^2 = ‖T‖^2 := by rw [hT, lift_norm_sq]
  have h2 : ‖G‖ = ‖T‖ := by nlinarith [norm_nonneg G, norm_nonneg T]
  have he : ‖G‖^2 = ⟪block k a P, G⟫ := by
    rw [← real_inner_self_eq_norm_sq]
    simpa only [Submodule.coe_inner, ← Submodule.starProjection_apply] using (Submodule.inner_orthogonalProjection_eq_of_mem_right ⟨G,hG⟩ (block k a P))
  have he' : ‖G‖^2 = Real.sqrt (weight k a) * ⟪P,T⟫ := by
    calc
      ‖G‖^2 = ⟪block k a P, G⟫ := he
      _ = _ := by rw [hT, inner_block_lift]
  have hs : 0 ≤ Real.sqrt (weight k a) := Real.sqrt_nonneg _
  have hc := mul_le_mul_of_nonneg_left (real_inner_le_norm P T) hs
  rw [← he', ← h2] at hc
  have hbound : ‖G‖ ≤ Real.sqrt (weight k a) * ‖P‖ := by
    by_cases hz : ‖G‖ = 0
    · rw [hz]; positivity
    · apply le_of_mul_le_mul_right _ (lt_of_le_of_ne (norm_nonneg G) (Ne.symm hz))
      nlinarith only [hc]
  have hsq := pow_le_pow_left₀ (norm_nonneg G) hbound 2
  rw [mul_pow, Real.sq_sqrt (weight_nonneg k a)] at hsq
  exact hsq


def center (j : ℕ) : ℝ := (j.centralBinom : ℝ) / 4^j

theorem center_eq_weight (j : ℕ) : center j =
    weight (2*j) ⟨j, by omega⟩ := by
  norm_num [center, weight, Nat.centralBinom_eq_two_mul_choose, pow_mul]

theorem center_nonneg (j : ℕ) : 0 ≤ center j := by unfold center; positivity

theorem center_zero : center 0 = 1 := by norm_num [center]

theorem center_one : center 1 = 1/2 := by norm_num [center, Nat.centralBinom]

theorem center_succ_le (j : ℕ) : center (j+1) ≤ center j := by
  have h : ((j : ℝ)+1) * ((j+1).centralBinom : ℝ) =
      2*(2*(j:ℝ)+1)*(j.centralBinom:ℝ) := by
    exact_mod_cast Nat.succ_mul_centralBinom_succ j
  have hn : 0 ≤ (j.centralBinom:ℝ) := by positivity
  unfold center
  rw [pow_succ]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  have h' : ((j+1).centralBinom : ℝ) ≤ 4*(j.centralBinom:ℝ) := by
    apply le_of_mul_le_mul_left _ (show 0 < (j:ℝ)+1 by positivity)
    nlinarith
  nlinarith [mul_le_mul_of_nonneg_left h' (show 0 ≤ (4:ℝ)^j by positivity)]

theorem center_le_half {j : ℕ} (hj : 0 < j) : center j ≤ 1/2 := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hj)
  induction m with
  | zero => simpa using center_one.le
  | succ m ih =>
    exact (center_succ_le (m+1)).trans (ih (by omega))

theorem weighted_grade_half (m : ℕ) (h : ℕ → ℕ) (h0 : h 0 = 1) :
    (∑ j ∈ Finset.range (m+1), center j * (h j : ℝ)) ≤
      (1 + ∑ j ∈ Finset.range (m+1), (h j : ℝ))/2 := by
  induction m with
  | zero => simp [center_zero,h0]
  | succ m ih =>
    rw [Finset.sum_range_succ (f := fun j => center j * (h j : ℝ)) (n := m+1),
      Finset.sum_range_succ (f := fun j => (h j : ℝ)) (n := m+1)]
    have hj : center (m+1) ≤ 1/2 := center_le_half (by omega)
    have hh := mul_le_mul_of_nonneg_right hj (show 0 ≤ (h (m+1):ℝ) by positivity)
    linarith


def rankOne (v : EuclideanSpace ℝ I) : EuclideanSpace ℝ (I × I) :=
  WithLp.toLp 2 (fun ij => v ij.1 * v ij.2)

theorem rankOne_inner (v w : EuclideanSpace ℝ I) :
    ⟪rankOne v, rankOne w⟫ = ⟪v,w⟫^2 := by
  simp only [PiLp.inner_apply, inner_real_eq, rankOne]
  rw [Fintype.sum_prod_type, pow_two, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  ring

def identityVector [DecidableEq I] : EuclideanSpace ℝ (I×I) :=
  WithLp.toLp 2 (fun ij => if ij.1 = ij.2 then 1 else 0)

theorem identityVector_inner [DecidableEq I] (v : EuclideanSpace ℝ I) :
    ⟪identityVector, rankOne v⟫ = ‖v‖^2 := by
  rw [EuclideanSpace.real_norm_sq_eq]
  simp only [PiLp.inner_apply, inner_real_eq, identityVector,rankOne]
  rw [Fintype.sum_prod_type]
  simp [mul_ite, pow_two]


variable {J : Type*} [Fintype J]

def rankOneSpan (v : J → EuclideanSpace ℝ I) :
    Submodule ℝ (EuclideanSpace ℝ (I×I)) :=
  Submodule.span ℝ (Set.range (fun j => rankOne (v j)))

theorem rankOne_projection [DecidableEq I] (v : J → EuclideanSpace ℝ I)
    (hunit : ∀ j, ‖v j‖ = 1) (w : J → ℝ)
    (hgram : ∀ i, ∑ j, w j * ⟪v j,v i⟫^2 = 1) :
    ‖(rankOneSpan v).starProjection identityVector‖^2 = ∑ j, w j := by
  classical
  let G : EuclideanSpace ℝ (I×I) := ∑ j, w j • rankOne (v j)
  have hG : G ∈ rankOneSpan v := by
    apply Submodule.sum_mem
    intro j hj
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j,rfl⟩)
  have horth : ∀ j, ⟪identityVector-G,rankOne (v j)⟫ = 0 := by
    intro j
    rw [inner_sub_left, identityVector_inner, hunit, one_pow]
    simp only [G, sum_inner, real_inner_smul_left, rankOne_inner, hgram, sub_self]
  have hproj : (rankOneSpan v).starProjection identityVector = G := by
    apply Submodule.eq_starProjection_of_mem_of_inner_eq_zero hG
    intro z hz
    refine Submodule.span_induction (p := fun z _ => ⟪identityVector-G,z⟫ = 0)
      ?_ ?_ ?_ ?_ hz
    · rintro z ⟨j,rfl⟩
      exact horth j
    · simp
    · intro x y hx hy h1 h2
      rw [inner_add_right,h1,h2,add_zero]
    · intro r x hx h1
      rw [real_inner_smul_right,h1,mul_zero]
  rw [hproj, ← real_inner_self_eq_norm_sq]
  have he : ⟪G,G⟫ = ⟪identityVector,G⟫ := by
    simpa only [Submodule.coe_inner, ← Submodule.starProjection_apply,hproj] using
      (Submodule.inner_orthogonalProjection_eq_of_mem_right ⟨G,hG⟩ identityVector)
  rw [he]
  simp [G, inner_sum, real_inner_smul_right, identityVector_inner,hunit]


theorem identityVector_norm_sq [DecidableEq I] :
    ‖(identityVector : EuclideanSpace ℝ (I×I))‖^2 = Fintype.card I := by
  rw [EuclideanSpace.real_norm_sq_eq,Fintype.sum_prod_type]
  simp [identityVector, apply_ite (fun x : ℝ => x^2)]

theorem finite_gram_card_bound [DecidableEq I] (v : J → EuclideanSpace ℝ I)
    (hunit : ∀ j, ‖v j‖ = 1) (w : J → ℝ)
    (hgram : ∀ i, ∑ j, w j * ⟪v j,v i⟫^2 = 1) :
    ∑ j, w j ≤ Fintype.card I := by
  rw [← rankOne_projection v hunit w hgram, ← identityVector_norm_sq (I := I)]
  exact pow_le_pow_left₀ (norm_nonneg _) ((rankOneSpan v).norm_starProjection_apply_le _) 2

theorem weighted_projection_sum (m : ℕ) (P : ℕ → EuclideanSpace ℝ I)
    (W : (j : ℕ) → Submodule ℝ (EuclideanSpace ℝ (Fin (2*j+1) × I)))
    (hW : ∀ j G, G ∈ W j → ∃ T : EuclideanSpace ℝ I, G = lift (2*j) T)
    (h : ℕ → ℕ) (hP : ∀ j, ‖P j‖^2 = h j) :
    ∑ j ∈ Finset.range (m+1), ‖(W j).starProjection
        (block (2*j) ⟨j, by omega⟩ (P j))‖^2 ≤
      ∑ j ∈ Finset.range (m+1), center j * (h j : ℝ) := by
  apply Finset.sum_le_sum
  intro j hj
  rw [center_eq_weight, ← hP]
  exact projection_bound _ _ _ _ (hW j)

theorem finite_grade_half_cardinality (K M n : ℕ) (h : ℕ → ℕ)
    (h0 : h 0 = 1) (hK : 0 < h K) (hMK : M<K)
    (hn : ∑ j ∈ Finset.range (K+1), h j = n)
    (P : ℕ → EuclideanSpace ℝ I)
    (W : (j : ℕ) → Submodule ℝ (EuclideanSpace ℝ (Fin (2*j+1) × I)))
    (hW : ∀ j G, G ∈ W j → ∃ T : EuclideanSpace ℝ I, G = lift (2*j) T)
    (hP : ∀ j, ‖P j‖^2 = h j) :
    ∑ j ∈ Finset.range (M+1), ‖(W j).starProjection
        (block (2*j) ⟨j, by omega⟩ (P j))‖^2 ≤ (n:ℝ)/2 := by
  have hsum : ∑ j ∈ Finset.range (M+1), h j ≤ ∑ j ∈ Finset.range K, h j := by
    apply Finset.sum_le_sum_of_subset
    exact Finset.range_mono (by omega)
  have hbound : 1 + (∑ j ∈ Finset.range (M+1), h j) ≤ n := by
    rw [Finset.sum_range_succ] at hn
    omega
  have hb : 1 + (∑ j ∈ Finset.range (M+1), (h j : ℝ)) ≤ (n:ℝ) := by
    exact_mod_cast hbound
  exact (weighted_projection_sum M P W hW h hP).trans <|
    (weighted_grade_half M h h0).trans (by linarith)


def projectorVector (v : J → EuclideanSpace ℝ I) : EuclideanSpace ℝ (I×I) :=
    ∑ j, rankOne (v j)

theorem projectorVector_norm_sq (v : J → EuclideanSpace ℝ I)
    (hv : Orthonormal ℝ v) : ‖projectorVector v‖^2 = Fintype.card J := by
  classical
  rw [← real_inner_self_eq_norm_sq]
  simp only [projectorVector, sum_inner, inner_sum, rankOne_inner, orthonormal_iff_ite.mp hv]
  simp [apply_ite (fun x : ℝ => x^2)]

theorem weight_factorial (k : ℕ) (a : Fin (k+1)) :
    weight k a = (k.factorial:ℝ) /
      ((2:ℝ)^k * ((a:ℕ).factorial:ℝ) * ((k-(a:ℕ)).factorial:ℝ)) := by
  have h : (a:ℕ) ≤ k := by omega
  have hf : (k.choose a:ℝ) * ((a:ℕ).factorial:ℝ) * ((k-(a:ℕ)).factorial:ℝ) =
      (k.factorial:ℝ) := by exact_mod_cast Nat.choose_mul_factorial_mul_factorial h
  unfold weight
  field_simp
  nlinarith

def rawLift (k : ℕ) (T : EuclideanSpace ℝ I) :
    EuclideanSpace ℝ (Fin (k+1) × I) :=
  WithLp.toLp 2 (fun a =>
    Real.sqrt (1 / (((a.1:ℕ).factorial:ℝ)*((k-(a.1:ℕ)).factorial:ℝ))) * T a.2)

omit [Fintype I] in
theorem rawLift_eq_normalized (k : ℕ) (T : EuclideanSpace ℝ I) :
    rawLift k T = Real.sqrt ((2:ℝ)^k / (k.factorial:ℝ)) • lift k T := by
  ext a
  change Real.sqrt (1 / (((a.1:ℕ).factorial:ℝ)*((k-(a.1:ℕ)).factorial:ℝ))) * T a.2 =
    Real.sqrt ((2:ℝ)^k / (k.factorial:ℝ)) * (Real.sqrt (weight k a.1) * T a.2)
  rw [← mul_assoc, ← Real.sqrt_mul (by positivity), weight_factorial]
  congr 2
  field_simp

theorem rawLift_norm_sq (k : ℕ) (T : EuclideanSpace ℝ I) :
    ‖rawLift k T‖^2 = ((2:ℝ)^k / (k.factorial:ℝ)) * ‖T‖^2 := by
  rw [rawLift_eq_normalized,norm_smul,mul_pow,lift_norm_sq,Real.norm_eq_abs,
    abs_of_nonneg (Real.sqrt_nonneg _), Real.sq_sqrt (by positivity)]


omit [Fintype I] in
theorem lift_smul (k : ℕ) (c : ℝ) (T : EuclideanSpace ℝ I) :
    lift k (c • T) = c • lift k T := by
  ext a
  change Real.sqrt (weight k a.1) * (c*T a.2) = c * (Real.sqrt (weight k a.1)*T a.2)
  ring

theorem raw_projection_bound (k : ℕ) (a : Fin (k+1)) (P : EuclideanSpace ℝ I)
    (W : Submodule ℝ (EuclideanSpace ℝ (Fin (k+1) × I)))
    (hW : ∀ G ∈ W, ∃ T : EuclideanSpace ℝ I, G = rawLift k T) :
    ‖W.starProjection (block k a P)‖^2 ≤ weight k a * ‖P‖^2 := by
  apply projection_bound
  intro G hG
  obtain ⟨T,rfl⟩ := hW G hG
  exact ⟨_, (rawLift_eq_normalized k T).trans (lift_smul _ _ _).symm⟩

end MagnitudeGrade

#print axioms MagnitudeGrade.weight_nonneg
#print axioms MagnitudeGrade.sum_weight
#print axioms MagnitudeGrade.lift_norm_sq
#print axioms MagnitudeGrade.block_norm_sq
#print axioms MagnitudeGrade.inner_block_lift
#print axioms MagnitudeGrade.projection_bound
#print axioms MagnitudeGrade.center_eq_weight
#print axioms MagnitudeGrade.center_nonneg
#print axioms MagnitudeGrade.center_zero
#print axioms MagnitudeGrade.center_one
#print axioms MagnitudeGrade.center_succ_le
#print axioms MagnitudeGrade.center_le_half
#print axioms MagnitudeGrade.weighted_grade_half
#print axioms MagnitudeGrade.rankOne_inner
#print axioms MagnitudeGrade.identityVector_inner
#print axioms MagnitudeGrade.rankOne_projection
#print axioms MagnitudeGrade.identityVector_norm_sq
#print axioms MagnitudeGrade.finite_gram_card_bound
#print axioms MagnitudeGrade.weighted_projection_sum
#print axioms MagnitudeGrade.finite_grade_half_cardinality
#print axioms MagnitudeGrade.projectorVector_norm_sq
#print axioms MagnitudeGrade.weight_factorial
#print axioms MagnitudeGrade.rawLift_eq_normalized
#print axioms MagnitudeGrade.rawLift_norm_sq
#print axioms MagnitudeGrade.lift_smul
#print axioms MagnitudeGrade.raw_projection_bound
