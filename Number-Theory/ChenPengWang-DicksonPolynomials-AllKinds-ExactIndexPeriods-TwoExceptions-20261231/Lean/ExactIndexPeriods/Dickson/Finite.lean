import Dickson.Coset
import Mathlib.FieldTheory.Finite.Extension
namespace Dickson
set_option linter.unusedSectionVars false
open Polynomial
open scoped BigOperators
variable {F E : Type*} [Field F] [Fintype F] [Field E] [Algebra F E]

theorem map_D (f : F →+* E) (a k x : F) (n : ℕ) :
    f (D a k x n)=D (f a) (f k) (f x) n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [D,show (2:F)=1+1 by ring,show (2:E)=1+1 by ring]
  | one => simp [D]
  | more n ih₀ ih₁ => rw [D,D,map_sub,map_mul,map_mul,ih₁,ih₀]

theorem map_period (f : F →+* E) (a k x : F) (t : ℕ) :
    Period a k x t ↔ Period (f a) (f k) (f x) t := by
  unfold Period
  simp only [←map_D,f.injective.eq_iff]

theorem fixed_iff (u : E) : u^Fintype.card F=u ↔ ∃ x : F, algebraMap F E x=u := by
  classical
  let q := Fintype.card F
  have hq : 1<q := Fintype.one_lt_card
  let P : E[X] := X^q-X
  have hP : P≠0 := FiniteField.X_pow_card_sub_X_ne_zero E hq
  have hdegree : P.natDegree=q := FiniteField.X_pow_card_sub_X_natDegree_eq E hq
  let R := P.roots.toFinset
  let T := Finset.univ.image (algebraMap F E)
  have hTc : T.card=q := by rw [Finset.card_image_of_injective _ (algebraMap F E).injective,Finset.card_univ]
  have hsub : T⊆R := by
    intro y hy
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp hy
    apply Multiset.mem_toFinset.mpr
    rw [Polynomial.mem_roots hP]
    change P.eval _=0
    simp [P,←map_pow,q,FiniteField.pow_card]
  have hRc : R.card≤q := by
    exact (Multiset.toFinset_card_le _).trans (P.card_roots'.trans_eq hdegree)
  have he := Finset.eq_of_subset_of_card_le hsub (hRc.trans_eq hTc.symm)
  constructor
  · intro hu
    have hur : u∈R := by
      apply Multiset.mem_toFinset.mpr
      rw [Polynomial.mem_roots hP]
      change P.eval u=0
      simp [P,q,hu]
    rw [←he] at hur
    obtain ⟨x,_,hx⟩ := Finset.mem_image.mp hur
    exact ⟨x,hx⟩
  · rintro ⟨x,rfl⟩
    rw [←map_pow,FiniteField.pow_card]

theorem root_sum_in_base (u v : E) (a : F) (huv : u*v=algebraMap F E a) (hu : u≠0) (hv : v≠0) :
    (∃ x : F,algebraMap F E x=u+v) ↔ u^Fintype.card F=u ∨ u^Fintype.card F=v := by
  let f := FiniteField.frobeniusAlgHom F E
  have he : ∀ x : E,f x=x^Fintype.card F := fun _=>rfl
  rw [←fixed_iff,←he]
  have hprod : f u*f v=u*v := by rw [←map_mul,huv,f.commutes]
  constructor
  · intro hs
    have hadd : f u+f v=u+v := by rw [←map_add,hs]
    have hpoly : (f u-u)*(f u-v)=0 := by linear_combination (f u)*hadd-hprod
    exact (mul_eq_zero.mp hpoly).imp sub_eq_zero.mp sub_eq_zero.mp
  · intro hroot
    have h : f u=u ∨ f u=v := by simpa only [he] using hroot
    rcases h with h|h
    · have hv' : f v=v := mul_left_cancel₀ hu (by simpa only [h] using hprod)
      rw [map_add,h,hv']
    · have hv' : f v=u := mul_left_cancel₀ hv (by rw [h] at hprod; simpa [mul_comm] using hprod)
      rw [map_add,h,hv']; exact add_comm _ _


noncomputable def quad (a x : F) : F[X] := X^2-C x*X+C a

theorem quad_degree (a x : F) : (quad a x).natDegree=2 := by
  have h1 : (quad a x).natDegree≤2 := by
    unfold quad
    apply (Polynomial.natDegree_add_le _ _).trans
    apply max_le
    · apply (Polynomial.natDegree_sub_le _ _).trans
      simp only [Polynomial.natDegree_pow,Polynomial.natDegree_X]
      apply max_le le_rfl
      exact (Polynomial.natDegree_mul_le).trans (by simp)
    · simp
  have h2 : (quad a x).coeff 2=1 := by simp [quad]
  exact le_antisymm h1 (Polynomial.le_natDegree_of_ne_zero (by rw [h2]; exact one_ne_zero))

theorem quad_monic (a x : F) : (quad a x).Monic := by
  apply Polynomial.monic_of_natDegree_le_of_coeff_eq_one 2 (quad_degree a x).le
  simp [quad]

theorem source_quadratic_roots (p : ℕ) [Fact p.Prime] [CharP F p] (a x : F) :
    ∃ u v : FiniteField.Extension F p 2,u*v=algebraMap F _ a ∧ u+v=algebraMap F _ x := by
  classical
  let P := quad a x
  have hmon := quad_monic a x
  have hdegree := quad_degree a x
  by_cases hirr : Irreducible P
  · letI : Fact (Irreducible P) := ⟨hirr⟩
    let B := AdjoinRoot.powerBasis (show P≠0 from hirr.ne_zero)
    have hb : B.dim=2 := by
      change P.natDegree=2
      exact hdegree
    have hfr : Module.finrank F (AdjoinRoot P)=2 := B.finrank.trans hb
    let f := FiniteField.algEquivExtension F p 2 (AdjoinRoot P) hfr
    let u := f (AdjoinRoot.root P)
    have he := AdjoinRoot.aeval_algHom_eq_zero P f.toAlgHom
    change (Polynomial.aeval u) P=0 at he
    have hpoly : u^2-algebraMap F _ x*u+algebraMap F _ a=0 := by
      simpa [P,quad,map_sub,map_add,map_mul,map_pow] using he
    refine ⟨u,algebraMap F _ x-u,?_,by ring⟩
    linear_combination -hpoly
  · obtain ⟨c,d,hprod,hsum⟩ := (hmon.not_irreducible_iff_exists_add_mul_eq_coeff hdegree).mp hirr
    have ha : a=c*d := by simpa [quad] using hprod
    have hx : -x=c+d := by simpa [quad] using hsum
    refine ⟨algebraMap F _ (-c),algebraMap F _ (-d),?_,?_⟩
    · rw [←map_mul,neg_mul_neg,ha]
    · rw [←map_add]
      congr 1
      linear_combination hx


#print axioms Dickson.map_D
#print axioms Dickson.map_period
#print axioms Dickson.fixed_iff
#print axioms Dickson.root_sum_in_base
#print axioms Dickson.quad_degree
#print axioms Dickson.quad_monic
#print axioms Dickson.source_quadratic_roots

end Dickson
