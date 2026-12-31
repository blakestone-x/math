import JacobiBranch
namespace JacobiProjective
open scoped BigOperators
noncomputable section
variable {K F : Type*} [Field K] [Field F] [Algebra K F] [Fintype F] [Fintype K]
open ProjectiveTiling GaussBounds ProjectiveGlue Rainbow

omit [Fintype K] in
/-- A rainbow set of actual field representatives with exactly constant coefficient relations supplies a projective partition by its character kernel. -/
theorem partition_of_character_circuit (k:ℕ) (χ:MulChar F ℂ) (c d:Fin k→Fˣ)
    (htriv: scalarSubgroup K F ≤ (MulChar.equivToUnitHom χ).ker)
    (hbij:Function.Bijective (fun i => (MulChar.equivToUnitHom χ).rangeRestrict (c i)))
    (hdval:∀ i,χ (d i:F)=χ (c i:F))
    (hrel:∀ a:Fin k→K, (∑ i,a i • (d i:F))=0 ↔ ∀ i l,a i=a l) :
    hasProjectiveCircuitPartition K F k := by
  classical
  let S := scalarSubgroup K F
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
  let v : Fin k→Fˣ := fun i=>h*d i
  refine ⟨v,?_,?_⟩
  · intro i
    change (me.symm j).val*cQ i=point (K:=K) (h*d i)
    rw [←hh]
    exact (map_mul (QuotientGroup.mk' S) h (d i)).symm
  · intro a
    change (∑ i,a i • ((h:F)*(d i:F)))=0 ↔ _
    rw [shifted_relation]
    exact hrel a
#print axioms partition_of_character_circuit

theorem jacobi_projective_partition {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hd:(r+3)∣Nat.card (ProjectivePoint K F))
    (hr:r+2≤Module.finrank K F)
    (hbig : (Fintype.card F-1)^2 > Fintype.card F*(r+3)^2)
    (hthreshold :
      (Fintype.card F:ℝ)-2-((r+3:ℕ):ℝ)^2*(Fintype.card K:ℝ)^(r+1) >
        ((r+3:ℕ):ℝ)^2*Real.sqrt (Fintype.card F) ∨
      (Fintype.card F:ℝ)-2-((r+3:ℕ):ℝ)*(Fintype.card K:ℝ)^(r+1) >
        2*((r+3:ℕ):ℝ)^2*Real.sqrt (Fintype.card F)) :
    hasProjectiveCircuitPartition K F (r+3) := by
  classical
  let S := scalarSubgroup K F
  let k := r+3
  have hk:0<k := by omega
  obtain ⟨χ,c,hpow,hex,htriv,hbij⟩ := quotient_character S k hk hd
  let H := characterKernel χ
  letI : Fintype H := Fintype.ofFinite _
  have hcard : Fintype.card H*k=Fintype.card F-1 := by
    rw [←Nat.card_eq_fintype_card]
    exact characterKernel_card χ k hk hpow hex
  have hHbig : Fintype.card F < Fintype.card H ^ 2 := by
    change (Fintype.card F-1)^2 > Fintype.card F*k^2 at hbig
    rw [←hcard,mul_pow] at hbig
    nlinarith [pow_pos hk 2]
  have hHone : (1:F)∈H := ⟨one_ne_zero,χ.map_one⟩
  have hHmul : ∀ a∈H,∀ b∈H,a*b∈H := by
    rintro a ⟨ha,ha'⟩ b ⟨hb,hb'⟩
    exact ⟨mul_ne_zero ha hb,by rw [map_mul,ha',hb',mul_one]⟩
  let c' : Fin (r+1)→F := fun i=>c i.succ.succ
  have hc' : ∀ i,c' i≠0 := fun i => (c i.succ.succ).ne_zero
  obtain ⟨b,hb,hbc⟩ := Rainbow.coset_rainbow (K:=K) H hHone hHmul hHbig (r+1) c' hc' (by omega)
  have hbc' : ∀ i,b i≠0 ∧ χ (b i)=χ (c' i) := by
    intro i
    obtain ⟨v,⟨hv,hv'⟩,he⟩ := hbc i
    rw [he]
    exact ⟨mul_ne_zero (hc' i) hv,by rw [map_mul,hv',mul_one]⟩
  let W := Submodule.span K (Set.range b)
  let Wp := W.restrictScalars (ZMod p)
  letI : Module.Finite (ZMod p) (F ⧸ Wp) := Module.Finite.of_finite
  let eQ := (Module.finBasis (ZMod p) (F ⧸ Wp)).equivFun
  let π := (eQ.toLinearMap.comp Wp.mkQ).toAddMonoidHom
  have hπsurj : Function.Surjective π := eQ.surjective.comp Wp.mkQ_surjective
  have hπker : ∀ x:F,π x=0 ↔ x∈W := by
    intro x
    change eQ (Wp.mkQ x)=0 ↔ x∈Wp
    rw [←eQ.map_zero,eQ.injective.eq_iff,← LinearMap.mem_ker,Wp.ker_mkQ]
  have hcardW : Fintype.card π.ker = (Fintype.card K)^(r+1) := by
    let e : π.ker ≃ W :=
      {toFun:=fun x=>⟨x,(hπker x).mp x.property⟩
       invFun:=fun x=>⟨x,(hπker x).mpr x.property⟩
       left_inv:=fun x=>Subtype.ext rfl
       right_inv:=fun x=>Subtype.ext rfl}
    rw [Fintype.card_congr e,Module.card_eq_pow_finrank (K:=K) (V:=W),finrank_span_eq_card hb,Fintype.card_fin]
  let s : F := -(∑ i,b i)
  have hs:s≠0 := by
    intro h
    have hh : ∑ i,(1:K) • b i=0 := by simpa [s] using h
    have h1 := Fintype.linearIndependent_iff.mp hb _ hh (0:Fin (r+1))
    exact one_ne_zero h1
  have ht : (Fintype.card F:ℝ)-2-(k:ℝ)^2*Fintype.card π.ker >
      (k:ℝ)^2*Real.sqrt (Fintype.card F) ∨
      (Fintype.card F:ℝ)-2-(k:ℝ)*Fintype.card π.ker >
      2*(k:ℝ)^2*Real.sqrt (Fintype.card F) := by
    rw [hcardW,Nat.cast_pow]
    exact hthreshold
  obtain ⟨y,hy,hyc,hz,hzc,hout⟩ := jacobi_pair_completion (FourierTriple.primeDual p _)
    χ k hk hpow hex (c 1:F) (c 0:F) s (c 1).ne_zero (c 0).ne_zero hs π hπsurj ht
  let z := s-y
  have hli : LinearIndependent K (Fin.cons y b) := hb.finCons (mt (hπker y).mpr hout)
  let d : Fin k→Fˣ := Fin.cons (Units.mk0 z hz) (Fin.cons (Units.mk0 y hy)
    (fun i=>Units.mk0 (b i) (hbc' i).1))
  have hdval : ∀ i,χ (d i:F)=χ (c i:F) := by
    intro i
    refine Fin.cases ?_ (fun j=>?_) i
    · simpa [d,z] using hzc
    · refine Fin.cases ?_ (fun j=>?_) j
      · simpa [d] using hyc
      · simpa [d,c'] using (hbc' j).2
  apply partition_of_character_circuit k χ c d htriv hbij hdval
  intro a
  have hzsum : z=-(∑ i:Fin (r+2),Fin.cons y b i) := by
    rw [Fin.sum_univ_succ]
    simp only [Fin.cons_zero,Fin.cons_succ]
    dsimp [z,s]
    abel
  have hsplit : (∑ i:Fin k,a i • (d i:F)) =
      a 0 • z+(∑ i:Fin (r+2),a i.succ • Fin.cons y b i) := by
    rw [Fin.sum_univ_succ]
    congr 1
    apply Finset.sum_congr rfl
    intro i hi
    refine Fin.cases ?_ (fun j=>?_) i <;> rfl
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
#print axioms jacobi_projective_partition
theorem jacobi_projective_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hthreshold :
      (Fintype.card F:ℝ)-2-((r+3:ℕ):ℝ)^2*(Fintype.card K:ℝ)^(r+1) >
        ((r+3:ℕ):ℝ)^2*Real.sqrt (Fintype.card F) ∨
      (Fintype.card F:ℝ)-2-((r+3:ℕ):ℝ)*(Fintype.card K:ℝ)^(r+1) >
        2*((r+3:ℕ):ℝ)^2*Real.sqrt (Fintype.card F)) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) ∧ r+2≤Module.finrank K F := by
  rw [←point_card (K:=K) (F:=F)]
  refine ⟨partition_necessary,?_⟩
  intro h
  have hQ : (2:ℝ)≤Fintype.card F := by exact_mod_cast (Fintype.one_lt_card (α:=F))
  have hk : (3:ℝ)≤((r+3:ℕ):ℝ) := by exact_mod_cast (show 3≤r+3 by omega)
  have hQsqrt : 0≤Real.sqrt (Fintype.card F) := Real.sqrt_nonneg _
  have hprod : (Fintype.card F:ℝ)-2 > ((r+3:ℕ):ℝ)^2*Real.sqrt (Fintype.card F) := by
    rcases hthreshold with h1|h2
    · nlinarith [show 0≤((r+3:ℕ):ℝ)^2*(Fintype.card K:ℝ)^(r+1) by positivity]
    · nlinarith [show 0≤((r+3:ℕ):ℝ)*(Fintype.card K:ℝ)^(r+1) by positivity,
        show 0≤((r+3:ℕ):ℝ)^2*Real.sqrt (Fintype.card F) by positivity]
  have hcmp : ((r+3:ℕ):ℝ)*Real.sqrt (Fintype.card F)<(Fintype.card F:ℝ)-1 := by
    have h0 : ((r+3:ℕ):ℝ)≤((r+3:ℕ):ℝ)^2 := by nlinarith
    linarith [mul_le_mul_of_nonneg_right h0 hQsqrt]
  have hsq : ((Fintype.card F:ℝ)-1)^2>(Fintype.card F:ℝ)*((r+3:ℕ):ℝ)^2 := by
    rw [show (Fintype.card F:ℝ)*((r+3:ℕ):ℝ)^2 = (((r+3:ℕ):ℝ)*Real.sqrt (Fintype.card F))^2 by
      rw [mul_pow,Real.sq_sqrt (by positivity)]; ring]
    nlinarith [mul_pos (sub_pos.mpr hcmp) (show 0<(Fintype.card F:ℝ)-1+((r+3:ℕ):ℝ)*Real.sqrt (Fintype.card F) by
      have hmul : 0≤((r+3:ℕ):ℝ)*Real.sqrt (Fintype.card F) := by positivity
      linarith)]
  have hcast : (((Fintype.card F-1:ℕ):ℝ))=(Fintype.card F:ℝ)-1 := by
    have h1 : 1≤Fintype.card F := by have := Fintype.one_lt_card (α:=F); omega
    norm_num [Nat.cast_sub h1]
  rw [←hcast] at hsq
  exact jacobi_projective_partition (p:=p) h.1 h.2 (by exact_mod_cast hsq) hthreshold
#print axioms jacobi_projective_iff
end
end JacobiProjective
