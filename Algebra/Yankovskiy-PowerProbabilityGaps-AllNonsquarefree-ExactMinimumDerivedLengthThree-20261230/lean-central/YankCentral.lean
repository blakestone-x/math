import YankGroup

namespace YankovskiyCentral

open Yankovskiy YankovskiyGroup YankovskiyGroup.Raw
open scoped BigOperators

noncomputable section
variable {p : ℕ} [Fact p.Prime]

theorem ell_z (i : Fin p) : ell i (zB i)=1 := zPH.prop.1

def zHom (i : Fin p) : Multiplicative (ZMod p)→*B i where
  toFun a := zB i ^ (Multiplicative.toAdd a).val
  map_one' := by simp
  map_mul' a b := by
    change zB i ^ (Multiplicative.toAdd a+Multiplicative.toAdd b).val =
      zB i ^ (Multiplicative.toAdd a).val*zB i ^ (Multiplicative.toAdd b).val
    rw [ZMod.val_add,←pow_add]
    apply pow_eq_pow_of_modEq _ (zB_pow_p i)
    exact Nat.mod_modEq _ _

theorem zHom_injective (i : Fin p) : Function.Injective (zHom i) := by
  intro a b h
  change zB i ^ (Multiplicative.toAdd a).val=zB i ^ (Multiplicative.toAdd b).val at h
  have he := pow_inj_mod.mp h
  rw [zB_order,Nat.mod_eq_of_lt (ZMod.val_lt _),Nat.mod_eq_of_lt (ZMod.val_lt _)] at he
  exact ZMod.val_injective p he

theorem zHom_center (i : Fin p) (a : Multiplicative (ZMod p)) :
    zHom i a∈Subgroup.center (B i) := (Subgroup.center _).pow_mem (zB_center i) _

theorem zHom_ell (i : Fin p) (a : Multiplicative (ZMod p)) : ell i (zHom i a)=1 := by
  change ell i (zB i ^ _)=1
  rw [map_pow,ell_z,one_pow]

theorem zHom_sigma (i : Fin p) (a : Multiplicative (ZMod p)) : sigma i (zHom i a)=zHom i a := by
  change sigma i (zB i ^ _)=zB i ^ _
  rw [map_pow,sigma_fixes_z]

section Product
variable {A : Type*} [Fintype A]

def centralMap (i : Fin p) : Multiplicative (A→ZMod p)→*(A→B i) where
  toFun a x := zHom i (Multiplicative.ofAdd (Multiplicative.toAdd a x))
  map_one' := by funext x; exact map_one (zHom i)
  map_mul' a b := by funext x; exact map_mul (zHom i) _ _

def sumHom : Multiplicative (A→ZMod p)→*Multiplicative (ZMod p) where
  toFun a := Multiplicative.ofAdd (∑ x,Multiplicative.toAdd a x)
  map_one' := by change (∑ _ : A,(0:ZMod p))=0; simp
  map_mul' a b := by
    change (∑ x,(Multiplicative.toAdd a x+Multiplicative.toAdd b x))=
      (∑ x,Multiplicative.toAdd a x)+(∑ x,Multiplicative.toAdd b x)
    rw [Finset.sum_add_distrib]

omit [Fintype A] in
theorem centralMap_injective (i : Fin p) : Function.Injective (centralMap (A:=A) i) := by
  intro a b h
  change (Multiplicative.toAdd a)=(Multiplicative.toAdd b)
  funext x
  exact zHom_injective i (congrFun h x)

omit [Fintype A] in
theorem centralMap_center (i : Fin p) (a : Multiplicative (A→ZMod p)) :
    centralMap i a∈Subgroup.center (A→B i) := by
  apply Subgroup.mem_center_iff.mpr
  intro x
  funext b
  exact Subgroup.mem_center_iff.mp (zHom_center i _) (x b)

def K (i : Fin p) : Subgroup (A→B i) := (sumHom (p:=p) (A:=A)).ker.map (centralMap i)

theorem K_center (i : Fin p) : K (A:=A) i ≤ Subgroup.center (A→B i) := by
  rintro x ⟨a,ha,rfl⟩
  exact centralMap_center i a

instance K_normal (i : Fin p) : (K (A:=A) i).Normal :=
  ⟨fun x hx y => by
    have h := Subgroup.mem_center_iff.mp (K_center i hx) y
    rw [h,mul_assoc,mul_inv_cancel,mul_one]
    exact hx⟩

def P (i : Fin p) := (A→B i) ⧸ K (A:=A) i

instance P_group (i : Fin p) : Group (P (A:=A) i) := inferInstanceAs (Group ((A→B i) ⧸ K i))

def mkP (i : Fin p) : (A→B i)→*P (A:=A) i := QuotientGroup.mk' _

theorem P_finite (i : Fin p) : Finite (P (A:=A) i) := by
  letI : Finite (B i) := B_finite i
  exact Finite.of_surjective (mkP (A:=A) i) (QuotientGroup.mk'_surjective _)

omit [Fintype A] in
theorem product_derived_two (i : Fin p) : derivedSeries (A→B i) 2=⊥ := by
  apply eq_bot_iff.mpr
  intro x hx
  rw [Subgroup.mem_bot]
  funext a
  let f : (A→B i)→*B i :=
    {toFun y:=y a, map_one':=rfl,map_mul':=fun _ _=>rfl}
  have he : Function.Surjective f := fun y=>⟨fun _=>y,rfl⟩
  have hh : f x∈(derivedSeries (A→B i) 2).map f := ⟨x,hx,rfl⟩
  rw [map_derivedSeries_eq he,B_derived_two,Subgroup.mem_bot] at hh
  exact hh

theorem P_derived_two (i : Fin p) : derivedSeries (P (A:=A) i) 2=⊥ := by
  rw [←map_derivedSeries_eq (f:=mkP i) (QuotientGroup.mk'_surjective _) 2,product_derived_two,Subgroup.map_bot]

def ellProd (i : Fin p) : (A→B i)→*Multiplicative (A→E p) where
  toFun x := Multiplicative.ofAdd (fun a => Multiplicative.toAdd (ell i (x a)))
  map_one' := by
    change (fun a : A=>Multiplicative.toAdd (ell i 1))=0
    funext a
    rw [map_one]; rfl
  map_mul' x y := by
    change (fun a=>Multiplicative.toAdd (ell i (x a*y a)))=
      (fun a=>Multiplicative.toAdd (ell i (x a))+Multiplicative.toAdd (ell i (y a)))
    funext a
    rw [map_mul]
    rfl

omit [Fintype A] in
theorem ellProd_surj (i : Fin p) : Function.Surjective (ellProd (A:=A) i) := by
  intro x
  let y : A→B i := fun a => Classical.choose (ell_surjective i (Multiplicative.ofAdd (Multiplicative.toAdd x a)))
  refine ⟨y,?_⟩
  change (fun a=>Multiplicative.toAdd (ell i (y a)))=Multiplicative.toAdd x
  funext a
  exact congrArg Multiplicative.toAdd (Classical.choose_spec (ell_surjective i (Multiplicative.ofAdd (Multiplicative.toAdd x a))))

theorem K_le_ellProd_ker (i : Fin p) : K (A:=A) i ≤ (ellProd i).ker := by
  rintro x ⟨a,ha,rfl⟩
  change (fun b=>Multiplicative.toAdd (ell i (zHom i (Multiplicative.ofAdd (Multiplicative.toAdd a b)))))=0
  funext b
  rw [zHom_ell]
  rfl

def ellP (i : Fin p) : P (A:=A) i→*Multiplicative (A→E p) :=
  QuotientGroup.lift (K i) (ellProd i) (K_le_ellProd_ker i)

theorem ellP_mk (i : Fin p) (x : A→B i) : ellP i (mkP i x)=ellProd i x := rfl

theorem ellP_surj (i : Fin p) : Function.Surjective (ellP (A:=A) i) := by
  intro a
  obtain ⟨x,hx⟩ := ellProd_surj i a
  exact ⟨mkP i x,hx⟩

theorem central_eq_of_sum_eq (i : Fin p) (a b : Multiplicative (A→ZMod p))
    (h : sumHom a=sumHom b) : mkP i (centralMap i a)=mkP i (centralMap i b) := by
  have hm : centralMap i a*(centralMap i b)⁻¹∈K i := by
    refine ⟨a*b⁻¹,?_ ,?_⟩
    · change sumHom (a*b⁻¹)=1
      rw [map_mul,map_inv,h,mul_inv_cancel]
    · rw [map_mul,map_inv]
  have he : mkP i (centralMap i a*(centralMap i b)⁻¹)=1 :=
    (QuotientGroup.eq_one_iff (N:=K i) _).mpr hm
  rw [map_mul,map_inv,mul_inv_eq_one] at he
  exact he

section DecEq
variable [DecidableEq A]

def delta (a : A) (t : ZMod p) : A→ZMod p := fun b=>if b=a then t else 0

def zP (i : Fin p) (a : A) : P (A:=A) i := mkP i (centralMap i (Multiplicative.ofAdd (delta a 1)))

theorem sum_delta (a : A) (t : ZMod p) :
    sumHom (Multiplicative.ofAdd (delta a t))=Multiplicative.ofAdd t := by
  change (∑ b,delta a t b)=t
  simp [delta]

theorem zP_indep (i : Fin p) (a b : A) : zP i a=zP i b := by
  apply central_eq_of_sum_eq
  rw [sum_delta,sum_delta]

theorem central_z_power (i : Fin p) (a : A) (t : Multiplicative (A→ZMod p)) :
    mkP i (centralMap i t)=zP i a^(Multiplicative.toAdd (sumHom t)).val := by
  rw [zP,←map_pow,←map_pow]
  apply central_eq_of_sum_eq
  rw [map_pow,sum_delta]
  change Multiplicative.toAdd (sumHom t) =
    (Multiplicative.toAdd (sumHom t)).val • (1:ZMod p)
  simp [nsmul_eq_mul]

theorem zP_center (i : Fin p) (a : A) : zP i a∈Subgroup.center (P (A:=A) i) := by
  apply Subgroup.mem_center_iff.mpr
  intro x
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  change mkP i y * mkP i (centralMap i (Multiplicative.ofAdd (delta a 1))) =
    mkP i (centralMap i (Multiplicative.ofAdd (delta a 1))) * mkP i y
  rw [←map_mul,←map_mul]
  exact congrArg (mkP i) (Subgroup.mem_center_iff.mp (centralMap_center i _) y)

theorem zP_ne_one (i : Fin p) (a : A) : zP i a≠1 := by
  intro h
  have hm : centralMap i (Multiplicative.ofAdd (delta a 1))∈K i :=
    (QuotientGroup.eq_one_iff (N:=K i) _).mp h
  obtain ⟨b,hb,he⟩ := hm
  have he' := centralMap_injective i he
  change sumHom b=1 at hb
  rw [he',sum_delta] at hb
  change (1:ZMod p)=0 at hb
  exact one_ne_zero hb

theorem zP_pow_p (i : Fin p) (a : A) : zP i a^p=1 := by
  rw [zP,←map_pow,←map_pow]
  have he : (Multiplicative.ofAdd (delta a (1:ZMod p)))^p=1 := by
    change p • delta a (1:ZMod p)=0
    funext b
    simp [nsmul_eq_mul]
  rw [he,map_one,map_one]

theorem zP_order (i : Fin p) (a : A) : orderOf (zP i a)=p := by
  have hd := orderOf_dvd_iff_pow_eq_one.mpr (zP_pow_p i a)
  rcases (Nat.dvd_prime (Fact.out : p.Prime)).mp hd with h|h
  · exact (zP_ne_one i a (orderOf_eq_one_iff.mp h)).elim
  · exact h

theorem P_power_law (i : Fin p) (a : A) (x : P (A:=A) i) :
    x^p=(zP i a)^(∑ b,∏ j,Multiplicative.toAdd (ellP i x) b j).val := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  change (mkP i y)^p=_
  rw [←map_pow]
  have he : y^p=centralMap i (Multiplicative.ofAdd (fun b=>∏ j,Multiplicative.toAdd (ell i (y b)) j)) := by
    funext b
    exact basic_power_law i (y b)
  rw [he,central_z_power]
  rfl

end DecEq

theorem P_p_squared (i : Fin p) (x : P (A:=A) i) : x^(p^2)=1 := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  change (mkP i y)^(p^2)=1
  rw [←map_pow]
  have he : y^(p^2)=1 := by funext a; exact B_p_squared i (y a)
  rw [he,map_one]

theorem P_p_group (i : Fin p) : IsPGroup p (P (A:=A) i) := fun x=>⟨2,P_p_squared i x⟩

def FixZ (i : Fin p) : Subgroup (MulAut (B i)) where
  carrier := {s | s (zB i)=zB i}
  one_mem' := rfl
  mul_mem' {s t} hs ht := by
    change s (t (zB i))=zB i
    rw [ht,hs]
  inv_mem' {s} hs := by
    change s.symm (zB i)=zB i
    change s (zB i)=zB i at hs
    exact (congrArg s.symm hs).symm.trans (by simp)

def rawAction (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) : (A→B i)→*(A→B i) where
  toFun x a := s.val (x (e.symm a))
  map_one' := by funext a; exact map_one _
  map_mul' x y := by funext a; exact map_mul _ _ _

omit [Fintype A] in
theorem rawAction_mul (i : Fin p) (e f : Equiv.Perm A) (s t : FixZ i) (x : A→B i) :
    rawAction i (e*f) (s*t) x=rawAction i e s (rawAction i f t x) := rfl

omit [Fintype A] in
theorem rawAction_one (i : Fin p) (x : A→B i) : rawAction i 1 1 x=x := rfl

omit [Fintype A] in
theorem rawAction_central (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) (a : Multiplicative (A→ZMod p)) :
    rawAction i e s (centralMap i a)=centralMap i (Multiplicative.ofAdd (fun b=>Multiplicative.toAdd a (e.symm b))) := by
  funext b
  change s.val (zB i ^ (Multiplicative.toAdd a (e.symm b)).val)=zB i ^ (Multiplicative.toAdd a (e.symm b)).val
  rw [map_pow,s.prop]

theorem rawAction_K (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) :
    K (A:=A) i ≤ (K i).comap (rawAction i e s) := by
  rintro x ⟨a,ha,rfl⟩
  change rawAction i e s (centralMap i a)∈K i
  rw [rawAction_central]
  refine ⟨_,?_ ,rfl⟩
  change (∑ b,Multiplicative.toAdd a (e.symm b))=0
  rw [Equiv.sum_comp]
  exact ha

def actPHom (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) : P (A:=A) i→*P (A:=A) i :=
  QuotientGroup.map (K i) (K i) (rawAction i e s) (rawAction_K i e s)

theorem actPHom_mk (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) (x : A→B i) :
    actPHom i e s (mkP i x)=mkP i (rawAction i e s x) := rfl

theorem actPHom_mul (i : Fin p) (e f : Equiv.Perm A) (s t : FixZ i) (x : P (A:=A) i) :
    actPHom i (e*f) (s*t) x=actPHom i e s (actPHom i f t x) := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  rfl

theorem actPHom_one (i : Fin p) (x : P (A:=A) i) : actPHom i 1 1 x=x := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  rfl

def actPAuto (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) : MulAut (P (A:=A) i) :=
  { actPHom i e s with
    invFun := actPHom i e⁻¹ s⁻¹
    left_inv := by
      intro x
      change actPHom i e⁻¹ s⁻¹ (actPHom i e s x)=x
      rw [←actPHom_mul,inv_mul_cancel,inv_mul_cancel,actPHom_one]
    right_inv := by
      intro x
      change actPHom i e s (actPHom i e⁻¹ s⁻¹ x)=x
      rw [←actPHom_mul,mul_inv_cancel,mul_inv_cancel,actPHom_one] }

def actP (i : Fin p) : (Equiv.Perm A×FixZ i)→*MulAut (P (A:=A) i) where
  toFun x := actPAuto i x.1 x.2
  map_one' := by ext x; exact actPHom_one i x
  map_mul' x y := by ext z; exact actPHom_mul i x.1 y.1 x.2 y.2 z

def sigmaInFix (i : Fin p) : FixZ i := ⟨sigma i,sigma_fixes_z i⟩

def sigmaP (i : Fin p) : MulAut (P (A:=A) i) := actP i (1,sigmaInFix i)

theorem sigmaP_pow_p (i : Fin p) : (sigmaP (A:=A) i)^p=1 := by
  unfold sigmaP
  rw [←map_pow]
  have he : ((1:Equiv.Perm A),sigmaInFix i)^p=1 := by
    apply Prod.ext
    · simp
    · apply Subtype.ext
      exact sigma_pow_p i
  rw [he,map_one]

theorem action_fixes_zP [DecidableEq A] (i : Fin p) (e : Equiv.Perm A) (s : FixZ i) (a : A) :
    actPAuto i e s (zP i a)=zP i a := by
  change actPHom i e s (mkP i (centralMap i (Multiplicative.ofAdd (delta a 1))))=
    mkP i (centralMap i (Multiplicative.ofAdd (delta a 1)))
  rw [actPHom_mk,rawAction_central]
  apply central_eq_of_sum_eq
  change (∑ b,delta a (1:ZMod p) (e.symm b))=(∑ b,delta a (1:ZMod p) b)
  exact Equiv.sum_comp e.symm _

theorem sigmaP_arrow (i : Fin p) (x : P (A:=A) i) (a : A) (j : Fin p) :
    Multiplicative.toAdd (ellP i (sigmaP i x)) a j =
      Multiplicative.toAdd (ellP i x) a ((finRotate p).symm j) := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  exact sigma_arrow i (y a) j

theorem permP_arrow (i : Fin p) (e : Equiv.Perm A) (x : P (A:=A) i) (a : A) :
    Multiplicative.toAdd (ellP i (actPAuto i e 1 x)) a =
      Multiplicative.toAdd (ellP i x) (e.symm a) := by
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (K i) x
  rfl

theorem sigmaP_commutes (i : Fin p) (e : Equiv.Perm A) :
    Commute (sigmaP (A:=A) i) (actPAuto i e 1) := by
  change Commute (actP i ((1:Equiv.Perm A),sigmaInFix i)) (actP i (e,1))
  apply Commute.map
  change ((1:Equiv.Perm A),sigmaInFix i)*(e,1)=(e,1)*((1:Equiv.Perm A),sigmaInFix i)
  ext <;> simp

theorem sigmaP_ne_one [Nonempty A] (i : Fin p) : sigmaP (A:=A) i≠1 := by
  intro h
  let a : A := Classical.choice inferInstance
  have hp := (Fact.out : p.Prime).two_le
  let j : Fin p := ⟨0,by omega⟩
  let k := finRotate p j
  have hkj : k≠j := by
    have he : j∈(finRotate p).support := by rw [support_finRotate_of_le hp]; simp
    simpa [k] using he
  let v : A→E p := fun _ b=>if b=j then 1 else 0
  obtain ⟨x,hx⟩ := ellP_surj i (Multiplicative.ofAdd v)
  have hh := sigmaP_arrow i x a k
  rw [h] at hh
  change Multiplicative.toAdd (ellP i x) a k=Multiplicative.toAdd (ellP i x) a ((finRotate p).symm k) at hh
  rw [hx] at hh
  have he : (finRotate p).symm k=j := (finRotate p).symm_apply_apply j
  simp [v,hkj,he] at hh

theorem sigmaP_order [Nonempty A] (i : Fin p) : orderOf (sigmaP (A:=A) i)=p := by
  have hd := orderOf_dvd_iff_pow_eq_one.mpr (sigmaP_pow_p (A:=A) i)
  rcases (Nat.dvd_prime (Fact.out : p.Prime)).mp hd with h|h
  · exact (sigmaP_ne_one i (orderOf_eq_one_iff.mp h)).elim
  · exact h

theorem P_exponent_witness [DecidableEq A] (i : Fin p) (a : A) :
    ∃ x : P (A:=A) i,x^p≠1 := by
  let v : A→E p := fun b j=>if b=a then 1 else 0
  obtain ⟨x,hx⟩ := ellP_surj i (Multiplicative.ofAdd v)
  refine ⟨x,?_⟩
  rw [P_power_law i a x,hx]
  change zP i a ^ (∑ b,∏ j,v b j).val≠1
  have hsum : (∑ b,∏ j,v b j)=1 := by
    rw [Finset.sum_eq_single a]
    · simp [v]
    · intro b hb hne
      have hp : 0 < p := (Fact.out : p.Prime).pos
      simp [v,hne,hp.ne']
    · simp
  rw [hsum,ZMod.val_one'' (Fact.out : p.Prime).ne_one,pow_one]
  exact zP_ne_one i a

end Product

end
end YankovskiyCentral

#print axioms YankovskiyCentral.ell_z
#print axioms YankovskiyCentral.zHom_injective
#print axioms YankovskiyCentral.zHom_center
#print axioms YankovskiyCentral.zHom_ell
#print axioms YankovskiyCentral.zHom_sigma
#print axioms YankovskiyCentral.centralMap_injective
#print axioms YankovskiyCentral.centralMap_center
#print axioms YankovskiyCentral.K_center
#print axioms YankovskiyCentral.P_finite
#print axioms YankovskiyCentral.product_derived_two
#print axioms YankovskiyCentral.P_derived_two
#print axioms YankovskiyCentral.ellProd_surj
#print axioms YankovskiyCentral.K_le_ellProd_ker
#print axioms YankovskiyCentral.ellP_mk
#print axioms YankovskiyCentral.ellP_surj
#print axioms YankovskiyCentral.central_eq_of_sum_eq
#print axioms YankovskiyCentral.sum_delta
#print axioms YankovskiyCentral.zP_indep
#print axioms YankovskiyCentral.central_z_power
#print axioms YankovskiyCentral.zP_center
#print axioms YankovskiyCentral.zP_ne_one
#print axioms YankovskiyCentral.zP_pow_p
#print axioms YankovskiyCentral.zP_order
#print axioms YankovskiyCentral.P_power_law
#print axioms YankovskiyCentral.P_p_squared
#print axioms YankovskiyCentral.P_p_group
#print axioms YankovskiyCentral.rawAction_mul
#print axioms YankovskiyCentral.rawAction_one
#print axioms YankovskiyCentral.rawAction_central
#print axioms YankovskiyCentral.rawAction_K
#print axioms YankovskiyCentral.actPHom_mk
#print axioms YankovskiyCentral.actPHom_mul
#print axioms YankovskiyCentral.actPHom_one
#print axioms YankovskiyCentral.sigmaP_pow_p
#print axioms YankovskiyCentral.action_fixes_zP
#print axioms YankovskiyCentral.sigmaP_arrow
#print axioms YankovskiyCentral.permP_arrow
#print axioms YankovskiyCentral.sigmaP_commutes
#print axioms YankovskiyCentral.sigmaP_ne_one
#print axioms YankovskiyCentral.sigmaP_order
#print axioms YankovskiyCentral.P_exponent_witness
