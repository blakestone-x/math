import NearCritical
import PolynomialDerivation

/-! Algebraic selection of the two actual small critical values of the counting boundary. -/
open Lean Grind
namespace A202062.NearCritical
open A202062.GenericSeries A202062.PolynomialDivision A202062.PolynomialJets
open A202062.FamilyHensel A202062.NormalizedInvariant

private theorem rdFam : Family RD := by
  unfold RD A202062.PoleReduction.reducedD RW0
  repeat' first | apply Family.polynomial | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

private theorem rhFam : Family RH := by
  unfold RH A202062.PoleReduction.reducedH RW1
  repeat' first | apply Family.polynomial | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

private theorem localRDFam : Family (fun h=>RD (localX h)) :=
  FamilyHensel.Family.affine rdFam 1 r

private theorem localRHFam : Family (fun h=>RH (localX h)) :=
  FamilyHensel.Family.affine rhFam 1 r

theorem jHatFam : Family jHatNum := by
  unfold jHatNum localM delta
  repeat' first | exact localRDFam | exact localRHFam | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg
  all_goals unfold localX
  all_goals repeat' first | apply Family.catalytic | apply Family.scalar | apply Family.add | apply Family.mul

theorem qHatFam : Family qHatNum := by
  unfold qHatNum localM delta
  repeat' first | exact localRDFam | exact localRHFam | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg
  all_goals unfold localX
  all_goals repeat' first | apply Family.catalytic | apply Family.scalar | apply Family.add | apply Family.mul

theorem denFam : Family denominator := by
  unfold denominator localM delta localX
  repeat' first | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

noncomputable def jPrime := derivative jHatNum jHatFam
noncomputable def qPrime := derivative qHatNum qHatFam
noncomputable def denPrime := derivative denominator denFam

private theorem jJet (h:A) : Jet jHatNum h (jHatNum h) (jPrime h) := derivative_jet _ _ h
private theorem qJet (h:A) : Jet qHatNum h (qHatNum h) (qPrime h) := derivative_jet _ _ h
private theorem denJet (h:A) : Jet denominator h (denominator h) (denPrime h) := derivative_jet _ _ h

noncomputable def criticalNum (h:A) : A := jPrime h*denominator h-jHatNum h*denPrime h

theorem criticalFam : Family criticalNum :=
  Family.sub (Family.mul (derivative_family _ _) denFam) (Family.mul jHatFam (derivative_family _ _))

private theorem cf10 : (1:A).cf 0=(1:Rat) := rfl
private theorem cf20 : (2:A).cf 0=(2:Rat) := rfl
private theorem cf40 : (4:A).cf 0=(4:Rat) := rfl
private theorem cf160 : (16:A).cf 0=(16:Rat) := rfl
private theorem cf80 : (8:A).cf 0=(8:Rat) := rfl
private theorem cf30 : (3:A).cf 0=(3:Rat) := rfl
private theorem cf_zero (n:Nat) : (0:A).cf n=0 := by change (const (0:Rat)).cf n=0; simp [const]

private def leadJ (h:A) : A := 4*h^4+4*h^2
private def leadQ (h:A) : A := 4*h^4-4*h^2
private def leadDen (h:A) : A := 0-h^3

private theorem leadJFam : Family leadJ :=
  Family.add (Family.mul (Family.scalar 4) (Family.pow Family.catalytic 4))
    (Family.mul (Family.scalar 4) (Family.pow Family.catalytic 2))
private theorem leadQFam : Family leadQ :=
  Family.sub (Family.mul (Family.scalar 4) (Family.pow Family.catalytic 4))
    (Family.mul (Family.scalar 4) (Family.pow Family.catalytic 2))
private theorem leadDenFam : Family leadDen :=
  Family.sub (Family.scalar 0) (Family.pow Family.catalytic 3)

private theorem leadPower2 (h:A) : Jet (fun x=>x^2) h (h^2) (2*h) := by
  have j := Jet.square (Jet.var h)
  simpa only [Semiring.mul_one] using j

private theorem leadPower4 (h:A) : Jet (fun x=>x^4) h (h^4) (4*h^3) := by
  have j := Jet.square (leadPower2 h)
  rw [show (fun x:A=>(x^2)^2)=(fun x:A=>x^4) by funext x; grind only,
      show (h^2)^2=h^4 by grind only,show 2*h^2*(2*h)=4*h^3 by grind only] at j
  exact j

private theorem leadJJet (h:A) : Jet leadJ h (leadJ h) (16*h^3+8*h) := by
  have j4 := (Jet.scalar 4 h).mul (leadPower4 h)
  have j2 := (Jet.scalar 4 h).mul (leadPower2 h)
  have j := j4.add j2
  change Jet leadJ h (leadJ h) (0*h^4+4*(4*h^3)+(0*h^2+4*(2*h))) at j
  rw [show (0:A)*h^4+4*(4*h^3)+(0*h^2+4*(2*h))=16*h^3+8*h by grind only] at j
  exact j

private theorem leadQJet (h:A) : Jet leadQ h (leadQ h) (16*h^3-8*h) := by
  have j4 := (Jet.scalar 4 h).mul (leadPower4 h)
  have j2 := (Jet.scalar 4 h).mul (leadPower2 h)
  have j := j4.sub j2
  change Jet leadQ h (leadQ h) (0*h^4+4*(4*h^3)-(0*h^2+4*(2*h))) at j
  rw [show (0:A)*h^4+4*(4*h^3)-(0*h^2+4*(2*h))=16*h^3-8*h by grind only] at j
  exact j

private theorem leadDenJet (h:A) : Jet leadDen h (leadDen h) (0-3*h^2) := by
  have j3 := (leadPower2 h).mul (Jet.var h)
  rw [show (fun x:A=>x^2*x)=(fun x:A=>x^3) by funext x; grind only,
    show h^2*h=h^3 by grind only,show 2*h*h+h^2*1=3*h^2 by grind only] at j3
  exact (Jet.scalar 0 h).sub j3

private theorem jPrime0 (h:A) : (jPrime h).cf 0=16*(h.cf 0)^3+8*h.cf 0 := by
  have e := jet_residue jHatFam leadJFam (jJet h) (leadJJet h) (by
    intro x
    simp only [leadJ,jHatNum_lead,cf_add,cf_mul0,cf_pow0,cf40])
  simpa only [cf_add,cf_mul0,cf_pow0,cf160,cf80] using e

private theorem qPrime0 (h:A) : (qPrime h).cf 0=16*(h.cf 0)^3-8*h.cf 0 := by
  have e := jet_residue qHatFam leadQFam (qJet h) (leadQJet h) (by
    intro x
    simp only [leadQ,qHatNum_lead,cf_sub,cf_mul0,cf_pow0,cf40])
  simpa only [cf_sub,cf_mul0,cf_pow0,cf160,cf80] using e

private theorem denPrime0 (h:A) : (denPrime h).cf 0= -(3*(h.cf 0)^2) := by
  have e := jet_residue denFam leadDenFam (denJet h) (leadDenJet h) (by
    intro x
    simp only [leadDen,denominator_lead,cf_sub,cf_pow0,cf_zero]
    grind only)
  rw [cf_sub,cf_zero,cf_mul0,cf30,cf_pow0] at e
  grind only

private def critLead (h:A) : A := 4*h^4*(1-h^2)

theorem critical_lead (h:A) : (criticalNum h).cf 0=(critLead h).cf 0 := by
  simp only [criticalNum,critLead,cf_sub,cf_mul0,cf_pow0,cf40,cf10,jPrime0,denPrime0,denominator_lead,jHatNum_lead]
  grind only

private theorem critLeadFam : Family critLead := by
  unfold critLead
  repeat' first | apply Family.catalytic | apply Family.scalar | apply Family.mul | apply Family.sub | apply Family.pow

private theorem critLeadJet (a:Rat) (ha:a^2=1) :
    Jet critLead (const a) 0 (const (-8*a)) := by
  let rem (x:A) := -36-64*const a*(x-const a)-56*(x-const a)^2-
    24*const a*(x-const a)^3-4*(x-const a)^4
  have hr : Family rem := by
    unfold rem
    repeat' first | apply Family.catalytic | apply Family.scalar | apply Family.mul |
      apply Family.add | apply Family.sub | apply Family.pow | apply Family.neg
  refine ⟨rem,hr,?_⟩
  intro x
  have hA : (const a:A)^2=1 := by
    have h : a*a=1 := by grind only
    rw [Semiring.pow_succ,Semiring.pow_one,←const_mul,h,const_one]
  unfold critLead rem
  rw [const_mul]
  have e : (const (-8:Rat):A)= -8 := by rw [const_neg]; rfl
  rw [e]
  clear ha hr
  grind only

/-- Both true near-critical arguments exist and are unique, with h₀=±1.
The vanishing polynomial is exactly the numerator P′D−PD′ of the derivative. -/
theorem critical_root (a:Rat) (ha:a^2=1) :
    ∃ h:A,h.cf 0=a ∧ criticalNum h=0 ∧
      ∀ u:A,u.cf 0=a → criticalNum u=0 → u=h := by
  have hn : (-8:Rat)*a≠0 := by intro e; grind only
  exact family_simple_root criticalNum critLead criticalFam critLeadFam a (-8*a) hn critical_lead (critLeadJet a ha)

#print axioms critical_root
end A202062.NearCritical
