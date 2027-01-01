import BPS.HessIndex
open scoped BigOperators
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def uvwLinearEquiv : Directions ι ≃ₗ[ℝ] Directions ι :=
  { toFun := fun p=>fromUVW p.1 p.2.1 p.2.2
    invFun := toUVW
    left_inv := fun p=>by rcases p with ⟨u,v,w⟩; exact UVW_inverse_left u v w
    right_inv := UVW_inverse_right
    map_add' := by
      intro p r
      rcases p with ⟨a,b,c⟩
      rcases r with ⟨d,e,f⟩
      apply Prod.ext
      · funext i; simp [fromUVW,Pi.add_apply]; ring
      · apply Prod.ext <;> funext i <;> simp [fromUVW,Pi.add_apply] <;> ring
    map_smul' := by
      intro r p
      rcases p with ⟨a,b,c⟩
      apply Prod.ext
      · funext i; simp [fromUVW,Pi.smul_apply]; ring
      · apply Prod.ext <;> funext i <;> simp [fromUVW,Pi.smul_apply] <;> ring }

noncomputable def originalQ (t : ℝ) (s : ι→ℝ) (p : Directions ι) := directionalHessian t s p.1 p.2.1 p.2.2

omit [DecidableEq ι] in
theorem originalQ_transform (t : ℝ) (s : ι→ℝ) (p : Directions ι) :
    originalQ t s (uvwLinearEquiv p)=hessQ t s p := rfl

omit [DecidableEq ι] in
theorem originalQ_inverse_transform (t : ℝ) (s : ι→ℝ) (p : Directions ι) :
    originalQ t s p=hessQ t s (uvwLinearEquiv.symm p) := by rw [←originalQ_transform,LinearEquiv.apply_symm_apply]

def OriginalNegativeDefiniteOn (t : ℝ) (s : ι→ℝ) (W : Submodule ℝ (Directions ι)) : Prop :=
  ∀p∈W,p≠0 → originalQ t s p<0

theorem exact_original_Morse_index {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) :
    (∀ W : Submodule ℝ (Directions ι),OriginalNegativeDefiniteOn t s W →
         Module.finrank ℝ W≤Nat.card (inactive s)) ∧
    (∃ W : Submodule ℝ (Directions ι),OriginalNegativeDefiniteOn t s W ∧
         Module.finrank ℝ W=Nat.card (inactive s)) := by
  classical
  constructor
  · intro W hn
    let W' := W.map uvwLinearEquiv.symm.toLinearMap
    have hW' : NegativeDefiniteOn t s W' := by
      intro p hp hne
      obtain ⟨v,hv,rfl⟩ := hp
      have hvne : v≠0 := by intro H; apply hne; rw [H]; simp
      change hessQ t s (uvwLinearEquiv.symm v)<0
      rw [←originalQ_inverse_transform]
      exact hn v hv hvne
    have hdim := (uvwLinearEquiv.symm.submoduleMap W).finrank_eq
    exact hdim.le.trans (index_upper_bound ht ht2 s hs W' hW')
  · obtain ⟨W,hW,hcard⟩ := index_attained ht ht2 s hs
    let W' := W.map uvwLinearEquiv.toLinearMap
    refine ⟨W',?_,?_⟩
    · intro p hp hn
      obtain ⟨v,hv,rfl⟩ := hp
      have hvne : v≠0 := by intro H; apply hn; rw [H]; simp
      change originalQ t s (uvwLinearEquiv v)<0
      rw [originalQ_transform]
      exact hW v hv hvne
    · exact (uvwLinearEquiv.submoduleMap W).finrank_eq.symm.trans hcard

theorem nondegenerate_original_Hessian {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (p : Directions ι)
    (hrad : ∀v,originalQ t s (p+v)=originalQ t s p+originalQ t s v) :
    p=0 := by
  let u := uvwLinearEquiv.symm p
  have hu : uvwLinearEquiv u=p := LinearEquiv.apply_symm_apply _ _
  have h : ∀v,hessQ t s (u+v)=hessQ t s u+hessQ t s v := by
    intro v
    have H := hrad (uvwLinearEquiv v)
    rw [←hu,←map_add,originalQ_transform,originalQ_transform,originalQ_transform] at H
    exact H
  have H := nondegenerate_directional_Hessian ht ht2 s hs u h
  rw [←hu,H,map_zero]

end BPS

#print axioms BPS.originalQ_transform
#print axioms BPS.originalQ_inverse_transform
#print axioms BPS.exact_original_Morse_index
#print axioms BPS.nondegenerate_original_Hessian
