import FormalSubstitution
import KernelRoots

open Lean Grind
namespace A202062.FormalKernel
open A202062.GenericSeries
open A202062.Counting
variable {R : Type} [Field R]
local notation "S" => Series R

@[local simp] theorem cZero (n:Nat) : (0:S).cf n = 0 := by
  change (const (0:R)).cf n = 0
  simp [const]

private theorem cancelX {a b:S} (h:X*a=X*b) : a=b := by
  apply ext; intro n
  have he := congrArg (fun p:S=>p.cf (n+1)) h
  simpa only [XmulS] using he

private theorem scalar_cancel {a b:R} (ha:a≠0) (hb:a*b=0) : b=0 := by
  have h := Field.mul_inv_cancel ha
  calc
    b = a⁻¹*(a*b) := by clear hb; grind
    _ = 0 := by rw [hb, Semiring.mul_zero]

private theorem cancel_leading_ne {a b:S} (ha:a.cf 0≠0) (h:a*b=0) : b=0 := by
  apply ext; intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have e := congrArg (fun v:S=>v.cf n) h
    change conv a b n=(0:S).cf n at e
    rw [cZero] at e ⊢
    apply scalar_cancel ha
    cases n with
    | zero => exact e
    | succ n =>
      rw [cS,vanish (tail a) b n (by intro k hk; simpa only [cZero] using ih k (by omega)),
        Semiring.add_zero] at e
      exact e

private theorem cancel_at (n:Nat) (a b:S) (ha:a.cf n≠0) (h:a*b=0) : b=0 := by
  induction n generalizing a with
  | zero => exact cancel_leading_ne ha h
  | succ n ih =>
    by_cases he : a.cf 0 = 0
    · have e := Xtail a
      rw [he,const_zero] at e
      have er : a=X*tail a := by grind
      have hu : X*(tail a*b)=X*0 := by
        rw [Semiring.mul_zero]
        have ea : (X*tail a)*b = X*(tail a*b) := Semiring.mul_assoc ..
        rw [← ea, ← er,h]
      exact ih (tail a) ha (cancelX hu)
    · exact cancel_leading_ne he h

private theorem cancel_of_nonzero {a b:S} (ha:a≠0) (h:a*b=0) : b=0 := by
  by_cases h' : ∃ n, a.cf n≠0
  · obtain ⟨n,hn⟩ := h'
    exact cancel_at n a b hn h
  · exfalso
    apply ha
    apply ext; intro n
    rw [cZero]
    by_cases hn : a.cf n=0
    · exact hn
    · exact False.elim (h' ⟨n,hn⟩)

private theorem cancel_eq {a b c:S} (ha:a≠0) (h:a*b=a*c) : b=c := by
  have h' : a*(b-c)=0 := by grind
  have h'' := cancel_of_nonzero ha h'
  grind

private theorem product_ne {a b:S} (ha:a≠0) (hb:b≠0) : a*b≠0 :=
  fun h=>hb (cancel_of_nonzero ha h)

private theorem coeff_ne_implies {a:S} (n:Nat) (h:a.cf n≠0) : a≠0 := by
  intro he
  rw [he,cZero] at h
  exact h rfl

private theorem X_ne : (X:S)≠0 :=
  coeff_ne_implies 1 (show (1:R)≠0 from fun h=>Field.zero_ne_one h.symm)

private theorem const_ne {y:R} (h:y≠0) : (const y:S)≠0 :=
  coeff_ne_implies 0 h

private def zt : S := 1-X

/-- The actual counting boundary on every admissible kernel root, without any division. -/
theorem counting_boundary (x y:S) (hx:x≠0) (hy:y≠0) (hx':1-x≠0)
    (hk:A202062.KernelBoundary.K X x y=0) :
    zt*(1-zt*x)*GF x x+X*zt*x*y = X*zt*y*GF 1 y+X*y*(1-X*y) := by
  have hb := evaluated_kernel x y
  rw [hk,Semiring.zero_mul] at hb
  have cert := A202062.KernelBoundary.boundary_certificate X x y (GF 1 y) (GF x x)
  dsimp only at cert
  rw [hk, ← hb, Semiring.mul_zero, Semiring.mul_zero] at cert
  have hn := product_ne (product_ne (product_ne X_ne hx) hy) hx'
  have ht : (1-X)*(1-(1-X)*x)*GF x x+X*(1-X)*x*y-X*(1-X)*y*GF 1 y-X*y*(1-X*y)=0 := by
    apply cancel_of_nonzero hn
    clear hb hk
    grind only
  unfold zt
  grind only

private theorem one_sub_ne (y:R) (hy:y≠1) (r:S) (h:r.cf 0=y) : 1-r≠0 := by
  apply coeff_ne_implies 0
  rw [cf_sub, h]
  change (1:R)-y ≠ 0
  grind

private theorem unit_branch_sub_ne (y:R) (hy:y≠1) (r:S)
    (hr:r.cf 0=1) (hk:A202062.KernelBoundary.K X r (const y)=0) : 1-r≠0 := by
  have h := unit_branch_linear y hy r hr hk
  apply coeff_ne_implies 1
  rw [cf_sub,h]
  change (0:R)-1 ≠ 0
  grind [Field.zero_ne_one]

/-- Both formal roots accept the actual boundary equation, including the branch with x(0)=1. -/
theorem both_root_boundaries (y:R) (hy₀:y≠0) (hy₁:y≠1) :
    ∃ p q:S, p.cf 0=y ∧ q.cf 0=1 ∧ q.cf 1=1 ∧
      A202062.KernelBoundary.K X p (const y)=0 ∧ A202062.KernelBoundary.K X q (const y)=0 ∧
      (∀ x:S, x=p ∨ x=q →
        zt*(1-zt*x)*GF x x + X*zt*x*const y =
        X*zt*const y*GF 1 (const y)+X*const y*(1-X*const y)) := by
  obtain ⟨p,hp,hkp,_⟩ := kernel_root y y (Or.inr rfl) hy₁
  obtain ⟨q,hq,hkq,_⟩ := kernel_root 1 y (Or.inl rfl) hy₁
  have hp' : p ≠ 0 := coeff_ne_implies 0 (by rw [hp]; exact hy₀)
  have hq' : q ≠ 0 := coeff_ne_implies 0 (by rw [hq]; exact fun h => Field.zero_ne_one h.symm)
  refine ⟨p,q,hp,hq,unit_branch_linear y hy₁ q hq hkq,hkp,hkq,?_⟩
  intro x hx
  rcases hx with rfl|rfl
  · exact counting_boundary _ _ hp' (const_ne hy₀) (one_sub_ne y hy₁ _ hp) hkp
  · exact counting_boundary _ _ hq' (const_ne hy₀) (unit_branch_sub_ne y hy₁ _ hq hkq) hkq

#print axioms counting_boundary
#print axioms both_root_boundaries

end A202062.FormalKernel
