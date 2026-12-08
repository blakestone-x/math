import GenericSeries
import CountingKernel
import KernelBoundary

open Lean Grind
namespace A202062.FormalKernel
open A202062.GenericSeries
open A202062.Counting
variable {R : Type} [Field R]
local notation "S" => Series R

private theorem const_sub (a b:R) : const (a-b) = (const a - const b : S) := by
  apply ext
  intro n
  cases n <;> simp [const]
  grind

def derivAt (a y:R) : R := a+a-1-y

private def liftStep (a y:R) (v:S) : S :=
  let u := const a+X*v
  (-(const ((derivAt a y)⁻¹)))*(X*v^2+k1 u (const y)+X*k2 u (const y))

private theorem k1_agree {n:Nat}{a b c:S}(h:Agree n a b) : Agree n (k1 a c) (k1 b c) := by
  unfold k1
  repeat' first | exact h | exact agree_refl _ _ | apply agree_sub | apply agree_add | apply agree_mul | apply agree_pow

private theorem k2_agree {n:Nat}{a b c:S}(h:Agree n a b) : Agree n (k2 a c) (k2 b c) := by
  unfold k2
  repeat' first | exact h | exact agree_refl _ _ | apply agree_sub | apply agree_add | apply agree_mul | apply agree_pow

private theorem liftStep_agree (a y:R) (n:Nat) (u v:S) (h:Agree n u v) :
    Agree (n+1) (liftStep a y u) (liftStep a y v) := by
  have h' := agree_add (agree_refl (n+1) (const a)) (agree_step_of_mulX h)
  unfold liftStep
  refine agree_mul (agree_refl _ _) (agree_add (agree_add (agree_step_of_mulX (agree_pow h 2))
    (k1_agree h')) (agree_mul (agree_refl _ _) (k2_agree h')))

/-- Expansion at either special-fiber root, with the first-order factor explicit. -/
private theorem kernel_lift_expansion (a y:R) (ha:a=1 ∨ a=y) (v:S) :
    A202062.KernelBoundary.K X (const a+X*v) (const y) =
    X*(const (derivAt a y)*v + X*v^2 + k1 (const a+X*v) (const y) +
      X*k2 (const a+X*v) (const y)) := by
  unfold A202062.KernelBoundary.K
  rw [← kernel_expansion]
  unfold k0 derivAt
  rw [const_sub,const_sub,const_add,const_one]
  rcases ha with rfl|rfl <;> (try simp only [const_one]) <;> grind

private theorem kernel_lift_fixed (a y:R) (ha:a=1 ∨ a=y) (hd:derivAt a y≠0) (v:S) :
    A202062.KernelBoundary.K X (const a+X*v) (const y)=0 ↔ v=liftStep a y v := by
  rw [kernel_lift_expansion a y ha]
  have hprod : const (derivAt a y) * (const (derivAt a y)⁻¹ : S) = 1 := by
    rw [← const_mul, Field.mul_inv_cancel hd, const_one]
  unfold liftStep
  constructor
  · intro h
    have h₁ : const (derivAt a y)*v + X*v^2 + k1 (const a+X*v) (const y) +
        X*k2 (const a+X*v) (const y) = 0 := by
      apply ext; intro n
      have he := congrArg (fun p:S => p.cf (n+1)) h
      dsimp only at he
      rw [XmulS] at he
      change _ = (const (0:R)).cf (n+1) at he
      change _ = (const (0:R)).cf n
      simpa [const] using he
    clear h ha hd
    grind only
  · intro h
    clear ha hd
    grind only

/-- Each simple root of the special fiber, 1 and y, lifts uniquely to a formal root of the whole kernel.
The proof works over every coefficient field at every y ≠ 1. -/
theorem kernel_root (a y:R) (ha : a=1 ∨ a=y) (hy:y≠1) :
    ∃ r:S, r.cf 0=a ∧ A202062.KernelBoundary.K X r (const y)=0 ∧
      ∀ q:S, q.cf 0=a → A202062.KernelBoundary.K X q (const y)=0 → q=r := by
  have hd : derivAt a y ≠ 0 := by rcases ha with rfl|rfl <;> unfold derivAt <;> grind
  obtain ⟨v,hv,huniq⟩ := fixed_point (liftStep a y) (liftStep_agree a y)
  refine ⟨const a+X*v,by rw [cf_add, cf_const0, Xmul0, Semiring.add_zero],(kernel_lift_fixed a y ha hd v).2 hv,?_⟩
  intro q hq hk
  have he : q = const a + X*tail q := by rw [← hq]; exact Xtail q
  rw [he] at hk
  rw [he, huniq _ ((kernel_lift_fixed a y ha hd _).mp hk)]

/-- The branch starting at 1 departs from 1 in order exactly one, with coefficient 1.
This is the delicate denominator check at x=1. -/
theorem unit_branch_linear (y:R) (hy:y≠1) (r:S)
    (hr:r.cf 0=1) (hk:A202062.KernelBoundary.K X r (const y)=0) : r.cf 1=1 := by
  let v := tail r
  have he : r = const 1+X*v := by rw [← hr]; exact Xtail r
  have hd : derivAt (1:R) y≠0 := by unfold derivAt; grind
  have hk' : A202062.KernelBoundary.K X (const 1+X*v) (const y)=0 := he ▸ hk
  have hv := (kernel_lift_fixed 1 y (Or.inl rfl) hd v).mp hk'
  have h0 := congrArg (fun p:S=>p.cf 0) hv
  change (v.cf 0) = (liftStep 1 y v).cf 0 at h0
  simp only [liftStep,k1, cf_mul0, cf_add, cf_sub, cf_neg, cf_const0, cf_X0, cf_pow0, derivAt] at h0
  have hinv := Field.mul_inv_cancel hd
  unfold derivAt at hinv
  show v.cf 0 = 1
  clear hr hk hk' hv he
  have h1 : (1:S).cf 0 = (1:R) := rfl
  have h2 : (2:S).cf 0 = (2:R) := rfl
  rw [h1,h2] at h0
  grind only

#print axioms kernel_root
#print axioms unit_branch_linear

end A202062.FormalKernel
