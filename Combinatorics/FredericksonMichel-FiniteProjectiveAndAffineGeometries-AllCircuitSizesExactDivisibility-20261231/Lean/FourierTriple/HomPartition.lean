import CertificateCore
open ProjectiveTiling
open scoped BigOperators
noncomputable section
namespace CircuitCertificate
variable {K F T:Type*} [Field K] [Field F] [Algebra K F] [Fintype F] [CommGroup T]
theorem partition_of_hom_circuit (k:ℕ) (φ:Fˣ→*T) (d:Fin k→Fˣ)
    (htriv:scalarSubgroup K F≤φ.ker)
    (hbij:Function.Bijective (φ.rangeRestrict ∘ d))
    (hrel:∀ a:Fin k→K, (∑ i,a i • (d i:F))=0 ↔ ∀ i l,a i=a l) :
    hasProjectiveCircuitPartition K F k := by
  classical
  let S := scalarSubgroup K F
  let ψ := QuotientGroup.lift S φ htriv
  have hψsurj : ψ.range=φ.range := by
    ext w
    constructor
    · rintro ⟨v,hv⟩
      obtain ⟨u,rfl⟩ := QuotientGroup.mk'_surjective S v
      exact ⟨u,hv⟩
    · rintro ⟨u,hu⟩
      exact ⟨QuotientGroup.mk' S u,hu⟩
  let cQ : Fin k → ProjectivePoint K F := fun i=>point (K:=K) (d i)
  have hbQ : Function.Bijective (ψ.rangeRestrict ∘ cQ) := by
    constructor
    · intro i j he
      apply hbij.1
      apply Subtype.ext
      have he' := congrArg (fun z : ψ.range => z.val) he
      exact he'
    · intro v
      have hv : v.val∈φ.range := hψsurj ▸ v.property
      obtain ⟨i,hi⟩ := hbij.2 ⟨v.val,hv⟩
      exact ⟨i,Subtype.ext (congrArg (fun z : φ.range => z.val) hi)⟩
  let e := Rainbow.transversalTiling ψ.rangeRestrict cQ hbQ
  letI : Fintype ψ.rangeRestrict.ker := Fintype.ofFinite _
  let me := Fintype.equivFin ψ.rangeRestrict.ker
  let E := (Equiv.prodCongr me.symm (Equiv.refl (Fin k))).trans e
  refine ⟨Fintype.card ψ.rangeRestrict.ker,E,?_⟩
  intro j
  obtain ⟨h,hh⟩ := QuotientGroup.mk'_surjective S (me.symm j).val
  let v : Fin k→Fˣ := fun i => h*d i
  refine ⟨v,?_,?_⟩
  · intro i
    change (me.symm j).val*cQ i=point (K:=K) (h*d i)
    rw [←hh]
    exact (map_mul (QuotientGroup.mk' S) h (d i)).symm
  · intro a
    change (∑ i,a i • ((h:F)*(d i:F)))=0 ↔ _
    rw [shifted_relation]
    exact hrel a
#print axioms partition_of_hom_circuit
end CircuitCertificate
