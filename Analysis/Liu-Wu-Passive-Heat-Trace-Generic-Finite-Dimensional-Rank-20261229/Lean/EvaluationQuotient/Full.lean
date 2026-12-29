import Mathlib.Tactic
import Mathlib.LinearAlgebra.Dimension.Finrank
open Set
namespace EvaluationQuotient
variable {A V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
theorem finite_forbidden (E : A → V) (hE : LinearIndependent ℝ E)
    (U : Submodule ℝ V) [Module.Finite ℝ U] :
    {p | E p ∈ U}.Finite := by
  let v : {p // E p ∈ U} → U := fun p => ⟨E p.val,p.property⟩
  have h : LinearIndependent ℝ v :=
    LinearIndependent.of_comp U.subtype (hE.comp Subtype.val Subtype.val_injective)
  letI : Finite ↑{p | E p ∈ U} := h.finite
  exact Set.toFinite _
theorem forbidden_card (E : A → V) (hE : LinearIndependent ℝ E)
    (U : Submodule ℝ V) [Module.Finite ℝ U] (S : Finset A)
    (hS : ∀ p∈S, E p∈U) :
    S.card ≤ Module.finrank ℝ U := by
  let v : S → U := fun p => ⟨E p.val,hS p.val p.property⟩
  have h : LinearIndependent ℝ v :=
    LinearIndependent.of_comp U.subtype (hE.comp Subtype.val Subtype.val_injective)
  simpa using h.fintype_card_le_finrank
theorem joint_choice {n m : ℕ} (E : A → V) (hE : LinearIndependent ℝ E)
    (c : A → W) (u : Fin n → V) (hu : LinearIndependent ℝ u)
    (v : Fin m → W) (hv : LinearIndependent ℝ v)
    (hInf : {p | c p ∉ Submodule.span ℝ (range v)}.Infinite) :
    ∃ p, LinearIndependent ℝ (Fin.cons (E p) u) ∧ LinearIndependent ℝ (Fin.cons (c p) v) := by
  let U := Submodule.span ℝ (range u)
  letI : Module.Finite ℝ U := Module.Finite.span_of_finite ℝ (finite_range u)
  have h := (hInf.diff (finite_forbidden E hE U)).nonempty
  obtain ⟨p,hp⟩ := h
  exact ⟨p, hu.finCons hp.2, hv.finCons hp.1⟩
theorem select_evaluations {P N : ℕ} (E : A → V) (hE : LinearIndependent ℝ E)
    (c : A → W) (F : Fin P → V) (hF : LinearIndependent ℝ F)
    (hInf : ∀ (m : ℕ) (v : Fin m → W), m<N → LinearIndependent ℝ v →
        {p | c p ∉ Submodule.span ℝ (range v)}.Infinite) :
    ∀ m≤N, ∃ f : Fin m → A, LinearIndependent ℝ (c ∘ f) ∧
      LinearIndependent ℝ (Fin.append (E ∘ f) F) := by
  intro m
  induction m with
  | zero =>
      intro _
      refine ⟨Fin.elim0,linearIndependent_empty_type,?_⟩
      have he : Fin.append (E ∘ Fin.elim0) F = F ∘ Fin.cast (Nat.zero_add P) := by
        funext i
        refine Fin.addCases (fun j => Fin.elim0 j) (fun j => ?_) i
        rw [Fin.append,Fin.addCases_right]
        congr 1
        ext
        simp
      rw [he]
      exact hF.comp _ (Fin.cast_injective _)
  | succ m ih =>
      intro hm
      obtain ⟨f,hf,hEf⟩ := ih (by omega)
      obtain ⟨p,hp,hc⟩ := joint_choice E hE c (Fin.append (E ∘ f) F) hEf (c ∘ f) hf
        (hInf m (c ∘ f) (by omega) hf)
      refine ⟨Fin.cons p f,?_,?_⟩
      · convert hc using 1
        funext i
        cases i using Fin.cases <;> rfl
      · have he : E ∘ Fin.cons p f=Fin.cons (E p) (E ∘ f) := by
          funext i
          cases i using Fin.cases <;> rfl
        rw [he,Fin.append_cons]
        exact hp.comp _ (Fin.cast_injective _)
end EvaluationQuotient
#print axioms EvaluationQuotient.finite_forbidden
#print axioms EvaluationQuotient.forbidden_card
#print axioms EvaluationQuotient.joint_choice
#print axioms EvaluationQuotient.select_evaluations
