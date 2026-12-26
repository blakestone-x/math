import ElmerGlobal
import Mathlib.GroupTheory.PGroup
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Data.Finsupp.Basic
open scoped BigOperators
namespace ElmerRegular
open ElmerKohls ElmerGlobal
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
attribute [local instance] Classical.propDecidable

theorem invariant_weight_nonzero_fixed {P T K : Type*} [Group P] [MulAction P T] [Fintype T]
    [Field K] {p : ℕ} [Fact (Nat.Prime p)] [CharP K p]
    (hp : IsPGroup p P) (w : T→K) (hw : ∀ (g : P) (x : T),w (g • x)=w x) (hs : (∑ x,w x)≠0) :
    ∃ x : T,(∀ g : P,g • x=x) ∧ w x≠0 := by
  classical
  by_contra h
  push Not at h
  letI (c : K) : MulAction P {x : T // w x=c} := {
    smul := fun g x=>⟨g • x.val,by rw [hw,x.property]⟩
    one_smul := fun x=>by apply Subtype.ext; exact one_smul P x.val
    mul_smul := fun g g' x=>by apply Subtype.ext; exact mul_smul g g' x.val }
  have hcard : ∀ c : K,c≠0→p∣Fintype.card {x : T // w x=c} := by
    intro c hc
    let A := {x : T // w x=c}
    haveI : IsEmpty ↥(MulAction.fixedPoints P A) := ⟨fun z=>hc (by
      have hz : ∀ g : P,g • z.val.val=z.val.val := by
        intro g
        exact congrArg Subtype.val ((MulAction.mem_fixedPoints.mp z.property) g)
      rw [←z.val.property]
      exact h z.val.val hz)⟩
    have hm := hp.card_modEq_card_fixedPoints A
    rw [Nat.card_eq_fintype_card] at hm
    have hzero : Nat.card ↥(MulAction.fixedPoints P A)=0 := by simp
    rw [hzero] at hm
    exact Nat.modEq_zero_iff_dvd.mp hm
  apply hs
  rw [←Finset.sum_fiberwise_of_maps_to
    (s:=Finset.univ) (t:=Finset.univ.image w) (g:=w) (fun i hi=>Finset.mem_image_of_mem _ hi) w]
  apply Finset.sum_eq_zero
  intro c hc
  calc
    _ = ∑ i ∈ Finset.univ.filter (fun i=>w i=c),c := by
      apply Finset.sum_congr rfl
      intro i hi; exact (Finset.mem_filter.mp hi).2
    _ = (Fintype.card {x : T // w x=c}:K)*c := by
      rw [Finset.sum_const,Fintype.card_subtype]
      simp [nsmul_eq_mul]
    _ = 0 := by
      by_cases hc0 : c=0
      · simp [hc0]
      · rw [(CharP.cast_eq_zero_iff K p _).mpr (hcard c hc0),zero_mul]


variable {G K ι : Type*} [Group G] [Fintype G] [Field K] [Fintype ι] [DecidableEq ι]

def labelPerm (e : ι≃G) (g : G) : Equiv.Perm ι :=
  e.trans ((Equiv.mulLeft g).trans e.symm)

theorem labelPerm_apply (e : ι≃G) (g : G) (j : ι) :
    labelPerm e g j=e.symm (g*e j) := rfl
theorem labelPerm_mul (e : ι≃G) (g h : G) (j : ι) :
    labelPerm e (g*h) j=labelPerm e g (labelPerm e h j) := by simp [labelPerm_apply,mul_assoc]
theorem labelPerm_one (e : ι≃G) (j : ι) : labelPerm e 1 j=j := by simp [labelPerm_apply]
theorem labelPerm_symm (e : ι≃G) (g : G) : (labelPerm e g).symm=labelPerm e g⁻¹ := by
  ext j
  apply (labelPerm e g).injective
  rw [Equiv.apply_symm_apply,←labelPerm_mul,mul_inv_cancel,labelPerm_one]

def regularLinear (e : ι≃G) (g : G) : Module.End K (V ι K) where
  toFun x j := x (labelPerm e g⁻¹ j)
  map_add' x y := by rfl
  map_smul' c x := by rfl

def regularRep (e : ι≃G) : Rep G ι K where
  toFun := regularLinear e
  map_one' := by ext x j; simp [regularLinear,labelPerm_one]
  map_mul' g h := by
    ext x j
    simp [regularLinear,Module.End.mul_apply,mul_inv_rev,labelPerm_mul]

theorem regular_apply (e : ι≃G) (g : G) (x : V ι K) (j : ι) :
    regularRep (K:=K) e g x j=x (labelPerm e g⁻¹ j) := rfl

def charVector (e : ι≃G) (χ : G→*Kˣ) : V ι K :=
    fun j=>((χ (e j):Kˣ):K)⁻¹

theorem charVector_nonzero (e : ι≃G) (χ : G→*Kˣ) [Nonempty ι] : charVector e χ≠0 := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  have he := congrFun h i
  change ((χ (e i):Kˣ):K)⁻¹=0 at he
  exact (inv_ne_zero (Units.ne_zero _)) he

theorem charVector_action (e : ι≃G) (χ : G→*Kˣ) (g : G) :
    regularRep (K:=K) e g (charVector e χ)=((χ g:Kˣ):K) • charVector e χ := by
  ext j
  simp [regular_apply,charVector,labelPerm_apply,map_mul,map_inv,Units.val_mul,Units.val_inv_eq_inv_val,
    mul_inv_rev,mul_comm]

theorem homogeneous_eval_scale (x : V ι K) (a : K) (f : MvPolynomial ι K) (d : ℕ)
    (hf : f.IsHomogeneous d) : MvPolynomial.eval (a • x) f=a^d*MvPolynomial.eval x f := by
  conv_lhs => rw [f.as_sum]
  conv_rhs => arg 2; arg 2; rw [f.as_sum]
  simp only [map_sum,MvPolynomial.eval_monomial,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro m hm
  have hdeg := hf.degree_eq_sum_deg_support hm
  rw [Finsupp.prod,Finsupp.prod]
  simp only [Pi.smul_apply,smul_eq_mul,mul_pow,Finset.prod_mul_distrib,Finset.prod_pow_eq_pow_sum,hdeg.symm]
  ring

theorem primitive_degree_divides (e : ι≃G) (χ : G→*Kˣ) (q : ℕ)
    (hprim : ∃ g : G,IsPrimitiveRoot ((χ g:Kˣ):K) q)
    (f : MvPolynomial ι K) (d : ℕ) (hf : f.IsHomogeneous d) (hi : Invariant (regularRep e) f)
    (hn : MvPolynomial.eval (charVector e χ) f≠0) : q∣d := by
  obtain ⟨g,hg⟩ := hprim
  have h := hi g (charVector e χ)
  rw [charVector_action,homogeneous_eval_scale _ _ _ _ hf] at h
  apply hg.dvd_of_pow_eq_one d
  exact mul_right_cancel₀ hn (by simpa using h)

def monPerm (e : ι≃G) (g : G) (d : ι→₀ℕ) : ι→₀ℕ :=
  Finsupp.domCongr (labelPerm e g) d

theorem monPerm_apply (e : ι≃G) (g : G) (d : ι→₀ℕ) (j : ι) :
    monPerm e g d j=d (labelPerm e g⁻¹ j) := by
  simp [monPerm,Finsupp.domCongr_apply,Finsupp.equivMapDomain_apply,labelPerm_symm]

theorem monPerm_one (e : ι≃G) (d : ι→₀ℕ) : monPerm e 1 d=d := by
  ext j; simp [monPerm_apply,labelPerm_one]

theorem monPerm_mul (e : ι≃G) (g h : G) (d : ι→₀ℕ) :
    monPerm e (g*h) d=monPerm e g (monPerm e h d) := by
  ext j; simp [monPerm_apply,mul_inv_rev,labelPerm_mul]

theorem regular_invariant_rename [Infinite K] (e : ι≃G) (f : MvPolynomial ι K) (d : ℕ)
    (hf : f.IsHomogeneous d) (hi : Invariant (regularRep e) f) (g : G) :
    MvPolynomial.rename (labelPerm e g) f=f := by
  apply MvPolynomial.IsHomogeneous.funext hf.rename_isHomogeneous hf
  intro x
  rw [MvPolynomial.eval_rename]
  have h : x ∘ labelPerm e g=regularRep (K:=K) e g⁻¹ x := by
    ext j; simp [Function.comp_def,regular_apply]
  rw [h]; exact hi _ _

theorem regular_coeff_invariant [Infinite K] (e : ι≃G) (f : MvPolynomial ι K) (d : ℕ)
    (hf : f.IsHomogeneous d) (hi : Invariant (regularRep e) f) (g : G) (m : ι→₀ℕ) :
    MvPolynomial.coeff (monPerm e g m) f=MvPolynomial.coeff m f := by
  have h := regular_invariant_rename e f d hf hi g
  have he := MvPolynomial.coeff_rename_mapDomain (labelPerm e g) (labelPerm e g).injective f m
  rw [h] at he
  simpa [monPerm,Finsupp.domCongr_apply,Finsupp.equivMapDomain_eq_mapDomain] using he



theorem charVector_perm_fixed (e : ι≃G) (χ : G→*Kˣ) (g : G) (hg : χ g=1) (j : ι) :
    charVector e χ (labelPerm e g j)=charVector e χ j := by
  simp [charVector,labelPerm_apply,map_mul,hg]

def monoWeight (f : MvPolynomial ι K) (x : V ι K) (d : ι→₀ℕ) : K :=
  MvPolynomial.coeff d f * ∏ j, x j ^ d j

theorem eval_monoWeight (f : MvPolynomial ι K) (x : V ι K) :
    MvPolynomial.eval x f=∑ d∈f.support,monoWeight f x d := by
  calc
    _ = MvPolynomial.eval x (∑ m∈f.support,MvPolynomial.monomial m (MvPolynomial.coeff m f)) := congrArg (MvPolynomial.eval x) f.as_sum
    _ = _ := by
      simp only [map_sum,MvPolynomial.eval_monomial,monoWeight]
      apply Finset.sum_congr rfl; intro m hm
      rw [Finsupp.prod_fintype m (fun j n=>x j^n) (by simp)]

theorem monoWeight_invariant [Infinite K] (e : ι≃G) (χ : G→*Kˣ) (f : MvPolynomial ι K) (d : ℕ)
    (hf : f.IsHomogeneous d) (hi : Invariant (regularRep e) f) (g : G) (hg : χ g=1) (m : ι→₀ℕ) :
    monoWeight f (charVector e χ) (monPerm e g m)=monoWeight f (charVector e χ) m := by
  unfold monoWeight
  rw [regular_coeff_invariant e f d hf hi g m]
  congr 1
  calc
    _ = ∏ j : ι, (charVector e χ (labelPerm e g j))^(monPerm e g m (labelPerm e g j)) :=
      (Equiv.prod_comp (labelPerm e g) (fun j=>(charVector e χ j)^(monPerm e g m j))).symm
    _ = _ := by
      apply Finset.prod_congr rfl
      intro j hj
      rw [monPerm_apply,←labelPerm_mul,inv_mul_cancel,labelPerm_one,charVector_perm_fixed e χ g hg]

theorem fixed_monomial_of_nonzero_regular [Infinite K] {p : ℕ} [Fact (Nat.Prime p)] [CharP K p]
    (e : ι≃G) (χ : G→*Kˣ) (P : Subgroup G) (hp : IsPGroup p ↥P)
    (hker : ∀ g : P,χ (g:G)=1) (f : MvPolynomial ι K) (d : ℕ)
    (hf : f.IsHomogeneous d) (hi : Invariant (regularRep e) f)
    (hn : MvPolynomial.eval (charVector e χ) f≠0) :
    ∃ m : ι→₀ℕ,m∈f.support ∧ ∀ g : P,monPerm e (g:G) m=m := by
  classical
  let T := {m : ι→₀ℕ // m∈f.support}
  letI : Fintype T := Finset.fintypeCoeSort f.support
  letI : MulAction P T := {
    smul := fun g m=>⟨monPerm e (g:G) m.val,by
      rw [MvPolynomial.mem_support_iff,regular_coeff_invariant e f d hf hi]
      exact MvPolynomial.mem_support_iff.mp m.property⟩
    one_smul := fun m=>by apply Subtype.ext; exact monPerm_one e m.val
    mul_smul := fun g h m=>by apply Subtype.ext; exact monPerm_mul e (g:G) (h:G) m.val }
  let w : T→K := fun m=>monoWeight f (charVector e χ) m.val
  have hw : ∀ (g : P) (x : T),w (g • x)=w x := fun g x=>
    monoWeight_invariant e χ f d hf hi (g:G) (hker g) x.val
  have hsum : (∑ m : T,w m)=MvPolynomial.eval (charVector e χ) f := by
    rw [eval_monoWeight]
    exact (Finset.sum_subtype f.support (fun _=>Iff.rfl) (monoWeight f (charVector e χ))).symm
  obtain ⟨m,hm,_⟩ := invariant_weight_nonzero_fixed hp w hw (by rwa [hsum])
  exact ⟨m.val,m.property,fun g=>congrArg Subtype.val (hm g)⟩



def kernel_fiber_equiv (χ : G→*Kˣ) (c : Kˣ) (g₀ : G) (hg : χ g₀=c) :
    ↥χ.ker ≃ {g : G // χ g=c} where
  toFun x := ⟨(x:G)*g₀,by rw [map_mul,MonoidHom.mem_ker.mp x.property,hg,one_mul]⟩
  invFun x := ⟨x.val*g₀⁻¹,by
    rw [MonoidHom.mem_ker,map_mul,map_inv,x.property,hg,mul_inv_cancel]⟩
  left_inv x := by apply Subtype.ext; simp [mul_assoc]
  right_inv x := by apply Subtype.ext; simp [mul_assoc]

theorem equal_kernel_fibers_weight (χ : G→*Kˣ) (w : G→ℕ)
    (hw : ∀ n : χ.ker,∀ g,w ((n:G)*g)=w g) {x y : G} (h : χ x=χ y) : w x=w y := by
  let n : χ.ker := ⟨x*y⁻¹,by rw [MonoidHom.mem_ker,map_mul,map_inv,h,mul_inv_cancel]⟩
  have he := hw n y
  simpa [n,mul_assoc] using he

theorem kernel_dvd_weight_sum (χ : G→*Kˣ) (w : G→ℕ)
    (hw : ∀ n : χ.ker,∀ g,w ((n:G)*g)=w g) : Nat.card ↥χ.ker∣∑ g,w g := by
  classical
  rw [←Finset.sum_fiberwise_of_maps_to (s:=Finset.univ) (t:=Finset.univ.image χ) (g:=χ)
    (fun i hi=>Finset.mem_image_of_mem _ hi) w]
  apply Finset.dvd_sum
  intro c hc
  obtain ⟨g₀,hg₀,hg⟩ := Finset.mem_image.mp hc
  have hf : (Finset.univ.filter fun g : G=>χ g=c).card = Fintype.card ↥χ.ker := by
    rw [←Fintype.card_subtype]
    exact (Fintype.card_congr (kernel_fiber_equiv χ c g₀ hg)).symm
  have he : (∑ g ∈ Finset.univ.filter (fun g : G=>χ g=c),w g)=
      Fintype.card ↥χ.ker*w g₀ := by
    calc
      _ = ∑ _g ∈ (Finset.univ.filter fun g : G=>χ g=c),w g₀ := by
        apply Finset.sum_congr rfl; intro g hg'
        exact equal_kernel_fibers_weight χ w hw ((Finset.mem_filter.mp hg').2.trans hg.symm)
      _ = _ := by simp [hf]
  rw [he,Nat.card_eq_fintype_card]
  exact dvd_mul_right _ _

theorem fixed_monomial_degree_dvd (e : ι≃G) (χ : G→*Kˣ) (m : ι→₀ℕ)
    (hf : ∀ n : χ.ker,monPerm e (n:G) m=m) :
    Nat.card ↥χ.ker∣m.degree := by
  let w : G→ℕ := fun g=>m (e.symm g)
  have hw : ∀ n : χ.ker,∀ g,w ((n:G)*g)=w g := by
    intro n g
    have h := congrFun (congrArg DFunLike.coe (hf n)) (e.symm ((n:G)*g))
    simp [monPerm_apply,labelPerm_apply,w,mul_assoc] at h
    exact h.symm
  rw [Finsupp.degree_eq_sum,←Equiv.sum_comp e.symm (fun i=>m i)]
  exact kernel_dvd_weight_sum χ w hw

/-- Actual regular witness: no positive homogeneous invariant nonzero at the
scalar-character regular vector has degree smaller than group order. -/
theorem regular_maxPoint [Infinite K] {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p]
    (e : ι≃G) (χ : G→*Kˣ) (hN : Fintype.card G=p^a*q) (hcop : Nat.Coprime (p^a) q)
    (hker : Nat.card ↥χ.ker=p^a) (hprim : ∃ g : G,IsPrimitiveRoot ((χ g:Kˣ):K) q) :
    MaxPoint (regularRep e) (charVector e χ) := by
  intro d hd hlt f hf hi
  by_contra hn
  have hdq := primitive_degree_divides e χ q hprim f d hf hi hn
  have hp : IsPGroup p ↥χ.ker := IsPGroup.of_card hker
  obtain ⟨m,hmem,hfixed⟩ := fixed_monomial_of_nonzero_regular e χ χ.ker hp
      (fun g=>MonoidHom.mem_ker.mp g.property) f d hf hi hn
  have hdp := fixed_monomial_degree_dvd e χ m hfixed
  have hdeg : m.degree=d := by
    exact by_contra fun h=>MvPolynomial.mem_support_iff.mp hmem (hf.coeff_eq_zero h)
  rw [hker,hdeg] at hdp
  have hdiv : p^a*q∣d := hcop.mul_dvd_of_dvd_of_dvd hdp hdq
  rw [←hN] at hdiv
  exact (not_le_of_gt hlt) (Nat.le_of_dvd hd hdiv)

theorem global_sigma_max_of_regular_character [Infinite K] {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p]
    (χ : G→*Kˣ) (hN : Fintype.card G=p^a*q) (hcop : Nat.Coprime (p^a) q)
    (hker : Nat.card ↥χ.ker=p^a) (hprim : ∃ g : G,IsPrimitiveRoot ((χ g:Kˣ):K) q) :
    sigma G K=Fintype.card G := by
  classical
  let e := (Fintype.equivFin G).symm
  haveI : Nonempty (Fin (Fintype.card G)) := ⟨⟨0,Fintype.card_pos⟩⟩
  have hv := charVector_nonzero e χ
  have hm := regular_maxPoint e χ hN hcop hker hprim
  apply le_antisymm (sigma_le_card (G:=G) (K:=K))
  obtain ⟨d,hd,hle,f,hf,hi,hn⟩ := sigma_is_bound (G:=G) (K:=K)
    (Fintype.card G) (regularRep e) (charVector e χ) hv
  by_contra h
  have hlt : d<Fintype.card G := by omega
  exact hn (hm d hd hlt f hf hi)



section CyclicQuotient
variable {p a q : ℕ} [Fact (Nat.Prime p)] [CharP K p] [IsAlgClosed K]

theorem actual_character_from_cyclic_quotient (P : Subgroup G) [P.Normal]
    (hPcard : Nat.card ↥P=p^a) (hcy : IsCyclic (G ⧸ P))
    (hN : Fintype.card G=p^a*q) (hm : ¬p∣q) :
    ∃ χ : G→*Kˣ,Nat.card ↥χ.ker=p^a ∧ ∃ g : G,IsPrimitiveRoot ((χ g:Kˣ):K) q := by
  classical
  have hq : 0<q := by
    by_contra h
    have he : q=0 := by omega
    exact hm (he ▸ dvd_zero p)
  letI : NeZero q := ⟨ne_of_gt hq⟩
  letI : NeZero (q:K) := ⟨fun h=>(hm ((CharP.cast_eq_zero_iff K p q).mp h))⟩
  letI : IsCyclic (G ⧸ P) := hcy
  letI : IsCyclic ↥(rootsOfUnity q K) := rootsOfUnity.isCyclic K q
  obtain ⟨ζ,hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot K q
  have hQc : Nat.card (G ⧸ P)=q := by
    have h := Subgroup.card_mul_index P
    rw [hPcard,Subgroup.index_eq_card] at h
    rw [show Nat.card G=p^a*q from Nat.card_eq_fintype_card.trans hN] at h
    exact Nat.eq_of_mul_eq_mul_left (pow_pos (Fact.out : Nat.Prime p).pos _) h
  have hRc : Nat.card ↥(rootsOfUnity q K)=q := by
    rw [Nat.card_eq_fintype_card,hζ.card_rootsOfUnity]
  let E : (G ⧸ P) ≃* ↥(rootsOfUnity q K) := mulEquivOfCyclicCardEq (hQc.trans hRc.symm)
  let χ : G→*Kˣ := (rootsOfUnity q K).subtype.comp (E.toMonoidHom.comp (QuotientGroup.mk' P))
  have hker : χ.ker=P := by
    ext g
    rw [MonoidHom.mem_ker]
    constructor
    · intro hg
      apply (QuotientGroup.eq_one_iff g).mp
      apply E.injective
      rw [E.map_one]
      apply Subtype.ext
      exact hg
    · intro hg
      have he : (QuotientGroup.mk' P) g=1 := (QuotientGroup.eq_one_iff g).mpr hg
      change ((E ((QuotientGroup.mk' P) g):rootsOfUnity q K):Kˣ)=1
      rw [he,E.map_one]; rfl
  refine ⟨χ,by rw [hker,hPcard],?_⟩
  let z : Kˣ := Units.mk0 ζ (hζ.ne_zero (ne_of_gt hq))
  have hz : z∈rootsOfUnity q K := by
    rw [mem_rootsOfUnity]
    apply Units.ext
    simpa [z] using hζ.pow_eq_one
  obtain ⟨g,hg⟩ := QuotientGroup.mk'_surjective P (E.symm ⟨z,hz⟩)
  refine ⟨g,?_⟩
  have hcg : χ g=z := by
    change ((E ((QuotientGroup.mk' P) g):rootsOfUnity q K):Kˣ)=z
    rw [hg,E.apply_symm_apply]
  rw [hcg]
  exact hζ

theorem actual_global_sigma_converse (P : Sylow p G) [(P : Subgroup G).Normal]
    (hcy : IsCyclic (G ⧸ (P : Subgroup G)))
    (hN : Fintype.card G=p^a*q) (hm : ¬p∣q) : sigma G K=Fintype.card G := by
  have hq : q≠0 := fun he=>hm (he ▸ dvd_zero p)
  have hpp := (Fact.out : Nat.Prime p)
  have hpc : Nat.card ↥(P:Subgroup G)=p^a := by
    rw [Sylow.card_eq_multiplicity,Nat.card_eq_fintype_card,hN,
      Nat.factorization_mul (pow_ne_zero _ hpp.ne_zero) hq,Nat.factorization_pow,
      hpp.factorization]
    simp [Nat.factorization_eq_zero_of_not_dvd hm]
  obtain ⟨χ,hker,hprim⟩ := actual_character_from_cyclic_quotient (K:=K) (P:Subgroup G) hpc hcy hN hm
  exact global_sigma_max_of_regular_character χ hN ((hpp.coprime_iff_not_dvd.mpr hm).pow_left a) hker hprim

def NormalCyclicQuotient (P : Subgroup G) : Prop :=
    ∃ h : P.Normal, @IsCyclic (G ⧸ P) _

/-- Full actual source classification over algebraically closed positive
characteristic fields, for the least global zero-separating degree. -/
theorem actual_global_sigma_classification
    (hN : Fintype.card G=p^a*q) (hm : ¬p∣q) :
    sigma G K=Fintype.card G ↔
      ∃ (P : Sylow p G),NormalCyclicQuotient (P:Subgroup G) := by
  constructor
  · intro h
    obtain ⟨χ,_,_,P,hker,hn,hcy⟩ := actual_global_sigma_necessity h hN hm
    refine ⟨P,?_⟩
    rw [hker]
    exact ⟨inferInstance,hcy⟩
  · rintro ⟨P,h⟩
    obtain ⟨hn,hcy⟩ := h
    exact actual_global_sigma_converse P hcy hN hm

end CyclicQuotient

end
end ElmerRegular
