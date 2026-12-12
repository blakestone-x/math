import CriticalRoots
import CriticalCubic
import BivariateJets

/-! Attach the actual near-critical branches to the verified coordinate cubic. -/
open Lean Grind
namespace A202062.CriticalImages
open A202062.GenericSeries A202062.PolynomialJets A202062.FamilyHensel
open A202062.NearCritical A202062.CrossInvariant A202062.CriticalCubic A202062.NormalizedInvariant
open A202062.Bivariate
set_option linter.constructorNameAsVariable false
local notation "E" => A202062.Bivariate.Expr

private theorem ev_add (z x:A) (a b:E) :
    (a+b).eval z x=a.eval z x+b.eval z x := rfl
private theorem ev_sub (z x:A) (a b:E) :
    (a-b).eval z x=a.eval z x-b.eval z x := rfl
private theorem ev_mul (z x:A) (a b:E) :
    (a*b).eval z x=a.eval z x*b.eval z x := rfl
private theorem ev_pow (z x:A) (a:E) (n:Nat) :
    (a^n).eval z x=a.eval z x^n := rfl
private theorem ev_nat (z x:A) (n:Nat) :
    (OfNat.ofNat n:E).eval z x=(OfNat.ofNat n:A) := Ring.intCast_ofNat n
private theorem ev_neg (z x:A) (a:E) :
    (-a).eval z x= -a.eval z x := by
  change (A202062.Bivariate.Expr.con 0).eval z x-a.eval z x= -a.eval z x
  have h : (A202062.Bivariate.Expr.con 0).eval z x=0 := ev_nat z x 0
  rw [h]
  grind only

private def eT (z:E) : E := 1-z
private def eDisc (z x:E) : E := 1-eT z*x
private def eDen (z x:E) : E := x^2*(x-1)^2*eDisc z x
private def eNum (z x:E) : E :=
  let T := eT z
  let u := x-1
  let d := eDisc z x
  (z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T)*eDen z x
    +z^2*T*x^2*u^2+z^2*x^2*d-z*(z^2-3*z+1)*x^2*u*d
    -T*(z^2-z+1)*x*u^2*d+T^2*u^2*d

private def eDenP (z x:E) : E :=
  2*x*(x-1)^2*eDisc z x+2*x^2*(x-1)*eDisc z x-eT z*x^2*(x-1)^2

private def eNumP (z x:E) : E :=
  let T:=eT z
  let u:=x-1
  let d:=eDisc z x
  (2*z^2*T^2*x-z*T*(1+z-z^2))*eDen z x+
  (z^2*T^2*x^2-z*T*(1+z-z^2)*x+z^2*T)*eDenP z x
  +z^2*T*(2*x*u^2+2*x^2*u)+z^2*(2*x*d-T*x^2)
  -z*(z^2-3*z+1)*(2*x*u*d+x^2*d-T*x^2*u)
  -T*(z^2-z+1)*(u^2*d+2*x*u*d-T*x*u^2)
  +T^2*(2*u*d-T*u^2)


private theorem evN1 (z x:A) : (1:E).eval z x=(1:A) := ev_nat z x 1
private theorem evN2 (z x:A) : (2:E).eval z x=(2:A) := ev_nat z x 2
private theorem evN3 (z x:A) : (3:E).eval z x=(3:A) := ev_nat z x 3
private theorem ev_Z (z x:A) : A202062.Bivariate.Expr.z.eval z x=z := rfl
private theorem ev_X (z x:A) : A202062.Bivariate.Expr.x.eval z x=x := rfl

private theorem eDen_eval (z x:A) : (eDen .z .x).eval z x=jDen z x := by
  simp only [eDen,eDisc,eT,ev_sub,ev_mul,ev_pow,ev_Z,ev_X,evN1,jDen,disc,t]

private theorem eNum_eval (z x:A) : (eNum .z .x).eval z x=jNum z x := by
  simp only [eNum,eDen,eDisc,eT,ev_add,ev_sub,ev_mul,ev_pow,ev_Z,ev_X,evN1,evN3,jNum,jDen,disc,t]

private theorem eDenP_eval (z x:A) : (eDenP .z .x).eval z x=jDenPrime z x := by
  simp only [eDenP,eDisc,eT,ev_add,ev_sub,ev_mul,ev_pow,ev_Z,ev_X,evN1,evN2,jDenPrime,disc,t]

private theorem eNumP_eval (z x:A) : (eNumP .z .x).eval z x=jNumPrime z x := by
  simp only [eNumP,eDenP,eDen,eDisc,eT,ev_add,ev_sub,ev_mul,ev_pow,ev_Z,ev_X,evN1,evN2,evN3,jNumPrime,jDenPrime,jDen,disc,t]

set_option maxHeartbeats 0 in
private theorem eDen_diff : zeroCert ((eDen .z .x).partialX-eDenP .z .x)=true := by decide
set_option maxHeartbeats 0 in
private theorem eNum_diff : zeroCert ((eNum .z .x).partialX-eNumP .z .x)=true := by decide

private theorem den_jet (h:A) :
    Jet (fun k=>jDen z (localX k)) h (jDen z (localX h)) (r*jDenPrime z (localX h)) := by
  have J := affine_jet (a:=1) (b:=r) (h:=h) ((eDen .z .x).jet z (localX h))
  have he := zeroCert_sound z (localX h) _ eDen_diff
  rw [ev_sub,eDenP_eval] at he
  have e : ((eDen .z .x).partialX).eval z (localX h)=jDenPrime z (localX h) := by grind only
  have ff : (fun k:A=>(eDen .z .x).eval z (1+r*k))=(fun k=>jDen z (localX k)) :=
    funext (fun k=>eDen_eval z _)
  rw [ff,eDen_eval,e] at J
  exact J

private theorem num_jet (h:A) :
    Jet (fun k=>jNum z (localX k)) h (jNum z (localX h)) (r*jNumPrime z (localX h)) := by
  have J := affine_jet (a:=1) (b:=r) (h:=h) ((eNum .z .x).jet z (localX h))
  have he := zeroCert_sound z (localX h) _ eNum_diff
  rw [ev_sub,eNumP_eval] at he
  have e : ((eNum .z .x).partialX).eval z (localX h)=jNumPrime z (localX h) := by grind only
  have ff : (fun k:A=>(eNum .z .x).eval z (1+r*k))=(fun k=>jNum z (localX k)) :=
    funext (fun k=>eNum_eval z _)
  rw [ff,eNum_eval,e] at J
  exact J

private theorem den_relation (h:A) :
    T^2*jDen z (localX h)=r^3*denominator h := by
  rw [jDen_factor]
  rw [←Semiring.mul_assoc]
  exact actual_denominator_scaling h

private theorem num_relation (h:A) :
    4*jNum z (localX h)=r^4*jHatNum h+scaledB*T*jDen z (localX h) := by
  have e := near_J_is_actual h
  unfold explicitJr at e
  rw [jDen_factor]
  have he : t z=T := rfl
  rw [he] at e
  grind only

private theorem dcf (n:Nat) : (0:A).cf n=0 := by change (const (0:Rat)).cf n=0; simp [const]
private theorem r_ne : r≠0 := by
  intro h
  have e := congrArg (fun p:A=>p.cf 1) h
  change (1:Rat)=0 at e
  contradiction

private theorem den_derivative_relation (h:A) :
    T^2*jDenPrime z (localX h)=r^2*denPrime h := by
  have JD := (Jet.scalar (T^2) h).mul (den_jet h)
  have DP := (Jet.scalar (r^3) h).mul (derivative_jet denominator denFam h)
  have e : (fun h=>T^2*jDen z (localX h))=(fun h=>r^3*denominator h) := funext den_relation
  rw [e,den_relation h] at JD
  have ee := Jet.unique JD DP
  change (0:A)*jDen z (localX h)+T^2*(r*jDenPrime z (localX h)) =
    0*denominator h+r^3*denPrime h at ee
  have eq : r*(T^2*jDenPrime z (localX h)-r^2*denPrime h)=0 := by grind only
  have e' := series_cancel _ _ r_ne eq
  grind only

private theorem num_derivative_relation (h:A) :
    4*jNumPrime z (localX h)=r^3*jPrime h+scaledB*T*jDenPrime z (localX h) := by
  have JN := (Jet.scalar (4:A) h).mul (num_jet h)
  have JP := (Jet.scalar (r^4) h).mul (derivative_jet jHatNum jHatFam h)
  have JD := (Jet.scalar (scaledB*T) h).mul (den_jet h)
  have e : (fun h=>4*jNum z (localX h)) =
      (fun h=>r^4*jHatNum h+scaledB*T*jDen z (localX h)) := funext num_relation
  rw [e,num_relation h] at JN
  have ee := Jet.unique JN (JP.add JD)
  change (0:A)*jNum z (localX h)+4*(r*jNumPrime z (localX h)) =
    0*jHatNum h+r^4*jPrime h+(0*jDen z (localX h)+scaledB*T*(r*jDenPrime z (localX h))) at ee
  have eq : r*(4*jNumPrime z (localX h)-(r^3*jPrime h+scaledB*T*jDenPrime z (localX h)))=0 := by
    grind only
  have e' := series_cancel _ _ r_ne eq
  grind only

private theorem T0 : T.cf 0=1 := by
  unfold T z r
  rw [cf_sub,cf_pow0,cf_X0]
  change (1:Rat)-0^2=1
  grind only
private theorem T_ne : T≠0 := by
  intro h
  have e := congrArg (fun p:A=>p.cf 0) h
  dsimp only at e
  rw [T0,dcf] at e
  contradiction
private theorem four_ne : (4:A)≠0 := by
  intro h
  have e := congrArg (fun p:A=>p.cf 0) h
  change (4:Rat)=0 at e
  contradiction

/-- A critical point of the true rescaled series is a zero of the original x-coordinate
derivative numerator. This cancels only powers of r and the regular factor T. -/
theorem near_critical_implies_coordinate_derivative (h:A) (hc:criticalNum h=0) :
    dNum z (localX h)=0 := by
  have en := num_relation h
  have ed := den_relation h
  have dn := num_derivative_relation h
  have dd := den_derivative_relation h
  unfold criticalNum at hc
  let x := localX h
  have e : (4*T^2)*dNum z x=0 := by
    unfold dNum
    calc
      _ = (4*jNumPrime z x)*(T^2*jDen z x)-(4*jNum z x)*(T^2*jDenPrime z x) := by grind only
      _ = r^3*jPrime h*(T^2*jDen z x)-r^4*jHatNum h*(T^2*jDenPrime z x) := by
        dsimp only [x]
        rw [dn,en]
        clear dn en ed dd hc
        grind only
      _ = r^6*(jPrime h*denominator h-jHatNum h*denPrime h) := by
        dsimp only [x]
        rw [ed,dd]
        clear dn en ed dd hc
        grind only
      _=0 := by rw [hc,Semiring.mul_zero]
  have hn : (4:A)*T^2≠0 := by
    rw [Semiring.pow_succ,Semiring.pow_one]
    exact mul_ne series_cancel four_ne (mul_ne series_cancel T_ne T_ne)
  exact series_cancel _ _ hn e


def jSmall (η:A) : A := (T*scaledB+T^2*r*η)*const (1/4:Rat)

private theorem scale_jSmall (η:A) : 4*jSmall η=T*scaledB+T^2*r*η := by
  unfold jSmall
  have h : (4:A)*const (1/4:Rat)=1 := by
    rw [←show const (4:Rat)=(4:A) from rfl,←const_mul]
    congr 1
    grind
  grind only

private theorem jDen_local_ne (h:A) (h0:h.cf 0≠0) : jDen z (localX h)≠0 := by
  have hn : denominator h≠0 := by
    intro h'
    have he := congrArg (fun x:A=>x.cf 0) h'
    dsimp only at he
    rw [denominator_lead,dcf] at he
    grind
  have r3 : r^3≠0 := by
    rw [Semiring.pow_succ,Semiring.pow_succ,Semiring.pow_one]
    exact mul_ne series_cancel (mul_ne series_cancel r_ne r_ne) r_ne
  intro hd
  have e := den_relation h
  rw [hd,Semiring.mul_zero] at e
  exact (mul_ne series_cancel r3 hn) e.symm

private theorem j_small_relation (h η:A) (hv:denominator h*η=jHatNum h) :
    jNum z (localX h)=jDen z (localX h)*jSmall η := by
  have en := num_relation h
  have ed := den_relation h
  have hj := scale_jSmall η
  have e : (4:A)*(jNum z (localX h)-jDen z (localX h)*jSmall η)=0 := by
    calc
      _ = 4*jNum z (localX h)-jDen z (localX h)*(4*jSmall η) := by grind only
      _ = r^4*jHatNum h-jDen z (localX h)*(T^2*r*η) := by rw [en,hj]; grind only
      _ = r^4*jHatNum h-r*(T^2*jDen z (localX h))*η := by grind only
      _ = 0 := by rw [ed,←hv]; grind only
  have h' := series_cancel _ _ four_ne e
  clear hv en ed hj e
  grind only

/-- Each selected shift supplies an actual root of the coordinate cubic. -/
theorem small_image_root (h η:A) (h0:h.cf 0≠0) (hc:criticalNum h=0)
    (hv:denominator h*η=jHatNum h) : imageCubic z (jSmall η)=0 :=
  image_is_cubic_root series_cancel z (localX h) (jSmall η)
    (jDen_local_ne h h0) (j_small_relation h η hv)
    (Or.inl (near_critical_implies_coordinate_derivative h hc))

private theorem z0 : z.cf 0=0 := by unfold z r; rw [cf_pow0,cf_X0]; grind
private theorem scaledB0 : scaledB.cf 0=0 := by
  unfold scaledB A202062.PoleReduction.regularValueScaled
  have h4 : (4:A).cf 0=(4:Rat) := rfl
  have h1 : (1:A).cf 0=(1:Rat) := rfl
  simp only [cf_add,cf_sub,cf_mul0,cf_pow0,h4,h1,z0]
  grind
private theorem jSmall0 (η:A) : (jSmall η).cf 0=0 := by
  unfold jSmall
  rw [cf_mul0,cf_add,cf_mul0,scaledB0,cf_mul0,cf_mul0]
  have h : r.cf 0=0 := rfl
  rw [h]
  grind

/-- The two selected counting critical values are distinct roots of W* in
the actual t²J/4 coordinate, and their sum is t²b/2. -/
theorem small_image_pair :
    ∃ jp jm:A, jp.cf 0=0 ∧ jm.cf 0=0 ∧ jp-jm≠0 ∧
      imageCubic z jp=0 ∧ imageCubic z jm=0 ∧ 2*(jp+jm)=T*scaledB := by
  obtain ⟨hp,hm,p,m,hp₀,hm₀,hpc,hmc,hpv,hmv,hp8,hm8,hsum⟩ := selected_small_values
  have hne : p-m≠0 := by
    intro h
    have e := congrArg (fun p:A=>p.cf 0) h
    dsimp only at e
    rw [cf_sub,hp8,hm8,dcf] at e
    grind
  refine ⟨jSmall p,jSmall m,jSmall0 p,jSmall0 m,?_,
    small_image_root hp p (by rw [hp₀]; decide) hpc hpv,
    small_image_root hm m (by rw [hm₀]; grind) hmc hmv,?_⟩
  · intro h
    have hp := scale_jSmall p
    have hm := scale_jSmall m
    have e : (T^2*r)*(p-m)=0 := by grind only
    have hn : T^2*r≠0 := by
      rw [Semiring.pow_succ,Semiring.pow_one]
      exact mul_ne series_cancel (mul_ne series_cancel T_ne T_ne) r_ne
    exact hne (series_cancel _ _ hn e)
  · have hp := scale_jSmall p
    have hm := scale_jSmall m
    have e : (2:A)*(2*(jSmall p+jSmall m)-T*scaledB)=0 := by
      clear hp₀ hm₀ hpc hmc hpv hmv hp8 hm8 hne
      grind only
    have hn : (2:A)≠0 := by
      intro h
      have h' := congrArg (fun v:A=>v.cf 0) h
      change (2:Rat)=0 at h'
      contradiction
    have e' := series_cancel _ _ hn e
    clear hp hm hp₀ hm₀ hpc hmc hpv hmv hp8 hm8 hne hsum e
    grind only

#print axioms small_image_pair
#print axioms near_critical_implies_coordinate_derivative
end A202062.CriticalImages
