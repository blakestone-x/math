import PolynomialFamily

/-! The coefficientwise square-root rescaling z ↦ r², including its compatibility
with polynomial-series evaluation at arbitrary formal catalytic arguments. -/
open Lean Grind
namespace A202062.LengthSquare
open A202062.GenericSeries A202062.FormalKernel A202062.PolynomialDivision
section Rings
variable {R:Type} [CommRing R]
local notation "F" => Series R

def evenCoeff (a:F) : Nat→R
  | 0 => a.cf 0
  | 1 => 0
  | n+2 => evenCoeff (tail a) n

def even (a:F) : F := ⟨evenCoeff a⟩

@[simp] theorem even0 (a:F) : (even a).cf 0=a.cf 0 := rfl
@[simp] theorem even1 (a:F) : (even a).cf 1=0 := rfl
@[simp] theorem even2 (a:F) (n:Nat) : (even a).cf (n+2)=(even (tail a)).cf n := rfl

private theorem const_succ (a:R) (n:Nat) : (const a).cf (n+1)=0 := by simp [const]
private theorem zero_cf (n:Nat) : (0:F).cf n=0 := by
  change (const (0:R)).cf n=0
  simp [const]

theorem even_const (a:R) : even (const a)=const a := by
  apply ext; intro n
  induction n using Nat.strongRecOn generalizing a with
  | ind n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rw [even1,const_succ]
      | succ n =>
        rw [even2,const_succ]
        have h : tail (const a) = const (0:R) := by
          apply ext; intro i; change (const a).cf (i+1)=(const (0:R)).cf i
          rw [const_succ]; simp [const]
        rw [h,ih n (by omega)]
        simp [const]

private theorem tail_add (a b:F) : tail (a+b)=tail a+tail b := rfl
private theorem tail_neg (a:F) : tail (-a)= -tail a := rfl

theorem even_add (a b:F) : even (a+b)=even a+even b := by
  apply ext; intro n
  induction n using Nat.strongRecOn generalizing a b with
  | ind n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rw [cf_add,even1,even1,even1,Semiring.add_zero]
      | succ n =>
        rw [cf_add,even2,even2,even2,tail_add]
        exact ih n (by omega) _ _

theorem even_neg (a:F) : even (-a) = -even a := by
  have h := even_add (-a) a
  rw [Ring.neg_add_cancel,←(const_zero (R:=R)),even_const,const_zero] at h
  grind only

theorem even_sub (a b:F) : even (a-b)=even a-even b := by
  simp only [Ring.sub_eq_add_neg,even_add,even_neg]

theorem even_tail (a:F) : tail (even a)=X*even (tail a) := by
  apply ext; intro n
  cases n with
  | zero => exact (Xmul0 _).symm
  | succ n =>
    change (even a).cf (n+2) = _
    rw [even2,XmulS]

private theorem const_mul_cf (a:R) (b:F) (n:Nat) : (const a*b).cf n=a*b.cf n :=
  conv_const a b n

private theorem tail_const_mul (a:R) (b:F) : tail (const a*b)=const a*tail b := by
  apply ext; intro n
  change (const a*b).cf (n+1)=(const a*tail b).cf n
  rw [const_mul_cf,const_mul_cf]
  rfl

theorem even_scale (a:R) (b:F) : even (const a*b)=const a*even b := by
  apply ext; intro n
  induction n using Nat.strongRecOn generalizing b with
  | ind n ih =>
    rw [const_mul_cf]
    cases n with
    | zero => exact const_mul_cf a b 0
    | succ n =>
      cases n with
      | zero => rw [even1,even1,Semiring.mul_zero]
      | succ n =>
        rw [even2,even2,tail_const_mul]
        rw [ih n (by omega) _,const_mul_cf]

private theorem tail_mul (a b:F) : tail (a*b)=const (a.cf 0)*tail b+tail a*b := by
  apply ext; intro n
  change conv a b (n+1)=_
  simp only [cS,cf_add,const_mul_cf]
  rfl

theorem even_mul (a b:F) : even (a*b)=even a*even b := by
  apply ext; intro n
  induction n using Nat.strongRecOn generalizing a b with
  | ind n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      cases n with
      | zero =>
        change (0:R)=conv (even a) (even b) 1
        rw [cS,c0,even0,even1]
        change (0:R)=a.cf 0*0+(even a).cf 1*b.cf 0
        rw [even1,Semiring.mul_zero,Semiring.zero_mul,Semiring.add_zero]
      | succ n =>
        rw [even2,tail_mul,even_add,even_scale,cf_add,const_mul_cf,ih n (by omega) (tail a) b]
        change _=conv (even a) (even b) (n+2)
        rw [cS,even0,even2,even_tail]
        change _=a.cf 0*(even (tail b)).cf n+((X*even (tail a))*even b).cf (n+1)
        rw [Semiring.mul_assoc,XmulS]

theorem even_X : even (X:F)=(X:F)^2 := by
  have h : tail (X:F)=1 := by
    apply ext; intro n
    change (X:F).cf (n+1)=(const (1:R)).cf n
    cases n <;> rfl
  have h' : even (tail (X:F))=1 := by rw [h,←const_one,even_const,const_one]
  apply ext; intro n
  rw [show (X:F)^2=X*X by rw [Semiring.pow_succ,Semiring.pow_one]]
  cases n with
  | zero => rw [even0,cf_X0,Xmul0]
  | succ n =>
    rw [XmulS]
    cases n with
    | zero => rw [even1,cf_X0]
    | succ n =>
      rw [even2,h']
      exact (congrArg (fun p:F=>p.cf n) h).symm

theorem even_pow (a:F) (n:Nat) : even (a^n)=(even a)^n := by
  induction n with
  | zero => rw [Semiring.pow_zero,Semiring.pow_zero,←const_one,even_const]
  | succ n ih => rw [Semiring.pow_succ,Semiring.pow_succ,even_mul,ih]

end Rings

section Counting
open A202062.PolynomialDivision
local notation "F" => Series Rat

def dilate (f:Nat→F) : Nat→F
  | 0 => even (f 0)
  | 1 => 0
  | n+2 => dilate (fun i=>f (i+1)) n

private theorem diag_peel (f:Nat→F) :
    diagonal f=f 0+X*diagonal (fun i=>f (i+1)) := by
  apply ext; intro n
  cases n with
  | zero => rw [diagonal0,cf_add,Xmul0,Semiring.add_zero]
  | succ n => rw [diagonalS,cf_add,XmulS]

private theorem diag_dilate_peel (f:Nat→F) :
    diagonal (dilate f)=even (f 0)+X*(X*diagonal (dilate (fun i=>f (i+1)))) := by
  rw [diag_peel (dilate f),diag_peel (fun i=>dilate f (i+1))]
  change even (f 0)+X*(0+X*diagonal (dilate (fun i=>f (i+1))))=_
  grind only

theorem even_diagonal (f:Nat→F) : even (diagonal f)=diagonal (dilate f) := by
  apply ext; intro n
  induction n using Nat.strongRecOn generalizing f with
  | ind n ih =>
    rw [diag_peel f,even_add,even_mul,even_X,diag_dilate_peel,cf_add,cf_add]
    rw [show (X:F)^2*even (diagonal fun i=>f (i+1))=X*(X*even (diagonal (fun i=>f (i+1)))) by
      rw [Semiring.pow_succ,Semiring.pow_one,Semiring.mul_assoc]]
    cases n with
    | zero => rw [Xmul0,Xmul0]
    | succ n =>
      rw [XmulS,XmulS]
      cases n with
      | zero => rw [Xmul0,Xmul0]
      | succ n => rw [XmulS,XmulS,ih n (by omega)]

def stretch (p:Nat→P) : Nat→P
  | 0 => p 0
  | 1 => []
  | n+2 => stretch (fun i=>p (i+1)) n

private theorem horner_even (x:F) (p:P) : even (horner const x p)=horner const (even x) p := by
  induction p with
  | nil => change even (const (0:Rat))=const 0; rw [even_const]
  | cons a p ih => simp only [horner,even_add,even_const,even_mul,ih]

theorem polynomialSeries_even (p:Nat→P) (x:F) :
    even (polynomialSeries p x)=polynomialSeries (stretch p) (even x) := by
  unfold polynomialSeries
  rw [even_diagonal]
  congr 1
  funext n
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    cases n with
    | zero => exact horner_even x _
    | succ n =>
      cases n with
      | zero => rfl
      | succ n => exact ih n (by omega) _

end Counting
#print axioms polynomialSeries_even
end A202062.LengthSquare
