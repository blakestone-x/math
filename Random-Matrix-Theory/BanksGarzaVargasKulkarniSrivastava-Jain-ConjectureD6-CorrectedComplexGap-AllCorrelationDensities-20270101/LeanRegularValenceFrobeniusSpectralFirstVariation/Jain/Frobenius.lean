import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic
open scoped BigOperators ComplexConjugate
open InnerProductSpace Submodule Module
namespace Jain
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
local notation "⟪" x "," y "⟫" => inner ℂ x y

-- Finite Riesz representation, constructed directly in an orthonormal basis.
theorem finite_riesz {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι ℂ E)
    (T : E→ₗ[ℂ] E) (y : E) :
    ∃ u : E, ∀ x : E, ⟪u,x⟫=⟪y,T x⟫ := by
  classical
  let u : E := ∑ j, (star (⟪y,T (b j)⟫)) • b j
  have hu (i : ι) : ⟪u,b i⟫=⟪y,T (b i)⟫ := by
    unfold u
    simp [sum_inner, inner_smul_left, orthonormal_iff_ite.mp b.orthonormal]
  refine ⟨u,?_⟩
  intro x
  have h : (innerSL ℂ u).toLinearMap = (innerSL ℂ y).toLinearMap.comp T := by
    apply b.toBasis.ext
    intro i
    exact hu i
  exact congrArg (fun f : E→ₗ[ℂ] ℂ => f x) h

theorem hilbert_schmidt_basis {ι κ : Type*} [Fintype ι] [Fintype κ]
    (b : OrthonormalBasis ι ℂ E) (c : OrthonormalBasis κ ℂ E) (T : E→ₗ[ℂ] E) :
    (∑ i,‖T (b i)‖^2)=∑ j,‖T (c j)‖^2 := by
  classical
  calc
    _ = ∑ i,∑ j,‖⟪c j,T (b i)⟫‖^2 := by
      apply Finset.sum_congr rfl; intro i _; exact (c.sum_sq_norm_inner_right _).symm
    _ = ∑ j,∑ i,‖⟪c j,T (b i)⟫‖^2 := Finset.sum_comm
    _ = ∑ j,∑ i,‖⟪c j,T (c i)⟫‖^2 := by
      apply Finset.sum_congr rfl; intro j _
      obtain ⟨u,hu⟩ := finite_riesz b T (c j)
      simp only [←hu]
      rw [b.sum_sq_norm_inner_left,c.sum_sq_norm_inner_left]
    _ = ∑ i,∑ j,‖⟪c j,T (c i)⟫‖^2 := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl; intro i _; exact c.sum_sq_norm_inner_right _

-- The eigenbasis flag gives a triangular map under Gram–Schmidt.
theorem gs_flag {n : ℕ} (b : Basis (Fin n) ℂ E) (T : E→ₗ[ℂ] E)
    (ev : Fin n→ℂ) (hT : ∀ i,T (b i)=ev i • b i) (i : Fin n)
    {x : E} (hx : x ∈ span ℂ (b '' Set.Iic i)) :
    T x-ev i • x ∈ span ℂ (b '' Set.Iio i) := by
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
  · intro v hv
    obtain ⟨j,hj,rfl⟩ := hv
    have hji : j ≤ i := hj
    rw [hT]
    rcases hji.lt_or_eq with hlt|he
    · rw [←sub_smul]
      exact Submodule.smul_mem _ _ (subset_span ⟨j,hlt,rfl⟩)
    · subst j; simp
  · simp
  · intro x y _ _ hx hy
    rw [map_add,smul_add,add_sub_add_comm]
    exact Submodule.add_mem _ hx hy
  · intro a x _ hx
    rw [map_smul,smul_comm (ev i) a x,←smul_sub]
    exact Submodule.smul_mem _ _ hx

theorem gs_orthogonal_flag {n : ℕ} (b : Basis (Fin n) ℂ E) (i : Fin n)
    {x : E} (hx : x ∈ span ℂ (b '' Set.Iio i)) :
    ⟪gramSchmidt ℂ b i,x⟫=0 := by
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
  · intro v hv; obtain ⟨j,hj,rfl⟩ := hv
    exact gramSchmidt_inv_triangular ℂ b hj
  · simp
  · intro v w _ _ hv hw; simp [inner_add_right,hv,hw]
  · intro a v _ hv; simp [inner_smul_right,hv]

theorem eigenbasis_norm_bound {n : ℕ} [FiniteDimensional ℂ E]
    (b : Basis (Fin n) ℂ E) (T : E→ₗ[ℂ] E) (ev : Fin n→ℂ)
    (hT : ∀ i,T (b i)=ev i • b i) (c : OrthonormalBasis (Fin n) ℂ E) :
    (∑ i,‖ev i‖^2) ≤ ∑ i,‖T (c i)‖^2 := by
  classical
  let e := gramSchmidtOrthonormalBasis (Module.finrank_eq_card_basis b) b
  have he (i : Fin n) : e i=gramSchmidtNormed ℂ b i := by
    apply gramSchmidtOrthonormalBasis_apply
    exact norm_ne_zero_iff.mp (by rw [gramSchmidtNormed_unit_length i b.linearIndependent]; norm_num)
  have hd (i : Fin n) : ⟪e i,T (e i)⟫=ev i := by
    have hspan : e i∈span ℂ (b '' Set.Iic i) := by
      rw [he i,gramSchmidtNormed]
      exact Submodule.smul_mem _ _ (gramSchmidt_mem_span ℂ b le_rfl)
    have hflag := gs_flag b T ev hT i hspan
    have hz : ⟪e i,T (e i)-ev i • e i⟫=0 := by
      have H := gs_orthogonal_flag b i hflag
      calc
        _ = ⟪gramSchmidtNormed ℂ b i,T (e i)-ev i • e i⟫ := congrArg (fun x => ⟪x,T (e i)-ev i • e i⟫) (he i)
        _ = 0 := by rw [gramSchmidtNormed,inner_smul_left,H,mul_zero]
    rw [inner_sub_right,inner_smul_right,inner_self_eq_norm_sq_to_K,e.orthonormal.1 i] at hz
    simpa using sub_eq_zero.mp hz
  calc
    _  ≤  ∑ i,‖T (e i)‖^2 := by
      apply Finset.sum_le_sum
      intro i _
      have H := norm_inner_le_norm (𝕜:=ℂ) (e i) (T (e i))
      rw [hd i,e.orthonormal.1 i,one_mul] at H
      nlinarith [norm_nonneg (ev i),norm_nonneg (T (e i))]
    _ = _ := hilbert_schmidt_basis e c T
end Jain

#print axioms Jain.finite_riesz
#print axioms Jain.hilbert_schmidt_basis
#print axioms Jain.gs_flag
#print axioms Jain.gs_orthogonal_flag
#print axioms Jain.eigenbasis_norm_bound
