import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
open scoped BigOperators
namespace AldousMeeting

variable {V : Type*} [Fintype V] [DecidableEq V]

def gen (q : V→V→ℝ) (f : V→ℝ) (i : V) : ℝ :=
  ∑ j,q i j*(f j-f i)

def stationary (q : V→V→ℝ) (π : V→ℝ) : Prop :=
  ∀ i, (∑ j,π j*q j i)=π i*(∑ j,q i j)

def divFlow (F : V→V→ℝ) (i : V) : ℝ := ∑ j,(F i j-F j i)

def source (x y i : V) : ℝ := (if i=x then 1 else 0)-(if i=y then 1 else 0)

def passage (q : V→V→ℝ) (G : V→ℝ) (i j : V) : ℝ := G i*q i j

noncomputable def conductance (q : V→V→ℝ) (π : V→ℝ) (i j : V) : ℝ :=
  (π i*q i j+π j*q j i)/2

omit [DecidableEq V] in
theorem weighted_gen_sum (q : V→V→ℝ) (π f : V→ℝ) (h : stationary q π) :
    ∑ i,π i*gen q f i=0 := by
  unfold gen stationary at *
  simp_rw [Finset.mul_sum,mul_sub]
  simp_rw [Finset.sum_sub_distrib]
  apply sub_eq_zero.mpr
  calc
    ∑ i,∑ j,π i*(q i j*f j) = ∑ j,∑ i,π i*(q i j*f j) := Finset.sum_comm
    _ = ∑ j,(∑ i,π i*q i j)*f j := by simp_rw [Finset.sum_mul,mul_assoc]
    _ = ∑ j,(π j*(∑ i,q j i))*f j := by simp_rw [h]
    _ = ∑ i,∑ j,π i*(q i j*f i) := by simp only [Finset.sum_mul,Finset.mul_sum,mul_assoc]

theorem hitting_target_eq (q : V→V→ℝ) (π f : V→ℝ) (y : V)
    (hstat : stationary q π) (hπ : ∑ i,π i=1) (hpos : 0<π y)
    (h : ∀ i,i≠y → gen q f i= -1) :
    ∀ i,gen q f i= -1+(if i=y then (π y)⁻¹ else 0) := by
  intro i
  by_cases hi : i=y
  · subst i
    have hs:=weighted_gen_sum q π f hstat
    have H : (∑ i,π i*gen q f i)=π y*gen q f y+∑ i∈Finset.univ.erase y,π i*(-1) := by
      rw [←Finset.add_sum_erase _ _ (Finset.mem_univ y)]
      congr 1
      apply Finset.sum_congr rfl
      intro i hi
      rw [h i (Finset.mem_erase.mp hi).1]
    rw [H] at hs
    simp only [mul_neg,mul_one,Finset.sum_neg_distrib] at hs
    have Hπ : π y+∑ i∈Finset.univ.erase y,π i=1 := by
      rw [Finset.add_sum_erase _ _ (Finset.mem_univ y),hπ]
    apply mul_left_cancel₀ hpos.ne'
    simp only [ite_true,mul_add,mul_neg,mul_one,mul_inv_cancel₀ hpos.ne']
    linarith
  · simp [hi,h i hi]

omit [DecidableEq V] in
theorem passage_pairing (q : V→V→ℝ) (G f : V→ℝ) :
    ∑ i,G i*gen q f i= -(∑ i,divFlow (passage q G) i*f i) := by
  unfold gen divFlow passage
  simp_rw [Finset.mul_sum,mul_sub,Finset.sum_mul,sub_mul,Finset.sum_sub_distrib]
  rw [neg_sub]
  simp_rw [←mul_assoc]
  rw [Finset.sum_comm (f:=fun i j=>G i*q i j*f j)]

theorem source_pairing (x y : V) (f : V→ℝ) :
    ∑ i,source x y i*f i=f x-f y := by
  unfold source
  simp [sub_mul,Finset.sum_sub_distrib]

theorem occupation_identity (q : V→V→ℝ) (π : V→ℝ) (h : V→V→ℝ) (x y : V)
    (G : V→ℝ) (hstat : stationary q π) (hπ : ∑ i,π i=1)
    (hpos : ∀ i,0<π i) (hdiag : ∀ i,h i i=0)
    (hh : ∀ a b,a≠b → gen q (fun i=>h i b) a= -1)
    (hGy : G y=0) (hdiv : ∀ i,divFlow (passage q G) i=source x y i) :
    (∑ i,G i)=h x y ∧ ∀ z,G z=π z*(h x y+h y z-h x z) := by
  have H (z : V) : -(∑ i,G i)+G z*(π z)⁻¹=h y z-h x z := by
    have hp:=passage_pairing q G (fun i=>h i z)
    simp_rw [hdiv] at hp
    rw [source_pairing] at hp
    have ht:=hitting_target_eq q π (fun i=>h i z) z hstat hπ (hpos z)
      (fun i hi=>hh i z hi)
    simp_rw [ht,mul_add,Finset.sum_add_distrib] at hp
    simp only [mul_neg,mul_one,Finset.sum_neg_distrib,mul_ite,mul_zero,Finset.sum_ite_eq',
      Finset.mem_univ,if_true] at hp
    linarith
  have Hy:=H y
  rw [hGy,zero_mul,hdiag] at Hy
  have hs : (∑ i,G i)=h x y := by linarith
  refine ⟨hs,?_⟩
  intro z
  have hz:=H z
  rw [hs] at hz
  field_simp [(hpos z).ne'] at hz
  linarith

theorem commute_occupation (q : V→V→ℝ) (π : V→ℝ) (h : V→V→ℝ) (x y : V)
    (Gxy Gyx : V→ℝ) (hstat : stationary q π) (hπ : ∑ i,π i=1)
    (hpos : ∀ i,0<π i) (hdiag : ∀ i,h i i=0)
    (hh : ∀ a b,a≠b → gen q (fun i=>h i b) a= -1)
    (hGxy : Gxy y=0) (hGyx : Gyx x=0)
    (hdxy : ∀ i,divFlow (passage q Gxy) i=source x y i)
    (hdyx : ∀ i,divFlow (passage q Gyx) i=source y x i) (i : V) :
    Gxy i+Gyx i=π i*(h x y+h y x) := by
  have H:=occupation_identity q π h x y Gxy hstat hπ hpos hdiag hh hGxy hdxy
  have H':=occupation_identity q π h y x Gyx hstat hπ hpos hdiag hh hGyx hdyx
  rw [H.2 i,H'.2 i]
  ring

end AldousMeeting

#print axioms AldousMeeting.weighted_gen_sum
#print axioms AldousMeeting.hitting_target_eq
#print axioms AldousMeeting.passage_pairing
#print axioms AldousMeeting.source_pairing
#print axioms AldousMeeting.occupation_identity
#print axioms AldousMeeting.commute_occupation
