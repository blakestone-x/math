import Rainbow
open Set
noncomputable section
namespace ProjectiveGlue
open scoped BigOperators
variable {F : Type*} [Field F] [Fintype F]
def characterKernel (χ : MulChar F ℂ) : Set F := {x | x≠0 ∧ χ x=1}

theorem characterKernel_card (χ:MulChar F ℂ) (k:ℕ) (hk:0<k)
    (hpow:χ^k=1) (hex:∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1) :
    Nat.card (characterKernel χ) * k = Fintype.card F-1 := by
  classical
  let φ := MulChar.equivToUnitHom χ
  obtain ⟨g : Fˣ,hg⟩ := IsCyclic.exists_generator (α := Fˣ)
  have htop : Subgroup.zpowers g = ⊤ := (Subgroup.zpowers g).eq_top_iff'.mpr hg
  have hrange : φ.range = Subgroup.zpowers (φ g) := by
    rw [MonoidHom.range_eq_map, ← htop, MonoidHom.map_zpowers]
  have horder : orderOf (φ g) = k := by
    have hpk : (φ g)^k=1 := by
      apply Units.ext
      push_cast
      change (χ (g:F))^k=1
      rw [← GaussBounds.mulChar_power_at_unit χ g.ne_zero, hpow, MulChar.one_apply_coe]
    have hle := Nat.le_of_dvd hk (orderOf_dvd_iff_pow_eq_one.mpr hpk)
    apply le_antisymm hle
    by_contra! hlt
    let j : Fin k := ⟨orderOf (φ g),hlt⟩
    have hj : (j:ℕ) ≠ 0 := by
      intro hz
      have ht := orderOf_dvd_iff_pow_eq_one.mpr hpk
      have hord : orderOf (φ g) ≠ 0 := by
        intro h0
        rw [h0,zero_dvd_iff] at ht
        omega
      exact hord hz
    apply hex j hj
    apply MulChar.equivToUnitHom.injective
    rw [MonoidHom.eq_iff_eq_on_generator hg]
    apply Units.ext
    rw [MulChar.coe_equivToUnitHom,MulChar.coe_equivToUnitHom,
      GaussBounds.mulChar_power_at_unit χ g.ne_zero,MulChar.one_apply_coe]
    change ((φ g):ℂ)^(j:ℕ)=1
    change ((φ g)^orderOf (φ g):ℂˣ).val=1
    rw [pow_orderOf_eq_one]
    rfl
  have hcr := φ.ker.card_mul_index
  rw [Subgroup.index_ker, hrange, Nat.card_zpowers, horder,
    (@Nat.card_eq_fintype_card Fˣ _),Fintype.card_units] at hcr
  let e : φ.ker ≃ characterKernel χ := {
    toFun := fun x => ⟨x.1,x.1.ne_zero,congrArg Units.val x.property⟩
    invFun := fun x => ⟨Units.mk0 x.1 x.property.1, Units.ext x.property.2⟩
    left_inv := fun x => Subtype.ext (Units.ext rfl)
    right_inv := fun x => Subtype.ext rfl }
  rw [← Nat.card_congr e]
  exact hcr
#print axioms characterKernel_card

variable {K : Type*} [Field K] [Algebra K F] [FiniteDimensional K F]

omit [Fintype F] in
theorem exists_codim_two_map {r:ℕ} (b:Fin r→F) (hb:LinearIndependent K b)
    (hr:r+2≤Module.finrank K F) :
    ∃ q:F→ₗ[K] (Fin 2→K), Function.Surjective q ∧ ∀ i,q (b i)=0 := by
  classical
  let S := Submodule.span K (range b)
  have hd : 2 ≤ Module.finrank K (F ⧸ S) := by
    rw [Submodule.finrank_quotient,finrank_span_eq_card hb,Fintype.card_fin]
    omega
  let e := (Module.finBasis K (F ⧸ S)).equivFun
  let t := Fin.castLE hd
  let q := (LinearMap.funLeft K K t).comp (e.toLinearMap.comp S.mkQ)
  refine ⟨q,?_,?_⟩
  · intro u
    let w := Function.extend t u (fun _=>0)
    have hw : ∀ i,w (t i)=u i := fun i => Function.Injective.extend_apply (Fin.castLE_injective hd) _ _ i
    obtain ⟨z,hz⟩ := e.surjective w
    obtain ⟨x,hx⟩ := S.mkQ_surjective z
    refine ⟨x,?_⟩
    funext i
    change e (S.mkQ x) (t i)= u i
    rw [hx,hz,hw]
  · intro i
    have hs : b i∈S := Submodule.subset_span ⟨i,rfl⟩
    have hh : S.mkQ (b i)=0 := by rw [← LinearMap.mem_ker,S.ker_mkQ]; exact hs
    change (LinearMap.funLeft K K t) (e (S.mkQ (b i))) = 0
    rw [hh,e.map_zero,map_zero]
#print axioms exists_codim_two_map

omit [FiniteDimensional K F] in
theorem high_rank_rainbow_circuit {p r:ℕ} [Fact p.Prime]
    [Fintype K] [Module (ZMod p) K] [Module (ZMod p) F]
    [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
    (χ : MulChar F ℂ) (k:ℕ) (hk:0<k) (hpow:χ^k=1)
    (hex:∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1)
    (hr:r+2≤Module.finrank K F)
    (hbig : (Fintype.card F-1)^2 > Fintype.card F*k^2)
    (hthreshold : Real.sqrt (Fintype.card F) * (4*k^2*(Fintype.card K:ℝ)^2) <
      (Fintype.card F:ℝ))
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
  have hth : Real.sqrt (Fintype.card F) *
      (Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ) <
      ((Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ)/(2*(k:ℝ)))^2 := by
    have h' : Real.sqrt (Fintype.card F) * (4*(k:ℝ)^2) <
        (Fintype.card (GaussBounds.PSpace p (Module.finrank (ZMod p) W)):ℝ) := by
      have hp : (0:ℝ)<(Fintype.card K:ℝ)^2 := by positivity
      apply (mul_lt_mul_iff_right₀ hp).mp
      calc
        _ = Real.sqrt (Fintype.card F) * (4*(k:ℝ)^2*(Fintype.card K:ℝ)^2) := by ring
        _ < (Fintype.card F:ℝ) := hthreshold
        _ = _ := by rw [hsizeR]; ring
    have hd : (0:ℝ)<(2*(k:ℝ))^2 := by positivity
    rw [div_pow,lt_div_iff₀ hd]
    nlinarith [mul_lt_mul_of_pos_right h' hLpos]
  obtain ⟨x,hx,y,hy,z,hz,hxyz⟩ := GaussBounds.triple_coset_completion p _ _ π embed ρ hembed hret
    χ k hk hpow hex c₁ c₂ c₃ hc₁ hc₂ hc₃ a d t hπa hπd hπt htotal hsurj hth v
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
#print axioms high_rank_rainbow_circuit

/-- The character with order k can be chosen trivial on any subgroup S whose
index is divisible by k. The k distinct labels are supplied explicitly. -/
theorem quotient_character (S:Subgroup Fˣ) (k:ℕ) (hk:0<k)
    (hd:k∣Nat.card (Fˣ ⧸ S)) :
    ∃ (χ : MulChar F ℂ) (c : Fin k → Fˣ),
      χ^k=1 ∧ (∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1) ∧
      S ≤ (MulChar.equivToUnitHom χ).ker ∧
      Function.Bijective (fun i => (MulChar.equivToUnitHom χ).rangeRestrict (c i)) := by
  classical
  let G := Fˣ ⧸ S
  let ζ : ℂ := Complex.exp (2*Real.pi*Complex.I/k)
  have hζ : IsPrimitiveRoot ζ k := Complex.isPrimitiveRoot_exp k hk.ne'
  let u : ℂˣ := (hζ.isUnit hk.ne').unit
  have hu : (u:ℂ)=ζ := (hζ.isUnit hk.ne').unit_spec
  have hup : u^k=1 := by
    apply Units.ext
    push_cast
    rw [hu,hζ.pow_eq_one]
  obtain ⟨a : Fˣ,ha0⟩ := IsCyclic.exists_generator (α:=Fˣ)
  let g : G := QuotientGroup.mk' S a
  have hg : ∀ x : G, x ∈ Subgroup.zpowers g := by
    intro x
    obtain ⟨b,rfl⟩ := QuotientGroup.mk'_surjective S x
    obtain ⟨j,hj⟩ := ha0 b
    refine ⟨j,?_⟩
    change (QuotientGroup.mk' S a)^j=QuotientGroup.mk' S b
    change a^j=b at hj
    rw [←map_zpow,hj]
  have hd' : orderOf u ∣ orderOf g := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg]
    exact (orderOf_dvd_of_pow_eq_one hup).trans hd
  let ψ := monoidHomOfForallMemZpowers hg hd'
  let φ := ψ.comp (QuotientGroup.mk' S)
  let χ := MulChar.ofUnitHom φ
  have hφ : MulChar.equivToUnitHom χ=φ := MulChar.equivToUnitHom.apply_symm_apply φ
  have hχval (x:Fˣ) : χ (x:F)= (φ x:ℂ) := by rw [←MulChar.coe_equivToUnitHom,hφ]
  have ha : QuotientGroup.mk' S a=g := rfl
  have hφa : φ a=u := by
    change ψ ((QuotientGroup.mk' S) a)=u
    rw [ha]
    exact monoidHomOfForallMemZpowers_apply_gen hg hd'
  have hφpow : ∀ x:Fˣ, (φ x)^k=1 := by
    intro x
    obtain ⟨j,hj⟩ := hg ((QuotientGroup.mk' S) x)
    change (ψ ((QuotientGroup.mk' S) x))^k=1
    rw [←hj,map_zpow]
    change ((ψ g)^j)^k=1
    rw [monoidHomOfForallMemZpowers_apply_gen, ← zpow_natCast, ← zpow_mul,
      mul_comm j (k:ℤ), zpow_mul, zpow_natCast,hup,one_zpow]
  have hχpow : χ^k=1 := by
    apply MulChar.equivToUnitHom.injective
    ext b
    rw [MulChar.coe_equivToUnitHom,MulChar.coe_equivToUnitHom,
      GaussBounds.mulChar_power_at_unit χ b.ne_zero,MulChar.one_apply_coe]
    rw [hχval]
    change ((φ b)^k:ℂˣ).val=1
    rw [hφpow]
    rfl
  have hχord : ∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1 := by
    intro j hj he
    have he' := congrArg (fun f : MulChar F ℂ => f (a:F)) he
    simp only [GaussBounds.mulChar_power_at_unit χ a.ne_zero,MulChar.one_apply_coe] at he'
    rw [hχval] at he'
    rw [hφa,hu] at he'
    exact hj (Nat.eq_zero_of_dvd_of_lt ((hζ.pow_eq_one_iff_dvd j).mp he') j.isLt)
  have htriv : S ≤ (MulChar.equivToUnitHom χ).ker := by
    intro x hx
    rw [hφ]
    change φ x=1
    change ψ ((QuotientGroup.mk' S) x)=1
    have hxq : QuotientGroup.mk' S x=1 := by
      change (x:Fˣ ⧸ S)=((1:Fˣ):Fˣ ⧸ S)
      rw [QuotientGroup.eq_iff_div_mem,div_one]
      exact hx
    rw [hxq,map_one]
  let c : Fin k → Fˣ := fun i => a^(i:ℕ)
  refine ⟨χ,c,hχpow,hχord,htriv,?_,?_⟩
  · intro i j hij
    have he : u^(i:ℕ)=u^(j:ℕ) := by
      have hh := congrArg Subtype.val hij
      change (MulChar.equivToUnitHom χ) (a^(i:ℕ))=(MulChar.equivToUnitHom χ) (a^(j:ℕ)) at hh
      rw [hφ] at hh
      rwa [map_pow,map_pow,hφa] at hh
    have he' : ζ^(i:ℕ)=ζ^(j:ℕ) := by
      rw [←hu]
      exact_mod_cast he
    exact Fin.ext (hζ.pow_inj i.isLt j.isLt he')
  · rintro ⟨v,x,hx⟩
    obtain ⟨j,hj⟩ := hg ((QuotientGroup.mk' S) x)
    have hx' : v=u^j := by
      rw [←hx,hφ]
      change ψ ((QuotientGroup.mk' S) x)=u^j
      rw [←hj,map_zpow,monoidHomOfForallMemZpowers_apply_gen]
    have hj0 := Int.emod_nonneg j (by omega : (k:ℤ)≠0)
    have hjk := Int.emod_lt_of_pos j (by omega : (0:ℤ)<k)
    let i : Fin k := ⟨(j % k).toNat, by omega⟩
    have hji : j=(j/k)*k+(i:ℕ) := by
      have h := Int.emod_add_mul_ediv j (k:ℤ)
      change j=j/k*(k:ℤ)+((j%(k:ℤ)).toNat:ℤ)
      rw [Int.toNat_of_nonneg hj0]
      linarith
    refine ⟨i,Subtype.ext ?_⟩
    change (MulChar.equivToUnitHom χ) (a^(i:ℕ))=v
    rw [hφ]
    rw [map_pow,hφa,hx',hji,zpow_add, mul_comm (j/k) (k:ℤ)] 
    rw [zpow_mul,zpow_natCast,hup,one_zpow,one_mul,zpow_natCast]
#print axioms quotient_character
#print axioms characterKernel
end ProjectiveGlue
