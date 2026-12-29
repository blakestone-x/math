import Grid
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Rat.Lemmas
namespace Orthotope
open scoped BigOperators
variable {J : Type*} [Fintype J] {D : ℕ} [NeZero D]

def positiveNat (a : ℕ) (ha : 0<a) : PositiveRat :=
  ⟨Units.mk0 (a:ℚ) (by exact_mod_cast ha.ne'),by change 0<(a:ℚ); exact_mod_cast ha⟩

theorem positiveNat_val (a : ℕ) (ha : 0<a) : ratVal (positiveNat a ha)=a := rfl

theorem ratVal_div (a b : PositiveRat) : ratVal (a/b)=ratVal a/ratVal b := by
  unfold ratVal
  exact Units.val_div_eq_div_val _ _

theorem order_factorization (p a : J→ℕ) (hp : ∀ j,Nat.Prime (p j))
    (hinj : Function.Injective p) (j : J) : (orderNumber p a).factorization (p j)=a j := by
  classical
  rw [orderNumber,Nat.factorization_prod_apply (fun x _=>pow_ne_zero _ (hp x).ne_zero)]
  simp_rw [Nat.factorization_pow,Nat.Prime.factorization (hp _),Finsupp.smul_apply,nsmul_eq_mul,Finsupp.single_apply]
  simp [hinj.eq_iff]

noncomputable def exponentClass (p : J→ℕ) (hp : ∀ j,0<p j) (e : J→ZMod D) : RadicalQuotient D :=
  orderClass D (positiveNat (orderNumber p (fun j=>(e j).val)) (order_pos p _ hp))

theorem exponentClass_injective (p : J→ℕ) (hp : ∀ j,Nat.Prime (p j))
    (hinj : Function.Injective p) : Function.Injective (exponentClass (D:=D) p (fun j=>(hp j).pos)) := by
  intro e f he
  let A := orderNumber p (fun j=>(e j).val)
  let B := orderNumber p (fun j=>(f j).val)
  have hA : 0<A := order_pos p _ (fun j=>(hp j).pos)
  have hB : 0<B := order_pos p _ (fun j=>(hp j).pos)
  let a:=positiveNat A hA
  let b:=positiveNat B hB
  have hh : (a:RadicalQuotient D)=(b:RadicalQuotient D) := he
  obtain ⟨r,hr⟩:=MonoidHom.mem_range.mp (QuotientGroup.eq_iff_div_mem.mp hh)
  have hr' : ratVal r^D=(A:ℚ)/B := by
    change r^D=a/b at hr
    rw [←ratVal_pow,hr,ratVal_div,positiveNat_val,positiveNat_val]
  let q:=ratVal r
  let N:=q.num.toNat
  let E:=q.den
  have hq : 0<q := ratVal_pos r
  have hn : 0<N := by have hh:=Rat.num_pos.mpr hq; dsimp [N]; omega
  have hE : 0<E := q.den_pos
  have hnum : (N:ℚ)/E=q := by
    have he := Int.toNat_of_nonneg (Rat.num_nonneg.mpr hq.le)
    have he' : (N:ℤ)=q.num := he
    rw [←Rat.num_div_den q,←he']
    rfl
  have hrat : (N:ℚ)^D * B = (A:ℚ)*E^D := by
    have hh : ((N:ℚ)/E)^D=(A:ℚ)/B := by rw [hnum]; exact hr'
    rw [div_pow] at hh
    exact (div_eq_div_iff (pow_ne_zero _ (by exact_mod_cast hE.ne')) (by exact_mod_cast hB.ne')).mp hh
  have hnat : N^D*B=A*E^D := by exact_mod_cast hrat
  funext j
  apply (ZMod.val_injective D)
  have hEq := congrArg (fun n:ℕ=>n.factorization (p j)) hnat
  change (N^D*B).factorization (p j)=(A*E^D).factorization (p j) at hEq
  rw [Nat.factorization_mul (pow_ne_zero _ hn.ne') hB.ne',
    Nat.factorization_mul hA.ne' (pow_ne_zero _ hE.ne'),
    Nat.factorization_pow,Nat.factorization_pow,Finsupp.add_apply,Finsupp.add_apply,
    Finsupp.smul_apply,Finsupp.smul_apply,nsmul_eq_mul,nsmul_eq_mul] at hEq
  have hfa : A.factorization (p j)=(e j).val := order_factorization p _ hp hinj j
  have hfb : B.factorization (p j)=(f j).val := order_factorization p _ hp hinj j
  rw [hfa,hfb] at hEq
  have hmod:=congrArg (fun x:ℕ=>x%D) hEq
  have h1 : (e j).val<D := ZMod.val_lt _
  have h2 : (f j).val<D := ZMod.val_lt _
  simpa [Nat.mul_comm D,Nat.add_mod,Nat.mod_eq_of_lt h1,Nat.mod_eq_of_lt h2] using hmod.symm


omit [NeZero D] in theorem orderClass_power (r : PositiveRat) : orderClass D (r^D)=1 := by
  exact (QuotientGroup.eq_one_iff _).mpr (MonoidHom.mem_range.mpr ⟨r,rfl⟩)

omit [NeZero D] in theorem order_remainder (p a : J→ℕ) :
    orderNumber p a=(orderNumber p (fun j=>a j/D))^D * orderNumber p (fun j=>a j%D) := by
  unfold orderNumber
  rw [←Finset.prod_pow,←Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j _
  rw [←pow_mul,←pow_add]
  congr 1
  rw [mul_comm]
  exact (Nat.div_add_mod _ _).symm

theorem positiveNat_mul (a b : ℕ) (ha : 0<a) (hb : 0<b) :
    positiveNat (a*b) (Nat.mul_pos ha hb)=positiveNat a ha*positiveNat b hb := by
  apply Subtype.ext
  apply Units.ext
  change ((a*b:ℕ):ℚ)=(a:ℚ)*(b:ℚ)
  push_cast
  rfl

theorem positiveNat_pow (a : ℕ) (ha : 0<a) (n : ℕ) :
    positiveNat (a^n) (Nat.pow_pos ha)= (positiveNat a ha)^n := by
  apply Subtype.ext
  apply Units.ext
  change ratVal (positiveNat (a^n) (Nat.pow_pos ha))=ratVal ((positiveNat a ha)^n)
  rw [positiveNat_val,ratVal_pow,positiveNat_val,Nat.cast_pow]

omit [NeZero D] in theorem orderClass_remainder (p a : J→ℕ) (hp : ∀ j,0<p j) :
    orderClass D (positiveNat (orderNumber p a) (order_pos p a hp))=
    exponentClass p hp (fun j=>(a j:ZMod D)) := by
  unfold exponentClass
  simp_rw [ZMod.val_natCast]
  have hU : positiveNat (orderNumber p a) (order_pos p a hp)=
      (positiveNat (orderNumber p (fun j=>a j/D)) (order_pos p _ hp))^D *
      positiveNat (orderNumber p (fun j=>a j%D)) (order_pos p _ hp) := by
    apply Subtype.ext
    apply Units.ext
    change ratVal _=ratVal (_*_)
    rw [positiveNat_val,ratVal_mul,ratVal_pow,positiveNat_val,positiveNat_val]
    exact_mod_cast order_remainder (D:=D) p a
  rw [hU,map_mul,orderClass_power,one_mul]

theorem orderNumber_add (p a b : J→ℕ) :
    orderNumber p (fun j=>a j+b j)=orderNumber p a*orderNumber p b := by
  unfold orderNumber
  simp_rw [pow_add]
  exact Finset.prod_mul_distrib

theorem exponentClass_add (p : J→ℕ) (hp : ∀ j,0<p j) (e f : J→ZMod D) :
    exponentClass p hp (e+f)=exponentClass p hp e*exponentClass p hp f := by
  have he : (fun j=>((e j).val+(f j).val:ℕ):J→ZMod D)=e+f := by
    funext j
    rw [Nat.cast_add,ZMod.natCast_zmod_val,ZMod.natCast_zmod_val]
    rfl
  rw [←he,←orderClass_remainder p (fun j=>(e j).val+(f j).val) hp]
  unfold exponentClass
  have hU : positiveNat (orderNumber p (fun j=>(e j).val+(f j).val)) (order_pos p _ hp)=
      positiveNat (orderNumber p (fun j=>(e j).val)) (order_pos p _ hp) *
      positiveNat (orderNumber p (fun j=>(f j).val)) (order_pos p _ hp) := by
    apply Subtype.ext
    apply Units.ext
    change ratVal _=ratVal (_*_)
    rw [positiveNat_val,ratVal_mul,positiveNat_val,positiveNat_val]
    exact_mod_cast orderNumber_add p (fun j=>(e j).val) (fun j=>(f j).val)
  rw [hU,map_mul]

noncomputable def exponentHom (p : J→ℕ) (hp : ∀ j,0<p j) : Multiplicative (J→ZMod D)→*RadicalQuotient D where
  toFun e := exponentClass p hp e.toAdd
  map_one' := by
    change exponentClass p hp (0:J→ZMod D)=1
    unfold exponentClass
    have h0 : orderNumber p (fun j=>((0:J→ZMod D) j).val)=1 := by simp [orderNumber]
    have hU : positiveNat (orderNumber p (fun j=>((0:J→ZMod D) j).val)) (order_pos p _ hp)=1 := by
      apply Subtype.ext
      apply Units.ext
      change ratVal _=1
      rw [positiveNat_val,h0,Nat.cast_one]
    rw [hU,map_one]
  map_mul' := fun e f=>exponentClass_add p hp e.toAdd f.toAdd

theorem exponentHom_injective (p : J→ℕ) (hp : ∀ j,Nat.Prime (p j)) (hinj : Function.Injective p) :
    Function.Injective (exponentHom (D:=D) p (fun j=>(hp j).pos)) :=
  (exponentClass_injective p hp hinj).comp Multiplicative.toAdd.injective


def exponentGroup (D : ℕ) (A : Set (J→ℕ)) : AddSubgroup (J→ZMod D) :=
  AddSubgroup.closure ((fun a j=>(a j:ZMod D)) '' A)

noncomputable def integerOrders (p : J→ℕ) (hp : ∀ j,0<p j) (A : Set (J→ℕ)) : Set PositiveRat :=
  (fun a=>positiveNat (orderNumber p a) (order_pos p a hp)) '' A

theorem exponentGroup_image (p : J→ℕ) (hp : ∀ j,0<p j) (A : Set (J→ℕ)) :
    (exponentGroup D A).toSubgroup.map (exponentHom (D:=D) p hp)=generatedRadicals D (integerOrders p hp A) := by
  rw [exponentGroup,AddSubgroup.toSubgroup_closure,MonoidHom.map_closure,generatedRadicals,integerOrders,Set.image_image]
  congr 1
  ext q
  constructor
  · rintro ⟨e,he,heq⟩
    obtain ⟨a,ha,hea⟩:=he
    refine ⟨a,ha,?_⟩
    change orderClass D (positiveNat (orderNumber p a) (order_pos p a hp))=q
    change (fun j=>(a j:ZMod D))=e.toAdd at hea
    rw [orderClass_remainder p a hp,hea]
    exact heq
  · rintro ⟨a,ha,he⟩
    let e : Multiplicative (J→ZMod D):=Multiplicative.ofAdd (fun j=>(a j:ZMod D))
    refine ⟨e,⟨a,ha,rfl⟩,?_⟩
    change exponentClass p hp (fun j=>(a j:ZMod D))=q
    rw [←orderClass_remainder p a hp]
    exact he

theorem exponentGroup_card (p : J→ℕ) (hp : ∀ j,Nat.Prime (p j))
    (hinj : Function.Injective p) (A : Set (J→ℕ)) :
    Nat.card (exponentGroup D A)=Nat.card (generatedRadicals D (integerOrders p (fun j=>(hp j).pos) A)) := by
  let e := Subgroup.equivMapOfInjective (exponentGroup D A).toSubgroup
    (exponentHom (D:=D) p (fun j=>(hp j).pos)) (exponentHom_injective p hp hinj)
  rw [←exponentGroup_image p (fun j=>(hp j).pos) A]
  exact Nat.card_congr e.toEquiv

-- Actual integer subdivision witness from the literal radical quotient
-- divisor condition, when orders are supplied by finite prime coordinates.
theorem exact_arithmetic_grid_sufficiency (p : J→ℕ) (hp : ∀ j,Nat.Prime (p j))
    (hinj : Function.Injective p) (A : Set (J→ℕ))
    (hdiv : Nat.card (generatedRadicals D (integerOrders p (fun j=>(hp j).pos) A))∣D) :
    ∃ m : ℕ,
      let H:=exponentGroup D A
      Nat.card H*m=D ∧
      ∀ a∈A,∀ x:H×Fin m,
        (orderNumber p a:ℝ)^(1/(D:ℝ))*sideLength p x.1.val=
          (gridMult p a x.1.val:ℝ)*sideLength p ((fun j=>(a j:ZMod D))+x.1.val) := by
  have hd := hdiv
  rw [←exponentGroup_card p hp hinj A] at hd
  obtain ⟨m,hm⟩:=hd
  refine ⟨m,hm.symm,?_⟩
  intro a _ x
  exact grid_ratio p a (fun j=>(hp j).pos) x.1.val


theorem simultaneous_exact_grid_witness (p : J→ℕ) (hp : ∀ j,Nat.Prime (p j))
    (hinj : Function.Injective p) (A : Set (J→ℕ))
    [Fintype (exponentGroup D A)]
    (hdiv : Nat.card (generatedRadicals D (integerOrders p (fun j=>(hp j).pos) A))∣D) :
    ∃ m : ℕ,
      let H:=exponentGroup D A
      Fintype.card H*m=D ∧
      (∀ x:H×Fin m,0<sideLength p x.1.val) ∧
      ∀ a∈A,(∀ x:H×Fin m,0<gridMult p a x.1.val) ∧
        (∃ shift : (H×Fin m)≃(H×Fin m),
          ∀ x, (orderNumber p a:ℝ)^(1/(D:ℝ))*sideLength p x.1.val=
            (gridMult p a x.1.val:ℝ)*sideLength p (shift x).1.val) ∧
        (∏ x:H×Fin m,gridMult p a x.1.val)=orderNumber p a := by
  have hd:=hdiv
  rw [←exponentGroup_card p hp hinj A,Nat.card_eq_fintype_card] at hd
  obtain ⟨m,hm⟩:=hd
  let H:=exponentGroup D A
  have hc:Fintype.card H*m=D := hm.symm
  refine ⟨m,hc,fun x=>sideLength_pos p (fun j=>(hp j).pos) x.1.val,?_⟩
  intro a ha
  have hmem : (fun j=>(a j:ZMod D))∈H :=
    AddSubgroup.subset_closure ⟨a,ha,rfl⟩
  let g : H:=⟨fun j=>(a j:ZMod D),hmem⟩
  let shift : (H×Fin m)≃(H×Fin m):=(Equiv.addLeft g).prodCongr (Equiv.refl _)
  refine ⟨fun x=>gridMult_pos p a (fun j=>(hp j).pos) x.1.val,⟨shift,?_⟩,?_⟩
  · intro x
    exact grid_ratio p a (fun j=>(hp j).pos) x.1.val
  · exact exact_grid_cell_count p a (fun j=>(hp j).pos) H hmem m hc

end Orthotope
#print axioms Orthotope.positiveNat
#print axioms Orthotope.positiveNat_val
#print axioms Orthotope.ratVal_div
#print axioms Orthotope.order_factorization
#print axioms Orthotope.exponentClass
#print axioms Orthotope.exponentClass_injective
#print axioms Orthotope.orderClass_power
#print axioms Orthotope.order_remainder
#print axioms Orthotope.positiveNat_mul
#print axioms Orthotope.positiveNat_pow
#print axioms Orthotope.orderClass_remainder
#print axioms Orthotope.orderNumber_add
#print axioms Orthotope.exponentClass_add
#print axioms Orthotope.exponentHom
#print axioms Orthotope.exponentHom_injective
#print axioms Orthotope.exponentGroup
#print axioms Orthotope.integerOrders
#print axioms Orthotope.exponentGroup_image
#print axioms Orthotope.exponentGroup_card
#print axioms Orthotope.exact_arithmetic_grid_sufficiency
#print axioms Orthotope.simultaneous_exact_grid_witness
