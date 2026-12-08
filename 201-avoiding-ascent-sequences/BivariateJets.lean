import BivariateCert
import PolynomialDerivation

/-! Exact x-derivatives of bivariate polynomial certificates and their
compatibility with the formal catalytic jets. -/
open Lean Grind
namespace A202062.Bivariate
open A202062.GenericSeries A202062.PolynomialJets
open A202062.PolynomialDivision A202062.FamilyHensel
local notation "E" => A202062.Bivariate.Expr
local notation "A" => Series Rat

private def powerDerivative (f df:E) : Nat→E
  | 0 => 0
  | n+1 => powerDerivative f df n*f+f^n*df

def Expr.partialX : E→E
  | .con _ => 0
  | .z => 0
  | .x => 1
  | .add a b => a.partialX+b.partialX
  | .sub a b => a.partialX-b.partialX
  | .mul a b => a.partialX*b+a*b.partialX
  | .pow a n => powerDerivative a a.partialX n

attribute [local instance] Ring.intCast
private theorem evZ (a x:A) : (0:E).eval a x=0 := Ring.intCast_ofNat 0
private theorem evO (a x:A) : (1:E).eval a x=1 := Ring.intCast_ofNat 1
private theorem evPow (a x:A) (f:E) (n:Nat) : (f^n).eval a x=(f.eval a x)^n := rfl

private theorem power_jet (f d:E) (z h:A) (j:Jet (fun x=>f.eval z x) h (f.eval z h) (d.eval z h))
    (n:Nat) : Jet (fun x=>(f^n).eval z x) h ((f^n).eval z h) ((powerDerivative f d n).eval z h) := by
  induction n with
  | zero =>
    have e : (fun x:A=>(f^0).eval z x)=(fun _=>1) := by
      funext x
      rw [evPow,Semiring.pow_zero]
    rw [e,evPow,Semiring.pow_zero]
    change Jet (fun _=>1) h 1 ((0:E).eval z h)
    rw [evZ]
    exact Jet.scalar 1 h
  | succ n ih =>
    have j' := Jet.mul ih j
    have e : (fun x:A=>(f^n).eval z x*f.eval z x)=(fun x=>(f^(n+1)).eval z x) := by
      funext x; rw [evPow,evPow,Semiring.pow_succ]
    rw [e] at j'
    have h' : (f^n).eval z h*f.eval z h=(f^(n+1)).eval z h := congrFun e h
    rw [h'] at j'
    exact j'

theorem Expr.jet (f:E) (z h:A) :
    Jet (fun x=>f.eval z x) h (f.eval z h) (f.partialX.eval z h) := by
  induction f with
  | con a =>
    change Jet (fun _=>(↑a:A)) h (↑a) ((0:E).eval z h)
    rw [evZ]
    exact Jet.scalar _ h
  | z =>
    change Jet (fun _=>z) h z ((0:E).eval z h)
    rw [evZ]
    exact Jet.scalar z h
  | x =>
    change Jet (fun x=>x) h h ((1:E).eval z h)
    rw [evO]
    exact Jet.var h
  | add a b ih jh => exact Jet.add ih jh
  | sub a b ih jh => exact Jet.sub ih jh
  | mul a b ih jh => exact Jet.mul ih jh
  | pow a n ih => exact power_jet a a.partialX z h ih n

/-- Exact chain rule for shifting and scaling the catalytic argument. -/
theorem affine_jet {f:A→A} {a b h v d:A} (j:Jet f (a+b*h) v d) :
    Jet (fun x=>f (a+b*x)) h v (b*d) := by
  obtain ⟨g,hg,e⟩ := j
  refine ⟨fun x=>b^2*g (a+b*x),Family.mul (Family.scalar _) (FamilyHensel.Family.affine hg a b),?_⟩
  intro x
  dsimp only
  rw [e (a+b*x)]
  grind only

#print axioms Expr.jet
#print axioms affine_jet
end A202062.Bivariate
