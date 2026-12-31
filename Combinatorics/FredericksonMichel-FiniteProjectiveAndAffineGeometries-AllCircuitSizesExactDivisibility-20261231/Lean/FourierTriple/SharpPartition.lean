import SharpGlue
open scoped BigOperators
noncomputable section
namespace ProjectiveTiling
variable {F K : Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
theorem sharp_rank_projective_partition {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hd:(r+3)∣Nat.card (ProjectivePoint K F))
    (hr:r+2≤Module.finrank K F)
    (hbig : (Fintype.card F-1)^2 > Fintype.card F*(r+3)^2)
    (hr0 : 0 < ((Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2)/((r+3:ℕ):ℝ)-Real.sqrt (Fintype.card F))
    (hthreshold : Real.sqrt (Fintype.card F)*((Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2) <
      (((Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2)/((r+3:ℕ):ℝ)-Real.sqrt (Fintype.card F))^2) :
    hasProjectiveCircuitPartition K F (r+3) := by
  classical
  let S := scalarSubgroup K F
  let k := r+3
  have hk : 0<k := by omega
  obtain ⟨χ,c,hpow,hex,htriv,hbij⟩ := ProjectiveGlue.quotient_character S k hk hd
  let c' : Fin r→F := fun i => c i.succ.succ.succ
  have hc' : ∀ i,c' i≠0 := fun i => (c i.succ.succ.succ).ne_zero
  obtain ⟨b,x,y,z,hb,hx,hy,hz,hli,hzsum⟩ := ProjectiveGlue.sharp_rank_rainbow_circuit
    (K:=K) (p:=p) χ k hk hpow hex hr hbig hr0 hthreshold c' hc'
      (c 2:F) (c 1:F) (c 0:F) (c 2).ne_zero (c 1).ne_zero (c 0).ne_zero
  let d : Fin k→Fˣ := Fin.cons (Units.mk0 z hz.1) (Fin.cons (Units.mk0 y hy.1)
    (Fin.cons (Units.mk0 x hx.1) (fun i => Units.mk0 (b i) (hb i).1)))
  have hdval : ∀ i,χ (d i:F)=χ (c i:F) := by
    intro i
    refine Fin.cases ?_ (fun j=> ?_) i
    · simpa [d] using hz.2
    · refine Fin.cases ?_ (fun j=> ?_) j
      · simpa [d] using hy.2
      · refine Fin.cases ?_ (fun j=> ?_) j
        · simpa [d] using hx.2
        · simpa [d,c'] using (hb j).2
  let φ := MulChar.equivToUnitHom χ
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
    have hval : ∀ i,ψ (cQ i)=φ (c i) := by
      intro i
      change φ (d i)=φ (c i)
      apply Units.ext
      rw [MulChar.coe_equivToUnitHom,MulChar.coe_equivToUnitHom]
      exact hdval i
    constructor
    · intro i j he
      apply hbij.1
      apply Subtype.ext
      have he' := congrArg Subtype.val he
      change ψ (cQ i)=ψ (cQ j) at he'
      rwa [hval,hval] at he'
    · intro v
      have hv : v.val∈φ.range := hψsurj ▸ v.property
      obtain ⟨i,hi⟩ := hbij.2 ⟨v.val,hv⟩
      refine ⟨i,Subtype.ext ?_⟩
      change ψ (cQ i)=v.val
      rw [hval]
      exact congrArg Subtype.val hi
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
    change (me.symm j).val * cQ i=point (K:=K) (h*d i)
    rw [←hh]
    exact (map_mul (QuotientGroup.mk' S) h (d i)).symm
  · intro a
    change (∑ i,a i • ((h:F)*(d i:F)))=0 ↔ _
    rw [shifted_relation]
    have hsplit : (∑ i:Fin k,a i • (d i:F)) =
        a 0 • z+(∑ i:Fin (r+2),a i.succ • Fin.cons y (Fin.cons x b) i) := by
      rw [Fin.sum_univ_succ]
      congr 1
      apply Finset.sum_congr rfl
      intro i hi
      refine Fin.cases ?_ (fun j=>?_) i
      · rfl
      · refine Fin.cases ?_ (fun j=>?_) j <;> rfl
    rw [hsplit,hzsum,smul_neg,Finset.smul_sum]
    rw [add_comm,←sub_eq_add_neg,←Finset.sum_sub_distrib]
    simp_rw [←sub_smul]
    rw [Fintype.linearIndependent_iff] at hli
    constructor
    · intro hzero i l
      have H : ∀ i:Fin k,a i=a 0 := by
        intro i
        refine Fin.cases rfl (fun j=> ?_) i
        exact sub_eq_zero.mp (hli _ hzero j)
      exact (H i).trans (H l).symm
    · intro h
      have hh : ∀ i:Fin (r+2),a i.succ=a 0 := fun i=>h i.succ 0
      simp [hh]

#print axioms sharp_rank_projective_partition
end ProjectiveTiling
