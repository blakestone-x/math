import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open scoped BigOperators
namespace Quadratic
universe u
variable {A B : Type*} [Fintype A] [DecidableEq B]
def image (f : A→B) : Finset B := Finset.univ.image f
def fib (f : A→B) (b : B) : Finset A := Finset.univ.filter (fun x=>f x=b)
def collisions (f : A→B) : ℕ := ∑ x : A,∑ y : A,if f x=f y then 1 else 0

theorem sum_fib (f : A→B) : ∑ b∈image f,(fib f b).card=Fintype.card A := by
  symm
  exact Finset.card_eq_sum_card_image f Finset.univ

theorem collision_fib_square (f : A→B) :
    collisions f=∑ b∈image f,(fib f b).card^2 := by
  unfold collisions
  have h (x : A) : (∑ y : A,if f x=f y then 1 else 0)=(fib f (f x)).card := by
    rw [Finset.sum_ite]
    simp [fib,eq_comm]
  simp_rw [h]
  rw [←Finset.sum_fiberwise_of_maps_to (s:=Finset.univ) (t:=image f) (g:=f)
    (fun x _=>Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩) (fun x=>(fib f (f x)).card)]
  apply Finset.sum_congr rfl
  intro b hb
  calc _=∑ _x∈fib f b,(fib f b).card := by
        apply Finset.sum_congr rfl
        intro x hx
        rw [(Finset.mem_filter.mp hx).2]
    _=_:=by simp [pow_two]

theorem cauchy_card (f : A→B) :
    (Fintype.card A)^2≤(image f).card*collisions f := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq (image f) (fun b=>(fib f b).card) (fun _=>1)
  simp only [mul_one,one_pow,Finset.sum_const,nsmul_eq_mul] at h
  rw [sum_fib,←collision_fib_square] at h
  simpa [mul_comm] using h

variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]
abbrev V := F×F

def out (P : V F→V F) (p : F×V F) : F×V F := (p.1,p.1 • p.2+P p.2)

def K (P : V F→V F) : Finset (F×V F) := image (out F P)

def diffCondition (P : V F→V F) (s : F) (w h : V F) : Prop := s•h+P (w+h)-P w=0

instance diffDec (P : V F→V F) (s : F) (w h : V F) : Decidable (diffCondition F P s w h) := inferInstanceAs (Decidable (_=_))

omit [Fintype F] [DecidableEq F] in
theorem diff_iff (P : V F→V F) (s : F) (w h : V F) :
    out F P (s,w+h)=out F P (s,w) ↔ diffCondition F P s w h := by
  unfold out diffCondition
  simp only [Prod.mk.injEq,true_and,smul_add,sub_eq_zero]
  constructor <;> intro he
  · calc s•h+P (w+h) = (s•w+(s•h+P (w+h)))-s•w := by abel
      _=P w := by rw [←add_assoc,he]; abel
  · rw [add_assoc,he]

def slopeCount (P : V F→V F) (w h : V F) : ℕ := ∑ s : F, if diffCondition F P s w h then 1 else 0

theorem collision_reindex (P : V F→V F) :
    collisions (out F P)=∑ h : V F,∑ w : V F,slopeCount F P w h := by
  unfold collisions
  simp only [←Finset.univ_product_univ (α:=F) (β:=V F),Finset.sum_product]
  have hsame (s : F) (x y : V F) : (∑ t : F,if out F P (s,x)=out F P (t,y) then 1 else 0)=
      if out F P (s,x)=out F P (s,y) then 1 else 0 := by
    rw [←Finset.sum_erase_add _ _ (Finset.mem_univ s)]
    have hzero : (∑ t∈Finset.univ.erase s,if out F P (s,x)=out F P (t,y) then (1:ℕ) else 0)=0 := by
      apply Finset.sum_eq_zero
      intro t ht
      apply if_neg
      intro he
      exact Finset.ne_of_mem_erase ht (congrArg Prod.fst he).symm
    rw [hzero,zero_add]
  have he (s : F) (x : V F) :
      (∑ t : F,∑ y : V F,if out F P (s,x)=out F P (t,y) then 1 else 0)=
      ∑ y : V F,if out F P (s,x)=out F P (s,y) then 1 else 0 := by
    rw [Finset.sum_comm]
    simp_rw [hsame]
  simp_rw [he]
  have hr (s : F) (w : V F) :
      (∑ x : V F,if out F P (s,w)=out F P (s,x) then 1 else 0)=
      ∑ h : V F,if diffCondition F P s w h then 1 else 0 := by
    apply Fintype.sum_equiv (Equiv.addRight (-w))
    intro x
    rw [show (Equiv.addRight (-w)) x=x-w by simp [sub_eq_add_neg,Equiv.addRight]]
    have he : (out F P (s,w)=out F P (s,x)) ↔ diffCondition F P s w (x-w) := by
      rw [←diff_iff,show w+(x-w)=x by abel,eq_comm]
    by_cases hh : out F P (s,w)=out F P (s,x)
    · simp [hh,he.mp hh]
    · simp [hh,mt he.mpr hh]
  simp_rw [hr]
  unfold slopeCount
  rw [Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun s w=>∑ h : V F,if diffCondition F P s w h then 1 else 0)]
  simp_rw [Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun s h=>if diffCondition F P s _ h then 1 else 0)]
  rw [Finset.sum_comm]

theorem K_cauchy (P : V F→V F) :
    (Fintype.card F)^6≤(K F P).card*(∑ h : V F,∑ w : V F,slopeCount F P w h) := by
  have h := cauchy_card (out F P)
  rw [collision_reindex] at h
  simp only [Fintype.card_prod] at h
  unfold K
  convert h using 1
  ring

end Quadratic

#print axioms Quadratic.image
#print axioms Quadratic.fib
#print axioms Quadratic.collisions
#print axioms Quadratic.sum_fib
#print axioms Quadratic.collision_fib_square
#print axioms Quadratic.cauchy_card
#print axioms Quadratic.V
#print axioms Quadratic.out
#print axioms Quadratic.K
#print axioms Quadratic.diffCondition
#print axioms Quadratic.diffDec
#print axioms Quadratic.diff_iff
#print axioms Quadratic.slopeCount
#print axioms Quadratic.collision_reindex
#print axioms Quadratic.K_cauchy
