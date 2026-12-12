import LengthSquare
import NormalizedInvariant

/-! Actual two-scale near-critical normalization of the A202062 counting square. -/
open Lean Grind
namespace A202062.NearCritical
open A202062.GenericSeries A202062.FormalKernel
open A202062.Counting A202062.CrossInvariant A202062.PoleReduction
open A202062.PolynomialDivision A202062.NormalizedInvariant A202062.LengthSquare

abbrev A := Series Rat
def r : A := X
def z : A := r^2
def T : A := 1-z

def RW0 (x:A) : A := polynomialSeries (stretch (boundaryRemainder 0)) x
def RW1 (x:A) : A := polynomialSeries (stretch (boundaryRemainder 1)) x
def RD (x:A) : A := reducedD z x (RW0 x)
def RH (x:A) : A :=
  reducedH z x (even boundaryAtOne) (even boundaryFirstAtOne) (RW1 x)
def N (x:A) : A := RD x*RH x
def C : A := even (norm 0)

private theorem even_num (n:Nat) : even (OfNat.ofNat n:A)=OfNat.ofNat n := by
  change even (const (OfNat.ofNat n:Rat))=const (OfNat.ofNat n:Rat)
  rw [even_const]


private theorem even_two : even (2:A)=2 := even_num 2
private theorem even_one : even (1:A)=1 := even_num 1
private theorem even_three : even (3:A)=3 := even_num 3
private theorem even_four : even (4:A)=4 := even_num 4
private theorem even_six : even (6:A)=6 := even_num 6

private theorem even_RD (x:A) : even (rD x)=RD (even x) := by
  simp only [rD,RD,RW0,reducedD,z,r,even_add,even_sub,even_mul,even_pow,even_X,polynomialSeries_even,even_one]

private theorem even_RH (x:A) : even (rH x)=RH (even x) := by
  simp only [rH,RH,RW1,reducedH,z,r,even_add,even_sub,even_mul,even_pow,even_X,
    polynomialSeries_even,even_one,even_two,even_three,even_four,even_six]

private theorem even_norm (x:A) : even (norm x)=N (even x) := by
  simp only [norm,N,even_mul,even_RD,even_RH]

private theorem RD_family : Family RD := by
  unfold RD reducedD RW0
  repeat' first | apply Family.polynomial | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

private theorem RH_family : Family RH := by
  unfold RH reducedH RW1
  repeat' first | apply Family.polynomial | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

/-- Polynomial series that agree on every rational constant agree on every
formal catalytic argument. This is the transfer from even arguments to 1+rh. -/
theorem family_constant_test (f:A→A) (a:A) (hf:Family f)
    (h:∀ q:Rat, f (const q)=a) : ∀ x:A, f x=a := by
  obtain ⟨p,hp⟩ := hf
  have he := rational_polynomial_diagonal_constancy p (fun y=>const y) (fun _=>const 1)
    (fun _=>rfl) (fun _=>rfl) (by intro y _ _; change polynomialSeries p (const y)=polynomialSeries p (const 1); rw [←hp (const y),←hp (const 1),h y,h 1])
  intro x
  have hf' : polynomialSeries p x = polynomialSeries p (const 1) := by
    unfold polynomialSeries
    congr 1
    funext n
    exact (he n x).trans (he n (const 1)).symm
  rw [hp x,hf',←hp (const 1),h]

theorem N_constant (x:A) : N x=C := by
  apply family_constant_test N C (Family.mul RD_family RH_family)
  intro q
  have h := congrArg even (norm_constant (const q))
  rw [even_norm,even_const] at h
  exact h

def localX (h:A) : A := 1+r*h
def delta (h:A) : A := -h+r+r^2*h
def localM (h:A) : A := (localX h)^2*delta h
def denominator (h:A) : A := T^2*localM h*h^2

/-- Numerator of (J−b)/r over the regular denominator. -/
def jHatNum (h:A) : A :=
  T*h^4*RH (localX h)-4*(localM h)^2*RD (localX h)

/-- Numerator of (J−b−2aD)/r over the regular denominator. -/
def qHatNum (h:A) : A :=
  T*h^4*RH (localX h)+4*(localM h)^2*RD (localX h)

theorem localM_factor (h:A) : mDen z (localX h)=r*localM h := by
  simp only [mDen,disc,t,localX,localM,delta,z]
  grind only

theorem sq1_factor (h:A) : sq1 (localX h)=r^2*h^2 := by unfold sq1 localX; grind only

theorem actual_clearedJ_scaling (h:A) :
    T*(sq1 (localX h))^2*RH (localX h)-
        4*z*(mDen z (localX h))^2*RD (localX h) = r^4*jHatNum h := by
  rw [localM_factor,sq1_factor]
  unfold jHatNum z
  grind only

theorem actual_clearedQ_scaling (h:A) :
    T*(sq1 (localX h))^2*RH (localX h)+
        4*z*(mDen z (localX h))^2*RD (localX h) = r^4*qHatNum h := by
  rw [localM_factor,sq1_factor]
  unfold qHatNum z
  grind only

theorem actual_denominator_scaling (h:A) :
    T^2*mDen z (localX h)*sq1 (localX h)=r^3*denominator h := by
  rw [localM_factor,sq1_factor]
  unfold denominator
  grind only

/-- The actual, rescaled counting square identity, free of negative powers. -/
theorem near_square_num (h:A) :
    (qHatNum h)^2=(jHatNum h)^2+16*T*h^4*(localM h)^2*C := by
  have e := N_constant (localX h)
  unfold N at e
  unfold qHatNum jHatNum
  grind only

private theorem cf_10 : (1:A).cf 0=(1:Rat) := rfl
private theorem cf_20 : (2:A).cf 0=(2:Rat) := rfl
private theorem cf_30 : (3:A).cf 0=(3:Rat) := rfl
private theorem cf_40 : (4:A).cf 0=(4:Rat) := rfl
private theorem cf_60 : (6:A).cf 0=(6:Rat) := rfl

private theorem z0 : z.cf 0=0 := by unfold z r; rw [Semiring.pow_succ,Semiring.pow_one,cf_mul0,cf_X0]; grind
private theorem t0 : T.cf 0=1 := by unfold T; rw [cf_sub,z0]; change (1:Rat)-0=1; grind
private theorem x0 (h:A) : (localX h).cf 0=1 := by unfold localX r; rw [cf_add,Xmul0,cf_10]; grind
private theorem m0 (h:A) : (localM h).cf 0= -h.cf 0 := by
  simp only [localM,cf_mul0,cf_pow0,x0,delta,cf_add,cf_neg,r,cf_X0]
  grind only

private theorem RD0 (x:A) : (RD x).cf 0= -1 := by
  simp only [RD,reducedD,cf_mul0,cf_sub,cf_add,z0,cf_10]
  grind only
private theorem RH0 (x:A) : (RH x).cf 0=4 := by
  simp only [RH,reducedH,cf_mul0,cf_pow0,cf_sub,cf_add,cf_10,cf_20,cf_30,cf_40,cf_60,z0]
  grind only

theorem denominator_lead (h:A) : (denominator h).cf 0= -(h.cf 0)^3 := by
  simp only [denominator,cf_mul0,cf_pow0,t0,m0]
  grind only

theorem jHatNum_lead (h:A) : (jHatNum h).cf 0=4*(h.cf 0)^4+4*(h.cf 0)^2 := by
  simp only [jHatNum,cf_mul0,cf_pow0,cf_sub,t0,RH0,RD0,m0,cf_40]
  grind only

theorem qHatNum_lead (h:A) : (qHatNum h).cf 0=4*(h.cf 0)^4-4*(h.cf 0)^2 := by
  simp only [qHatNum,cf_mul0,cf_pow0,cf_add,t0,RH0,RD0,m0,cf_40]
  grind only

theorem rescaled_scalar_lead : C.cf 0= -4 := norm_constant_cf0 0


def scaledB : A := regularValueScaled z (even boundaryAtOne)
def clearedJr (x:A) : A := T*(sq1 x)^2*RH x-4*z*(mDen z x)^2*RD x
def explicitJr (x:A) : A := 4*jNum z x-scaledB*t z*sq1 x*mDen z x

private theorem clearedJr_family : Family clearedJr := by
  unfold clearedJr sq1 mDen disc t
  repeat' first | apply RH_family | apply RD_family | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

private theorem explicitJr_family : Family explicitJr := by
  unfold explicitJr jNum jDen sq1 mDen disc t
  repeat' first | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

private theorem clearedJr_const (y:Rat) : clearedJr (const y)=explicitJr (const y) := by
  have he := congrArg even (clearedJ_actual (const y))
  change even (t X*(sq1 (const y))^2*rH (const y)-4*X*(mDen X (const y))^2*rD (const y)) =
    even (4*jNum X (const y) - regularValueScaled X boundaryAtOne*t X*sq1 (const y)*mDen X (const y)) at he
  simp only [regularValueScaled,jNum,jDen,mDen,disc,sq1,t,even_add,even_sub,even_mul,even_pow,even_X,
    even_const,even_one,even_three,even_four,even_RD,even_RH] at he
  simpa only [clearedJr,explicitJr,scaledB,regularValueScaled,T,z,r,jNum,jDen,mDen,disc,sq1,t] using he

theorem clearedJr_explicit (x:A) : clearedJr x=explicitJr x := by
  have h := family_constant_test (fun x=>clearedJr x-explicitJr x) 0
    (Family.sub clearedJr_family explicitJr_family) (by
      intro a
      dsimp only
      rw [clearedJr_const]
      grind only) x
  grind only

/-- The normalized near-critical numerator is tied to the exact rational J formula. -/
theorem near_J_is_actual (h:A) : r^4*jHatNum h=explicitJr (localX h) := by
  rw [←clearedJr_explicit]
  exact (actual_clearedJ_scaling h).symm

#print axioms near_J_is_actual
#print axioms near_square_num
#print axioms jHatNum_lead
#print axioms qHatNum_lead
end A202062.NearCritical
