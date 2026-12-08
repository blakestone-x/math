import CriticalImages
import ExceptionalImage
import ExceptionalScalar

/-! The actual counting transform, proved first in rational formal series
and descended from the r² rescaling by even-coefficient injectivity. -/
open Lean Grind
namespace A202062.CountingTransform
open A202062.GenericSeries A202062.FormalKernel A202062.LengthSquare
open A202062.NearCritical A202062.ExceptionalImage A202062.CriticalImages
open A202062.CrossInvariant A202062.CriticalCubic A202062.ExceptionalScalar
open A202062.NormalizedInvariant A202062.Counting
local notation "A" => Series Rat

private theorem evenN (n:Nat) : even (OfNat.ofNat n:A)=OfNat.ofNat n := by
  change even (const (OfNat.ofNat n:Rat))=const (OfNat.ofNat n:Rat)
  rw [even_const]

private theorem ev1 : even (1:A)=1 := evenN 1
private theorem ev2 : even (2:A)=2 := evenN 2
private theorem ev3 : even (3:A)=3 := evenN 3
private theorem ev4 : even (4:A)=4 := evenN 4
private theorem ev6 : even (6:A)=6 := evenN 6
private theorem ev8 : even (8:A)=8 := evenN 8
private theorem ev9 : even (9:A)=9 := evenN 9
private theorem ev10 : even (10:A)=10 := evenN 10
private theorem ev12 : even (12:A)=12 := evenN 12
private theorem ev18 : even (18:A)=18 := evenN 18
private theorem ev24 : even (24:A)=24 := evenN 24
private theorem ev26 : even (26:A)=26 := evenN 26
private theorem ev30 : even (30:A)=30 := evenN 30
private theorem ev36 : even (36:A)=36 := evenN 36
private theorem ev42 : even (42:A)=42 := evenN 42
private theorem ev45 : even (45:A)=45 := evenN 45
private theorem ev54 : even (54:A)=54 := evenN 54
private theorem ev72 : even (72:A)=72 := evenN 72
private theorem ev111 : even (111:A)=111 := evenN 111
private theorem ev115 : even (115:A)=115 := evenN 115
private theorem ev166 : even (166:A)=166 := evenN 166

private theorem even_inj (a b:A) (h:even a=even b) : a=b := by
  apply ext
  intro n
  induction n generalizing a b with
  | zero => have e:=congrArg (fun s:A=>s.cf 0) h; simpa only [even0] using e
  | succ n ih =>
    have e : even (tail a)=even (tail b) := by
      apply ext; intro k
      have hk := congrArg (fun p:A=>p.cf (k+2)) h
      exact hk
    exact ih _ _ e

private def quarter : A := const (1/4:Rat)

private theorem quarter_prop : (4:A)*quarter=1 := by
  unfold quarter
  rw [←show const (4:Rat)=(4:A) from rfl,←const_mul]
  congr 1
  grind

private theorem image_to_monic (z x:A) (h:imageCubic z x=0) :
    critCubic (quarter*A2 z) (quarter*A4 z) (quarter*A6 z) x=0 := by
  unfold imageCubic at h
  have e := congrArg (fun p:A=>quarter*p) h
  dsimp only at e
  rw [Semiring.mul_zero] at e
  unfold critCubic
  have e' : x^3+quarter*A2 z*x^2+quarter*A4 z*x+quarter*A6 z =
      quarter*(4*x^3+A2 z*x^2+A4 z*x+A6 z) := by
    rw [show quarter*(4*x^3+A2 z*x^2+A4 z*x+A6 z)=
      (4*quarter)*x^3+quarter*A2 z*x^2+quarter*A4 z*x+quarter*A6 z by grind only,quarter_prop,Semiring.one_mul]
  exact e'.trans e

private theorem cubic_sum (z p q e:A) (hpq:p-q≠0) (hpe:p-e≠0) (hqe:q-e≠0)
    (hp:imageCubic z p=0) (hq:imageCubic z q=0) (he:imageCubic z e=0) :
    4*(p+q+e)= -A2 z := by
  have h := cubic_sum_of_distinct_roots series_cancel (quarter*A2 z) (quarter*A4 z)
    (quarter*A6 z) p q e hpq hpe hqe
    (image_to_monic z p hp) (image_to_monic z q hq) (image_to_monic z e he)
  have hq := quarter_prop
  grind only

private theorem evM (z w:A) : even (Mpaper z w)=Mpaper (even z) (even w) := by
  simp only [Mpaper,even_add,even_sub,even_mul,even_pow,ev2,ev6,ev10,ev12,ev26,ev30,
    ev36,ev42,ev45,ev54,ev72,ev111,ev115,ev166]
  congr 1 <;> simp only [even_neg,ev9]

private def target (z B:A) : A :=
  2*(t z)^2*(z^4+26*z^3-45*z^2+18*z+1)+24*(t z)^3*z^3*(1+B)

private theorem evTarget (z B:A) : even (target z B)=target (even z) (even B) := by
  simp only [target,t,even_add,even_sub,even_mul,even_pow,ev1,ev2,ev18,ev24,ev26,ev45]

private theorem evenTor (z x:A) : even (tors z x)=tors (even z) (even x) := by
  simp only [tors,disc,t,even_add,even_sub,even_mul,even_pow,ev1,ev4]

private theorem evProduct (x:A) : even (X*t X*x)=z*t z*even x := by
  simp only [t,z,r,even_mul,even_sub,ev1,even_X]

/-- The exceptional root and the two selected small roots determine the true
counting transform over rational formal power series. -/
theorem counting_transform_rat :
    ∃ w:A,w.cf 0=0 ∧ auxiliary X w=0 ∧ Mpaper X w=target X boundaryAtOne := by
  obtain ⟨x,hx0,hxT,_⟩ := ordinary_exceptional_root
  let xe := even x
  have hT : tors z xe=0 := by
    have e := congrArg even hxT
    rw [evenTor,even_X,←const_zero,even_const,const_zero] at e
    exact e
  have hz0 : z.cf 0=0 := by unfold z r; rw [cf_pow0,cf_X0]; grind
  have hXe : (X:A)≠0 := by intro h; have h' := congrArg (fun x:A=>x.cf 1) h; change (1:Rat)=0 at h'; contradiction
  have hz : z≠0 := by
    unfold z r
    rw [Semiring.pow_succ,Semiring.pow_one]
    exact mul_ne series_cancel hXe hXe
  obtain ⟨je,he0,heRel,heNe,heCub⟩ := exceptional_value_exists z xe hz0 hz hx0 hT
  obtain ⟨jp,jm,hp0,hm0,hpm,hp,hq,hs⟩ := small_image_pair
  have zero0 : (0:A).cf 0=0 := rfl
  have hpe : jp-je≠0 := by
    intro h
    have e := congrArg (fun x:A=>x.cf 0) h
    dsimp only at e
    rw [cf_sub,hp0,he0,zero0] at e
    grind
  have hme : jm-je≠0 := by
    intro h
    have e := congrArg (fun x:A=>x.cf 0) h
    dsimp only at e
    rw [cf_sub,hm0,he0,zero0] at e
    grind
  have hiss := cubic_sum z jp jm je hpm hpe hme hp hq heCub
  have hcert := exceptional_scalar_certificate z xe
  have htd : torsion z xe=0 := hT
  rw [htd,Semiring.zero_mul,heRel] at hcert
  have e : jDen z xe*(Mpaper z (z*t z*xe)+12*(t z)^2*je-offset z)=0 := by
    clear hT htd hz0 hz hxT hp hq heCub hpe hme hpm hp0 hm0 he0 heRel hiss hs
    grind only
  have hm := series_cancel _ _ heNe e
  have hA2 : A2 z=(t z^2-z)^2-8*z^2*t z := by
    unfold A2 t
    grind only
  have hscaled : 4*je= -A2 z-2*t z*scaledB := by
    change 2*(jp+jm)=t z*scaledB at hs
    grind only
  have hmain : Mpaper z (z*t z*xe)=target z (even boundaryAtOne) := by
    have hn : 12*(t z)^2*je=3*(t z)^2*(-A2 z-2*t z*scaledB) := by rw [←hscaled]; grind only
    have hmv : Mpaper z (z*t z*xe)=offset z-12*(t z)^2*je := by
      clear hcert e hn hA2 hscaled hiss hs hp hq heCub heRel hT htd
      grind only
    rw [hmv,hn,hA2]
    simp only [A202062.ExceptionalScalar.offset,target,scaledB,A202062.PoleReduction.regularValueScaled,t]
    clear hcert e hm hn hmv hA2 hscaled hiss hs hp hq heCub heRel hT htd hpe hme hpm heNe hxT hz hXe he0 hp0 hm0
    grind only
  let w:=X*t X*x
  have hw0 : w.cf 0=0 := by dsimp only [w]; rw [cf_mul0,cf_mul0,cf_X0]; grind
  have hw : auxiliary X w=0 := by dsimp only [w]; rw [auxiliary_torsion]; change _ * tors X x=0; rw [hxT,Semiring.mul_zero]
  refine ⟨w,hw0,hw,?_⟩
  apply even_inj
  rw [evM,evTarget,even_X]
  change Mpaper z (even w)=target z (even boundaryAtOne)
  dsimp only [w]
  rw [evProduct]
  exact hmain

#print axioms counting_transform_rat
end A202062.CountingTransform
