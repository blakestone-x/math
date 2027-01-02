import Hull
open scoped BigOperators
namespace FreyerHenk
noncomputable section
local instance : ∀ p : Prop, Decidable p := Classical.propDecidable
theorem castVec_zero {n : ℕ} : castVec (0:ZVec n)=0 := by funext i; simp [castVec]
theorem double_cast_map {n : ℕ} (A : ZVec n→+ZVec n) (z : ZVec n) :
    (2:ℝ) • castVec (A z)=castVec (A ((2:ℕ) • z)) := by
  rw [map_nsmul,two_nsmul,castVec_add,two_smul]
theorem exists_body_with_reps {n : ℕ} (A : ZVec n→+ZVec n) (B : RVec n ≃ₗ[ℝ] RVec n)
    (hAB : ∀ x,B (castVec x)=castVec (A x)) (t : RVec n) (M : MinSystem A t)
    (G : Finset (ZVec n ⧸ latticeL A))
    (hunique : ∀ c∈G,∀ y,qClass A y=c→y≠M.rep c→
      qnorm M.w M.δ (shifted t (M.rep c))<qnorm M.w M.δ (shifted t y)) :
    ∃ K : Set (RVec n), Convex ℝ K ∧ IsCompact K ∧ (0:RVec n)∈interior K ∧
      (∀ x∈K,-x∈K) ∧ (intPoints K).ncard=1 ∧ G.card≤(transformedIntPoints B t K).ncard := by
  classical
  let P : Set (RVec n) := (fun c=>shifted t (M.rep c)) '' (G : Set (ZVec n ⧸ latticeL A))
  have hPfin : P.Finite := G.finite_toSet.image _
  have hP : P⊆qCell M.w M.δ (castLattice A) := by
    rintro x ⟨c,hc,rfl⟩
    exact unique_rep_mem_cell A t M c (hunique c hc)
  obtain ⟨C,hCc,hCk,hCi,hCs,hPC,hCell⟩ :=
    exists_strict_cell_body A M.w M.δ M.w_norm M.δpos.le M.δlt.le P hPfin hP
  let K : Set (RVec n) := (B.symm : RVec n→RVec n) '' C
  have hmem (x : RVec n) : x∈K↔B x∈C := by
    constructor
    · rintro ⟨y,hy,rfl⟩
      simpa using hy
    · intro hx
      exact ⟨B x,hx,B.symm_apply_apply x⟩
  have hKc : Convex ℝ K := hCc.linear_image B.symm.toLinearMap
  have hKk : IsCompact K := hCk.image B.symm.toLinearMap.continuous_of_finiteDimensional
  have hKi : (0:RVec n)∈interior K := by
    let U := B ⁻¹' interior C
    have hUopen : IsOpen U := isOpen_interior.preimage B.toLinearMap.continuous_of_finiteDimensional
    have hUsub : U⊆K := by intro x hx; exact (hmem x).mpr (interior_subset hx)
    have hUzero : (0:RVec n)∈U := by simpa [U] using hCi
    exact interior_maximal hUsub hUopen hUzero
  have hKs : ∀ x∈K,-x∈K := by
    intro x hx
    rw [hmem,map_neg]
    exact hCs _ ((hmem x).mp hx)
  have hzero : (0:RVec n)∈K := interior_subset hKi
  have hG1 : intPoints K=({(0:ZVec n)} : Set (ZVec n)) := by
    ext z
    constructor
    · intro hz
      have hzC : castVec (A z)∈C := by
        rw [←hAB]
        exact (hmem _).mp hz
      have h2 : (2:ℝ) • castVec (A z)∈castLattice A := by
        rw [double_cast_map A z]
        exact AddSubgroup.mem_map.mpr ⟨A ((2:ℕ) • z),⟨z,rfl⟩,rfl⟩
      have h0 := qCell_excludes_half M.w M.δ (castLattice A) _ (hCell hzC) h2
      rw [←hAB] at h0
      have hz0 : castVec z=0 := B.injective (by simpa using h0)
      have hz0' : z=0 := castVec_injective (by rw [castVec_zero]; exact hz0)
      exact hz0'
    · intro hz
      have hz0 : z=0 := hz
      subst z
      change castVec (0:ZVec n)∈K
      simpa [castVec_zero] using hzero
  have hT := transformedIntPoints_finite B t K hKk
  have hcount : G.card≤(transformedIntPoints B t K).ncard := by
    rw [Set.ncard_eq_toFinset_card _ hT]
    apply Finset.card_le_card_of_injOn M.rep
    · intro c hc
      apply (Set.Finite.mem_toFinset hT).mpr
      change B.symm (shifted t (M.rep c))∈K
      exact ⟨_,hPC ⟨c,hc,rfl⟩,rfl⟩
    · intro c hc d hd h
      rw [←M.rep_class c,←M.rep_class d,h]
  refine ⟨K,hKc,hKk,hKi,hKs,?_,hcount⟩
  rw [hG1,Set.ncard_singleton]
theorem qClass_neg {n : ℕ} (A : ZVec n→+ZVec n) (x : ZVec n) :
    qClass A (-x)=-qClass A x := by simp [qClass]
theorem self_inverse_iff_range {n : ℕ} (A : ZVec n→+ZVec n) (x : ZVec n) :
    qClass A x= -qClass A x ↔ ∃ z : ZVec n,A z=x := by
  rw [←qClass_neg A x,qClass_eq_iff]
  constructor
  · rintro ⟨z,hz⟩
    have h : A z+A z=x+x := by simpa only [map_nsmul,two_nsmul,sub_neg_eq_add,map_add] using hz
    refine ⟨z,?_⟩
    funext i
    have hi := congrFun h i
    change A z i+A z i=x i+x i at hi
    omega
  · rintro ⟨z,rfl⟩
    refine ⟨z,?_⟩
    change A ((2:ℕ) • z)=A z-(-A z)
    rw [map_nsmul,two_nsmul,sub_neg_eq_add]
theorem specialClasses_iff_self_inverse {n : ℕ} (A : ZVec n→+ZVec n) (x : ZVec n) :
    qClass A x∈specialClasses A ↔ qClass A x= -qClass A x :=
  (specialClasses_iff A x).trans (self_inverse_iff_range A x).symm
def goodCenteredClasses {n : ℕ} (A : ZVec n→+ZVec n) [Fintype (ZVec n ⧸ latticeL A)] :
    Finset (ZVec n ⧸ latticeL A) :=
  (Finset.univ \ specialClasses A) ∪ {qClass A 0}
theorem goodCenteredClasses_card {n : ℕ} (A : ZVec n→+ZVec n) (hA : Function.Injective A)
    [Fintype (ZVec n ⧸ latticeL A)] :
    (goodCenteredClasses A).card=Fintype.card (ZVec n ⧸ latticeL A)-2^n+1 := by
  have h0 : qClass A 0∈specialClasses A := (specialClasses_iff A 0).mpr ⟨0,map_zero A⟩
  have hd : Disjoint ((Finset.univ : Finset (ZVec n ⧸ latticeL A)) \ specialClasses A) {qClass A 0} := by
    apply Finset.disjoint_left.mpr
    intro c hc hc'
    have h := Finset.mem_singleton.mp hc'
    subst c
    exact (Finset.mem_sdiff.mp hc).2 h0
  unfold goodCenteredClasses
  rw [Finset.card_union_of_disjoint hd,Finset.card_sdiff_of_subset (Finset.subset_univ _),
      Finset.card_univ,specialClasses_card A hA,Finset.card_singleton]
theorem shifted_zero {n : ℕ} (x : ZVec n) : shifted 0 x=castVec x := by simp [shifted]
theorem shifted_zero_eq_zero {n : ℕ} (x : ZVec n) : shifted 0 x=0↔x=0 := by
  rw [shifted_zero,←castVec_zero (n:=n)]
  exact castVec_injective.eq_iff
theorem min_unique_centered {n : ℕ} (A : ZVec n→+ZVec n) [Fintype (ZVec n ⧸ latticeL A)]
    (M : MinSystem A 0) (c : ZVec n ⧸ latticeL A) (hc : c∈goodCenteredClasses A)
    (y : ZVec n) (hy : qClass A y=c) (hne : y≠M.rep c) :
    qnorm M.w M.δ (shifted 0 (M.rep c))<qnorm M.w M.δ (shifted 0 y) := by
  rcases Finset.mem_union.mp hc with hc|hc
  · have hns := (Finset.mem_sdiff.mp hc).2
    apply lt_of_le_of_ne (M.rep_min c y hy)
    intro he
    rcases M.rep_tie c y hy he with he|he
    · exact hne ((shifted_injective 0 he).symm)
    · have hopp : M.rep c= -y := by
        apply castVec_injective
        rw [shifted_zero,shifted_zero] at he
        funext i
        have hi := congrFun he i
        simpa [castVec] using hi
      have hh : qClass A (M.rep c)= -qClass A (M.rep c) := by
        calc
          _ = qClass A (-y) := congrArg (qClass A) hopp
          _ = -qClass A y := qClass_neg A y
          _ = _ := by rw [hy,M.rep_class]
      have hm := (specialClasses_iff_self_inverse A _).mpr hh
      rw [M.rep_class] at hm
      exact hns hm
  · have hc0 : c=qClass A 0 := Finset.mem_singleton.mp hc
    have hrep0 : M.rep c=0 := by
      by_contra h
      have hpos : 0<qnorm M.w M.δ (shifted 0 (M.rep c)) :=
        qnorm_pos M.w M.δpos.le (fun h0=>h ((shifted_zero_eq_zero _).mp h0))
      have hle := M.rep_min c 0 hc0.symm
      rw [(shifted_zero_eq_zero (0:ZVec n)).mpr rfl,qnorm_zero] at hle
      exact (not_le_of_gt hpos) hle
    rw [hrep0,(shifted_zero_eq_zero (0:ZVec n)).mpr rfl,qnorm_zero]
    have hy0 : shifted 0 y≠0 := fun hz=>hne (((shifted_zero_eq_zero y).mp hz).trans hrep0.symm)
    exact qnorm_pos M.w M.δpos.le hy0
theorem matrix_quotient_card {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0) :
    Nat.card (ZVec n ⧸ latticeL (Matrix.toLin' A).toAddMonoidHom)=2^n*A.det.natAbs := by
  simpa using latticeL_card_exact (Matrix.toLin' A) (integerMatrix_injective A hA)
theorem matrix_quotient_finite {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0) :
    Finite (ZVec n ⧸ latticeL (Matrix.toLin' A).toAddMonoidHom) := by
  apply Nat.finite_of_card_ne_zero
  rw [matrix_quotient_card A hA]
  exact Nat.mul_ne_zero (pow_ne_zero _ (by decide)) (Int.natAbs_ne_zero.mpr hA)
theorem sharp_centered_attainment {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0) :
    ∃ K : Set (RVec n),Convex ℝ K ∧ IsCompact K ∧ (0:RVec n)∈interior K ∧
      (∀ x∈K,-x∈K) ∧ (intPoints K).ncard=1 ∧
      (transformedIntPoints (realMap A hA) 0 K).ncard=2^n*A.det.natAbs-2^n+1 := by
  classical
  let F := Matrix.toLin' A
  letI : Finite (ZVec n ⧸ latticeL F.toAddMonoidHom) := matrix_quotient_finite A hA
  letI : Fintype (ZVec n ⧸ latticeL F.toAddMonoidHom) := Fintype.ofFinite _
  obtain ⟨M⟩ := exists_min_system F.toAddMonoidHom (0:RVec n)
  obtain ⟨K,hc,hk,hi,hs,h1,hl⟩ := exists_body_with_reps F.toAddMonoidHom (realMap A hA)
    (realMap_cast A hA) 0 M (goodCenteredClasses F.toAddMonoidHom)
    (min_unique_centered F.toAddMonoidHom M)
  have hu := lattice_count_integral_shift A hA K hc hs hk (0:ZVec n)
  rw [castVec_zero,h1,mul_one] at hu
  rw [goodCenteredClasses_card F.toAddMonoidHom (integerMatrix_injective A hA),
      ←Nat.card_eq_fintype_card,matrix_quotient_card A hA] at hl
  exact ⟨K,hc,hk,hi,hs,h1,le_antisymm hu hl⟩
theorem sharp_nonintegral_attainment {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (t : RVec n) (ht : ¬∃ z : ZVec n,castVec z=t) :
    ∃ K : Set (RVec n),Convex ℝ K ∧ IsCompact K ∧ (0:RVec n)∈interior K ∧
      (∀ x∈K,-x∈K) ∧ (intPoints K).ncard=1 ∧
      (transformedIntPoints (realMap A hA) t K).ncard=2^n*A.det.natAbs := by
  classical
  let F := Matrix.toLin' A
  letI : Finite (ZVec n ⧸ latticeL F.toAddMonoidHom) := matrix_quotient_finite A hA
  letI : Fintype (ZVec n ⧸ latticeL F.toAddMonoidHom) := Fintype.ofFinite _
  obtain ⟨M⟩ := exists_min_system F.toAddMonoidHom t
  obtain ⟨K,hc,hk,hi,hs,h1,hl⟩ := exists_body_with_reps F.toAddMonoidHom (realMap A hA)
    (realMap_cast A hA) t M Finset.univ (fun c _=>min_unique_nonintegral F.toAddMonoidHom t M ht c)
  have hu := lattice_count_translation A hA K hc hs hk t
  rw [h1,mul_one] at hu
  rw [Finset.card_univ,←Nat.card_eq_fintype_card,matrix_quotient_card A hA] at hl
  exact ⟨K,hc,hk,hi,hs,h1,le_antisymm hu hl⟩
theorem sharp_integral_attainment {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (hA : A.det≠0)
    (z : ZVec n) :
    ∃ K : Set (RVec n),Convex ℝ K ∧ IsCompact K ∧ (0:RVec n)∈interior K ∧
      (∀ x∈K,-x∈K) ∧ (intPoints K).ncard=1 ∧
      (transformedIntPoints (realMap A hA) (castVec z) K).ncard=2^n*A.det.natAbs-2^n+1 := by
  obtain ⟨K,hc,hk,hi,hs,h1,he⟩ := sharp_centered_attainment A hA
  exact ⟨K,hc,hk,hi,hs,h1,(transformed_integral_shift_count (realMap A hA) z K).trans he⟩
end
end FreyerHenk
#print axioms FreyerHenk.castVec_zero
#print axioms FreyerHenk.double_cast_map
#print axioms FreyerHenk.exists_body_with_reps
#print axioms FreyerHenk.qClass_neg
#print axioms FreyerHenk.self_inverse_iff_range
#print axioms FreyerHenk.specialClasses_iff_self_inverse
#print axioms FreyerHenk.goodCenteredClasses_card
#print axioms FreyerHenk.shifted_zero
#print axioms FreyerHenk.shifted_zero_eq_zero
#print axioms FreyerHenk.min_unique_centered
#print axioms FreyerHenk.matrix_quotient_card
#print axioms FreyerHenk.matrix_quotient_finite
#print axioms FreyerHenk.sharp_centered_attainment
#print axioms FreyerHenk.sharp_nonintegral_attainment
#print axioms FreyerHenk.sharp_integral_attainment
