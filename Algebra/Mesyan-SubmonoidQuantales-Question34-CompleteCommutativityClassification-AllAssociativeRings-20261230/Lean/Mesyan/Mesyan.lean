import Mathlib.Algebra.Ring.Submonoid.Pointwise
import Mathlib.Algebra.Group.Submonoid.Membership
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic

open scoped Pointwise
namespace Mesyan
variable {R : Type*} [NonUnitalRing R]

def QComm : Prop := ∀ A B : AddSubmonoid R, A * B = B * A

def CyclicComm : Prop := ∀ x y : R,
  AddSubmonoid.multiples (x*y) = AddSubmonoid.multiples (y*x)

theorem multiples_product (x y : R) :
    AddSubmonoid.multiples x * AddSubmonoid.multiples y =
      AddSubmonoid.multiples (x*y) := by
  apply le_antisymm
  · rw [AddSubmonoid.mul_le]
    intro a ha b hb
    obtain ⟨m,rfl⟩ := (AddSubmonoid.mem_multiples_iff a x).mp ha
    obtain ⟨n,rfl⟩ := (AddSubmonoid.mem_multiples_iff b y).mp hb
    apply (AddSubmonoid.mem_multiples_iff _ _).mpr
    refine ⟨m*n,?_⟩
    rw [Nat.mul_comm, mul_nsmul]
    rw [mul_smul_comm, smul_mul_assoc, ← mul_nsmul, ← mul_nsmul, Nat.mul_comm]
  · rw [AddSubmonoid.multiples_le]
    exact AddSubmonoid.mul_mem_mul (AddSubmonoid.mem_multiples x)
      (AddSubmonoid.mem_multiples y)

theorem quantale_criterion : QComm (R:=R) ↔ CyclicComm (R:=R) := by
  constructor
  · intro h x y
    rw [← multiples_product, ← multiples_product, h]
  · intro h A B
    apply le_antisymm <;> apply AddSubmonoid.mul_le.mpr
    · intro a ha b hb
      apply (AddSubmonoid.multiples_le.mpr
        (AddSubmonoid.mul_mem_mul hb ha) : AddSubmonoid.multiples (b*a) ≤ B*A)
      rw [← h a b]
      exact AddSubmonoid.mem_multiples _
    · intro b hb a ha
      apply (AddSubmonoid.multiples_le.mpr
        (AddSubmonoid.mul_mem_mul ha hb) : AddSubmonoid.multiples (a*b) ≤ A*B)
      rw [h a b]
      exact AddSubmonoid.mem_multiples _

def infiniteOrder {A : Type*} [AddGroup A] (x : A) : Prop :=
  ∀ n : ℕ, n • x = 0 → n = 0

theorem same_multiples_infinite {A : Type*} [AddCommGroup A] {a b : A}
    (h : AddSubmonoid.multiples a = AddSubmonoid.multiples b)
    (ha : infiniteOrder a) : a = b := by
  have ha' : a ∈ AddSubmonoid.multiples b := h ▸ AddSubmonoid.mem_multiples a
  have hb' : b ∈ AddSubmonoid.multiples a := h.symm ▸ AddSubmonoid.mem_multiples b
  obtain ⟨n,hn⟩ := (AddSubmonoid.mem_multiples_iff _ _).mp ha'
  obtain ⟨m,hm⟩ := (AddSubmonoid.mem_multiples_iff _ _).mp hb'
  have e : (m*n) • a = a := by rw [mul_nsmul, hm, hn]
  have hne : m*n ≠ 0 := by
    intro e0
    rw [e0,zero_nsmul] at e
    have := ha 1 (by simpa using e.symm)
    omega
  have hz : (m*n-1) • a = 0 := by
    have ht : m*n-1+1=m*n := by omega
    have hh := congrArg (fun k : ℕ => k • a) ht
    change (m*n-1+1) • a = (m*n) • a at hh
    rw [add_nsmul, one_nsmul,e] at hh
    exact add_right_cancel (hh.trans (zero_add a).symm)
  have : m*n=1 := by have := ha _ hz; omega
  have hn1 : n=1 := Nat.eq_one_of_mul_eq_one_left this
  simpa [hn1] using hn.symm

theorem infinite_add_torsion {A : Type*} [AddCommGroup A] {a b : A}
    (ha : infiniteOrder a) (hb : ¬ infiniteOrder b) : infiniteOrder (a+b) := by
  unfold infiniteOrder at hb
  push Not at hb
  obtain ⟨m,hm,hmp⟩ := hb
  intro n hn
  have h : (m*n) • a = 0 := by
    have hn' := congrArg (fun x : A => m • x) hn
    change m • (n • (a+b)) = m • (0:A) at hn'
    rw [smul_zero, nsmul_add, nsmul_add] at hn'
    have hmb : m • (n • b) = 0 := by rw [← mul_nsmul, Nat.mul_comm, mul_nsmul, hm, smul_zero]
    rw [hmb,add_zero] at hn'
    rw [Nat.mul_comm,mul_nsmul]
    exact hn'
  exact (Nat.mul_eq_zero.mp (ha _ h)).resolve_left hmp

theorem infinite_product_commutes (h : CyclicComm (R:=R)) {x y : R}
    (hy : infiniteOrder (x*y)) : ∀ z : R, x*z=z*x := by
  intro z
  by_cases hz : infiniteOrder (x*z)
  · exact same_multiples_infinite (h x z) hz
  · have hyz : infiniteOrder (x*(y+z)) := by
      rw [mul_add]
      exact infinite_add_torsion hy hz
    have e := same_multiples_infinite (h x (y+z)) hyz
    rw [mul_add,add_mul,same_multiples_infinite (h x y) hy] at e
    exact add_left_cancel e

theorem infinite_product_commutative (h : QComm (R:=R)) {a b : R}
    (hab : infiniteOrder (a*b)) : ∀ x y : R, x*y=y*x := by
  have hc := quantale_criterion.mp h
  intro x y
  by_cases hx : infiniteOrder (x*b)
  · exact infinite_product_commutes hc hx y
  · have hax : infiniteOrder ((a+x)*b) := by
      rw [add_mul]
      exact infinite_add_torsion hab hx
    have e := infinite_product_commutes hc hax y
    rw [add_mul,mul_add,infinite_product_commutes hc hab y] at e
    exact add_left_cancel e

theorem commutative_sufficient (h : ∀ x y : R, x*y=y*x) : QComm (R:=R) := by
  apply quantale_criterion.mpr
  intro x y
  rw [h x y]

theorem involutive_integer_scalar (k : ℤ)
    (h : ∀ x y : R, x*y=k • (y*x)) : ∀ x y : R, k • (k • (x*y))=x*y := by
  intro x y
  rw [← h y x, ← h x y]

theorem scalar_commutator_annihilates (k : ℤ)
    (h : ∀ x y : R, x*y=k • (y*x)) :
    ∀ x y z : R, (x*y-y*x)*z=0 ∧ z*(x*y-y*x)=0 := by
  intro x y z
  have ht : (x*y)*z=k • ((x*y)*z) := calc
    (x*y)*z = k • (z*(x*y)) := h _ _
    _ = k • ((z*x)*y) := by rw [mul_assoc]
    _ = k • ((k • (x*z))*y) := by rw [← h z x]
    _ = (x*z)*y := by rw [smul_mul_assoc,involutive_integer_scalar k h]
    _ = x*(z*y) := mul_assoc _ _ _
    _ = x*(k • (y*z)) := by rw [← h z y]
    _ = k • ((x*y)*z) := by rw [mul_smul_comm,mul_assoc]
  have e : (y*x)*z=(x*y)*z := by
    calc
      (y*x)*z=k • ((x*y)*z) := by rw [← smul_mul_assoc,← h y x]
      _ = (x*y)*z := ht.symm
  constructor
  · rw [sub_mul,e,sub_self]
  · rw [mul_sub,h z (x*y),h z (y*x),e,sub_self]

theorem no_annihilator_commutative (k : ℤ)
    (h : ∀ x y : R, x*y=k • (y*x))
    (hann : ∀ a : R, (∀ z : R, a*z=0) → a=0) :
    ∀ x y : R, x*y=y*x := by
  intro x y
  exact sub_eq_zero.mp (hann (x*y-y*x) fun z => (scalar_commutator_annihilates k h x y z).1)

section Linear
variable {K X Y : Type*} [Field K] [AddCommGroup X] [Module K X]
    [AddCommGroup Y] [Module K Y]

theorem proportional_linear (f g : X →ₗ[K] Y)
    (h : ∀ x, ∃ c : K, f x=c • g x) :
    ∃ c : K, ∀ x, f x=c • g x := by
  by_cases he : ∃ x, g x ≠ 0
  · obtain ⟨x,hx⟩ := he
    obtain ⟨c,hc⟩ := h x
    refine ⟨c,?_⟩
    intro y
    by_cases hy : ∃ t : K, g y=t • g x
    · obtain ⟨t,ht⟩ := hy
      obtain ⟨r,hr⟩ := h (y-t • x)
      rw [map_sub,map_smul,map_sub,map_smul,ht,sub_self,smul_zero,sub_eq_zero] at hr
      rw [hr,hc,ht,smul_smul,smul_smul,mul_comm]
    · obtain ⟨d,hd⟩ := h y
      obtain ⟨r,hr⟩ := h (x+y)
      rw [map_add,map_add,hc,hd,smul_add] at hr
      have hh : (c-r) • g x = (r-d) • g y := by
        rw [sub_smul,sub_smul]
        exact (sub_eq_sub_iff_add_eq_add).mpr (hr.trans (add_comm _ _))
      have hrd : r=d := by
        by_contra hne
        apply hy
        refine ⟨(r-d)⁻¹*(c-r),?_⟩
        have e := congrArg (fun v : Y => (r-d)⁻¹ • v) hh
        change (r-d)⁻¹ • ((c-r) • g x) = (r-d)⁻¹ • ((r-d) • g y) at e
        rw [smul_smul,smul_smul,inv_mul_cancel₀ (sub_ne_zero.mpr hne),one_smul] at e
        exact e.symm
      rw [hrd,sub_self,zero_smul] at hh
      have hcd : c=d := sub_eq_zero.mp ((smul_eq_zero.mp hh).resolve_right hx)
      rw [hd,hcd]
  · refine ⟨0,?_⟩
    intro y
    have hz : g y=0 := by
      by_contra hne
      exact he ⟨y,hne⟩
    obtain ⟨c,hc⟩ := h y
    rw [hc,hz,smul_zero,smul_zero]
theorem proportional_bilinear (f g : X →ₗ[K] X →ₗ[K] Y)
    (h : ∀ x y, ∃ c : K, f x y=c • g x y) :
    ∃ c : K, ∀ x y, f x y=c • g x y := by
  have h' : ∀ x, ∃ c : K, f x=c • g x := by
    intro x
    obtain ⟨c,hc⟩ := proportional_linear (f x) (g x) (h x)
    exact ⟨c,LinearMap.ext hc⟩
  obtain ⟨c,hc⟩ := proportional_linear f g h'
  refine ⟨c,fun x y => ?_⟩
  rw [hc x]
  rfl

end Linear

section Algebra
variable {K : Type*} [Field K] [Module K R]
    [IsScalarTower K R R] [SMulCommClass K R R]

def leftBilinear : R →ₗ[K] R →ₗ[K] R where
  toFun x := {
    toFun := fun y => x*y
    map_add' := fun y z => mul_add x y z
    map_smul' := fun c y => mul_smul_comm c x y }
  map_add' := fun x y => LinearMap.ext fun z => add_mul x y z
  map_smul' := fun c x => LinearMap.ext fun y => smul_mul_assoc c x y

def rightBilinear : R →ₗ[K] R →ₗ[K] R where
  toFun x := {
    toFun := fun y => y*x
    map_add' := fun y z => add_mul y z x
    map_smul' := fun c y => smul_mul_assoc c y x }
  map_add' := fun x y => LinearMap.ext fun z => mul_add z x y
  map_smul' := fun c x => LinearMap.ext fun y => mul_smul_comm c y x

theorem field_scalar (h : CyclicComm (R:=R)) :
    ∃ c : K, ∀ x y : R, x*y=c • (y*x) := by
  apply proportional_bilinear (leftBilinear (K:=K)) rightBilinear
  intro x y
  have hm : x*y ∈ AddSubmonoid.multiples (y*x) := h x y ▸ AddSubmonoid.mem_multiples _
  obtain ⟨n,hn⟩ := (AddSubmonoid.mem_multiples_iff _ _).mp hm
  exact ⟨n,by simpa only [leftBilinear,rightBilinear,LinearMap.coe_mk,AddHom.coe_mk,
    Nat.cast_smul_eq_nsmul] using hn.symm⟩

include K in
theorem field_scalar_classification (h : QComm (R:=R)) :
    (∀ x y : R, x*y=y*x) ∨ (∀ x y : R, x*y=-(y*x)) := by
  obtain ⟨c,hc⟩ := field_scalar (K:=K) (quantale_criterion.mp h)
  by_cases hp : ∃ x y : R, x*y≠0
  · obtain ⟨x,y,hxy⟩ := hp
    have he : (c*c-1) • (x*y)=0 := by
      rw [sub_smul,one_smul,← smul_smul,← hc y x,← hc x y,sub_self]
    have e : c*c=1 := sub_eq_zero.mp ((smul_eq_zero.mp he).resolve_right hxy)
    have hfac : (c-1)*(c+1)=0 := by linear_combination e
    rcases mul_eq_zero.mp hfac with h1|h2
    · left
      intro a b
      rw [hc a b,sub_eq_zero.mp h1,one_smul]
    · right
      intro a b
      have hc' : c = -1 := eq_neg_of_add_eq_zero_left h2
      rw [hc a b,hc',neg_smul,one_smul]
  · left
    intro x y
    push Not at hp
    rw [hp x y,hp y x]

end Algebra

theorem neg_multiples_of_torsion (p : ℕ) (hp : 0<p)
    (hkill : ∀ x : R, p • x=0) (x : R) :
    AddSubmonoid.multiples (-x) = AddSubmonoid.multiples x := by
  have hneg : ∀ x : R, (p-1) • x = -x := by
    intro a
    have hp' : p-1+1=p := by omega
    have e := congrArg (fun n : ℕ => n • a) hp'
    change (p-1+1) • a = p • a at e
    rw [add_nsmul,one_nsmul,hkill] at e
    exact eq_neg_of_add_eq_zero_left e
  apply le_antisymm <;> rw [AddSubmonoid.multiples_le]
  · exact (AddSubmonoid.mem_multiples_iff _ _).mpr ⟨p-1,hneg x⟩
  · exact (AddSubmonoid.mem_multiples_iff _ _).mpr ⟨p-1,(hneg (-x)).trans (neg_neg x)⟩

theorem prime_characteristic_classification (p : ℕ) [Fact p.Prime]
    (hkill : ∀ x : R, p • x=0) :
    QComm (R:=R) ↔ ((∀ x y : R, x*y=y*x) ∨ (∀ x y : R, x*y=-(y*x))) := by
  letI : Module (ZMod p) R := AddCommGroup.zmodModule hkill
  letI : IsScalarTower (ZMod p) R R := ⟨fun c x y => (ZMod.map_smul (AddMonoidHom.mulRight y) c x)⟩
  letI : SMulCommClass (ZMod p) R R := ⟨fun c x y => (ZMod.map_smul (AddMonoidHom.mulLeft x) c y).symm⟩
  constructor
  · exact field_scalar_classification (K:=ZMod p)
  · rintro (h|h)
    · exact commutative_sufficient h
    · apply quantale_criterion.mpr
      intro x y
      nth_rw 1 [h x y]
      exact neg_multiples_of_torsion p (Fact.out : p.Prime).pos hkill _

theorem anticommutative_triple_zero (h : ∀ x y : R, x*y=-(y*x)) :
    ∀ x y z : R, (x*y)*z = -((x*y)*z) := by
  intro x y z
  calc
    (x*y)*z=-(z*(x*y)) := h _ _
    _ = -((z*x)*y) := by rw [mul_assoc]
    _ = -((-(x*z))*y) := by rw [← h z x]
    _ = (x*z)*y := by rw [neg_mul,neg_neg]
    _ = x*(z*y) := mul_assoc _ _ _
    _ = x*(-(y*z)) := by rw [← h z y]
    _ = -((x*y)*z) := by rw [mul_neg,mul_assoc]

theorem annihilator_free_prime (p : ℕ) [Fact p.Prime]
    (hkill : ∀ x : R, p • x=0)
    (hann : ∀ a : R, (∀ z : R, a*z=0) → a=0)
    (h : QComm (R:=R)) : ∀ x y : R, x*y=y*x := by
  rcases (prime_characteristic_classification p hkill).mp h with hc|ha
  · exact hc
  · exact no_annihilator_commutative (-1) (by intro x y; simp [ha x y]) hann

section Domain
variable [NoZeroDivisors R]

theorem domain_uniform_annihilator {a : R} (ha : a≠0)
    {n : ℕ} (hn : n • a=0) : ∀ x : R, n • x=0 := by
  intro x
  apply (mul_eq_zero.mp (show a*(n • x)=0 by
    rw [mul_smul_comm,← smul_mul_assoc,hn,zero_mul])).resolve_left ha

theorem domain_prime_exponent {a : R} (ha : a≠0)
    (ht : ¬ infiniteOrder a) : ∃ p : ℕ, p.Prime ∧ ∀ x : R, p • x=0 := by
  classical
  unfold infiniteOrder at ht
  push Not at ht
  have he : ∃ n : ℕ, 0<n ∧ n • a=0 := by
    obtain ⟨n,hn,hne⟩ := ht
    exact ⟨n,Nat.pos_of_ne_zero hne,hn⟩
  let p := Nat.find he
  have hp : 0<p ∧ p • a=0 := Nat.find_spec he
  have hkill := domain_uniform_annihilator ha hp.2
  refine ⟨p,Nat.prime_def_lt.mpr ⟨?_,?_⟩,hkill⟩
  · by_contra h
    have h1 : p=1 := by omega
    have e := hp.2
    rw [h1,one_nsmul] at e
    exact ha e
  · intro m hm hdiv
    obtain ⟨d,hd⟩ := hdiv
    have hmp : 0<m := by
      by_contra hn
      have e : m=0 := by omega
      rw [e,zero_mul] at hd
      omega
    have hdp : 0<d := by
      by_contra hn
      have e : d=0 := by omega
      rw [e,mul_zero] at hd
      omega
    have hz : (m • a)*(d • a)=0 := by
      rw [smul_mul_assoc,mul_smul_comm,← mul_nsmul,Nat.mul_comm d m,← hd,hkill]
    rcases mul_eq_zero.mp hz with h1|h2
    · have e := Nat.find_min' he ⟨hmp,h1⟩
      change p≤m at e
      omega
    · have e := Nat.find_min' he ⟨hdp,h2⟩
      change p≤d at e
      have hd' : d≤p := by
        rw [hd]
        simpa using Nat.mul_le_mul_right d hmp
      have heq : d=p := by omega
      rw [heq] at hd
      have e' : m*p=1*p := by rw [one_mul,← hd]
      exact Nat.eq_of_mul_eq_mul_right hp.1 e'

theorem ordinary_domain_iff : QComm (R:=R) ↔ ∀ x y : R, x*y=y*x := by
  constructor
  · intro h
    by_cases hz : ∀ a : R, a=0
    · intro x y
      rw [hz x,hz y]
    · push Not at hz
      obtain ⟨a,ha⟩ := hz
      have haa : a*a≠0 := by exact fun h0 => (mul_eq_zero.mp h0).elim ha ha
      by_cases hi : infiniteOrder (a*a)
      · exact infinite_product_commutative h hi
      · obtain ⟨p,hp,hkill⟩ := domain_prime_exponent haa hi
        letI : Fact p.Prime := ⟨hp⟩
        apply annihilator_free_prime p hkill _ h
        intro r hr
        exact (mul_eq_zero.mp (hr a)).resolve_right ha
  · exact commutative_sufficient
end Domain

end Mesyan




#print axioms Mesyan.multiples_product
#print axioms Mesyan.quantale_criterion
#print axioms Mesyan.same_multiples_infinite
#print axioms Mesyan.infinite_add_torsion
#print axioms Mesyan.infinite_product_commutes
#print axioms Mesyan.infinite_product_commutative
#print axioms Mesyan.commutative_sufficient
#print axioms Mesyan.involutive_integer_scalar
#print axioms Mesyan.scalar_commutator_annihilates
#print axioms Mesyan.no_annihilator_commutative
#print axioms Mesyan.proportional_linear
#print axioms Mesyan.proportional_bilinear
#print axioms Mesyan.field_scalar
#print axioms Mesyan.field_scalar_classification
#print axioms Mesyan.neg_multiples_of_torsion
#print axioms Mesyan.prime_characteristic_classification
#print axioms Mesyan.anticommutative_triple_zero
#print axioms Mesyan.annihilator_free_prime
#print axioms Mesyan.domain_uniform_annihilator
#print axioms Mesyan.domain_prime_exponent
#print axioms Mesyan.ordinary_domain_iff
