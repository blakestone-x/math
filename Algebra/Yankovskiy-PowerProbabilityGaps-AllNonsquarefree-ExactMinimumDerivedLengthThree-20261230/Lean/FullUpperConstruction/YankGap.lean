import YankLift

namespace YankovskiyGap

open scoped BigOperators

variable {H E U : Type*} [Group H] [AddCommGroup E] [CommGroup U]
variable (ρ : U →* AddAut E)

def Cover (f : H→E) (N : ℕ) : Prop :=
  ∃ S : Finset H,S.card≤N ∧ ∀ x : H,∃ t∈S,f (x*t)≠0

def Nonzero (f : H→E) : Prop := ∃ x,f x≠0

def diff (f : H→E) (χ : H→*U) (h : H) (x : H) : E :=
  f (x*h)-ρ (χ h) (f x)

theorem cover_full (f : H→E) (hf : ∀ x,f x≠0) : Cover f 1 := by
  classical
  exact ⟨{1},by simp,fun x=>⟨1,by simp,by simpa using hf x⟩⟩

theorem cover_mono {f : H→E} {M N : ℕ} (h : Cover f M) (hMN : M≤N) : Cover f N := by
  obtain ⟨S,hS,h⟩ := h
  exact ⟨S,hS.trans hMN,h⟩

theorem diff_zero_full (f : H→E) (χ : H→*U) (hf : Nonzero f)
    (h : ∀ z,¬Nonzero (diff ρ f χ z)) : ∀ x,f x≠0 := by
  have he (x : H) : f x=ρ (χ x) (f 1) := by
    have hh : diff ρ f χ x 1=0 := by
      by_contra hn
      exact h x ⟨1,hn⟩
    unfold diff at hh
    simpa using sub_eq_zero.mp hh
  have h1 : f 1≠0 := by
    obtain ⟨x,hx⟩ := hf
    intro hz
    exact hx (by rw [he,hz,map_zero])
  intro x hx
  apply h1
  exact (ρ (χ x)).injective (by rw [←he,hx,map_zero])

theorem lift_cover (f : H→E) (χ : H→*U) (h : H) (N : ℕ)
    (hc : Cover (diff ρ f χ h) N) : Cover f (2*N) := by
  classical
  obtain ⟨S,hS,hcover⟩ := hc
  let S' := S∪S.image (·*h)
  have hcard : S'.card≤2*N := by
    calc
      _ ≤ S.card+(S.image (·*h)).card := Finset.card_union_le _ _
      _ ≤ S.card+S.card := Nat.add_le_add_left Finset.card_image_le _
      _ ≤ _ := by omega
  refine ⟨S',hcard,?_⟩
  intro x
  obtain ⟨t,ht,hn⟩ := hcover x
  by_cases hh : f (x*t)=0
  · refine ⟨t*h,Finset.mem_union_right _ (Finset.mem_image.mpr ⟨t,ht,rfl⟩),?_⟩
    intro hz
    apply hn
    rw [diff,hh,map_zero,sub_zero,mul_assoc,hz]
  · exact ⟨t,Finset.mem_union_left _ ht,hh⟩

theorem commute_action (v w : U) (z : E) :
    ρ v (ρ w z)=ρ w (ρ v z) := by
  have h : ρ v * ρ w=ρ w * ρ v := by rw [←map_mul,←map_mul,mul_comm v w]
  exact congrArg (fun a : AddAut E=>a z) h

section Indexed

variable {I : Type*} [Fintype I] [DecidableEq I]
variable (χ θ : I→H→*U)

def pure (J : Finset I) (c : I→E) (x : H) : E :=
  ∑ i∈J,ρ (θ i x) (c i)

omit [Fintype I] [DecidableEq I] in
theorem pure_diff (J : Finset I) (c : I→E) (j : I) (h : H) :
    diff ρ (pure ρ θ J c) (θ j) h =
      pure ρ θ J (fun i=>ρ (θ i h) (c i)-ρ (θ j h) (c i)) := by
  funext x
  unfold diff pure
  simp only [map_sum,map_sub,map_mul,AddAut.mul_apply,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  rw [commute_action ρ (θ j h) (θ i x)]

omit [Fintype I] in
theorem pure_cover (J : Finset I) (c : I→E) (hf : Nonzero (pure ρ θ J c)) :
    Cover (pure ρ θ J c) (2^(J.card-1)) := by
  classical
  induction J using Finset.induction_on generalizing c with
  | empty =>
    obtain ⟨x,hx⟩ := hf
    simp [pure] at hx
  | @insert j J hj ih =>
    by_cases hJ : J=∅
    · subst J
      apply cover_mono (cover_full _ ?_) (by simp)
      intro x hx
      obtain ⟨y,hy⟩ := hf
      unfold pure at hx hy
      simp at hx hy
      exact hy hx
    · by_cases hΔ : ∃ h,Nonzero (diff ρ (pure ρ θ (insert j J) c) (θ j) h)
      · obtain ⟨h,hf'⟩ := hΔ
        let c' : I→E := fun i=>ρ (θ i h) (c i)-ρ (θ j h) (c i)
        have he : diff ρ (pure ρ θ (insert j J) c) (θ j) h=pure ρ θ J c' := by
          rw [pure_diff]
          funext x
          unfold pure
          rw [Finset.sum_insert hj]
          simp [c']
        have hd := lift_cover ρ (pure ρ θ (insert j J) c) (θ j) h _ (he.symm ▸ ih c' (he ▸ hf'))
        apply cover_mono hd
        rw [Finset.card_insert_of_notMem hj]
        have hp : 0<J.card := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr hJ)
        have hcard : J.card-1+1=J.card := by omega
        rw [←pow_succ',hcard]
        simp
      · push Not at hΔ
        exact cover_mono (cover_full _ (diff_zero_full ρ _ _ hf hΔ)) (Nat.one_le_pow _ _ (by decide))

def Skew (f : I→H→E) : Prop :=
  ∀ i x h,f i (x*h)=ρ (χ i h) (f i x)+ρ (θ i x) (f i h)

def mixed (J : Finset I) (f : I→H→E) (c : I→E) (x:H) : E :=
  (∑ i∈J,f i x)+pure ρ θ Finset.univ c x

def linearTwist (j : I) (h : H) (f : I→H→E) (i : I) (x : H) : E :=
  ρ (χ i h) (f i x)-ρ (χ j h) (f i x)

def pureTwist (J : Finset I) (j : I) (h : H) (f : I→H→E) (c : I→E) (i : I) : E :=
  ρ (θ i h) (c i)-ρ (χ j h) (c i)+(if i∈J then f i h else 0)

omit [Fintype I] [DecidableEq I] in
theorem twist_skew (f : I→H→E) (hf : Skew ρ χ θ f) (j : I) (h : H) :
    Skew ρ χ θ (linearTwist ρ χ j h f) := by
  intro i x z
  unfold linearTwist
  rw [hf]
  simp only [map_add,map_sub]
  rw [commute_action ρ (χ i h) (χ i z),commute_action ρ (χ j h) (χ i z),
    commute_action ρ (χ i h) (θ i x),commute_action ρ (χ j h) (θ i x)]
  abel

theorem mixed_diff (J : Finset I) (f : I→H→E) (hf : Skew ρ χ θ f)
    (c : I→E) (j : I) (h : H) :
    diff ρ (mixed ρ θ J f c) (χ j) h=
      mixed ρ θ J (linearTwist ρ χ j h f) (pureTwist ρ χ θ J j h f c) := by
  classical
  funext x
  unfold diff mixed pure linearTwist pureTwist
  simp only [map_add,map_sum,map_mul,AddAut.mul_apply,map_sub]
  unfold Skew at hf
  simp_rw [hf]
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib]
  have he : (∑ i : I,ρ (θ i x) (if i∈J then f i h else 0)) = ∑ i∈J,ρ (θ i x) (f i h) := by
    simp only [apply_ite,map_zero]
    rw [←Finset.sum_filter]
    congr 1
    simp
  rw [he]
  simp_rw [←commute_action ρ (χ j h) (θ _ x)]
  simp only [Finset.sum_sub_distrib]
  abel

theorem mixed_cover (J : Finset I) (f : I→H→E) (c : I→E)
    (hs : Skew ρ χ θ f) (hf : Nonzero (mixed ρ θ J f c)) :
    Cover (mixed ρ θ J f c) (2^J.card*2^(Fintype.card I-1)) := by
  classical
  induction J using Finset.induction_on generalizing f c with
  | empty =>
    have he : mixed ρ θ (∅:Finset I) f c=pure ρ θ Finset.univ c := by funext x; simp [mixed]
    rw [he,Finset.card_empty,pow_zero,one_mul]
    exact pure_cover ρ θ _ c (he ▸ hf)
  | @insert j J hj ih =>
    by_cases hΔ : ∃ h,Nonzero (diff ρ (mixed ρ θ (insert j J) f c) (χ j) h)
    · obtain ⟨h,hf'⟩ := hΔ
      let f' := linearTwist ρ χ j h f
      let c' := pureTwist ρ χ θ (insert j J) j h f c
      have he : diff ρ (mixed ρ θ (insert j J) f c) (χ j) h=mixed ρ θ J f' c' := by
        rw [mixed_diff ρ χ θ _ _ hs]
        funext x
        unfold mixed
        rw [Finset.sum_insert hj]
        simp [f',c',linearTwist]
      have hc := ih f' c' (twist_skew ρ χ θ f hs j h) (he ▸ hf')
      have hd := lift_cover ρ (mixed ρ θ (insert j J) f c) (χ j) h _ (he.symm ▸ hc)
      rw [Finset.card_insert_of_notMem hj,pow_succ']
      simpa only [mul_assoc] using hd
    · push Not at hΔ
      exact cover_mono (cover_full _ (diff_zero_full ρ _ _ hf hΔ)) (Nat.mul_pos (by positivity) (by positivity))

end Indexed

section Power

variable (α : H→*U) (a : H→E)
variable (ha : ∀ x y,a (x*y)=a x+ρ (α x) (a y))

def arrowPower (n : ℕ) (i : Fin n) : H→*U := α^i.val

def arrowNext (n : ℕ) (i : Fin n) : H→*U := α^(i.val+1)

def arrowTerm (n : ℕ) (i : Fin n) (x : H) : E := ρ (α x^i.val) (a x)

include ha in
theorem arrow_skew (n : ℕ) :
    Skew ρ (arrowPower α n) (arrowNext α n) (arrowTerm ρ α a n) := by
  intro i x h
  unfold arrowPower arrowNext arrowTerm
  simp only [MonoidHom.pow_apply,map_mul,mul_pow,AddAut.mul_apply]
  rw [ha,map_add,map_add,commute_action ρ (α x^i.val) (α h^i.val) (a x),commute_action ρ (α h^i.val) (α x) (a h)]
  congr 1
  rw [←AddAut.mul_apply,←map_mul,←pow_succ]

include ha in
theorem cocycle_one : a 1=0 := by
  have hh := ha 1 1
  simp at hh
  exact hh

include ha in
theorem cocycle_pow (x : H) (n : ℕ) :
    a (x^n)=∑ i∈Finset.range n,ρ (α x^i) (a x) := by
  induction n with
  | zero => simp [cocycle_one ρ α a ha]
  | succ n ih => rw [pow_succ,ha,ih,map_pow,Finset.sum_range_succ]

include ha in
theorem cocycle_pow_cover (n : ℕ) (hn : 0<n) (hf : Nonzero (fun x=>a (x^n))) :
    Cover (fun x=>a (x^n)) (2^(2*n-1)) := by
  classical
  have h := mixed_cover ρ (arrowPower α n) (arrowNext α n) (Finset.univ : Finset (Fin n))
    (arrowTerm ρ α a n) (fun _=>0) (arrow_skew ρ α a ha n)
  have he : mixed ρ (arrowNext α n) Finset.univ (arrowTerm ρ α a n) (fun _=>0)=(fun x=>a (x^n)) := by
    funext x
    unfold mixed pure arrowTerm
    simp only [map_zero,Finset.sum_const_zero,add_zero]
    rw [cocycle_pow ρ α a ha,Finset.sum_fin_eq_sum_range]
    apply Finset.sum_congr rfl
    intro i hi
    rw [dif_pos (Finset.mem_range.mp hi)]
  have hh := h (he.symm ▸ hf)
  rw [he,Finset.card_univ,Fintype.card_fin,←pow_add] at hh
  exact (show n+(n-1)=2*n-1 by omega) ▸ hh

end Power

section Wreath

variable {G : Type*} [Group G] (K : Subgroup G) [K.Normal]
variable [IsMulCommutative K] [IsMulCommutative (G⧸K)]

local instance commK : CommGroup K :=
  CommGroup.mk (isMulCommutative_iff.mp (inferInstance : IsMulCommutative K))

local instance commQ : CommGroup (G⧸K) :=
  CommGroup.mk (isMulCommutative_iff.mp (inferInstance : IsMulCommutative (G⧸K)))

noncomputable def rep (b : G⧸K) : G := Quotient.out b

omit [IsMulCommutative K] [IsMulCommutative (G⧸K)] in
theorem rep_mk (b : G⧸K) : QuotientGroup.mk' K (rep K b)=b := Quotient.out_eq b

def shift (b : G⧸K) : AddAut ((G⧸K)→Additive K) where
  toFun f x := f (x*b)
  invFun f x := f (x*b⁻¹)
  left_inv f := by funext x; simp [mul_assoc]
  right_inv f := by funext x; simp [mul_assoc]
  map_add' f g := rfl

def shiftHom : (G⧸K)→*AddAut ((G⧸K)→Additive K) where
  toFun := shift K
  map_one' := by apply AddEquiv.ext; intro f; funext x; change f (x*1)=f x; rw [mul_one]
  map_mul' a b := by apply AddEquiv.ext; intro f; funext x; change f (x*(a*b))=f (x*a*b); rw [mul_assoc]

noncomputable def wreathA (g : G) (x : G⧸K) : Additive K :=
  Additive.ofMul ⟨rep K x*g*(rep K (x*QuotientGroup.mk' K g))⁻¹,by
    apply (QuotientGroup.eq_one_iff _).mp
    change QuotientGroup.mk' K _=1
    rw [map_mul,map_mul,map_inv,rep_mk,rep_mk,mul_inv_cancel]⟩

omit [IsMulCommutative K] in
theorem wreath_cocycle (g h : G) :
    wreathA K (g*h)=wreathA K g+shiftHom K (QuotientGroup.mk' K g) (wreathA K h) := by
  funext x
  change Additive.ofMul _=Additive.ofMul _
  apply congrArg Additive.ofMul
  apply Subtype.ext
  change rep K x*(g*h)*(rep K (x*QuotientGroup.mk' K (g*h)))⁻¹ =
    (rep K x*g*(rep K (x*QuotientGroup.mk' K g))⁻¹)*
      (rep K (x*QuotientGroup.mk' K g)*h*(rep K ((x*QuotientGroup.mk' K g)*QuotientGroup.mk' K h))⁻¹)
  rw [map_mul,mul_assoc x]
  group

omit [IsMulCommutative K] in
theorem wreath_detect (g : G) (hb : QuotientGroup.mk' K g=1) (ha : wreathA K g=0) : g=1 := by
  have hh := congrArg (fun f : (G⧸K)→Additive K=>f 1) ha
  change (Additive.ofMul _ : Additive K)=Additive.ofMul 1 at hh
  have hh' := congrArg (fun a : Additive K => ((Additive.toMul a : K) : G)) hh
  change rep K 1*g*(rep K (1*QuotientGroup.mk' K g))⁻¹=1 at hh'
  rw [hb,mul_one] at hh'
  have he := congrArg (fun z : G => (rep K 1)⁻¹*z*rep K 1) hh'
  simpa [mul_assoc] using he

def FailureCover (n N : ℕ) : Prop :=
  ∃ S : Finset G,S.card≤N ∧ ∀ x : G,∃ t∈S,(x*t)^n≠1

omit [IsMulCommutative K] in
theorem quotient_failure_cover (n : ℕ) (hn : 0<n)
    (h : ∃ g : G,QuotientGroup.mk' K (g^n)≠1) :
    FailureCover (G:=G) n (2^(2*n-1)) := by
  classical
  obtain ⟨g,hg⟩ := h
  refine ⟨{1,g},?_,?_⟩
  · calc
      _ ≤  ({g} : Finset G).card+1 := Finset.card_insert_le _ _
      _ = 2 := by simp
      _ ≤ _ := by
        have he : 1≤2*n-1 := by omega
        exact Nat.pow_le_pow_right (by decide : 0<2) he
  · intro x
    by_cases hx : x^n=1
    · refine ⟨g,by simp,?_⟩
      intro he
      apply hg
      have hh := congrArg (QuotientGroup.mk' K) he
      rw [map_pow,map_mul,mul_pow,←map_pow,hx,map_one,one_mul,←map_pow] at hh
      exact hh
    · exact ⟨1,by simp,by simpa using hx⟩

include K in
theorem wreath_failure_cover (n : ℕ) (hn : 0<n) (h : ∃ g : G,g^n≠1) :
    FailureCover (G:=G) n (2^(2*n-1)) := by
  classical
  by_cases hb : ∃ g : G,QuotientGroup.mk' K (g^n)≠1
  · exact quotient_failure_cover K n hn hb
  · push Not at hb
    have hf : Nonzero (fun g : G=>wreathA K (g^n)) := by
      obtain ⟨g,hg⟩ := h
      exact ⟨g,fun ha=>hg (wreath_detect K _ (hb g) ha)⟩
    obtain ⟨S,hS,hcover⟩ := cocycle_pow_cover (shiftHom K) (QuotientGroup.mk' K) (wreathA K)
      (wreath_cocycle K) n hn hf
    refine ⟨S,hS,?_⟩
    intro x
    obtain ⟨t,ht,he⟩ := hcover x
    refine ⟨t,ht,?_⟩
    intro hz
    apply he
    change wreathA K ((x*t)^n)=0
    rw [hz]
    exact cocycle_one (shiftHom K) (QuotientGroup.mk' K) (wreathA K) (wreath_cocycle K)

end Wreath

section Count

variable {G : Type*} [Group G] [Fintype G]

theorem failure_cover_count (n N : ℕ) (h : FailureCover (G:=G) n N) :
    Nat.card G≤N*Nat.card {x : G // x^n≠1} := by
  classical
  obtain ⟨S,hS,hh⟩ := h
  let f : G→S×{x : G // x^n≠1} := fun x=>
    (⟨Classical.choose (hh x),(Classical.choose_spec (hh x)).1⟩,
      ⟨x*Classical.choose (hh x),(Classical.choose_spec (hh x)).2⟩)
  have hi : Function.Injective f := by
    intro x y he
    have ht := congrArg (fun z => z.1.val) he
    have hu := congrArg (fun z => z.2.val) he
    change Classical.choose (hh x)=Classical.choose (hh y) at ht
    change x*Classical.choose (hh x)=y*Classical.choose (hh y) at hu
    rw [ht] at hu
    exact mul_right_cancel hu
  have hcard := Nat.card_le_card_of_injective f hi
  rw [Nat.card_prod,Nat.card_eq_fintype_card (α:=S),Fintype.card_coe] at hcard
  exact hcard.trans (Nat.mul_le_mul_right _ hS)

theorem failure_cover_fraction (n N : ℕ) (hN : 0<N) (h : FailureCover (G:=G) n N) :
    1/(N:ℚ)≤(Nat.card {x : G // x^n≠1}:ℚ)/(Nat.card G:ℚ) := by
  have hh := failure_cover_count n N h
  have hG : (0:ℚ)<Nat.card G := by exact_mod_cast (Nat.card_pos (α:=G))
  have hN' : (0:ℚ)<N := by exact_mod_cast hN
  rw [div_le_div_iff₀ hN' hG]
  exact_mod_cast (by simpa [mul_comm] using hh)

end Count

section Meta

variable {G : Type*} [Group G]

theorem derived_comm_kernel (h : derivedSeries G 2=⊥) :
    IsMulCommutative (derivedSeries G 1) := by
  apply isMulCommutative_iff.mpr
  intro x y
  apply Subtype.ext
  have hh := Subgroup.commutator_mem_commutator x.property y.property
  rw [←derivedSeries_succ G 1,h] at hh
  exact commutatorElement_eq_one_iff_mul_comm.mp (Subgroup.mem_bot.mp hh)

theorem derived_comm_quotient :
    IsMulCommutative (G⧸derivedSeries G 1) := by
  apply isMulCommutative_iff.mpr
  intro x y
  obtain ⟨a,rfl⟩ := QuotientGroup.mk'_surjective (derivedSeries G 1) x
  obtain ⟨b,rfl⟩ := QuotientGroup.mk'_surjective (derivedSeries G 1) y
  apply commutatorElement_eq_one_iff_mul_comm.mp
  rw [←map_commutatorElement]
  apply (QuotientGroup.eq_one_iff _).mpr
  rw [derivedSeries_one]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top a) (Subgroup.mem_top b)

theorem metabelian_power_cover (hm : derivedSeries G 2=⊥) (n : ℕ) (hn : 0<n)
    (h : ∃ g : G,g^n≠1) : FailureCover (G:=G) n (2^(2*n-1)) := by
  letI : IsMulCommutative (derivedSeries G 1) := derived_comm_kernel hm
  letI : IsMulCommutative (G⧸derivedSeries G 1) := derived_comm_quotient
  exact wreath_failure_cover (derivedSeries G 1) n hn h

theorem metabelian_power_gap [Finite G] (hm : derivedSeries G 2=⊥) (n : ℕ) (hn : 0<n)
    (h : ∃ g : G,g^n≠1) :
    1/((2^(2*n-1):ℕ):ℚ)≤(Nat.card {x : G // x^n≠1}:ℚ)/(Nat.card G:ℚ) := by
  letI : Fintype G := Fintype.ofFinite _
  exact failure_cover_fraction n _ (by positivity) (metabelian_power_cover hm n hn h)

end Meta

end YankovskiyGap

#print axioms YankovskiyGap.cover_full
#print axioms YankovskiyGap.cover_mono
#print axioms YankovskiyGap.diff_zero_full
#print axioms YankovskiyGap.lift_cover
#print axioms YankovskiyGap.commute_action
#print axioms YankovskiyGap.pure_diff
#print axioms YankovskiyGap.pure_cover
#print axioms YankovskiyGap.twist_skew
#print axioms YankovskiyGap.mixed_diff
#print axioms YankovskiyGap.mixed_cover
#print axioms YankovskiyGap.arrow_skew
#print axioms YankovskiyGap.cocycle_one
#print axioms YankovskiyGap.cocycle_pow
#print axioms YankovskiyGap.cocycle_pow_cover
#print axioms YankovskiyGap.rep_mk
#print axioms YankovskiyGap.wreath_cocycle
#print axioms YankovskiyGap.wreath_detect
#print axioms YankovskiyGap.quotient_failure_cover
#print axioms YankovskiyGap.wreath_failure_cover
#print axioms YankovskiyGap.failure_cover_count
#print axioms YankovskiyGap.failure_cover_fraction
#print axioms YankovskiyGap.derived_comm_kernel
#print axioms YankovskiyGap.derived_comm_quotient
#print axioms YankovskiyGap.metabelian_power_cover
#print axioms YankovskiyGap.metabelian_power_gap
