import RadicalGroup
namespace Orthotope
open scoped BigOperators
variable {J : Type*} [Fintype J]

noncomputable def orderClass (D : ℕ) : PositiveRat →* RadicalQuotient D :=
  QuotientGroup.mk' (powerSubgroup D)

noncomputable def generatedRadicals (D : ℕ) (S : Set PositiveRat) : Subgroup (RadicalQuotient D) :=
  Subgroup.closure (orderClass D '' S)

theorem radical_image (D : ℕ) (hD : 0<D) (S : Set PositiveRat) :
    (generatedRadicals D S).map (radicalInject D hD)=Subgroup.closure (lineClass '' (rootUnit D '' S)) := by
  rw [generatedRadicals,MonoidHom.map_closure,Set.image_image,Set.image_image]
  congr 1

-- For each order q the coordinate representation of every side is scaled by
-- q^(-1/D), and the generalized signed volume identity holds for every
-- rational linear functional (coordinates z).
theorem orthotope_radical_necessity (D : ℕ) (hD : 0<D) (L : (J→ℚ)→ₗ[ℚ] ℝ)
    (M : Multiset (J→ℚ)) (hcard : M.card=D) (hL : ∀ v∈M,L v≠0)
    (S : Set PositiveRat)
    (H : ∀ a∈S,∃ f : (J→ℚ)→(J→ℚ),
      (∀ v∈M,L (f v)=((rootUnit D a)⁻¹:ℝˣ)*L v) ∧
      ∀ z : J→ℚ,(M.map (fun v=>∑ j,v j*z j)).prod =
        ratVal a*((M.map f).map (fun v=>∑ j,v j*z j)).prod) :
    Finite (generatedRadicals D S) ∧ Nat.card (generatedRadicals D S) ∣ D := by
  classical
  let N:=M.map (vectorLine L)
  have hc : N.card=D := by rw [Multiset.card_map,hcard]
  have hn : N≠0 := by intro he; rw [he,Multiset.card_zero] at hc; omega
  have hi : Invariant (Subgroup.closure (lineClass '' (rootUnit D '' S))) N := by
    apply generator_closure_invariant
    intro r hr
    obtain ⟨u,⟨a,ha,rfl⟩,rfl⟩:=hr
    obtain ⟨f,hf,hvol⟩:=H a ha
    have hmap:=multiset_scaled_line_invariant L M hL ((rootUnit D a)⁻¹) f hf (ratVal a)
      (ratVal_pos a).ne' hvol
    have he:=count_invariant_of_map_eq N (lineClass ((rootUnit D a)⁻¹)) hmap
    intro x
    have hh:=he (lineClass (rootUnit D a)*x)
    rw [map_inv,inv_mul_cancel_left] at hh
    exact hh.symm
  have hdiv:=invariant_group_dvd (Subgroup.closure (lineClass '' (rootUnit D '' S))) N hn hi
  rw [←radical_image D hD S,hc] at hdiv
  have e:generatedRadicals D S ≃* (generatedRadicals D S).map (radicalInject D hD) :=
    Subgroup.equivMapOfInjective _ _ (radicalInject_injective D hD)
  letI : Finite ((generatedRadicals D S).map (radicalInject D hD)):=hdiv.1
  have hfinite:=Finite.of_injective e e.injective
  refine ⟨hfinite,?_⟩
  rw [Nat.card_congr e.toEquiv]
  exact hdiv.2

end Orthotope
#print axioms Orthotope.orderClass
#print axioms Orthotope.generatedRadicals
#print axioms Orthotope.radical_image
#print axioms Orthotope.orthotope_radical_necessity
