module
public import Mathlib.Analysis.Convex.KreinMilman
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
public import Mathlib.Topology.Algebra.Group.Matrix
public import Mathlib.Tactic

@[expose] public section
namespace GPTSimplex
open Set Matrix
open scoped Matrix BigOperators

variable {I E : Type*} [Fintype I] [DecidableEq I]
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (F : E →ᴬ[ℝ] (I → ℝ)) (K : Set E)

noncomputable def table (u : I → E) : Matrix I I ℝ := fun i j => F (u i) j

def GlobalMax (u : I → E) : Prop :=
  (∀ i, u i ∈ K) ∧ ∀ v : I → E, (∀ i, v i ∈ K) →
    |(table F v).det| ≤ |(table F u).det|

noncomputable def bary (u : I → E) : E →ᴬ[ℝ] (I → ℝ) :=
  ((table F u)⁻¹).vecMulLinear.toContinuousLinearMap.toContinuousAffineMap.comp F

theorem bary_apply (u : I → E) (x : E) :
    bary F u x = F x ᵥ* (table F u)⁻¹ := rfl

theorem bary_expand (u : I → E) (hu : (table F u).det ≠ 0) (x : E) :
    bary F u x ᵥ* table F u = F x := by
  rw [bary_apply, vecMul_vecMul, nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hu), vecMul_one]

theorem bary_vertex (u : I → E) (hu : (table F u).det ≠ 0) (i j : I) :
    bary F u (u i) j = if i = j then 1 else 0 := by
  have h := congr_fun (congr_fun (mul_nonsing_inv (table F u) (isUnit_iff_ne_zero.mpr hu)) i) j
  change (∑ k, F (u i) k * (table F u)⁻¹ k j) = (1 : Matrix I I ℝ) i j at h
  simpa [bary_apply, Matrix.vecMul, dotProduct, Matrix.one_apply] using h

theorem det_replace (u : I → E) (hu : (table F u).det ≠ 0) (i : I) (x : E) :
    (table F (Function.update u i x)).det = bary F u x i * (table F u).det := by
  have htab : table F (Function.update u i x) = (table F u).updateRow i (F x) := by
    ext j k
    by_cases h : j = i
    · subst j; simp [table]
    · simp [table, Function.update_of_ne h, Matrix.updateRow_ne h]
  rw [htab]
  have he : F x = ∑ k, (bary F u x k) • (table F u) k := by
    ext j
    have h := congr_fun (bary_expand F u hu x) j
    simpa [Matrix.vecMul, dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using h.symm
  rw [he, Matrix.det_updateRow_sum]
  rfl

theorem bary_bound (u : I → E) (hu : (table F u).det ≠ 0)
    (hm : GlobalMax F K u) (x : E) (hx : x ∈ K) (i : I) :
    |bary F u x i| ≤ 1 := by
  have hv : ∀ j, Function.update u i x j ∈ K := by
    intro j
    by_cases h : j=i
    · subst j; simpa using hx
    · simpa [Function.update_of_ne h] using hm.1 j
  have h := hm.2 _ hv
  rw [det_replace F u hu, abs_mul] at h
  have hp := abs_pos.mpr hu
  exact (mul_le_mul_iff_of_pos_right hp).mp (by simpa using h)

theorem bary_sum (u : I → E) (hu : (table F u).det ≠ 0)
    (hm : ∀ i, u i ∈ K) (norm : ∀ x ∈ K, ∑ i, F x i = 1)
    (x : E) (hx : x ∈ K) : ∑ i, bary F u x i = 1 := by
  calc
    (∑ i, bary F u x i) = ∑ i, bary F u x i * (∑ j, table F u i j) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [show (∑ j, table F u i j) = 1 from norm _ (hm i), mul_one]
    _ = ∑ j, ∑ i, bary F u x i * table F u i j := by
      simp only [Finset.mul_sum]; rw [Finset.sum_comm]
    _ = ∑ j, F x j := by
      apply Finset.sum_congr rfl
      intro j _
      exact congr_fun (bary_expand F u hu x) j
    _ = 1 := norm x hx

theorem max_exists (hs : IsCompact K)
    (u₀ : I → E) (hu₀ : ∀ i, u₀ i ∈ K) :
    ∃ u, GlobalMax F K u := by
  let S : Set (I → E) := {u | ∀ i, u i ∈ K}
  have hc : IsCompact S := isCompact_pi_infinite (fun _ => hs)
  have ht : Continuous (table F : (I → E) → Matrix I I ℝ) := by
    apply continuous_pi
    intro i
    exact F.cont.comp (continuous_apply i)
  have hcont : Continuous (fun u : I → E => |(table F u).det|) := ht.matrix_det.abs
  obtain ⟨u, hu, hm⟩ := hc.exists_isMaxOn ⟨u₀,hu₀⟩ hcont.continuousOn
  exact ⟨u, hu, fun v hv => hm hv⟩

theorem pure_replacement (hs : IsCompact K) (u : I → E)
    (hu : (table F u).det ≠ 0) (hm : GlobalMax F K u) (i : I) :
    ∃ x ∈ K.extremePoints ℝ, GlobalMax F K (Function.update u i x) := by
  let g : E →ᴬ[ℝ] ℝ :=
    (ContinuousLinearMap.proj i).toContinuousAffineMap.comp (bary F u)
  have hg (x : E) : g x = bary F u x i := rfl
  have hb (x : E) (hx : x ∈ K) : g x ≤ 1 := by
    rw [hg]
    exact (le_abs_self _).trans (bary_bound F K u hu hm x hx i)
  have hg₁ : g (u i) = 1 := by rw [hg, bary_vertex F u hu]; simp
  let C : Set E := {x ∈ K | g x = 1}
  have hC : IsCompact C := hs.inter_right (isClosed_singleton.preimage g.cont)
  have hne : C.Nonempty := ⟨u i, hm.1 i, hg₁⟩
  have hE : IsExposed ℝ K C := by
    intro _
    refine ⟨g.contLinear, ?_⟩
    ext x
    constructor
    · rintro ⟨hx,hgx⟩
      refine ⟨hx, fun y hy => ?_⟩
      have hgy := hb y hy
      have h1 := g.decomp
      -- affine constants cancel
      have hx' : g x = g.contLinear x + g 0 := by simpa using congr_fun h1 x
      have hy' : g y = g.contLinear y + g 0 := by simpa using congr_fun h1 y
      linarith
    · rintro ⟨hx,hmax⟩
      refine ⟨hx, le_antisymm (hb x hx) ?_⟩
      have hge := hmax (u i) (hm.1 i)
      have h1 := g.decomp
      have hx' : g x = g.contLinear x + g 0 := by simpa using congr_fun h1 x
      have hy' : g (u i) = g.contLinear (u i) + g 0 := by simpa using congr_fun h1 (u i)
      linarith
  obtain ⟨x,hx⟩ := hC.extremePoints_nonempty hne
  have hxC := extremePoints_subset hx
  have hxK := hE.isExtreme.extremePoints_subset_extremePoints hx
  have hdet : (table F (Function.update u i x)).det = (table F u).det := by
    rw [det_replace F u hu, ← hg, hxC.2, one_mul]
  refine ⟨x,hxK,?_,?_⟩
  · intro j
    by_cases h : j=i
    · subst j; simpa using hxC.1
    · simpa [Function.update_of_ne h] using hm.1 j
  · intro v hv
    rw [hdet]; exact hm.2 v hv

theorem pure_max_exists (hs : IsCompact K) (u₀ : I → E)
    (hu₀ : ∀ i, u₀ i ∈ K) (hn : (table F u₀).det ≠ 0) :
    ∃ u, GlobalMax F K u ∧ ∀ i, u i ∈ K.extremePoints ℝ := by
  classical
  have hnonzero (u : I → E) (hu : GlobalMax F K u) : (table F u).det ≠ 0 := by
    intro h
    have hh := hu.2 u₀ hu₀
    rw [h, abs_zero] at hh
    exact (abs_pos.mpr hn).not_ge hh
  have H (S : Finset I) : ∃ u, GlobalMax F K u ∧
      ∀ i ∈ S, u i ∈ K.extremePoints ℝ := by
    induction S using Finset.induction_on with
    | empty =>
        obtain ⟨u,hu⟩ := max_exists F K hs u₀ hu₀
        exact ⟨u,hu,by simp⟩
    | @insert i S hi ih =>
        obtain ⟨u,hu,hpure⟩ := ih
        obtain ⟨x,hx,hupdate⟩ := pure_replacement F K hs u (hnonzero u hu) hu i
        refine ⟨Function.update u i x,hupdate,?_⟩
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl|hj
        · simpa using hx
        · have hji : j ≠ i := by intro h; subst j; exact hi hj
          simpa [Function.update_of_ne hji] using hpure j hj
  obtain ⟨u,hu,hpure⟩ := H Finset.univ
  exact ⟨u,hu,fun i => hpure i (Finset.mem_univ i)⟩

/-- Actual pure-state equal exclusion theorem, in any affine normalized coordinate
embedding with a nonsingular simplex tuple. The latter is exactly the finite
coordinate witness of sufficient affine dimension. -/
theorem pure_equal_exclusion (hs : IsCompact K) (u₀ : I → E)
    (hu₀ : ∀ i, u₀ i ∈ K) (hn : (table F u₀).det ≠ 0)
    (normal : ∀ x ∈ K, ∑ i, F x i = 1) (hc : 2 ≤ Fintype.card I) :
    ∃ (u : I → E) (B : E →ᴬ[ℝ] (I → ℝ)),
      (∀ i, u i ∈ K.extremePoints ℝ) ∧
      (∀ i j, B (u i) j = if i=j then 1 else 0) ∧
      (∀ x ∈ K, (∀ i, |B x i| ≤ 1) ∧ ∑ i, B x i = 1) ∧
      (∀ x ∈ K, (∀ i, 0 ≤ (1-B x i)/(Fintype.card I-1 : ℝ) ∧
          (1-B x i)/(Fintype.card I-1 : ℝ) ≤ 1) ∧
          (∑ i, (1-B x i)/(Fintype.card I-1 : ℝ)) = 1) := by
  obtain ⟨u,hu,hpure⟩ := pure_max_exists F K hs u₀ hu₀ hn
  have hp : (table F u).det ≠ 0 := by
    intro h
    have hh := hu.2 u₀ hu₀
    rw [h,abs_zero] at hh
    exact (abs_pos.mpr hn).not_ge hh
  refine ⟨u,bary F u,hpure,bary_vertex F u hp,?_,?_⟩
  · intro x hx
    exact ⟨fun i => bary_bound F K u hp hu x hx i, bary_sum F K u hp hu.1 normal x hx⟩
  · intro x hx
    have hn' : (2 : ℝ) ≤ Fintype.card I := by exact_mod_cast hc
    have hd : (0 : ℝ) < Fintype.card I - 1 := by linarith
    have hnon (i : I) : 0 ≤ (1-bary F u x i)/(Fintype.card I-1 : ℝ) :=
      div_nonneg (sub_nonneg.mpr ((le_abs_self _).trans (bary_bound F K u hp hu x hx i))) hd.le
    have hsum : (∑ i, (1-bary F u x i)/(Fintype.card I-1 : ℝ)) = 1 := by
      rw [← Finset.sum_div, Finset.sum_sub_distrib, bary_sum F K u hp hu.1 normal x hx]
      simp [ne_of_gt hd]
    refine ⟨?_,hsum⟩
    intro i
    refine ⟨hnon i, ?_⟩
    have hi : (1-bary F u x i)/(Fintype.card I-1 : ℝ) ≤
        (∑ j, (1-bary F u x j)/(Fintype.card I-1 : ℝ)) :=
      Finset.single_le_sum (fun j _ => hnon j) (Finset.mem_univ i)
    rwa [hsum] at hi

/-- An actual affine-independent tuple in finite dimension supplies normalized
continuous affine coordinates with identity evaluation, without assuming a
preselected affine projection. -/
theorem normalized_coordinates_of_affineIndependent [FiniteDimensional ℝ E] [Nonempty I]
    (u : I → E) (hu : AffineIndependent ℝ u) :
    ∃ F : E →ᴬ[ℝ] (I → ℝ), (∀ x, ∑ i, F x i = 1) ∧
      ∀ i j, F (u i) j = if i=j then 1 else 0 := by
  classical
  let v : I → E × ℝ := fun i => (u i,1)
  have hv : LinearIndependent ℝ v := by
    apply Fintype.linearIndependent_iff.mpr
    intro w hw
    have hE := congr_arg Prod.fst hw
    have hR := congr_arg Prod.snd hw
    have hE' : (∑ i, w i • u i) = 0 := by
      simpa [v, Prod.fst_sum] using hE
    have hR' : (∑ i, w i) = 0 := by
      simpa [v, Prod.snd_sum] using hR
    exact fun i => hu.eq_zero_of_sum_eq_zero hR' hE' i (Finset.mem_univ i)
  let L : (I → ℝ) →ₗ[ℝ] E × ℝ := Fintype.linearCombination ℝ v
  obtain ⟨G,hG⟩ := L.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr (linearIndependent_iff_injective_fintypeLinearCombination.mp hv))
  have hGv (i : I) : G (v i) = Pi.single i 1 := by
    have hL : L (Pi.single i 1) = v i := by
      simp [L, Fintype.linearCombination_apply, Pi.single_apply]
    have h := LinearMap.congr_fun hG (Pi.single i 1)
    simpa [hL] using h
  let i₀ : I := Classical.choice inferInstance
  let e₀ : I → ℝ := Pi.single i₀ 1
  have he₀ : ∑ i, e₀ i = 1 := by simp [e₀]
  let R : (E × ℝ) →ₗ[ℝ] (I → ℝ) :=
    { toFun := fun z => G z + (z.2 - ∑ i, G z i) • e₀
      map_add' := by
        intro z w
        ext i
        simp only [map_add, Pi.add_apply, Prod.snd_add, Finset.sum_add_distrib, Pi.smul_apply,
          smul_eq_mul]
        ring
      map_smul' := by
        intro a z
        ext i
        simp only [RingHom.id_apply, map_smul, Pi.add_apply, Prod.smul_snd, Pi.smul_apply,
          smul_eq_mul, ← Finset.mul_sum]
        ring }
  have hR (z : E × ℝ) : (∑ i, R z i) = z.2 := by
    change (∑ i, (G z i + (z.2 - (∑ j, G z j)) * e₀ i)) = z.2
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, he₀]
    ring
  have hRv (i : I) : R (v i) = Pi.single i 1 := by
    change G (v i) + ((v i).2 - ∑ j, G (v i) j) • e₀ = Pi.single i 1
    rw [hGv]
    simp [v]
  let Q : E →L[ℝ] (I → ℝ) :=
    (R.comp (LinearMap.inl ℝ E ℝ)).toContinuousLinearMap
  let FF : E →ᴬ[ℝ] (I → ℝ) :=
    (ContinuousAffineMap.decompEquiv ℝ E (I → ℝ)).symm (R (0,1),Q)
  have hFF (x : E) : FF x = R (x,1) := by
    have h := R.map_add (x,0) (0,1)
    simpa [FF, Q, ContinuousAffineMap.decompEquiv_symm_apply, vadd_eq_add] using h.symm
  refine ⟨FF, fun x => by rw [hFF, hR], ?_⟩
  intro i j
  rw [hFF]
  change R (v i) j = _
  rw [hRv]
  by_cases h : i=j
  · subst j; simp
  · simp [Pi.single_apply, h, Ne.symm h]

/-- The pure-state equal-exclusion construction for any finite-dimensional
compact state set containing n affinely independent points. No normalized
coordinate system or maximizer is assumed. -/
theorem pure_equal_exclusion_of_affineIndependent [FiniteDimensional ℝ E] [Nonempty I]
    (hs : IsCompact K) (u₀ : I → E) (hu₀ : ∀ i, u₀ i ∈ K)
    (ha : AffineIndependent ℝ u₀) (hc : 2 ≤ Fintype.card I) :
    ∃ (u : I → E) (B : E →ᴬ[ℝ] (I → ℝ)),
      (∀ i, u i ∈ K.extremePoints ℝ) ∧
      (∀ i j, B (u i) j = if i=j then 1 else 0) ∧
      (∀ x ∈ K, (∀ i, |B x i| ≤ 1) ∧ ∑ i, B x i = 1) ∧
      (∀ x ∈ K, (∀ i, 0 ≤ (1-B x i)/(Fintype.card I-1 : ℝ) ∧
          (1-B x i)/(Fintype.card I-1 : ℝ) ≤ 1) ∧
          (∑ i, (1-B x i)/(Fintype.card I-1 : ℝ)) = 1) := by
  obtain ⟨F,hF,hI⟩ := normalized_coordinates_of_affineIndependent u₀ ha
  have hT : table F u₀ = 1 := by
    ext i j
    rw [Matrix.one_apply]
    exact hI i j
  exact pure_equal_exclusion F K hs u₀ hu₀
    (by rw [hT, Matrix.det_one]; norm_num) (fun x _ => hF x) hc

/-- The exact marginal exclusion table, from a continuous affine probability
measurement (one vector-valued affine map) on K. -/
def EqualExclusion (u : I → E) (M : E →ᴬ[ℝ] (I → ℝ)) : Prop :=
  (∀ i, u i ∈ K) ∧
  (∀ x ∈ K, (∀ i, 0 ≤ M x i ∧ M x i ≤ 1) ∧ ∑ i, M x i = 1) ∧
  ∀ i j, M (u i) j = if i=j then 0 else 1/(Fintype.card I-1 : ℝ)

/-- Exact operational iff in terms of the existence of an affine-independent
tuple; moreover the sufficient realization may use extreme points only. -/
theorem equal_exclusion_iff_affineIndependent [FiniteDimensional ℝ E] [Nonempty I]
    (hs : IsCompact K) (hc : 2 ≤ Fintype.card I) :
    ((∃ (u : I → E) (M : E →ᴬ[ℝ] (I → ℝ)), EqualExclusion K u M) ↔
      ∃ u₀ : I → E, (∀ i, u₀ i ∈ K) ∧ AffineIndependent ℝ u₀) ∧
    ((∃ u₀ : I → E, (∀ i, u₀ i ∈ K) ∧ AffineIndependent ℝ u₀) →
      ∃ (u : I → E) (M : E →ᴬ[ℝ] (I → ℝ)), EqualExclusion K u M ∧
        ∀ i, u i ∈ K.extremePoints ℝ) := by
  have hn' : (2 : ℝ) ≤ Fintype.card I := by exact_mod_cast hc
  have hd : (0 : ℝ) < Fintype.card I - 1 := by linarith
  have suff : (∃ u₀ : I → E, (∀ i, u₀ i ∈ K) ∧ AffineIndependent ℝ u₀) →
      ∃ (u : I → E) (M : E →ᴬ[ℝ] (I → ℝ)), EqualExclusion K u M ∧
        ∀ i, u i ∈ K.extremePoints ℝ := by
    rintro ⟨u₀,hu₀,ha⟩
    obtain ⟨u,B,hu,hB,_,hprob⟩ := pure_equal_exclusion_of_affineIndependent K hs u₀ hu₀ ha hc
    let M : E →ᴬ[ℝ] (I → ℝ) := (Fintype.card I-1 : ℝ)⁻¹ •
      (ContinuousAffineMap.const ℝ E (1 : I → ℝ) - B)
    have hM (x : E) (i : I) : M x i = (1-B x i)/(Fintype.card I-1 : ℝ) := by
      simp [M, ContinuousAffineMap.smul_apply, ContinuousAffineMap.sub_apply, div_eq_inv_mul]
    refine ⟨u,M,⟨fun i => extremePoints_subset (hu i),?_,?_⟩,hu⟩
    · intro x hx
      simpa only [hM] using hprob x hx
    · intro i j
      rw [hM,hB]
      by_cases h : i=j <;> simp [h]
  refine ⟨⟨?_,?_⟩,suff⟩
  · rintro ⟨u,M,hm⟩
    let B : E →ᴬ[ℝ] (I → ℝ) := ContinuousAffineMap.const ℝ E (1 : I → ℝ) -
      (Fintype.card I-1 : ℝ) • M
    have hB (i j : I) : B (u i) j = if i=j then 1 else 0 := by
      simp only [B, ContinuousAffineMap.sub_apply, ContinuousAffineMap.smul_apply,
        ContinuousAffineMap.coe_const, Function.const_apply, Pi.sub_apply, Pi.one_apply,
        Pi.smul_apply, smul_eq_mul, hm.2.2]
      by_cases h : i=j
      · simp [h]
      · simp [h, ne_of_gt hd]
    have hEq : (B.toAffineMap ∘ u) = fun i => Pi.single i (1 : ℝ) := by
      ext i j
      change B (u i) j = _
      rw [hB]
      by_cases h : i=j
      · subst j; simp
      · simp [Pi.single_apply, h, Ne.symm h]
    refine ⟨u,hm.1,AffineIndependent.of_comp B.toAffineMap ?_⟩
    rw [hEq]
    exact (Pi.linearIndependent_single_one I ℝ).affineIndependent
  · intro h
    obtain ⟨u,M,hm,_⟩ := suff h
    exact ⟨u,M,hm⟩

/-- The existence of n affinely independent states is exactly the numerical
affine-dimension condition, with dimension given by Mathlib's vectorSpan. -/
theorem affineIndependent_tuple_iff_dimension [FiniteDimensional ℝ E] [Nonempty I]
    (hne : K.Nonempty) :
    (∃ u : I → E, (∀ i, u i ∈ K) ∧ AffineIndependent ℝ u) ↔
      Fintype.card I ≤ Module.finrank ℝ (vectorSpan ℝ K) + 1 := by
  classical
  constructor
  · rintro ⟨u,hu,hi⟩
    have hsub : Set.range u ⊆ K := by rintro x ⟨i,rfl⟩; exact hu i
    have h := Submodule.finrank_mono (vectorSpan_mono ℝ hsub)
    rw [← hi.finrank_vectorSpan_add_one]
    exact Nat.add_le_add_right h 1
  · intro h
    obtain ⟨t,htK,hspan,hai⟩ := exists_affineIndependent ℝ E K
    letI : Finite t := finite_of_fin_dim_affineIndependent ℝ hai
    letI : Fintype t := Fintype.ofFinite t
    haveI : Nonempty t := by
      obtain ⟨x,hx⟩ := hne
      have hxt := mem_affineSpan ℝ hx
      rw [← hspan] at hxt
      by_contra! hn
      have he : t = ∅ := by
        apply Set.eq_empty_iff_forall_notMem.mpr
        intro y hy
        exact hn.false ⟨y,hy⟩
      simp [he, AffineSubspace.notMem_bot] at hxt
    have hdir : vectorSpan ℝ t = vectorSpan ℝ K := by
      simpa only [direction_affineSpan] using congr_arg AffineSubspace.direction hspan
    have hcard := hai.finrank_vectorSpan_add_one
    rw [Subtype.range_coe, hdir] at hcard
    have hIt : Fintype.card I ≤ Fintype.card t := h.trans_eq hcard
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hIt
    exact ⟨fun i => (e i : E), fun i => htK (e i).2, hai.comp_embedding e⟩

/-- Full finite-dimensional unrestricted equal-exclusion theorem: exact
affine dimension iff, plus pure-state attainment. No choice of coordinates,
extremal tuple or exposed face is an assumption. -/
theorem equal_exclusion_iff_dimension [FiniteDimensional ℝ E] [Nonempty I]
    (hs : IsCompact K) (hne : K.Nonempty) (hc : 2 ≤ Fintype.card I) :
    ((∃ (u : I → E) (M : E →ᴬ[ℝ] (I → ℝ)), EqualExclusion K u M) ↔
      Fintype.card I ≤ Module.finrank ℝ (vectorSpan ℝ K) + 1) ∧
    (Fintype.card I ≤ Module.finrank ℝ (vectorSpan ℝ K) + 1 →
      ∃ (u : I → E) (M : E →ᴬ[ℝ] (I → ℝ)), EqualExclusion K u M ∧
        ∀ i, u i ∈ K.extremePoints ℝ) := by
  have h := equal_exclusion_iff_affineIndependent K hs hc
  have hdim := affineIndependent_tuple_iff_dimension (I := I) K hne
  exact ⟨h.1.trans hdim, fun hd => h.2 (hdim.mpr hd)⟩

#print axioms bary_expand
#print axioms det_replace
#print axioms pure_replacement
#print axioms pure_max_exists
#print axioms pure_equal_exclusion
#print axioms normalized_coordinates_of_affineIndependent
#print axioms pure_equal_exclusion_of_affineIndependent
#print axioms equal_exclusion_iff_affineIndependent
#print axioms affineIndependent_tuple_iff_dimension
#print axioms equal_exclusion_iff_dimension
end GPTSimplex
