import SharpTriple
open Set
noncomputable section
namespace ProjectiveGlue
open scoped BigOperators
variable {F : Type*} [Field F] [Fintype F]
variable {K : Type*} [Field K] [Algebra K F] [FiniteDimensional K F]
theorem sharp_rank_rainbow_circuit {p r:ℕ} [Fact p.Prime]
    [Fintype K] [Module (ZMod p) K] [Module (ZMod p) F]
    [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
    (χ : MulChar F ℂ) (k:ℕ) (hk:0<k) (hpow:χ^k=1)
    (hex:∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1)
    (hr:r+2≤Module.finrank K F)
    (hbig : (Fintype.card F-1)^2 > Fintype.card F*k^2)
    (hr0 : 0 < ((Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2)/(k:ℝ)-Real.sqrt (Fintype.card F))
    (hthreshold : Real.sqrt (Fintype.card F)*((Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2) <
      (((Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2)/(k:ℝ)-Real.sqrt (Fintype.card F))^2)
    (c:Fin r→F) (hc:∀ i,c i≠0) (c₁ c₂ c₃:F)
    (hc₁:c₁≠0) (hc₂:c₂≠0) (hc₃:c₃≠0) :
    ∃ (b:Fin r→F) (x y z:F),
      (∀ i, b i≠0 ∧ χ (b i)=χ (c i)) ∧
      (x≠0 ∧ χ x=χ c₁) ∧ (y≠0 ∧ χ y=χ c₂) ∧ (z≠0 ∧ χ z=χ c₃) ∧
      LinearIndependent K (Fin.cons y (Fin.cons x b)) ∧
      z = -(∑ i:Fin (r+2), Fin.cons y (Fin.cons x b) i) := by
  classical
  let H := characterKernel χ
  letI : Fintype H := Fintype.ofFinite _
  have hcard : Fintype.card H*k=Fintype.card F-1 := by
    rw [← Nat.card_eq_fintype_card]
    exact characterKernel_card χ k hk hpow hex
  have hHbig : Fintype.card F < Fintype.card H ^ 2 := by
    rw [←hcard,mul_pow] at hbig
    nlinarith [pow_pos (show (0:ℕ)<k from hk) 2]
  have hHone : (1:F) ∈ H := ⟨one_ne_zero,χ.map_one⟩
  have hHmul : ∀ a∈H, ∀ b∈H,a*b∈H := by
    rintro a ⟨ha,ha'⟩ b ⟨hb,hb'⟩
    exact ⟨mul_ne_zero ha hb, by rw [_root_.map_mul χ,ha',hb',mul_one]⟩
  obtain ⟨b,hb,hbc⟩ := Rainbow.coset_rainbow (K:=K) H hHone hHmul hHbig r c hc (by omega)
  have hbc' : ∀ i,b i≠0 ∧ χ (b i)=χ (c i) := by
    intro i
    obtain ⟨v,⟨hv,hv'⟩,he⟩ := hbc i
    rw [he]
    exact ⟨mul_ne_zero (hc i) hv,by rw [_root_.map_mul χ,hv',mul_one]⟩
  obtain ⟨q,hq,hqb⟩ := exists_codim_two_map (K:=K) b hb hr
  let W := q.ker.restrictScalars (ZMod p)
  letI : Module.Finite (ZMod p) W := Module.Finite.of_finite
  letI : Module.Finite (ZMod p) (Fin 2→K) := Module.Finite.of_finite
  let eW := (Module.finBasis (ZMod p) W).equivFun
  let eQ := (Module.finBasis (ZMod p) (Fin 2→K)).equivFun
  obtain ⟨g,hg⟩ := W.subtype.exists_leftInverse_of_injective W.ker_subtype
  let π := (eQ.toLinearMap.comp (q.restrictScalars (ZMod p))).toAddMonoidHom
  let embed := (W.subtype.comp eW.symm.toLinearMap).toAddMonoidHom
  let ρ := (eW.toLinearMap.comp g).toAddMonoidHom
  have hπ : ∀ u:F, π u=0 ↔ q u=0 := by
    intro u
    change eQ (q u)=0 ↔ q u=0
    rw [←eQ.map_zero,eQ.injective.eq_iff]
  have hembed : ∀ u:F, π u=0 ↔ ∃ v,embed v=u := by
    intro u
    rw [hπ]
    constructor
    · intro hu
      refine ⟨eW ⟨u,hu⟩,?_⟩
      change ((eW.symm (eW ⟨u,hu⟩):W):F)=u
      simp
    · rintro ⟨v,rfl⟩
      exact (eW.symm v).property
  have hret : ∀ v,ρ (embed v)=v := by
    intro v
    change eW (g (W.subtype (eW.symm v)))=v
    have hge := LinearMap.congr_fun hg (eW.symm v)
    rw [LinearMap.comp_apply,LinearMap.id_apply] at hge
    rw [hge,eW.apply_symm_apply]
  have hsurj : Function.Surjective π := eQ.surjective.comp hq
  obtain ⟨a,ha⟩ := hq (Pi.single 0 1)
  obtain ⟨d,hd⟩ := hq (Pi.single 1 1)
  let t := -a-d
  have ht : q t = -(Pi.single 0 1)-(Pi.single 1 1) := by simp [t,ha,hd]
  have hqa : q a ≠ 0 := by intro h; have hh:= congrFun (ha.symm.trans h) 0; simp at hh
  have hqd : q d ≠ 0 := by intro h; have hh:= congrFun (hd.symm.trans h) 1; simp at hh
  have hqt : q t ≠ 0 := by intro h; have hh:= congrFun (ht.symm.trans h) 0; simp at hh
  have hπa : π a ≠ 0 := mt (hπ a).mp hqa
  have hπd : π d ≠ 0 := mt (hπ d).mp hqd
  have hπt : π t ≠ 0 := mt (hπ t).mp hqt
  have htotal : a+d+t=0 := by dsimp [t]; abel
  have htarget : π (-(∑ i,b i))=0 := by
    apply (hπ _).mpr
    simp [hqb]
  obtain ⟨v,hv⟩ := (hembed _).mp htarget
  have hsizeEq : Fintype.card F = Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)) *
      (Fintype.card K)^2 := by
    have he := GaussBounds.kernelEquiv p _ _ π embed ρ hembed hret
    have hf : Fintype.card W = Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)) :=
      Fintype.card_congr eW.toEquiv
    have hdim := q.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.mpr hq,finrank_top,Module.finrank_fintype_fun_eq_card,Fintype.card_fin] at hdim
    rw [Module.card_eq_pow_finrank (K:=K) (V:=F), ← hf,
      show Fintype.card W=Fintype.card q.ker from rfl,
      Module.card_eq_pow_finrank (K:=K) (V:=q.ker),←pow_add]
    congr 1
    omega
  have hLpos : (0:ℝ)<Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)) := by positivity
  have hKpos : (0:ℝ)<Fintype.card K := by positivity
  have hkpos : (0:ℝ)<k := by exact_mod_cast hk
  have hsizeR : (Fintype.card F:ℝ) =
      (Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ)*(Fintype.card K:ℝ)^2 := by exact_mod_cast hsizeEq
  have hL : (Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ)=
      (Fintype.card F:ℝ)/(Fintype.card K:ℝ)^2 := by
    apply (eq_div_iff (by positivity)).mpr
    exact hsizeR.symm
  have hr0' : 0 < (Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ)/(k:ℝ)-Real.sqrt (Fintype.card F) := by
    rw [hL]
    exact hr0
  have hth : Real.sqrt (Fintype.card F)*(Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ) <
      ((Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ)/(k:ℝ)-Real.sqrt (Fintype.card F))^2 := by
    rw [hL]
    exact hthreshold
  obtain ⟨x,hx,y,hy,z,hz,hxyz⟩ := GaussBounds.triple_coset_completion_sharp p _ _ π embed ρ hembed hret
    χ k hk hpow hex c₁ c₂ c₃ hc₁ hc₂ hc₃ a d t hπa hπd hπt htotal hsurj hr0' hth v
  simp only [GaussBounds.cosetFiber,GaussBounds.fiber,Finset.mem_filter,Finset.mem_univ,true_and] at hx hy hz
  have hxq : q x=q a := by
    apply sub_eq_zero.mp
    rw [←map_sub]
    apply (hπ _).mp
    rw [map_sub,hx.1,sub_self]
  have hyq : q y=q d := by
    apply sub_eq_zero.mp
    rw [←map_sub]
    apply (hπ _).mp
    rw [map_sub,hy.1,sub_self]
  have hxy : LinearIndependent K ![q y,q x] := by
    rw [hyq,hxq,ha,hd,LinearIndependent.pair_iff]
    intro s t he
    constructor
    · have hh := congrFun he 1; simpa [Pi.single_apply] using hh
    · have hh := congrFun he 0; simpa [Pi.single_apply] using hh
  refine ⟨b,x,y,z,hbc',hx.2,hy.2,hz.2,
    Rainbow.extend_two_independent b hb q hqb x y hxy,?_⟩
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ]
  simp only [Fin.cons_zero,Fin.cons_succ]
  rw [hv] at hxyz
  abel_nf at hxyz ⊢
  linear_combination hxyz

#print axioms sharp_rank_rainbow_circuit
end ProjectiveGlue
