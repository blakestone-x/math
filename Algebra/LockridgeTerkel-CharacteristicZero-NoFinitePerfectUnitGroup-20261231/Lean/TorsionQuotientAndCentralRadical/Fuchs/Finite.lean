import Fuchs.Torsion
import Mathlib.RingTheory.Noetherian.Basic
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
namespace Fuchs
open scoped BigOperators
variable (R : Type*) [Ring R]

def torsionModule : Submodule ℤ R where
  carrier := torsionIdeal R
  zero_mem' := (torsionIdeal R).zero_mem
  add_mem' := (torsionIdeal R).add_mem
  smul_mem' c x hx := by
    obtain ⟨n,hn,hx⟩:=(torsion_mem R x).mp hx
    exact (torsion_mem R _).mpr ⟨n,hn,by rw [smul_comm n c,hx,smul_zero]⟩

theorem torsion_annihilator [Module.Finite ℤ R] :
    ∃ m : ℕ,0<m ∧ ∀ x∈torsionIdeal R,m•x=0 := by
  classical
  obtain ⟨s,hs⟩:=IsNoetherian.noetherian (torsionModule R)
  have H : ∀ a : ↥s, ∃ n : ℕ,0<n ∧ n•(a:R)=0 := by
    intro a
    apply (torsion_mem R _).mp
    change (a:R)∈torsionModule R
    rw [← hs]
    exact Submodule.subset_span a.2
  choose n hn using H
  let m : ℕ:=∏ a,n a
  have hm : 0<m := Finset.prod_pos fun a _=>(hn a).1
  refine ⟨m,hm,?_⟩
  intro x hx
  have hx' : x∈Submodule.span ℤ (↑s:Set R) := by
    rw [hs]
    exact hx
  obtain ⟨f,hf⟩:=Submodule.mem_span_finset'.mp hx'
  have kill : ∀ a : ↥s,m•(a:R)=0 := by
    intro a
    obtain ⟨k,hk⟩:=Finset.dvd_prod_of_mem n (Finset.mem_univ a)
    change m=n a*k at hk
    rw [hk,mul_nsmul,(hn a).2,nsmul_zero]
  rw [← hf,Finset.smul_sum]
  exact Finset.sum_eq_zero (fun a _=>by rw [smul_comm m (f a),kill a,smul_zero])

def multipleIdeal (m : ℕ) : TwoSidedIdeal R :=
  TwoSidedIdeal.mk' {x | ∃ a : R,x=m•a}
  (by exact ⟨0,by simp⟩)
  (by rintro x y ⟨a,rfl⟩ ⟨b,rfl⟩; exact ⟨a+b,by rw [nsmul_add]⟩)
  (by rintro x ⟨a,rfl⟩; exact ⟨-a,by rw [smul_neg]⟩)
  (by rintro x y ⟨a,rfl⟩; exact ⟨x*a,by rw [mul_smul_comm]⟩)
  (by rintro x y ⟨a,rfl⟩; exact ⟨a*y,by rw [smul_mul_assoc]⟩)

theorem multiple_mem (m : ℕ) (x : R) : x∈multipleIdeal R m ↔ ∃ a : R,x=m•a :=
  TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _

abbrev ModQuotient (m : ℕ) := (multipleIdeal R m).ringCon.Quotient

def modMap (m : ℕ) : R→+*ModQuotient R m := (multipleIdeal R m).ringCon.mk'

theorem modMap_surj (m : ℕ) : Function.Surjective (modMap R m) := (multipleIdeal R m).ringCon.mk'_surjective

theorem modMap_zero (m : ℕ) (x : R) : modMap R m x=0 ↔ ∃ a : R,x=m•a := by
  have H : TwoSidedIdeal.ker (modMap R m)=multipleIdeal R m := TwoSidedIdeal.ker_ringCon_mk' _
  calc
    _ ↔ x∈TwoSidedIdeal.ker (modMap R m) := (TwoSidedIdeal.mem_ker _).symm
    _ ↔ _ := by rw [H,multiple_mem]

theorem mod_quotient_annihilated (m : ℕ) (s : ModQuotient R m) : m•s=0 := by
  obtain ⟨x,rfl⟩:=modMap_surj R m s
  rw [← map_nsmul,modMap_zero]
  exact ⟨x,rfl⟩

theorem finite_bounded_module {A : Type*} [AddCommGroup A] [Module.Finite ℤ A]
    (m : ℕ) (hm : 0<m) (hAnn : ∀ x : A,m•x=0) : Finite A := by
  classical
  obtain ⟨t,ht⟩ := (Module.Finite.fg_top : (⊤:Submodule ℤ A).FG)
  let F : (↥t→Fin m)→A := fun c=>∑ a,(c a).val•(a:A)
  have hF : Function.Surjective F := by
    intro x
    have H : x∈Submodule.span ℤ (↑t:Set A) := by rw [ht]; trivial
    obtain ⟨f,hf⟩:=Submodule.mem_span_finset'.mp H
    have hmz : (0:ℤ)<m := by exact_mod_cast hm
    have nonneg (a : ↥t) : 0≤f a%(m:ℤ) := Int.emod_nonneg _ (ne_of_gt hmz)
    let c : ↥t→Fin m := fun a=>⟨(f a%(m:ℤ)).toNat,(Int.toNat_lt (nonneg a)).mpr (Int.emod_lt_of_pos _ hmz)⟩
    refine ⟨c,?_⟩
    dsimp [F]
    rw [← hf]
    apply Finset.sum_congr rfl
    intro a ha
    have HC : ((c a).val:ℤ)=f a%(m:ℤ) := Int.toNat_of_nonneg (nonneg a)
    have Hkill : (m:ℤ)•(a:A)=0 := by simpa using hAnn (a:A)
    have HA : f a=(f a%(m:ℤ))+(f a/(m:ℤ))*(m:ℤ) := by
      rw [mul_comm,Int.emod_add_mul_ediv]
    conv_rhs => rw [HA,add_zsmul,mul_zsmul,Hkill,smul_zero,add_zero]
    rw [← natCast_zsmul]
    rw [HC]
  exact Finite.of_surjective F hF

theorem torsionQuotient_module_finite [Module.Finite ℤ R] : Module.Finite ℤ (TorsionQuotient R) :=
  Module.Finite.of_surjective (torMap R).toAddMonoidHom.toIntLinearMap (torMap_surj R)

theorem modQuotient_finite [Module.Finite ℤ R] (m : ℕ) (hm : 0<m) :
    Finite (ModQuotient R m) := by
  letI : Module.Finite ℤ (ModQuotient R m) :=
    Module.Finite.of_surjective (modMap R m).toAddMonoidHom.toIntLinearMap (modMap_surj R m)
  exact finite_bounded_module m hm (mod_quotient_annihilated R m)

theorem actual_torsionQuotient_finite_units [Module.Finite ℤ R] [Finite Rˣ] :
    Finite (TorsionQuotient R)ˣ := by
  obtain ⟨m,hm,hAnn⟩:=torsion_annihilator R
  letI : Module.Finite ℤ (TorsionQuotient R) := torsionQuotient_module_finite R
  letI : Finite (ModQuotient (TorsionQuotient R) m) := modQuotient_finite _ m hm
  exact finite_units_of_congruence_lift (torMap R) (torMap_surj R) m
    (fun x hx=>hAnn x ((torMap_zero R x).mp hx))
    (torsion_quotient_free R m hm) (modMap (TorsionQuotient R) m)
    (fun x hx=>(modMap_zero _ m x).mp hx)

end Fuchs

#print axioms Fuchs.torsion_annihilator
#print axioms Fuchs.multiple_mem
#print axioms Fuchs.modMap_surj
#print axioms Fuchs.modMap_zero
#print axioms Fuchs.mod_quotient_annihilated
#print axioms Fuchs.finite_bounded_module
#print axioms Fuchs.torsionQuotient_module_finite
#print axioms Fuchs.modQuotient_finite
#print axioms Fuchs.actual_torsionQuotient_finite_units
