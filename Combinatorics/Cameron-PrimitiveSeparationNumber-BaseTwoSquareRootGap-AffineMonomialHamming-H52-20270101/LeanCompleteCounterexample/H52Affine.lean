import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
import Mathlib.Algebra.GroupWithZero.Units.Equiv
import Mathlib.GroupTheory.GroupAction.Primitive
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Nat.Prime.Infinite
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Sqrt
namespace H52
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]
abbrev V (F : Type*) := F × F

def Aff (g : Equiv.Perm (V F)) : Prop :=
  ∃ (t : V F) (a b : F), a ≠ 0 ∧ b ≠ 0 ∧
    ((quadraticChar F (a*b) = 1 ∧ ∀ x, g x = t + (a*x.1,b*x.2)) ∨
     (quadraticChar F (a*b) = -1 ∧ ∀ x, g x = t + (a*x.2,b*x.1)))

theorem aff_one : Aff (1 : Equiv.Perm (V F)) := by
  refine ⟨0,1,1,one_ne_zero,one_ne_zero,Or.inl ⟨by simp,?_⟩⟩
  intro x
  simp

theorem aff_mul {g h : Equiv.Perm (V F)} (hg : Aff g) (hh : Aff h) : Aff (g*h) := by
  obtain ⟨t,a,b,ha,hb,hg|hg⟩ := hg
  all_goals obtain ⟨u,c,d,hc,hd,hh|hh⟩ := hh
  · refine ⟨t+(a*u.1,b*u.2),a*c,b*d,mul_ne_zero ha hc,mul_ne_zero hb hd,Or.inl ⟨?_,?_⟩⟩
    · rw [show a*c*(b*d)=a*b*(c*d) by ring,map_mul,hg.1,hh.1]; norm_num
    · intro x
      rw [Equiv.Perm.mul_apply,hg.2,hh.2]
      ext <;> simp <;> ring
  · refine ⟨t+(a*u.1,b*u.2),a*c,b*d,mul_ne_zero ha hc,mul_ne_zero hb hd,Or.inr ⟨?_,?_⟩⟩
    · rw [show a*c*(b*d)=a*b*(c*d) by ring,map_mul,hg.1,hh.1]; norm_num
    · intro x
      rw [Equiv.Perm.mul_apply,hg.2,hh.2]
      ext <;> simp <;> ring
  · refine ⟨t+(a*u.2,b*u.1),a*d,b*c,mul_ne_zero ha hd,mul_ne_zero hb hc,Or.inr ⟨?_,?_⟩⟩
    · rw [show a*d*(b*c)=a*b*(c*d) by ring,map_mul,hg.1,hh.1]; norm_num
    · intro x
      rw [Equiv.Perm.mul_apply,hg.2,hh.2]
      ext <;> simp <;> ring
  · refine ⟨t+(a*u.2,b*u.1),a*d,b*c,mul_ne_zero ha hd,mul_ne_zero hb hc,Or.inl ⟨?_,?_⟩⟩
    · rw [show a*d*(b*c)=a*b*(c*d) by ring,map_mul,hg.1,hh.1]; norm_num
    · intro x
      rw [Equiv.Perm.mul_apply,hg.2,hh.2]
      ext <;> simp <;> ring

theorem aff_pow {g : Equiv.Perm (V F)} (hg : Aff g) (n : ℕ) : Aff (g^n) := by
  induction n with
  | zero => simpa using (aff_one (F:=F))
  | succ n ih => rw [pow_succ]; exact aff_mul ih hg

def G (F : Type*) [Field F] [Fintype F] [DecidableEq F] : Subgroup (Equiv.Perm (V F)) where
  carrier := {g | Aff g}
  one_mem' := aff_one
  mul_mem' := aff_mul
  inv_mem' := by
    intro g hg
    change Aff g at hg
    change Aff g⁻¹
    have he : g^(orderOf g-1)*g=1 := by
      rw [← pow_succ,Nat.sub_add_cancel (isOfFinOrder_of_finite g).orderOf_pos,pow_orderOf_eq_one]
    rw [← eq_inv_of_mul_eq_one_left he]
    exact aff_pow hg _

def lin (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (swap : Bool) : Equiv.Perm (V F) :=
  if swap then (Equiv.prodComm F F).trans ((Equiv.mulLeft₀ a ha).prodCongr (Equiv.mulLeft₀ b hb))
  else (Equiv.mulLeft₀ a ha).prodCongr (Equiv.mulLeft₀ b hb)

def affine (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (swap : Bool) : Equiv.Perm (V F) :=
  (lin a b ha hb swap).trans (Equiv.addLeft t)

omit [Fintype F] [DecidableEq F] in
@[simp] theorem affine_false (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (x : V F) :
    affine t a b ha hb false x = t+(a*x.1,b*x.2) := rfl

omit [Fintype F] [DecidableEq F] in
@[simp] theorem affine_true (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (x : V F) :
    affine t a b ha hb true x = t+(a*x.2,b*x.1) := rfl

def diag (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (hc : quadraticChar F (a*b)=1) : G F :=
  ⟨affine t a b ha hb false,⟨t,a,b,ha,hb,Or.inl ⟨hc,affine_false t a b ha hb⟩⟩⟩

def exchange (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (hc : quadraticChar F (a*b)= -1) : G F :=
  ⟨affine t a b ha hb true,⟨t,a,b,ha,hb,Or.inr ⟨hc,affine_true t a b ha hb⟩⟩⟩

@[simp] theorem diag_apply (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (hc : quadraticChar F (a*b)=1) (x : V F) :
    diag t a b ha hb hc • x = t+(a*x.1,b*x.2) := rfl

@[simp] theorem exchange_apply (t : V F) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (hc : quadraticChar F (a*b)= -1) (x : V F) :
    exchange t a b ha hb hc • x = t+(a*x.2,b*x.1) := rfl

def tr (t : V F) : G F := diag t 1 1 one_ne_zero one_ne_zero (by simp)

@[simp] theorem tr_apply (t x : V F) : tr t • x = t+x := by simp [tr]

theorem transitive : MulAction.IsPretransitive (G F) (V F) where
  exists_smul_eq x y := ⟨tr (y-x),by simp [sub_add_cancel]⟩

end H52

#print axioms H52.V
#print axioms H52.Aff
#print axioms H52.aff_one
#print axioms H52.aff_mul
#print axioms H52.aff_pow
#print axioms H52.G
#print axioms H52.lin
#print axioms H52.affine
#print axioms H52.affine_false
#print axioms H52.affine_true
#print axioms H52.diag
#print axioms H52.exchange
#print axioms H52.diag_apply
#print axioms H52.exchange_apply
#print axioms H52.tr
#print axioms H52.transitive
