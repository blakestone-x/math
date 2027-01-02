import FWSatDimension

noncomputable section
open scoped Matrix

namespace FactorWidthSaturation
open Matrix
open scoped Matrix
open Module
variable {n J I : Type*} [Fintype n] [Fintype J] [Fintype I]

omit [Fintype n] in
theorem linearIndependent_complexify (f : I→n→ℝ) (h : LinearIndependent ℝ f) :
    LinearIndependent ℂ (fun i a=>(f i a:ℂ)) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro g hg i
  have hre : ∑ i, (g i).re • f i=0 := by
    funext a
    have hh := congrArg Complex.re (congrFun hg a)
    simpa [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Complex.re_sum,Complex.mul_re] using hh
  have him : ∑ i, (g i).im • f i=0 := by
    funext a
    have hh := congrArg Complex.im (congrFun hg a)
    simpa [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Complex.im_sum,Complex.mul_im] using hh
  apply Complex.ext
  · exact Fintype.linearIndependent_iff.mp h _ hre i
  · exact Fintype.linearIndependent_iff.mp h _ him i

theorem real_rank_le_complex_columns (Q : Matrix n J ℂ) (A : Matrix n n ℝ)
    (hQ : Q*Qᴴ=A.map Complex.ofReal) : A.rank≤Fintype.card J := by
  classical
  let E := LinearMap.range A.mulVecLin
  let b := Module.finBasis ℝ E
  let f : Fin (finrank ℝ E)→n→ℝ := fun i=>(b i).val
  have hli : LinearIndependent ℝ f := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg i
    have hh : ∑ i,g i • b i=0 := by
      apply Subtype.ext
      simpa [f] using hg
    exact Fintype.linearIndependent_iff.mp b.linearIndependent g hh i
  have hlic := linearIndependent_complexify f hli
  let E' := LinearMap.range Q.mulVecLin
  have hmem (i : Fin (finrank ℝ E)) : (fun a=>(f i a:ℂ)) ∈ E' := by
    obtain ⟨u,hu⟩ := (b i).property
    have h' : A*ᵥu=f i := hu
    have hc : (A.map Complex.ofReal)*ᵥ (fun a=>(u a:ℂ)) = (fun a=>(f i a:ℂ)) := by
      funext a
      have hh := congrArg Complex.ofReal (congrFun h' a)
      simpa [Matrix.mulVec,dotProduct,Complex.ofReal_sum,Complex.ofReal_mul] using hh
    rw [← hQ,← Matrix.mulVec_mulVec] at hc
    exact ⟨Qᴴ *ᵥ (fun a=>(u a:ℂ)),hc⟩
  let f' : Fin (finrank ℝ E)→E' := fun i=>⟨fun a=>(f i a:ℂ),hmem i⟩
  have h' : LinearIndependent ℂ f' := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg i
    have hh := congrArg Subtype.val hg
    apply Fintype.linearIndependent_iff.mp hlic g _ i
    simpa [f'] using hh
  have hcard := h'.fintype_card_le_finrank
  have hh : A.rank≤Q.rank := by simpa [E,E',Matrix.rank] using hcard
  exact hh.trans (Matrix.rank_le_card_width Q)

theorem saturation_dimension_bound (Q : Matrix n J ℂ) (A : Matrix n n ℝ) (k : ℕ)
    (hQ : Q*Qᴴ=A.map Complex.ofReal)
    (hw : ∀ l,FactorWidth.width (fun a=>Q a l)≤k)
    (minimal : ∀ r (R : Matrix n (Fin r) ℝ), R*Rᵀ=A →
      (∀ l,FactorWidth.width (fun a=>R a l)≤k) → 2*Fintype.card J≤r) :
    3*Fintype.card J≤A.rank*(A.rank+1)/2 := by
  classical
  let R := FactorWidth.realification Q
  have hR : R*Rᵀ=A := FactorWidth.realification_gram Q A hQ
  let E := Submodule.span ℝ (Set.range R.col)
  have hr : finrank ℝ E=A.rank := by
    rw [← Matrix.rank_eq_finrank_span_cols,← hR,Matrix.rank_self_mul_transpose]
  have hx (j : J) : (fun a=>(Q a j).re)∈E := by
    have h : R.col (j,false)∈E := Submodule.subset_span (Set.mem_range_self (j,false))
    exact h
  have hy (j : J) : (fun a=>(Q a j).im)∈E := by
    have h : R.col (j,true)∈E := Submodule.subset_span (Set.mem_range_self (j,true))
    exact h
  have hh := basis_coordinates E _ _ hx hy (saturation_independence Q A k hQ hw minimal)
  rw [hr] at hh
  omega

theorem saturation_rank_at_least_five (Q : Matrix n J ℂ) (A : Matrix n n ℝ) (k : ℕ)
    (hQ : Q*Qᴴ=A.map Complex.ofReal)
    (hw : ∀ l,FactorWidth.width (fun a=>Q a l)≤k)
    (minimal : ∀ r (R : Matrix n (Fin r) ℝ), R*Rᵀ=A →
      (∀ l,FactorWidth.width (fun a=>R a l)≤k) → 2*Fintype.card J≤r)
    (hr : 0<A.rank) : 5≤A.rank := by
  have h1 := saturation_dimension_bound Q A k hQ hw minimal
  have h2 := real_rank_le_complex_columns Q A hQ
  by_contra! hn
  interval_cases h : A.rank <;> simp at h1 h2 hr <;> omega

end FactorWidthSaturation

#print axioms FactorWidthSaturation.linearIndependent_complexify
#print axioms FactorWidthSaturation.real_rank_le_complex_columns
#print axioms FactorWidthSaturation.saturation_dimension_bound
#print axioms FactorWidthSaturation.saturation_rank_at_least_five
