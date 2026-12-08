import CountingPoleAtZero
import CountingBoundaryAtOne
import MovingPoleDivision

open Lean Grind
namespace A202062.Counting
open A202062.GenericSeries A202062.FormalKernel A202062.PolynomialDivision
local notation "S" => Series Rat
local notation "P" => List Rat

private def padd : P→P→P
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::padd p q

private theorem padd_eval (x:S) (p q:P) :
    horner const x (padd p q)=horner const x p+horner const x q := by
  induction p generalizing q with
  | nil => simp only [padd,horner]; grind only
  | cons a p ih =>
    cases q with
    | nil => simp only [padd,horner]; grind only
    | cons b q => simp only [padd,horner,const_add,ih]; grind only

private def mono (n:Nat) : P := List.replicate n 0 ++ [1]

private theorem mono_eval (x:S) (n:Nat) : horner const x (mono n)=x^n := by
  induction n with
  | zero => simp only [mono,List.replicate_zero,List.nil_append,horner,const_one,Semiring.pow_zero]; grind only
  | succ n ih =>
    change const (0:Rat)+x*horner const x (mono n)=x^(n+1)
    rw [const_zero,ih,Semiring.pow_succ]
    grind only

private def diagonalWeights : List Label→P
  | [] => []
  | q::l => padd (mono (q.1+q.2.1)) (diagonalWeights l)

private theorem diagonalWeights_eval (x:S) (l:List Label) :
    horner const x (diagonalWeights l)=evalF l x x := by
  induction l with
  | nil => rfl
  | cons q l ih =>
    change horner const x (padd (mono (q.1+q.2.1)) (diagonalWeights l)) =
      wt x x q+evalF l x x
    rw [padd_eval,mono_eval,ih,Semiring.pow_add]
    rfl

/-- The exact finite rational polynomial coefficient of x-diagonal counts,
at each length separately; the empty word is not included in B. -/
def boundaryPolynomial : Nat→P
  | 0 => []
  | k+1 => diagonalWeights (levels k)

theorem boundary_polynomial_evaluation (x:S) :
    GF x x=polynomialSeries boundaryPolynomial x := by
  unfold GF polynomialSeries
  congr 1
  funext n
  cases n with
  | zero => rfl
  | succ n =>
    have h : ((Int.ofNat (n+1))).toNat=n+1 := rfl
    change (match (Int.ofNat (n+1)).toNat with
      | 0=>0 | k+1=>evalF (levels k) x x) = horner const x (diagonalWeights (levels n))
    rw [h,diagonalWeights_eval]

private theorem lift_horner (a:Rat) (p:P) :
    horner const (const a) p=const (horner id a p) := by
  induction p with
  | nil => rfl
  | cons b p ih =>
    simp only [horner,id_eq,ih,const_add,const_mul]

private theorem synthetic_series_identity (a:Rat) (x:S) (p:P) :
    horner const x p =
      const (horner id a p)+(x-const a)*horner const x (synthetic a p) := by
  induction p with
  | nil => simp only [horner,synthetic,const_zero]; grind only
  | cons b p ih =>
    cases p with
    | nil => simp only [horner,synthetic,id_eq,Semiring.mul_zero,Semiring.add_zero]
    | cons c p =>
      rw [synthetic]
      change const b+x*horner const x (c::p) =
        const (b+a*horner id a (c::p))+(x-const a)*
          (const (horner id a (c::p))+x*horner const x (synthetic a (c::p)))
      rw [const_add,const_mul]
      grind only

private theorem synthetic_twice (a:Rat) (x:S) (p:P) :
    horner const x p = const (horner id a p)+(x-const a)*const (horner id a (synthetic a p))+
      (x-const a)^2*horner const x (synthetic a (synthetic a p)) := by
  rw [synthetic_series_identity a x p,synthetic_series_identity a x (synthetic a p)]
  grind only

private theorem diag_const' (f:Nat→Rat) : diagonal (fun n=>const (f n)) = (⟨f⟩:S) := by
  apply ext; intro n
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [diagonalS, show (const (f 0)).cf (n+1)=0 by simp [const]]
    have h := ih (fun i=>f (i+1))
    change (diagonal (fun i=>const (f (i+1)))).cf n = f (n+1) at h
    rw [h,Semiring.add_comm,Semiring.add_zero]

/-- Taylor coefficient families in a rational catalytic center a. -/
def boundaryConstant (a:Rat) : S := ⟨fun n=>horner id a (boundaryPolynomial n)⟩
def boundaryFirst (a:Rat) : S := ⟨fun n=>horner id a (synthetic a (boundaryPolynomial n))⟩
def boundaryRemainder (a:Rat) (n:Nat) : P := synthetic a (synthetic a (boundaryPolynomial n))

theorem boundary_taylor (a:Rat) (x:S) :
    GF x x=boundaryConstant a+(x-const a)*boundaryFirst a+
      (x-const a)^2*polynomialSeries (boundaryRemainder a) x := by
  rw [boundary_polynomial_evaluation]
  unfold polynomialSeries
  have h : (fun n=>horner const x (boundaryPolynomial n)) =
      (fun n=>const (horner id a (boundaryPolynomial n))+
               (x-const a)*const (horner id a (synthetic a (boundaryPolynomial n)))+
               (x-const a)^2*horner const x (boundaryRemainder a n)) :=
    funext (fun n=>synthetic_twice a x (boundaryPolynomial n))
  rw [h,diagonal_add,diagonal_add,diagonal_mul,diagonal_mul,diag_const',diag_const']
  rfl

private theorem local_const (p:P) (a:Rat) :
    (horner const (const a+(X:S)) p).cf 0=horner id a p := by
  rw [horner_cf_zero,cf_add,cf_const0,cf_X0,Semiring.add_zero]

private theorem local_first (p:P) (a:Rat) :
    (horner const (const a+(X:S)) p).cf 1=horner id a (synthetic a p) := by
  rw [synthetic_twice a (const a+X) p]
  have h : const a+(X:S)-const a=X := by grind only
  rw [h,cf_add,cf_add,XmulS, cf_const0]
  have h0 : (const (horner id a p)).cf 1=0 := by simp [const]
  have h1 : ((X:S)^2*horner const (const a+X) (synthetic a (synthetic a p))).cf 1=0 := by
    rw [Semiring.pow_succ,Semiring.pow_one,Semiring.mul_assoc,XmulS,Xmul0]
  rw [h0,h1]
  grind only

private theorem zero_jet (j:Nat) :
    match j with
    | 0 => boundaryConstant 0=diagonalCatalytic 0
    | 1 => boundaryFirst 0=diagonalCatalytic 1
    | _+2 => True := by
  cases j with
  | zero =>
    apply ext; intro n
    cases n with
    | zero => rfl
    | succ n =>
      have h := (local_const (boundaryPolynomial (n+1)) 0).symm
      rw [const_zero,show (0:S)+X=X by grind only] at h
      simpa only [boundaryPolynomial,diagonalWeights_eval] using h
  | succ j =>
    cases j with
    | zero =>
      apply ext; intro n
      cases n with
      | zero => rfl
      | succ n =>
        have h := (local_first (boundaryPolynomial (n+1)) 0).symm
        rw [const_zero,show (0:S)+X=X by grind only] at h
        simpa only [boundaryPolynomial,diagonalWeights_eval] using h
    | succ j => trivial

private theorem horner_ones (l:List Label) :
    evalF l (1:S) 1=(const (l.length:Rat):S) := by
  have h (n:Nat) : (1:S)^n=1 := by
    induction n with | zero => rfl | succ n ih => rw [Semiring.pow_succ,ih,Semiring.mul_one]
  induction l with
  | nil => rfl
  | cons q l ih =>
    change wt (1:S) 1 q+evalF l 1 1=_
    have hw : wt (1:S) 1 q=1 := by unfold wt; rw [h,h,Semiring.mul_one]
    rw [hw,ih,←const_one,←const_add]
    congr 1
    simp only [List.length_cons]
    grind

private theorem boundary_constant_one : boundaryConstant 1=boundaryAtOne := by
  apply ext; intro n
  cases n with
  | zero => rfl
  | succ n =>
    have h := lift_horner 1 (boundaryPolynomial (n+1))
    rw [const_one,boundaryPolynomial,diagonalWeights_eval,horner_ones] at h
    have e := congrArg (fun p:S=>p.cf 0) h.symm
    simpa only [cf_const0] using e

private theorem boundary_first_one : boundaryFirst 1=boundaryFirstAtOne := by
  apply ext; intro n
  cases n with
  | zero => rfl
  | succ n =>
    have h := (local_first (boundaryPolynomial (n+1)) 1).symm
    rw [const_one,boundaryPolynomial,diagonalWeights_eval] at h
    exact h

/-- Both concrete Taylor forms, using the true word-counting B, with remainders
having rational polynomial coefficients in x at every degree in z. -/
theorem concrete_boundary_jets (x:S) :
    GF x x=x*diagonalCatalytic 1+x^2*polynomialSeries (boundaryRemainder 0) x ∧
    GF x x=boundaryAtOne+(x-1)*boundaryFirstAtOne+
      (x-1)^2*polynomialSeries (boundaryRemainder 1) x := by
  constructor
  · rw [boundary_taylor 0 x]
    have h0 : boundaryConstant 0=diagonalCatalytic 0 := zero_jet 0
    have h1 : boundaryFirst 0=diagonalCatalytic 1 := zero_jet 1
    rw [h0,h1,diagonal_boundary_at_zero,const_zero]
    grind only
  · rw [boundary_taylor 1 x,boundary_constant_one,boundary_first_one,const_one]

#print axioms boundary_polynomial_evaluation
#print axioms concrete_boundary_jets
end A202062.Counting
