import TransferCore
open ProjectiveTiling
open scoped BigOperators
noncomputable section
namespace CircuitCertificate
variable {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
theorem partition_of_power_labels (k m:ℕ) (hm:0<m) (hcard:m*k=Fintype.card F-1)
    (hs:(Fintype.card K-1)∣m)
    (d:Fin k→Fˣ)
    (hinj:Function.Injective (fun i => (d i:F)^m))
    (hrel:∀ a:Fin k→K,(∑ i,a i • (d i:F))=0↔∀ i l,a i=a l) :
    hasProjectiveCircuitPartition K F k := by
  classical
  let φ : Fˣ→*Fˣ := powMonoidHom m
  have htriv : scalarSubgroup K F≤φ.ker := by
    rintro x ⟨a,rfl⟩
    change (Units.map (algebraMap K F).toMonoidHom a)^m=1
    obtain ⟨b,hb⟩ := hs
    rw [hb,pow_mul,←map_pow]
    have ha:a^(Fintype.card K-1)=1 := by
      apply Units.ext
      simpa using FiniteField.pow_card_sub_one_eq_one (a:K) a.ne_zero
    rw [ha,map_one,one_pow]
  letI : Fintype φ.range := Fintype.ofFinite _
  have hφcard : Fintype.card φ.range=k := by
    rw [←Nat.card_eq_fintype_card]
    change Nat.card (powMonoidHom m : Fˣ→*Fˣ).range=k
    rw [IsCyclic.card_powMonoidHom_range,Nat.card_eq_fintype_card,Fintype.card_units,←hcard,
      Nat.gcd_eq_right (dvd_mul_right m k),Nat.mul_div_cancel_left _ hm]
  have hbij : Function.Bijective (φ.rangeRestrict ∘ d) := by
    apply (Fintype.bijective_iff_injective_and_card _).mpr
    refine ⟨?_,by rw [Fintype.card_fin,hφcard]⟩
    intro i j hij
    apply hinj
    have hh := congrArg (fun z : φ.range => ((z.val:Fˣ):F)) hij
    exact hh
  exact partition_of_hom_circuit k φ d htriv hbij hrel
#print axioms partition_of_power_labels
end CircuitCertificate
