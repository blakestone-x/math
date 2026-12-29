import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators

open Finset BigOperators
namespace LimPivots

variable {K : Type*} [Field K] {n : ℕ}

def IsPrefixPivot (U : Submodule K (Fin n → K)) (j : Fin n) : Prop :=
  ∃ u : U, u.val j ≠ 0 ∧ ∀ i : Fin n, j < i → u.val i = 0

def IsSuffixPivot (U : Submodule K (Fin n → K)) (j : Fin n) : Prop :=
  ∃ u : U, u.val j ≠ 0 ∧ ∀ i : Fin n, i < j → u.val i = 0

noncomputable def prefixPivots (U : Submodule K (Fin n → K)) : Finset (Fin n) :=
  @Finset.filter _ (IsPrefixPivot U) (Classical.decPred _) Finset.univ

noncomputable def suffixPivots (U : Submodule K (Fin n → K)) : Finset (Fin n) :=
  @Finset.filter _ (IsSuffixPivot U) (Classical.decPred _) Finset.univ

theorem prefix_card_ge_finrank (U : Submodule K (Fin n → K)) :
    Module.finrank K U ≤ (prefixPivots U).card := by
  classical
  let L : U →ₗ[K] (↥(prefixPivots U) → K) :=
    { toFun := fun u i => u.val i.val
      map_add' := by intros; rfl
      map_smul' := by intros; rfl }
  have hinj : Function.Injective L := by
    intro u v huv
    by_contra hne
    let w : U := u - v
    have hw : w ≠ 0 := sub_ne_zero.mpr hne
    let T : Finset (Fin n) := Finset.univ.filter (fun i => w.val i ≠ 0)
    have hT : T.Nonempty := by
      by_contra h
      apply hw
      ext i
      by_contra hi
      exact h ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩⟩
    let j := T.max' hT
    have hjT : j ∈ T := Finset.max'_mem T hT
    have hjne : w.val j ≠ 0 := (Finset.mem_filter.mp hjT).2
    have hjP : j ∈ prefixPivots U := by
      simp only [prefixPivots, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨w, hjne, ?_⟩
      intro i hi
      by_contra hnonzero
      have hiT : i ∈ T := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnonzero⟩
      have hi_le : i ≤ j := Finset.le_max' T i hiT
      exact (not_lt_of_ge hi_le) hi
    have hcoord : u.val j = v.val j := congrFun huv ⟨j, hjP⟩
    exact hjne (sub_eq_zero.mpr hcoord)
  simpa using L.finrank_le_finrank_of_injective hinj

theorem suffix_card_ge_finrank (U : Submodule K (Fin n → K)) :
    Module.finrank K U ≤ (suffixPivots U).card := by
  classical
  let L : U →ₗ[K] (↥(suffixPivots U) → K) :=
    { toFun := fun u i => u.val i.val
      map_add' := by intros; rfl
      map_smul' := by intros; rfl }
  have hinj : Function.Injective L := by
    intro u v huv
    by_contra hne
    let w : U := u - v
    have hw : w ≠ 0 := sub_ne_zero.mpr hne
    let T : Finset (Fin n) := Finset.univ.filter (fun i => w.val i ≠ 0)
    have hT : T.Nonempty := by
      by_contra h
      apply hw
      ext i
      by_contra hi
      exact h ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩⟩
    let j := T.min' hT
    have hjT : j ∈ T := Finset.min'_mem T hT
    have hjne : w.val j ≠ 0 := (Finset.mem_filter.mp hjT).2
    have hjP : j ∈ suffixPivots U := by
      simp only [suffixPivots, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨w, hjne, ?_⟩
      intro i hi
      by_contra hnonzero
      have hiT : i ∈ T := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnonzero⟩
      have hj_le : j ≤ i := Finset.min'_le T i hiT
      exact (not_lt_of_ge hj_le) hi
    have hcoord : u.val j = v.val j := congrFun huv ⟨j, hjP⟩
    exact hjne (sub_eq_zero.mpr hcoord)
  simpa using L.finrank_le_finrank_of_injective hinj

theorem common_pivot (U V : Submodule K (Fin n → K))
    (hdim : n < Module.finrank K U + Module.finrank K V) :
    ∃ j : Fin n, IsPrefixPivot U j ∧ IsSuffixPivot V j := by
  classical
  have hp := prefix_card_ge_finrank U
  have hs := suffix_card_ge_finrank V
  have hc := Finset.card_union_add_card_inter (prefixPivots U) (suffixPivots V)
  have hle : ((prefixPivots U) ∪ (suffixPivots V)).card ≤ n := by
    simpa using Finset.card_le_card (Finset.subset_univ ((prefixPivots U) ∪ (suffixPivots V)))
  have hpos : 0 < ((prefixPivots U) ∩ (suffixPivots V)).card := by omega
  obtain ⟨j, hj⟩ := Finset.card_pos.mp hpos
  have hparts := Finset.mem_inter.mp hj
  exact ⟨j, by simpa [prefixPivots] using hparts.1,
            by simpa [suffixPivots] using hparts.2⟩

theorem triangular_pairing (M : Fin n → Fin n → K) (u v : Fin n → K) (j : Fin n)
    (htri : ∀ i k, i < k → M i k = 0)
    (hu : ∀ i, j < i → u i = 0) (hv : ∀ k, k < j → v k = 0) :
    (∑ i, ∑ k, u i * v k * M i k) = u j * v j * M j j := by
  classical
  rw [Finset.sum_eq_single j]
  · apply Finset.sum_eq_single j
    · intro k _ hkj
      rcases lt_or_gt_of_ne hkj with h | h
      · simp [hv k h]
      · simp [htri j k h]
    · simp
  · intro i _ hij
    rcases lt_or_gt_of_ne hij with h | h
    · apply Finset.sum_eq_zero
      intro k _
      by_cases hk : k < j
      · simp [hv k hk]
      · simp [htri i k (lt_of_lt_of_le h (le_of_not_gt hk))]
    · simp [hu i h]
  · simp

theorem opposite_pivot_pairing (U V : Submodule K (Fin n → K))
    (hdim : n < Module.finrank K U + Module.finrank K V)
    (M : τ → Fin n → Fin n → K) (a : Fin n → K)
    (htri : ∀ t i k, i < k → M t i k = 0)
    (hdiag : ∀ t i, M t i i = a i)
    (hne : ∀ i, a i ≠ 0) :
    ∃ (u : U) (v : V) (j : Fin n),
      u.val j * v.val j * a j ≠ 0 ∧
      ∀ t, (∑ i, ∑ k, u.val i * v.val k * M t i k) = u.val j * v.val j * a j := by
  obtain ⟨j, ⟨u, hu, hus⟩, ⟨v, hv, hvs⟩⟩ := common_pivot U V hdim
  refine ⟨u, v, j, mul_ne_zero (mul_ne_zero hu hv) (hne j), ?_⟩
  intro t
  rw [triangular_pairing (M t) u.val v.val j (htri t) hus hvs, hdiag]

variable {J : Type*} [AddCommGroup J] [Module K J] [FiniteDimensional K J]

/-- A vector-space preimage loses at most the codimension of the subspace. -/
theorem preimage_dimension_bound (H : Submodule K J) (A : (Fin n → K) →ₗ[K] J) :
    n ≤ Module.finrank K (H.comap A) + Module.finrank K (J ⧸ H) := by
  let f := H.mkQ.comp A
  have hr := f.finrank_range_add_finrank_ker
  have heq : f.ker = H.comap A := by
    dsimp [f]
    rw [LinearMap.ker_comp, Submodule.ker_mkQ]
  rw [heq, Module.finrank_fin_fun] at hr
  have hle := Submodule.finrank_le f.range
  omega

/-- Opposite pivots inside a single subspace of codimension < n/2. -/
theorem common_preimage_pivot_pairing (H : Submodule K J)
    (A D : (Fin n → K) →ₗ[K] J)
    (hcodim : 2 * Module.finrank K (J ⧸ H) < n)
    (M : τ → Fin n → Fin n → K) (a : Fin n → K)
    (htri : ∀ t i k, i < k → M t i k = 0)
    (hdiag : ∀ t i, M t i i = a i)
    (hne : ∀ i, a i ≠ 0) :
    ∃ (u v : Fin n → K) (j : Fin n),
      A u ∈ H ∧ D v ∈ H ∧ u j * v j * a j ≠ 0 ∧
      ∀ t, (∑ i, ∑ k, u i * v k * M t i k) = u j * v j * a j := by
  have hA := preimage_dimension_bound H A
  have hD := preimage_dimension_bound H D
  have hdim : n < Module.finrank K (H.comap A) + Module.finrank K (H.comap D) := by omega
  obtain ⟨u, v, j, hne', hsum⟩ :=
    opposite_pivot_pairing (H.comap A) (H.comap D) hdim M a htri hdiag hne
  exact ⟨u.val, v.val, j, u.property, v.property, hne', hsum⟩

/-- Standard coordinate vector. -/
def basisVec (i : Fin n) : Fin n → K := fun j => if i = j then 1 else 0

/-- Coordinate expansion of a finite vector. -/
theorem coordinate_expansion (u : Fin n → K) :
    u = ∑ i : Fin n, u i • (basisVec (K := K) i) := by
  classical
  ext j
  simp [Finset.sum_apply, basisVec, Pi.smul_apply, smul_eq_mul]

omit [FiniteDimensional K J] in
/-- Expand a bilinear form after applying two coordinate-linear maps. -/
theorem bilinear_expansion (A D : (Fin n → K) →ₗ[K] J)
    (B : J →ₗ[K] J →ₗ[K] K) (u v : Fin n → K) :
    B (A u) (D v) =
      ∑ i, ∑ k, u i * v k * B (A (basisVec (K := K) i)) (D (basisVec (K := K) k)) := by
  have hA : A u = ∑ i, u i • A (basisVec (K := K) i) := by
    calc A u = A (∑ i : Fin n, u i • basisVec (K := K) i) := congrArg A (coordinate_expansion u)
         _ = _ := by simp [map_sum]
  have hD : D v = ∑ k, v k • D (basisVec (K := K) k) := by
    calc D v = D (∑ k : Fin n, v k • basisVec (K := K) k) := congrArg D (coordinate_expansion v)
         _ = _ := by simp [map_sum]
  rw [hA, hD]
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply,
    smul_eq_mul, Finset.mul_sum, mul_assoc]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro k _
  rw [mul_left_comm]

/-- The actual family-of-bilinear-forms core of the characteristic-free proof. -/
theorem opposite_pivot_bilinear_obstruction (H : Submodule K J)
    (A D : (Fin n → K) →ₗ[K] J)
    (hcodim : 2 * Module.finrank K (J ⧸ H) < n)
    (B : τ → J →ₗ[K] J →ₗ[K] K) (a : Fin n → K)
    (htri : ∀ t i k, i < k →
      B t (A (basisVec (K := K) i)) (D (basisVec (K := K) k)) = 0)
    (hdiag : ∀ t i, B t (A (basisVec (K := K) i)) (D (basisVec (K := K) i)) = a i)
    (hne : ∀ i, a i ≠ 0) :
    ∃ x ∈ H, ∃ y ∈ H, ∃ c : K, c ≠ 0 ∧ ∀ t, B t x y = c := by
  let M := fun t i k => B t (A (basisVec (K := K) i)) (D (basisVec (K := K) k))
  obtain ⟨u, v, j, hu, hv, hc, hsum⟩ :=
    common_preimage_pivot_pairing H A D hcodim M a htri hdiag hne
  refine ⟨A u, hu, D v, hv, u j * v j * a j, hc, ?_⟩
  intro t
  rw [bilinear_expansion]
  exact hsum t

/-- A triangular family of affine dual pairings forces a nonzero bracket in the target
subspace. Taking C to be the algebra commutator gives the linear-algebraic part
of the minimum-degree proof. No group representation machinery is assumed here. -/
theorem affine_dual_obstruction (H I : Submodule K J)
    (A D : (Fin n → K) →ₗ[K] J)
    (hcodim : 2 * Module.finrank K (J ⧸ H) < n)
    (C : J →ₗ[K] J →ₗ[K] J) (f0 : Module.Dual K J) (a : Fin n → K)
    (htri : ∀ (g : I.dualAnnihilator) i k, i < k →
      (f0 + g.val) (C (A (basisVec (K := K) i)) (D (basisVec (K := K) k))) = 0)
    (hdiag : ∀ (g : I.dualAnnihilator) i,
      (f0 + g.val) (C (A (basisVec (K := K) i)) (D (basisVec (K := K) i))) = a i)
    (hne : ∀ i, a i ≠ 0) :
    ∃ x ∈ H, ∃ y ∈ H, C x y ∈ I ∧ f0 (C x y) ≠ 0 := by
  let B := fun g : I.dualAnnihilator => C.compr₂ (f0 + g.val)
  obtain ⟨x, hx, y, hy, c, hc, hB⟩ :=
    opposite_pivot_bilinear_obstruction H A D hcodim B a htri hdiag hne
  have h0 : f0 (C x y) = c := by
    simpa [B, LinearMap.compr₂_apply] using hB (0 : I.dualAnnihilator)
  have hI : C x y ∈ I := by
    rw [← Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff]
    intro g hg
    have h : f0 (C x y) + g (C x y) = c := by
      simpa [B, LinearMap.compr₂_apply] using hB ⟨g, hg⟩
    rw [h0] at h
    exact add_left_cancel (show c + g (C x y) = c + 0 by simpa using h)
  exact ⟨x, hx, y, hy, hI, h0 ▸ hc⟩

/-- Algebra commutator specialization, valid also in characteristic two and
for a non-unital algebra. This is the entire linear-algebraic commutator
obstruction; induction of characters and the source pattern remain prose. -/
theorem algebra_commutator_obstruction {Q : Type*} [NonUnitalRing Q] [Module K Q]
    [FiniteDimensional K Q] [SMulCommClass K Q Q] [IsScalarTower K Q Q]
    (H I : Submodule K Q)
    (A D : (Fin n → K) →ₗ[K] Q)
    (hcodim : 2 * Module.finrank K (Q ⧸ H) < n)
    (f0 : Module.Dual K Q) (a : Fin n → K)
    (htri : ∀ (g : I.dualAnnihilator) i k, i < k →
      (f0 + g.val) (A (basisVec (K := K) i) * D (basisVec (K := K) k) -
        D (basisVec (K := K) k) * A (basisVec (K := K) i)) = 0)
    (hdiag : ∀ (g : I.dualAnnihilator) i,
      (f0 + g.val) (A (basisVec (K := K) i) * D (basisVec (K := K) i) -
        D (basisVec (K := K) i) * A (basisVec (K := K) i)) = a i)
    (hne : ∀ i, a i ≠ 0) :
    ∃ x ∈ H, ∃ y ∈ H, x * y - y * x ∈ I ∧ f0 (x * y - y * x) ≠ 0 := by
  let C : Q →ₗ[K] Q →ₗ[K] Q := LinearMap.mul K Q - (LinearMap.mul K Q).flip
  have hC (x y : Q) : C x y = x * y - y * x := by simp [C, LinearMap.flip_apply]
  obtain ⟨x, hx, y, hy, hi, hnonzero⟩ :=
    affine_dual_obstruction H I A D hcodim C f0 a
      (by simpa only [hC] using htri) (by simpa only [hC] using hdiag) hne
  exact ⟨x, hx, y, hy, by simpa only [hC] using hi, by simpa only [hC] using hnonzero⟩

end LimPivots



#print axioms LimPivots.prefix_card_ge_finrank
#print axioms LimPivots.suffix_card_ge_finrank
#print axioms LimPivots.common_pivot
#print axioms LimPivots.triangular_pairing
#print axioms LimPivots.opposite_pivot_pairing
#print axioms LimPivots.preimage_dimension_bound
#print axioms LimPivots.common_preimage_pivot_pairing
#print axioms LimPivots.coordinate_expansion
#print axioms LimPivots.bilinear_expansion
#print axioms LimPivots.opposite_pivot_bilinear_obstruction

#print axioms LimPivots.affine_dual_obstruction

#print axioms LimPivots.algebra_commutator_obstruction
