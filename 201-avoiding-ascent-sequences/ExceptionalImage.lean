import CriticalCubic
import LengthSquare
import NormalizedInvariant

/-! The exceptional regular critical value at the zero-constant auxiliary
branch, constructed without any Laurent division. -/
open Lean Grind
namespace A202062.ExceptionalImage
open A202062.GenericSeries A202062.LengthSquare A202062.FormalKernel
open A202062.CrossInvariant A202062.CriticalCubic A202062.NormalizedInvariant
local notation "A" => Series Rat

private theorem c0 : (0:A).cf 0=0 := rfl
private theorem c1 : (1:A).cf 0=1 := rfl
private theorem c4 : (4:A).cf 0=4 := rfl
private theorem rat_one_ne : (1:Rat)≠0 := by decide
private theorem rat_four_ne : (4:Rat)≠0 := by decide

private theorem ne_from (a:A) (ha:a.cf 0≠0) : a≠0 := by
  intro e; rw [e,c0] at ha; exact ha rfl

private theorem inv_of_cf (a:A) (ha:a.cf 0≠0) : ∃ b:A,a*b=1 := by
  let i := const (a.cf 0)⁻¹
  have hi : const (a.cf 0)*i=1 := by unfold i; rw [←const_mul,Field.mul_inv_cancel ha,const_one]
  let f (b:A) := i*(1-X*(tail a*b))
  have h (n:Nat) (b c:A) (e:Agree n b c) : Agree (n+1) (f b) (f c) :=
    agree_mul (agree_refl _ _) (agree_sub (agree_refl _ _) (agree_step_of_mulX (agree_mul (agree_refl _ _) e)))
  obtain ⟨b,hb,_⟩ := fixed_point f h
  refine ⟨b,?_⟩
  have e := Xtail a
  rw [e]
  dsimp only [f] at hb
  clear ha e
  grind only

private theorem agree_neg {n:Nat} {a b:A} (h:Agree n a b) : Agree n (-a) (-b) := by
  intro k hk
  rw [cf_neg,cf_neg,h k hk]

private def phi (z x:A) : A := x+disc z x*(-2*(1+x)+z*(1+x)^2)+4*z*t z*x^2

private theorem torsion_guard (z x:A) : tors z x=1-x+z*phi z x := by
  simp only [tors,phi,disc,t]
  grind only

/-- The regular exceptional torsion point in the x-coordinate over ordinary z. -/
theorem ordinary_exceptional_root :
    ∃ x:A,x.cf 0=1 ∧ tors X x=0 ∧ ∀ y:A,tors X y=0 → y=x := by
  let f (x:A) := 1+X*phi X x
  have h (n:Nat) (a b:A) (e:Agree n a b) : Agree (n+1) (f a) (f b) := by
    unfold f phi disc
    apply agree_add (agree_refl _ _)
    apply agree_step_of_mulX
    repeat' first | exact e | exact agree_refl _ _ | apply agree_add | apply agree_sub |
      apply agree_mul | apply agree_pow | apply agree_neg
  obtain ⟨x,hx,hu⟩ := fixed_point f h
  refine ⟨x,?_,?_,?_⟩
  · conv => lhs; rw [hx]
    dsimp only [f]
    rw [cf_add,c1,Xmul0,Semiring.add_zero]
  · rw [torsion_guard]
    dsimp only [f] at hx
    grind only
  · intro y hy
    rw [torsion_guard] at hy
    apply hu
    dsimp only [f]
    grind only

private theorem inverse_lead (a b:A) (h:a*b=1) : a.cf 0*b.cf 0=1 := by
  have e := congrArg (fun p:A=>p.cf 0) h
  dsimp only at e
  rwa [cf_mul0,c1] at e

/-- Given the regular exceptional point, the exact normalized value j_e=t²J_e/4
exists and has constant term −1/4. It is a root of the same coordinate cubic. -/
theorem exceptional_value_exists (z x:A) (hz0:z.cf 0=0) (hz:z≠0) (hx0:x.cf 0=1)
    (ht:tors z x=0) :
    ∃ j:A, j.cf 0= -(1/4:Rat) ∧ jNum z x=jDen z x*j ∧ jDen z x≠0 ∧ imageCubic z j=0 := by
  let T:=t z
  let s:=T-z*x
  have T0 : T.cf 0=1 := by dsimp [T,t]; rw [cf_sub,c1,hz0]; grind only
  have s0 : s.cf 0=1 := by dsimp only [s]; rw [cf_sub,cf_mul0,hz0,T0]; grind only
  obtain ⟨si,hsi⟩ := inv_of_cf s (by rw [s0]; exact rat_one_ne)
  obtain ⟨xi,hxi⟩ := inv_of_cf x (by rw [hx0]; exact rat_one_ne)
  have si0 : si.cf 0=1 := by have e := inverse_lead s si hsi; rw [s0] at e; grind only
  have xi0 : xi.cf 0=1 := by have e := inverse_lead x xi hxi; rw [hx0] at e; grind only
  let D:A:= -4*T*x^2*si^2
  have dEq : disc z x=z^2*D := by
    change disc z x*s^2+4*z^2*T*x^2=0 at ht
    dsimp only [D]
    grind only
  let U:=x-z*D
  have uEq : x-1=z*U := by
    dsimp only [U]
    unfold disc t at dEq
    grind only
  have D0 : D.cf 0= -4 := by
    dsimp only [D]
    rw [cf_mul0,cf_mul0,cf_mul0,cf_neg,c4,T0,cf_pow0,hx0,cf_pow0,si0]
    grind only
  have U0 : U.cf 0=1 := by
    dsimp only [U]
    rw [cf_sub,cf_mul0,hx0,hz0]
    grind only
  obtain ⟨Di,hDi⟩ := inv_of_cf D (by rw [D0]; grind only)
  obtain ⟨Ui,hUi⟩ := inv_of_cf U (by rw [U0]; exact rat_one_ne)
  have Di0 : Di.cf 0= -(1/4:Rat) := by
    have e := inverse_lead D Di hDi
    rw [D0] at e
    grind
  have Ui0 : Ui.cf 0=1 := by have e := inverse_lead U Ui hUi; rw [U0] at e; grind only
  let j := z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T+
    T*Di+Ui^2-(z^2-3*z+1)*Ui-T*(z^2-z+1)*xi+T^2*xi^2
  have j0 : j.cf 0= -(1/4:Rat) := by
    dsimp only [j]
    have c3 : (3:A).cf 0=(3:Rat) := rfl
    simp only [cf_add,cf_sub,cf_mul0,cf_pow0,c1,c3,T0,hz0,hx0,Di0,Ui0,xi0]
    grind only
  have hj : jNum z x=jDen z x*j := by
    unfold jNum jDen
    rw [uEq,dEq]
    change _=_
    dsimp only [j]
    clear hz0 hx0 T0 s0 si0 xi0 hsi ht D0 U0 Di0 Ui0 j0
    grind only
  have hn : jDen z x≠0 := by
    unfold jDen
    rw [uEq,dEq]
    have hx := ne_from x (by rw [hx0]; exact rat_one_ne)
    have hD := ne_from D (by rw [D0]; grind only)
    have hU := ne_from U (by rw [U0]; exact rat_one_ne)
    rw [Semiring.pow_succ x,Semiring.pow_one x,Semiring.pow_succ (z*U),Semiring.pow_one (z*U),
      Semiring.pow_succ z,Semiring.pow_one z]
    have hzu := mul_ne series_cancel hz hU
    exact mul_ne series_cancel (mul_ne series_cancel (mul_ne series_cancel hx hx)
      (mul_ne series_cancel hzu hzu)) (mul_ne series_cancel (mul_ne series_cancel hz hz) hD)
  exact ⟨j,j0,hj,hn,image_is_cubic_root series_cancel z x j hn hj (Or.inr ht)⟩

#print axioms ordinary_exceptional_root
#print axioms exceptional_value_exists
end A202062.ExceptionalImage
