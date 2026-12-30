import YankBase
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.PGroup
import Mathlib.GroupTheory.Perm.Fin

namespace YankovskiyGroup

open Yankovskiy
open scoped BigOperators

noncomputable section

variable {p : ℕ} [Fact p.Prime]

abbrev E (p : ℕ) := Fin p→ZMod p
abbrev M (p : ℕ) [Fact p.Prime] := Fin p→Truncated p

def actScalar (a : E p) : Truncated p := unitScalar (fun i => truncate (MvPolynomial.X i)) a

theorem act_zero : actScalar (0:E p)=1 := unitScalar_zero _

theorem act_add (a b : E p) : actScalar (a+b)=actScalar a*actScalar b :=
  unitScalar_add truncatedIdeal truncated_nilpotent _ truncated_variable_mem a b

theorem act_neg_mul (a : E p) : actScalar (-a)*actScalar a=1 := by
  rw [←act_add,neg_add_cancel,act_zero]

theorem act_minus_one (a : E p) : actScalar a-1∈truncatedIdeal := by
  have h := scalar_linear_mod truncatedIdeal (fun i : Fin p => truncate (MvPolynomial.X i)) a truncated_variable_mem
  have hl : linearScalar (fun i : Fin p => truncate (MvPolynomial.X i)) a∈truncatedIdeal :=
    truncatedIdeal.sum_mem (fun i hi => truncatedIdeal.mul_mem_left _ (truncated_variable_mem i))
  have hh := truncatedIdeal.add_mem (ideal_sq_le _ h) hl
  simpa [actScalar] using hh

structure Raw (p : ℕ) [Fact p.Prime] where
  arrow : E p
  translation : M p

namespace Raw

@[ext] theorem ext' {x y : Raw p} (h1 : x.arrow=y.arrow) (h2 : ∀ i,x.translation i=y.translation i) :
    x=y := by cases x; cases y; simp_all [funext_iff]

instance : Group (Raw p) where
  one := ⟨0,0⟩
  mul x y := ⟨x.arrow+y.arrow,fun i=>x.translation i+actScalar x.arrow*y.translation i⟩
  inv x := ⟨-x.arrow,fun i=> -(actScalar (-x.arrow)*x.translation i)⟩
  mul_assoc x y z := by
    apply ext'
    · change x.arrow+y.arrow+z.arrow=x.arrow+(y.arrow+z.arrow)
      abel
    · intro i
      change x.translation i+actScalar x.arrow*y.translation i+actScalar (x.arrow+y.arrow)*z.translation i=
        x.translation i+actScalar x.arrow*(y.translation i+actScalar y.arrow*z.translation i)
      rw [act_add]
      ring
  one_mul x := by
    apply ext'
    · change 0+x.arrow=x.arrow; simp
    · intro i
      change 0+actScalar (0:E p)*x.translation i=x.translation i
      rw [act_zero]; ring
  mul_one x := by
    apply ext'
    · change x.arrow+0=x.arrow; simp
    · intro i
      change x.translation i+actScalar x.arrow*0=x.translation i
      ring
  inv_mul_cancel x := by
    apply ext'
    · change -x.arrow+x.arrow=0; simp
    · intro i
      change -(actScalar (-x.arrow)*x.translation i)+actScalar (-x.arrow)*x.translation i=0
      ring

@[simp] theorem arrow_one : (1:Raw p).arrow=0 := rfl
@[simp] theorem trans_one (i : Fin p) : (1:Raw p).translation i=0 := rfl
@[simp] theorem arrow_mul (x y : Raw p) : (x*y).arrow=x.arrow+y.arrow := rfl
@[simp] theorem trans_mul (x y : Raw p) (i : Fin p) :
    (x*y).translation i=x.translation i+actScalar x.arrow*y.translation i := rfl
@[simp] theorem arrow_inv (x : Raw p) : x⁻¹.arrow= -x.arrow := rfl
@[simp] theorem trans_inv (x : Raw p) (i : Fin p) :
    x⁻¹.translation i= -(actScalar (-x.arrow)*x.translation i) := rfl

def arrowHom : Raw p→*Multiplicative (E p) where
  toFun x := Multiplicative.ofAdd x.arrow
  map_one' := rfl
  map_mul' _ _ := rfl

def affineHom : Raw p→*Affine (Truncated p) (Fin p) where
  toFun x := ⟨actScalar x.arrow,x.translation⟩
  map_one' := by apply Affine.ext'; simp [act_zero]; intro i; rfl
  map_mul' x y := by apply Affine.ext'; simp [act_add]; intro i; rfl

theorem arrow_pow (x : Raw p) (n : ℕ) : (x^n).arrow=n • x.arrow := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ,arrow_mul,ih,succ_nsmul]

theorem translation_pow_commute (x : Raw p) (n : ℕ) (i : Fin p) :
    (x^n).translation i=((affineHom x)^n).shift i := by
  rw [←map_pow]
  rfl

theorem raw_finite : Finite (Raw p) := by
  letI : Finite (Truncated p) := finite_truncated
  exact Finite.of_injective (fun x : Raw p => (x.arrow,x.translation))
    (by intro a b h; apply ext'; exact congrArg Prod.fst h; intro i; exact congrFun (congrArg Prod.snd h) i)

theorem commute_zero_arrow (x y : Raw p) (hx : x.arrow=0) (hy : y.arrow=0) : Commute x y := by
  apply ext'
  · simp [hx,hy]
  · intro i
    simp [hx,hy,act_zero,add_comm]

def Good : Subgroup (Raw p) where
  carrier := {x | ∀ i,x.translation i-ZMod.castHom (dvd_refl p) (Truncated p) (x.arrow i)∈truncatedIdeal}
  one_mem' := by intro i; simp
  mul_mem' {x y} hx hy := by
    intro i
    have hx' := hx i
    have hy' := hy i
    change x.translation i-ZMod.castHom (dvd_refl p) (Truncated p) (x.arrow i)∈truncatedIdeal at hx'
    change y.translation i-ZMod.castHom (dvd_refl p) (Truncated p) (y.arrow i)∈truncatedIdeal at hy'
    simp only [trans_mul,arrow_mul,Pi.add_apply,map_add]
    have h1 := truncatedIdeal.mul_mem_left (y.translation i) (act_minus_one x.arrow)
    have hcomb := truncatedIdeal.add_mem (truncatedIdeal.add_mem hx' hy') h1
    convert hcomb using 1
    ring
  inv_mem' {x} hx := by
    intro i
    have hx' := hx i
    change x.translation i-ZMod.castHom (dvd_refl p) (Truncated p) (x.arrow i)∈truncatedIdeal at hx'
    simp only [trans_inv,arrow_inv,Pi.neg_apply,map_neg]
    have h1 := truncatedIdeal.mul_mem_left (x.translation i) (act_minus_one (-x.arrow))
    have hcomb := truncatedIdeal.neg_mem (truncatedIdeal.add_mem hx' h1)
    convert hcomb using 1
    ring

def generator (i : Fin p) : Raw p :=
  ⟨fun j=>if j=i then 1 else 0,fun j=>if j=i then 1 else 0⟩

def H : Subgroup (Raw p) := Subgroup.closure (Set.range generator)

theorem generator_good (i : Fin p) : generator i∈Good (p:=p) := by
  intro j
  by_cases h : j=i <;> simp [generator,h]

theorem H_le_good : H (p:=p) ≤ Good := (Good (p:=p)).closure_le.mpr (by
  rintro _ ⟨i,rfl⟩; exact generator_good i)

theorem gen_mem_H (i : Fin p) : generator i∈H (p:=p) := Subgroup.subset_closure ⟨i,rfl⟩

def genH (i : Fin p) : H (p:=p) := ⟨generator i,gen_mem_H i⟩

def arrowH : H (p:=p)→*Multiplicative (E p) := arrowHom.comp (H (p:=p)).subtype

theorem arrowH_surjective : Function.Surjective (arrowH (p:=p)) := by
  intro a
  let b : E p := Multiplicative.toAdd a
  have hsum (S : Finset (Fin p)) : ∃ x : H (p:=p), x.val.arrow=∑ i∈S,fun j => if j=i then b i else 0 := by
    classical
    induction S using Finset.induction_on with
    | empty => exact ⟨1,by simp⟩
    | @insert i S hi ih =>
      obtain ⟨x,hx⟩ := ih
      refine ⟨genH i ^ (b i).val * x,?_⟩
      change ((generator i ^ (b i).val)*x.val).arrow=_
      rw [arrow_mul,arrow_pow,hx,Finset.sum_insert hi]
      congr 1
      funext j
      by_cases h : j=i
      · subst j
        simp [generator,nsmul_eq_mul]
      · simp [generator,h]
  obtain ⟨x,hx⟩ := hsum Finset.univ
  refine ⟨x,?_⟩
  change Multiplicative.ofAdd x.val.arrow=a
  rw [hx]
  change (∑ i,fun j => if j=i then b i else 0)=b
  funext j
  rw [Finset.sum_apply]
  simp

theorem p_power_in_H (x : H (p:=p)) :
    (x.val^p).arrow=0 ∧ ∀ i,(x.val^p).translation i=truncate (powerPoly x.val.arrow i) := by
  have hgood := H_le_good x.prop
  have hh := actual_truncated_poly_power x.val.arrow x.val.translation hgood
  constructor
  · rw [arrow_pow]
    funext i
    simp [nsmul_eq_mul]
  · intro i
    rw [translation_pow_commute]
    exact hh.2 i

theorem H_derived_two : derivedSeries (H (p:=p)) 2=⊥ := by
  have hker : derivedSeries (H (p:=p)) 1 ≤ arrowH.ker := by
    rw [derivedSeries_succ,derivedSeries_zero]
    apply Subgroup.commutator_le.mpr
    intro x hx y hy
    rw [MonoidHom.mem_ker,map_commutatorElement,commutatorElement_eq_one_iff_mul_comm]
    exact mul_comm _ _
  rw [derivedSeries_succ,eq_bot_iff]
  apply Subgroup.commutator_le.mpr
  intro x hx y hy
  rw [Subgroup.mem_bot,commutatorElement_eq_one_iff_mul_comm]
  apply Subtype.ext
  have hxa : x.val.arrow=0 := hker hx
  have hya : y.val.arrow=0 := hker hy
  exact commute_zero_arrow _ _ hxa hya

theorem truncated_power_top (a : E p) (i : Fin p) :
    truncate (powerPoly a i)∈truncatedIdeal^(p-1) := by
  rw [show truncate (powerPoly a i)=ZMod.castHom (dvd_refl p) (Truncated p) (a i)*
      (linearScalar (fun j : Fin p => truncate (MvPolynomial.X j)) a)^(p-1) by
    simp [powerPoly,truncate_C,truncate_linear]]
  apply (truncatedIdeal^(p-1)).mul_mem_left
  apply Ideal.pow_mem_pow
  exact truncatedIdeal.sum_mem (fun j hj => truncatedIdeal.mul_mem_left _ (truncated_variable_mem j))

theorem span_top (v : Fin p→MvPolynomial (Fin p) (ZMod p)) (hv : v∈powerSpan (p:=p)) :
    ∀ i,truncate (v i)∈truncatedIdeal^(p-1) := by
  apply Submodule.span_induction (p:=fun w _ => ∀ i,truncate (w i)∈truncatedIdeal^(p-1)) _ _ _ _ hv
  · rintro _ ⟨a,rfl⟩
    exact truncated_power_top a
  · intro i
    simp
  · intro x y hx hy h1 h2 i
    rw [Pi.add_apply,map_add]
    exact (truncatedIdeal^(p-1)).add_mem (h1 i) (h2 i)
  · intro a x hx h i
    rw [Pi.smul_apply,MvPolynomial.smul_eq_C_mul,map_mul]
    exact (truncatedIdeal^(p-1)).mul_mem_left _ (h i)

def CentralSpan : Subgroup (Raw p) where
  carrier := {x | x.arrow=0 ∧ ∃ v∈powerSpan (p:=p), ∀ i,x.translation i=truncate (v i)}
  one_mem' := by refine ⟨rfl,0,Submodule.zero_mem _,?_⟩; simp
  mul_mem' {x y} hx hy := by
    obtain ⟨hxa,u,hu,hxu⟩ := hx
    obtain ⟨hya,v,hv,hyv⟩ := hy
    refine ⟨by simp [hxa,hya],u+v,Submodule.add_mem _ hu hv,?_⟩
    intro i
    rw [trans_mul,hxa,act_zero,one_mul,hxu,hyv,Pi.add_apply,map_add]
  inv_mem' {x} hx := by
    obtain ⟨hxa,u,hu,hxu⟩ := hx
    refine ⟨by simp [hxa],-u,Submodule.neg_mem _ hu,?_⟩
    intro i
    rw [trans_inv,hxa,neg_zero,act_zero,one_mul,hxu,Pi.neg_apply,map_neg]

theorem scalar_fixes_top (a : E p) (x : Truncated p)
    (hx : x∈truncatedIdeal^(p-1)) : actScalar a*x=x := by
  have hh := Ideal.mul_mem_mul hx (act_minus_one a)
  rw [←pow_succ,Nat.sub_add_cancel (Fact.out : p.Prime).pos,truncated_nilpotent] at hh
  have hz := Ideal.mem_bot.mp hh
  rw [mul_sub,mul_one] at hz
  rw [mul_comm]
  exact sub_eq_zero.mp hz

theorem centralSpan_center : CentralSpan (p:=p) ≤ Subgroup.center (Raw p) := by
  intro x hx
  obtain ⟨hxa,u,hu,hxu⟩ := hx
  apply Subgroup.mem_center_iff.mpr
  intro y
  apply ext'
  · simp [hxa]
  · intro i
    have htop : x.translation i∈truncatedIdeal^(p-1) := by rw [hxu]; exact span_top u hu i
    simp [hxa,act_zero,scalar_fixes_top y.arrow _ htop,add_comm]

theorem zero_arrow_power (x : Raw p) (hx : x.arrow=0) (n : ℕ) :
    (x^n).arrow=0 ∧ ∀ i,(x^n).translation i=n • x.translation i := by
  induction n with
  | zero => simp
  | succ n ih =>
    refine ⟨?_,?_⟩
    · simp [pow_succ,ih.1,hx]
    · intro i
      rw [pow_succ,trans_mul,ih.1,act_zero,one_mul,ih.2,succ_nsmul]

theorem zero_arrow_p_pow (x : Raw p) (hx : x.arrow=0) : x^p=1 := by
  apply ext'
  · exact (zero_arrow_power x hx p).1
  · intro i
    rw [(zero_arrow_power x hx p).2]
    simp [nsmul_eq_mul]

def PH : Subgroup (H (p:=p)) := CentralSpan.comap (H (p:=p)).subtype

theorem PH_center : PH (p:=p) ≤ Subgroup.center (H (p:=p)) := by
  intro x hx
  apply Subgroup.mem_center_iff.mpr
  intro y
  apply Subtype.ext
  exact Subgroup.mem_center_iff.mp (centralSpan_center hx) y.val

def spanElement (x : PH (p:=p)) : TruncatedSpan p := ⟨x.val.val.translation,x.prop.2⟩

def lambdaH (i : Fin p) : PH (p:=p)→*Multiplicative (ZMod p) where
  toFun x := Multiplicative.ofAdd (truncatedLambda i (spanElement x))
  map_one' := by
    change truncatedLambda i (spanElement (1:PH (p:=p)))=0
    rw [truncatedLambda_wellDefined _ _ 0 (by intro j; simp [spanElement]),lambda,coeffMissing]
    simp
  map_mul' x y := by
    change truncatedLambda i (spanElement (x*y))=truncatedLambda i (spanElement x)+truncatedLambda i (spanElement y)
    apply truncatedLambda_add
    intro j
    change x.val.val.translation j+actScalar x.val.val.arrow*y.val.val.translation j=
        x.val.val.translation j+y.val.val.translation j
    have hx0 : x.val.val.arrow=0 := x.prop.1
    rw [hx0,act_zero,one_mul]

def pPowerH (x : H (p:=p)) : PH (p:=p) :=
  ⟨x^p,⟨(p_power_in_H x).1,powerPoly x.val.arrow,Submodule.subset_span ⟨_,rfl⟩,(p_power_in_H x).2⟩⟩

theorem lambda_pPower (i : Fin p) (x : H (p:=p)) :
    lambdaH i (pPowerH x)=Multiplicative.ofAdd (∏ j,x.val.arrow j) := by
  change truncatedLambda i (spanElement (pPowerH x))=_
  have he : spanElement (pPowerH x)=truncatedPower x.val.arrow := by
    apply Subtype.ext
    funext j
    exact (p_power_in_H x).2 j
  rw [he,truncatedLambda_product]
  rfl

def oneArrow : E p := fun _ => 1

def witnessH : H (p:=p) := Classical.choose (arrowH_surjective (Multiplicative.ofAdd (oneArrow (p:=p))))

theorem witness_arrow : witnessH.val.arrow=oneArrow (p:=p) :=
  congrArg Multiplicative.toAdd (Classical.choose_spec (arrowH_surjective (Multiplicative.ofAdd (oneArrow (p:=p)))))

def zPH : PH (p:=p) := pPowerH witnessH

theorem lambda_z (i : Fin p) : lambdaH i (zPH (p:=p))=Multiplicative.ofAdd (1:ZMod p) := by
  unfold zPH
  rw [lambda_pPower,witness_arrow]
  simp [oneArrow]

theorem lambdaH_surjective (i : Fin p) : Function.Surjective (lambdaH i) := by
  intro a
  let b := Multiplicative.toAdd a
  refine ⟨zPH ^ b.val,?_⟩
  rw [map_pow,lambda_z]
  change (b.val • (1:ZMod p))=b
  simp [nsmul_eq_mul]

def N (i : Fin p) : Subgroup (H (p:=p)) := (lambdaH i).ker.map PH.subtype

theorem N_le_PH (i : Fin p) : N i ≤ PH (p:=p) := by
  rintro x ⟨y,hy,rfl⟩
  exact y.prop

theorem N_center (i : Fin p) : N i ≤ Subgroup.center (H (p:=p)) := (N_le_PH i).trans PH_center

instance N_normal (i : Fin p) : (N i).Normal :=
  ⟨fun x hx y => by
    have h := Subgroup.mem_center_iff.mp (N_center i hx) y
    rw [h,mul_assoc,mul_inv_cancel,mul_one]
    exact hx⟩

def B (i : Fin p) := H (p:=p) ⧸ N i

instance B_group (i : Fin p) : Group (B i) := inferInstanceAs (Group (H (p:=p) ⧸ N i))

def quotientH (i : Fin p) : H (p:=p)→*B i := QuotientGroup.mk' (N i)

theorem B_finite (i : Fin p) : Finite (B i) := by
  letI : Finite (Raw p) := raw_finite
  exact Finite.of_surjective (quotientH i) (QuotientGroup.mk'_surjective (N i))

theorem B_derived_two (i : Fin p) : derivedSeries (B i) 2=⊥ := by
  rw [←map_derivedSeries_eq (f:=quotientH i) (QuotientGroup.mk'_surjective (N i)) 2,H_derived_two,Subgroup.map_bot]

def zB (i : Fin p) : B i := quotientH i zPH.val

theorem zB_center (i : Fin p) : zB i∈Subgroup.center (B i) := by
  apply Subgroup.mem_center_iff.mpr
  intro y
  obtain ⟨h,rfl⟩ := QuotientGroup.mk'_surjective (N i) y
  change quotientH i h * quotientH i zPH.val = quotientH i zPH.val * quotientH i h
  rw [←map_mul,←map_mul]
  exact congrArg (quotientH i) (Subgroup.mem_center_iff.mp (PH_center zPH.prop) h)

theorem zB_ne_one (i : Fin p) : zB i≠1 := by
  intro h
  have hz : zPH.val∈N i := (QuotientGroup.eq_one_iff (N:=N i) zPH.val).mp h
  obtain ⟨x,hx,he⟩ := hz
  have hxe : x=zPH := Subtype.ext he
  change lambdaH i x=1 at hx
  rw [hxe,lambda_z] at hx
  change (1:ZMod p)=0 at hx
  exact one_ne_zero hx

theorem zB_pow_p (i : Fin p) : zB i^p=1 := by
  rw [zB,←map_pow]
  have h : (zPH (p:=p)).val^p=1 := by
    apply Subtype.ext
    exact zero_arrow_p_pow _ zPH.prop.1
  rw [h,map_one]

theorem zB_order (i : Fin p) : orderOf (zB i)=p := by
  have hd := orderOf_dvd_iff_pow_eq_one.mpr (zB_pow_p i)
  rcases (Nat.dvd_prime (Fact.out : p.Prime)).mp hd with h|h
  · exact (zB_ne_one i (orderOf_eq_one_iff.mp h)).elim
  · exact h

theorem quotient_eq_of_lambda_eq (i : Fin p) (x y : PH (p:=p))
    (h : lambdaH i x=lambdaH i y) : quotientH i x.val=quotientH i y.val := by
  have hm : x.val*y.val⁻¹∈N i := by
    refine ⟨x*y⁻¹,?_ ,rfl⟩
    change lambdaH i (x*y⁻¹)=1
    rw [map_mul,map_inv,h,mul_inv_cancel]
  have he : quotientH i (x.val*y.val⁻¹)=1 := (QuotientGroup.eq_one_iff (N:=N i) (x.val*y.val⁻¹)).mpr hm
  rw [map_mul,map_inv,mul_inv_eq_one] at he
  exact he

theorem power_law_H (i : Fin p) (x : H (p:=p)) :
    (quotientH i x)^p=(zB i)^(∏ j,x.val.arrow j).val := by
  rw [←map_pow,zB,←map_pow]
  have h : lambdaH i (pPowerH x)=lambdaH i (zPH^(∏ j,x.val.arrow j).val) := by
    rw [lambda_pPower,map_pow,lambda_z]
    change (∏ j,x.val.arrow j)=((∏ j,x.val.arrow j).val • (1:ZMod p))
    simp [nsmul_eq_mul]
  exact quotient_eq_of_lambda_eq i _ _ h

def ell (i : Fin p) : B i→*Multiplicative (E p) :=
  QuotientGroup.lift (N i) arrowH (by
    intro x hx
    exact (N_le_PH i hx).1)

theorem ell_quotient (i : Fin p) (x : H (p:=p)) : ell i (quotientH i x)=arrowH x := rfl

theorem ell_surjective (i : Fin p) : Function.Surjective (ell i) := by
  intro a
  obtain ⟨x,hx⟩ := arrowH_surjective a
  exact ⟨quotientH i x,hx⟩

theorem basic_power_law (i : Fin p) (b : B i) :
    b^p=(zB i)^(∏ j,Multiplicative.toAdd (ell i b) j).val := by
  obtain ⟨x,rfl⟩ := QuotientGroup.mk'_surjective (N i) b
  exact power_law_H i x

def translationFromPoly (v : Fin p→MvPolynomial (Fin p) (ZMod p)) : Raw p :=
  ⟨0,fun i => truncate (v i)⟩

theorem span_in_H (v : Fin p→MvPolynomial (Fin p) (ZMod p)) (hv : v∈powerSpan (p:=p)) :
    translationFromPoly v∈H (p:=p) := by
  apply Submodule.span_induction (p := fun w _ => translationFromPoly w∈H (p:=p)) _ _ _ _ hv
  · rintro _ ⟨a,rfl⟩
    obtain ⟨x,hx⟩ := arrowH_surjective (Multiplicative.ofAdd a)
    have hxa : x.val.arrow=a := congrArg Multiplicative.toAdd hx
    have he : translationFromPoly (powerPoly a)=x.val^p := by
      apply ext'
      · exact (p_power_in_H x).1.symm
      · intro i
        change truncate (powerPoly a i)=(x.val^p).translation i
        rw [←hxa]
        exact ((p_power_in_H x).2 i).symm
    rw [he]
    exact H.pow_mem x.prop _
  · have he : translationFromPoly (0 : Fin p→MvPolynomial (Fin p) (ZMod p))=1 := by apply ext'; rfl; intro i; simp [translationFromPoly]
    rw [he]
    exact H.one_mem
  · intro x y hx hy h1 h2
    have he : translationFromPoly (x+y)=translationFromPoly x*translationFromPoly y := by
      apply ext'
      · simp [translationFromPoly]
      · intro i
        simp [translationFromPoly,act_zero]
    rw [he]
    exact H.mul_mem h1 h2
  · intro a x hx h
    have he : translationFromPoly (a • x)=(translationFromPoly x)^a.val := by
      apply ext'
      · exact (zero_arrow_power _ rfl _).1.symm
      · intro i
        rw [(zero_arrow_power _ rfl _).2]
        change truncate (a • x i)=a.val • truncate (x i)
        rw [MvPolynomial.smul_eq_C_mul,map_mul,truncate_C,nsmul_eq_mul]
        congr 1
        rw [←map_natCast (ZMod.castHom (dvd_refl p) (Truncated p)),ZMod.natCast_zmod_val]
    rw [he]
    exact H.pow_mem h _

theorem CentralSpan_le_H : CentralSpan (p:=p) ≤ H (p:=p) := by
  intro x hx
  obtain ⟨hxa,v,hv,hxv⟩ := hx
  have he : x=translationFromPoly v := by
    apply ext'
    · exact hxa
    · exact hxv
  rw [he]
  exact span_in_H v hv

theorem H_p_squared (x : H (p:=p)) : x^(p^2)=1 := by
  apply Subtype.ext
  change x.val^(p^2)=1
  rw [pow_two,pow_mul]
  exact zero_arrow_p_pow _ (p_power_in_H x).1

theorem B_p_squared (i : Fin p) (x : B i) : x^(p^2)=1 := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (N i) x
  change (quotientH i y)^(p^2)=1
  rw [←map_pow,H_p_squared,map_one]

theorem B_p_group (i : Fin p) : IsPGroup p (B i) := fun x => ⟨2,B_p_squared i x⟩

theorem B_card_p_power (i : Fin p) : ∃ b : ℕ,Nat.card (B i)=p^b := by
  letI : Finite (B i) := B_finite i
  exact IsPGroup.iff_card.mp (B_p_group i)

theorem B_exponent_witness (i : Fin p) : ∃ x : B i, x^p≠1 := by
  refine ⟨quotientH i witnessH,?_⟩
  rw [power_law_H,witness_arrow]
  have hp : p≠1 := (Fact.out : p.Prime).ne_one
  simp [oneArrow,ZMod.val_one'' hp,zB_ne_one]

section Permutations

open MvPolynomial

theorem rename_augmentation (e : Equiv.Perm (Fin p)) :
    Ideal.map (rename e) (augmentation (p:=p)) ≤ augmentation := by
  unfold augmentation
  rw [Ideal.map_span,Ideal.span_le]
  rintro f ⟨u,⟨j,rfl⟩,rfl⟩
  rw [rename_X]
  exact Ideal.subset_span ⟨e j,rfl⟩

theorem rename_augmentation_pow (e : Equiv.Perm (Fin p)) (n : ℕ) :
    Ideal.map (rename e) (augmentation (p:=p)^n) ≤ augmentation^n := by
  rw [Ideal.map_pow]
  exact pow_le_pow_left' (rename_augmentation e) n

def renameTrunc (e : Equiv.Perm (Fin p)) : Truncated p→+*Truncated p :=
  Ideal.Quotient.lift _ (truncate.comp (rename e).toRingHom) (by
    intro a ha
    apply Ideal.Quotient.eq_zero_iff_mem.mpr
    exact rename_augmentation_pow e p (Ideal.mem_map_of_mem _ ha))

@[simp] theorem renameTrunc_mk (e : Equiv.Perm (Fin p)) (v : MvPolynomial (Fin p) (ZMod p)) :
    renameTrunc e (truncate v)=truncate (rename e v) := rfl

theorem renameTrunc_mul_perm (e f : Equiv.Perm (Fin p)) (x : Truncated p) :
    renameTrunc (e*f) x=renameTrunc e (renameTrunc f x) := by
  obtain ⟨v,rfl⟩ := Ideal.Quotient.mk_surjective x
  change renameTrunc (e*f) (truncate v)=renameTrunc e (renameTrunc f (truncate v))
  simp only [renameTrunc_mk,rename_rename]
  rfl

theorem renameTrunc_one_perm (x : Truncated p) : renameTrunc (1:Equiv.Perm (Fin p)) x=x := by
  obtain ⟨v,rfl⟩ := Ideal.Quotient.mk_surjective x
  change renameTrunc 1 (truncate v)=truncate v
  rw [renameTrunc_mk]
  simp

theorem renameTrunc_act (e : Equiv.Perm (Fin p)) (a : E p) :
    renameTrunc e (actScalar a)=actScalar (fun i => a (e.symm i)) := by
  unfold actScalar unitScalar
  simp only [map_prod,map_pow,map_add,map_one,renameTrunc_mk,rename_X]
  exact Fintype.prod_equiv e _ _ (by intro j; simp)

def permRaw (e : Equiv.Perm (Fin p)) : Raw p→*Raw p where
  toFun x := ⟨fun i=>x.arrow (e.symm i),fun i=>renameTrunc e (x.translation (e.symm i))⟩
  map_one' := by apply ext'; rfl; intro i; simp
  map_mul' x y := by
    apply ext'
    · rfl
    · intro i
      change renameTrunc e (x.translation (e.symm i)+actScalar x.arrow*y.translation (e.symm i))=
        renameTrunc e (x.translation (e.symm i))+actScalar (fun i=>x.arrow (e.symm i))*renameTrunc e (y.translation (e.symm i))
      rw [map_add,map_mul,renameTrunc_act]

theorem permRaw_mul_perm (e f : Equiv.Perm (Fin p)) (x : Raw p) :
    permRaw (e*f) x=permRaw e (permRaw f x) := by
  have he (i : Fin p) : (e*f).symm i=f.symm (e.symm i) := rfl
  apply ext'
  · funext i
    change x.arrow ((e*f).symm i)=x.arrow (f.symm (e.symm i))
    rw [he]
  · intro i
    change renameTrunc (e*f) (x.translation ((e*f).symm i))=
      renameTrunc e (renameTrunc f (x.translation (f.symm (e.symm i))))
    rw [he,renameTrunc_mul_perm]

theorem permRaw_one_perm (x : Raw p) : permRaw (1:Equiv.Perm (Fin p)) x=x := by
  apply ext'
  · rfl
  · intro i
    exact renameTrunc_one_perm _

theorem permRaw_generator (e : Equiv.Perm (Fin p)) (i : Fin p) :
    permRaw e (generator i)=generator (e i) := by
  apply ext'
  · funext j
    have he : e.symm j=i ↔ j=e i := e.symm_apply_eq
    simp [permRaw,generator,he]
  · intro j
    have he : e.symm j=i ↔ j=e i := e.symm_apply_eq
    change renameTrunc e (if e.symm j=i then 1 else 0)=(if j=e i then 1 else 0)
    by_cases h : j=e i
    · rw [if_pos (he.mpr h),if_pos h,map_one]
    · rw [if_neg (fun h' => h (he.mp h')),if_neg h,map_zero]

theorem permRaw_H (e : Equiv.Perm (Fin p)) : H (p:=p) ≤ H.comap (permRaw e) := by
  apply (H.comap (permRaw e)).closure_le.mpr
  rintro x ⟨i,rfl⟩
  change permRaw e (generator i)∈H
  rw [permRaw_generator]
  exact gen_mem_H _

def permH (e : Equiv.Perm (Fin p)) : H (p:=p)→*H (p:=p) where
  toFun x := ⟨permRaw e x.val,permRaw_H e x.prop⟩
  map_one' := Subtype.ext (map_one (permRaw e))
  map_mul' _ _ := Subtype.ext (map_mul (permRaw e) _ _)

theorem permH_mul_perm (e f : Equiv.Perm (Fin p)) (x : H (p:=p)) :
    permH (e*f) x=permH e (permH f x) := Subtype.ext (permRaw_mul_perm e f _)

theorem permH_one_perm (x : H (p:=p)) : permH (1:Equiv.Perm (Fin p)) x=x :=
  Subtype.ext (permRaw_one_perm _)

theorem permRaw_span (e : Equiv.Perm (Fin p)) (x : Raw p) (hx : x∈CentralSpan (p:=p)) :
    permRaw e x∈CentralSpan (p:=p) := by
  obtain ⟨hxa,v,hv,hxv⟩ := hx
  refine ⟨?_,permPoly e v,perm_span e v hv,?_⟩
  · change (fun i => x.arrow (e.symm i))=0
    rw [hxa]
    rfl
  · intro i
    change renameTrunc e (x.translation (e.symm i))=truncate (rename e (v (e.symm i)))
    rw [hxv,renameTrunc_mk]

def permPH (e : Equiv.Perm (Fin p)) : PH (p:=p)→*PH (p:=p) where
  toFun x := ⟨permH e x.val,permRaw_span e x.val.val x.prop⟩
  map_one' := Subtype.ext (map_one (permH e))
  map_mul' _ _ := Subtype.ext (map_mul (permH e) _ _)

theorem permPH_lambda (i : Fin p) (e : Equiv.Perm (Fin p)) (x : PH (p:=p)) :
    lambdaH i (permPH e x)=lambdaH i x := by
  obtain ⟨hxa,v,hv,hxv⟩ := x.prop
  change ∀ j,x.val.val.translation j=truncate (v j) at hxv
  have hw : ∀ j,(spanElement x).val j=truncate (v j) := hxv
  have hz (j : Fin p) : (spanElement (permPH e x)).val j=truncate (permPoly e v j) := by
    change renameTrunc e (x.val.val.translation (e.symm j))=_
    rw [hxv,renameTrunc_mk]
    rfl
  exact truncatedLambda_perm_invariant i e v hv _ _ hw hz

theorem permH_N (i : Fin p) (e : Equiv.Perm (Fin p)) : N i ≤ (N i).comap (permH e) := by
  rintro x ⟨z,hz,rfl⟩
  change permH e z.val∈N i
  refine ⟨permPH e z,?_ ,rfl⟩
  change lambdaH i (permPH e z)=1
  rw [permPH_lambda]
  exact hz

def permBHom (i : Fin p) (e : Equiv.Perm (Fin p)) : B i→*B i :=
  QuotientGroup.map (N i) (N i) (permH e) (permH_N i e)

theorem permBHom_mk (i : Fin p) (e : Equiv.Perm (Fin p)) (x : H (p:=p)) :
    permBHom i e (quotientH i x)=quotientH i (permH e x) := rfl

theorem permBHom_mul_perm (i : Fin p) (e f : Equiv.Perm (Fin p)) (x : B i) :
    permBHom i (e*f) x=permBHom i e (permBHom i f x) := by
  obtain ⟨a,rfl⟩ := QuotientGroup.mk'_surjective (N i) x
  change permBHom i (e*f) (quotientH i a)=permBHom i e (permBHom i f (quotientH i a))
  simp only [permBHom_mk,permH_mul_perm]

theorem permBHom_one_perm (i : Fin p) (x : B i) : permBHom i 1 x=x := by
  obtain ⟨a,rfl⟩ := QuotientGroup.mk'_surjective (N i) x
  change permBHom i 1 (quotientH i a)=quotientH i a
  rw [permBHom_mk,permH_one_perm]

def permB (i : Fin p) (e : Equiv.Perm (Fin p)) : MulAut (B i) :=
  { permBHom i e with
    invFun := permBHom i e⁻¹
    left_inv := by
      intro x
      change permBHom i e⁻¹ (permBHom i e x)=x
      rw [←permBHom_mul_perm,inv_mul_cancel,permBHom_one_perm]
    right_inv := by
      intro x
      change permBHom i e (permBHom i e⁻¹ x)=x
      rw [←permBHom_mul_perm,mul_inv_cancel,permBHom_one_perm] }

def permBAction (i : Fin p) : Equiv.Perm (Fin p)→*MulAut (B i) where
  toFun := permB i
  map_one' := by ext x; exact permBHom_one_perm i x
  map_mul' e f := by ext x; exact permBHom_mul_perm i e f x

theorem permB_fixes_z (i : Fin p) (e : Equiv.Perm (Fin p)) : permB i e (zB i)=zB i := by
  change permBHom i e (quotientH i zPH.val)=quotientH i zPH.val
  rw [permBHom_mk]
  exact quotient_eq_of_lambda_eq i (permPH e zPH) zPH (permPH_lambda i e zPH)

theorem permB_arrow (i : Fin p) (e : Equiv.Perm (Fin p)) (x : B i) (j : Fin p) :
    Multiplicative.toAdd (ell i (permB i e x)) j=Multiplicative.toAdd (ell i x) (e.symm j) := by
  obtain ⟨a,rfl⟩ := QuotientGroup.mk'_surjective (N i) x
  rfl

def sigma (i : Fin p) : MulAut (B i) := permB i (finRotate p)

theorem sigma_fixes_z (i : Fin p) : sigma i (zB i)=zB i := permB_fixes_z i _

theorem sigma_arrow (i : Fin p) (b : B i) (j : Fin p) :
    Multiplicative.toAdd (ell i (sigma i b)) j=Multiplicative.toAdd (ell i b) ((finRotate p).symm j) :=
  permB_arrow i _ b j

theorem sigma_pow_p (i : Fin p) : sigma i^p=1 := by
  have hp : 2 ≤ p := (Fact.out : p.Prime).two_le
  have horder : orderOf (finRotate p)=p := by
    rw [(isCycle_finRotate_of_le hp).orderOf,support_finRotate_of_le hp,Finset.card_univ,Fintype.card_fin]
  have he : finRotate p^p=1 := by
    calc
      _ = finRotate p ^ orderOf (finRotate p) := congrArg (fun n => finRotate p ^ n) horder.symm
      _ = _ := pow_orderOf_eq_one _
  change (permBAction i (finRotate p))^p=1
  rw [←map_pow,he,map_one]

theorem sigma_ne_one (i : Fin p) : sigma i≠1 := by
  intro h
  have hp : 2 ≤ p := (Fact.out : p.Prime).two_le
  let a : Fin p := ⟨0,by omega⟩
  let b : Fin p := finRotate p a
  have hba : b≠a := by
    have he : a∈(finRotate p).support := by rw [support_finRotate_of_le hp]; simp
    simpa [b] using he
  let v : E p := fun j => if j=a then 1 else 0
  obtain ⟨x,hx⟩ := ell_surjective i (Multiplicative.ofAdd v)
  have hh := sigma_arrow i x b
  rw [h] at hh
  change Multiplicative.toAdd (ell i x) b=Multiplicative.toAdd (ell i x) ((finRotate p).symm b) at hh
  rw [hx] at hh
  have hsym : (finRotate p).symm b=a := (finRotate p).symm_apply_apply a
  simp [v,hba,hsym] at hh

theorem sigma_order (i : Fin p) : orderOf (sigma i)=p := by
  have hd := orderOf_dvd_iff_pow_eq_one.mpr (sigma_pow_p i)
  rcases (Nat.dvd_prime (Fact.out : p.Prime)).mp hd with h|h
  · exact (sigma_ne_one i (orderOf_eq_one_iff.mp h)).elim
  · exact h

theorem basic_block_properties (i : Fin p) :
    Finite (B i) ∧ IsPGroup p (B i) ∧ derivedSeries (B i) 2=⊥ ∧
    zB i∈Subgroup.center (B i) ∧ orderOf (zB i)=p ∧ Function.Surjective (ell i) ∧
    (∀ b : B i,b^p=(zB i)^(∏ j,Multiplicative.toAdd (ell i b) j).val) ∧
    orderOf (sigma i)=p ∧ sigma i (zB i)=zB i ∧
    (∀ b j,Multiplicative.toAdd (ell i (sigma i b)) j=
      Multiplicative.toAdd (ell i b) ((finRotate p).symm j)) ∧
    (∀ b : B i,b^(p^2)=1) ∧ (∃ b : B i,b^p≠1) :=
  ⟨B_finite i,B_p_group i,B_derived_two i,zB_center i,zB_order i,ell_surjective i,
    basic_power_law i,sigma_order i,sigma_fixes_z i,sigma_arrow i,B_p_squared i,B_exponent_witness i⟩

end Permutations

end Raw

end
end YankovskiyGroup

#print axioms YankovskiyGroup.act_zero
#print axioms YankovskiyGroup.act_add
#print axioms YankovskiyGroup.act_neg_mul
#print axioms YankovskiyGroup.act_minus_one
#print axioms YankovskiyGroup.Raw.ext'
#print axioms YankovskiyGroup.Raw.arrow_one
#print axioms YankovskiyGroup.Raw.trans_one
#print axioms YankovskiyGroup.Raw.arrow_mul
#print axioms YankovskiyGroup.Raw.trans_mul
#print axioms YankovskiyGroup.Raw.arrow_inv
#print axioms YankovskiyGroup.Raw.trans_inv
#print axioms YankovskiyGroup.Raw.arrow_pow
#print axioms YankovskiyGroup.Raw.translation_pow_commute
#print axioms YankovskiyGroup.Raw.raw_finite
#print axioms YankovskiyGroup.Raw.commute_zero_arrow
#print axioms YankovskiyGroup.Raw.generator_good
#print axioms YankovskiyGroup.Raw.H_le_good
#print axioms YankovskiyGroup.Raw.gen_mem_H
#print axioms YankovskiyGroup.Raw.arrowH_surjective
#print axioms YankovskiyGroup.Raw.p_power_in_H
#print axioms YankovskiyGroup.Raw.H_derived_two
#print axioms YankovskiyGroup.Raw.truncated_power_top
#print axioms YankovskiyGroup.Raw.span_top
#print axioms YankovskiyGroup.Raw.scalar_fixes_top
#print axioms YankovskiyGroup.Raw.centralSpan_center
#print axioms YankovskiyGroup.Raw.zero_arrow_power
#print axioms YankovskiyGroup.Raw.zero_arrow_p_pow
#print axioms YankovskiyGroup.Raw.PH_center
#print axioms YankovskiyGroup.Raw.lambda_pPower
#print axioms YankovskiyGroup.Raw.witness_arrow
#print axioms YankovskiyGroup.Raw.lambda_z
#print axioms YankovskiyGroup.Raw.lambdaH_surjective
#print axioms YankovskiyGroup.Raw.N_le_PH
#print axioms YankovskiyGroup.Raw.N_center
#print axioms YankovskiyGroup.Raw.B_finite
#print axioms YankovskiyGroup.Raw.B_derived_two
#print axioms YankovskiyGroup.Raw.zB_center
#print axioms YankovskiyGroup.Raw.zB_ne_one
#print axioms YankovskiyGroup.Raw.zB_pow_p
#print axioms YankovskiyGroup.Raw.zB_order
#print axioms YankovskiyGroup.Raw.quotient_eq_of_lambda_eq
#print axioms YankovskiyGroup.Raw.power_law_H
#print axioms YankovskiyGroup.Raw.ell_quotient
#print axioms YankovskiyGroup.Raw.ell_surjective
#print axioms YankovskiyGroup.Raw.basic_power_law
#print axioms YankovskiyGroup.Raw.span_in_H
#print axioms YankovskiyGroup.Raw.CentralSpan_le_H
#print axioms YankovskiyGroup.Raw.H_p_squared
#print axioms YankovskiyGroup.Raw.B_p_squared
#print axioms YankovskiyGroup.Raw.B_p_group
#print axioms YankovskiyGroup.Raw.B_card_p_power
#print axioms YankovskiyGroup.Raw.B_exponent_witness
#print axioms YankovskiyGroup.Raw.rename_augmentation
#print axioms YankovskiyGroup.Raw.rename_augmentation_pow
#print axioms YankovskiyGroup.Raw.renameTrunc_mk
#print axioms YankovskiyGroup.Raw.renameTrunc_mul_perm
#print axioms YankovskiyGroup.Raw.renameTrunc_one_perm
#print axioms YankovskiyGroup.Raw.renameTrunc_act
#print axioms YankovskiyGroup.Raw.permRaw_mul_perm
#print axioms YankovskiyGroup.Raw.permRaw_one_perm
#print axioms YankovskiyGroup.Raw.permRaw_generator
#print axioms YankovskiyGroup.Raw.permRaw_H
#print axioms YankovskiyGroup.Raw.permH_mul_perm
#print axioms YankovskiyGroup.Raw.permH_one_perm
#print axioms YankovskiyGroup.Raw.permRaw_span
#print axioms YankovskiyGroup.Raw.permPH_lambda
#print axioms YankovskiyGroup.Raw.permH_N
#print axioms YankovskiyGroup.Raw.permBHom_mk
#print axioms YankovskiyGroup.Raw.permBHom_mul_perm
#print axioms YankovskiyGroup.Raw.permBHom_one_perm
#print axioms YankovskiyGroup.Raw.permB_fixes_z
#print axioms YankovskiyGroup.Raw.permB_arrow
#print axioms YankovskiyGroup.Raw.sigma_fixes_z
#print axioms YankovskiyGroup.Raw.sigma_arrow
#print axioms YankovskiyGroup.Raw.sigma_pow_p
#print axioms YankovskiyGroup.Raw.sigma_ne_one
#print axioms YankovskiyGroup.Raw.sigma_order
#print axioms YankovskiyGroup.Raw.basic_block_properties
