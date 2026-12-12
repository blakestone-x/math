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


private theorem two_ne : (2:A)≠0 := by
  intro h
  have e := congrArg (fun a:A=>a.cf 0) h
  dsimp only at e
  rw [cf20,cf_zero] at e
  contradiction

private theorem T0 : T.cf 0=1 := by
  unfold T z r
  rw [cf_sub,cf10,cf_pow0,cf_X0]
  grind only

private theorem T_ne : T≠0 := by
  intro h
  have e := congrArg (fun a:A=>a.cf 0) h
  dsimp only at e
  rw [T0,cf_zero] at e
  contradiction

private theorem T3_ne : T^3≠0 := by
  rw [Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_one]
  exact A202062.CrossInvariant.mul_ne series_cancel (A202062.CrossInvariant.mul_ne series_cancel T_ne T_ne) T_ne

theorem near_square_den (h:A) :
    T^3*(qHatNum h)^2=T^3*(jHatNum h)^2+16*C*(denominator h)^2 := by
  have e := near_square_num h
  unfold denominator at *
  grind only

private theorem near_square_first_jet (h:A) :
    T^3*(2*qHatNum h*qPrime h) =
      T^3*(2*jHatNum h*jPrime h)+16*C*(2*denominator h*denPrime h) := by
  have qJ := (Jet.scalar (T^3) h).mul ((qJet h).square)
  have jJ := (Jet.scalar (T^3) h).mul ((jJet h).square)
  have dJ := (Jet.scalar (16*C) h).mul ((denJet h).square)
  have e : (fun x=>T^3*(qHatNum x)^2) =
      (fun x=>T^3*(jHatNum x)^2+16*C*(denominator x)^2) := funext near_square_den
  rw [e,near_square_den h] at qJ
  have hh := Jet.unique qJ (jJ.add dJ)
  grind only

/-- This is the exact differentiated-square replacement for Rouché:
at either actual lifted critical argument, the counting Q numerator vanishes. -/
theorem q_zero_at_critical (h:A) (ha:(h.cf 0)^2=1) (hc:criticalNum h=0) : qHatNum h=0 := by
  have e := near_square_first_jet h
  have e' := near_square_den h
  unfold criticalNum at hc
  let U := qPrime h*denominator h-qHatNum h*denPrime h
  have hU : U.cf 0= -8 := by
    unfold U
    rw [cf_sub,cf_mul0,cf_mul0,qPrime0,denominator_lead,qHatNum_lead,denPrime0]
    grind only
  have hU' : U≠0 := by
    intro hz
    rw [hz,cf_zero] at hU
    grind only
  have eq : (T^3*2*U)*qHatNum h=0 := by
    unfold U
    grind only
  exact series_cancel _ _ (A202062.CrossInvariant.mul_ne series_cancel (A202062.CrossInvariant.mul_ne series_cancel T3_ne two_ne) hU') eq

/-- The two actually selected formal critical arguments, not merely two
solutions of the residue equation. -/
theorem actual_critical_pair :
    ∃ hp hm:A, hp.cf 0=1 ∧ hm.cf 0= -1 ∧
      criticalNum hp=0 ∧ criticalNum hm=0 ∧ qHatNum hp=0 ∧ qHatNum hm=0 := by
  have h1 : (1:Rat)^2=1 := by grind only
  have hm1 : (-1:Rat)^2=1 := by grind only
  obtain ⟨hp,hp₀,hpc,_⟩ := critical_root 1 h1
  obtain ⟨hm,hm₀,hmc,_⟩ := critical_root (-1) hm1
  exact ⟨hp,hm,hp₀,hm₀,hpc,hmc,q_zero_at_critical hp (by rwa [hp₀]) hpc,
    q_zero_at_critical hm (by rwa [hm₀]) hmc⟩


private theorem inv_of_cf0 (a:A) (ha:a.cf 0≠0) : ∃ b:A,a*b=1 := by
  let inv0 := const (a.cf 0)⁻¹
  have hi : const (a.cf 0)*inv0=1 := by unfold inv0; rw [←const_mul,Field.mul_inv_cancel ha,const_one]
  let f (b:A) := inv0*(1-X*(tail a*b))
  have h (n:Nat) (b c:A) (e:Agree n b c) : Agree (n+1) (f b) (f c) :=
    agree_mul (agree_refl _ _) (agree_sub (agree_refl _ _) (agree_step_of_mulX (agree_mul (agree_refl _ _) e)))
  obtain ⟨b,hb,_⟩ := fixed_point f h
  refine ⟨b,?_⟩
  have he := Xtail a
  rw [he]
  dsimp only [f] at hb
  clear he ha
  grind only

private theorem d_nonzero {h:A} (hs:(h.cf 0)^2=1) : denominator h≠0 := by
  intro e
  have h0 := congrArg (fun p:A=>p.cf 0) e
  dsimp only at h0
  rw [denominator_lead,cf_zero] at h0
  grind only

private theorem selected_square (h η:A) (h₀:(h.cf 0)^2=1)
    (hq:qHatNum h=0) (he:denominator h*η=jHatNum h) :
    T^3*η^2+16*C=0 := by
  have e := near_square_den h
  rw [hq,←he] at e
  have nz : (denominator h)^2≠0 := by
    rw [Semiring.pow_succ,Semiring.pow_one]
    exact A202062.CrossInvariant.mul_ne series_cancel (d_nonzero h₀) (d_nonzero h₀)
  apply series_cancel _ _ nz
  grind only

/-- The two actual critical values, expressed as the normalized shifts
η=(J−b)/r. The constants are opposite and the two entire series sum to zero. -/
theorem selected_small_values :
    ∃ hp hm ηp ηm:A, hp.cf 0=1 ∧ hm.cf 0= -1 ∧
      criticalNum hp=0 ∧ criticalNum hm=0 ∧
      denominator hp*ηp=jHatNum hp ∧ denominator hm*ηm=jHatNum hm ∧
      ηp.cf 0= -8 ∧ ηm.cf 0=8 ∧ ηp+ηm=0 := by
  obtain ⟨hp,hm,hp₀,hm₀,hpc,hmc,hpq,hmq⟩ := actual_critical_pair
  have hs₁ : (hp.cf 0)^2=1 := by rw [hp₀]; grind only
  have hs₂ : (hm.cf 0)^2=1 := by rw [hm₀]; grind only
  have hc₁ : (denominator hp).cf 0= -1 := by rw [denominator_lead,hp₀]; grind only
  have hc₂ : (denominator hm).cf 0=1 := by rw [denominator_lead,hm₀]; grind only
  obtain ⟨ip,hip⟩ := inv_of_cf0 (denominator hp) (by rw [hc₁]; grind only)
  obtain ⟨im,him⟩ := inv_of_cf0 (denominator hm) (by rw [hc₂]; grind only)
  let p := ip*jHatNum hp
  let m := im*jHatNum hm
  have hpv : denominator hp*p=jHatNum hp := by dsimp only [p]; rw [←Semiring.mul_assoc,hip,Semiring.one_mul]
  have hmv : denominator hm*m=jHatNum hm := by dsimp only [m]; rw [←Semiring.mul_assoc,him,Semiring.one_mul]
  have hp8 : p.cf 0= -8 := by
    have e := congrArg (fun x:A=>x.cf 0) hpv
    dsimp only at e
    rw [cf_mul0,hc₁,jHatNum_lead,hp₀] at e
    grind only
  have hm8 : m.cf 0=8 := by
    have e := congrArg (fun x:A=>x.cf 0) hmv
    dsimp only at e
    rw [cf_mul0,hc₂,jHatNum_lead,hm₀] at e
    grind only
  have pp := selected_square hp p hs₁ hpq hpv
  have mm := selected_square hm m hs₂ hmq hmv
  have he : p^2-m^2=0 := by apply series_cancel _ _ T3_ne; grind only
  have hne : p-m≠0 := by
    intro e
    have ec := congrArg (fun x:A=>x.cf 0) e
    dsimp only at ec
    rw [cf_sub,hp8,hm8,cf_zero] at ec
    grind only
  have hz : p+m=0 := by apply series_cancel _ _ hne; grind only
  exact ⟨hp,hm,p,m,hp₀,hm₀,hpc,hmc,hpv,hmv,hp8,hm8,hz⟩

#print axioms selected_small_values
#print axioms q_zero_at_critical
#print axioms actual_critical_pair
#print axioms critical_root
end A202062.NearCritical
