import CountingTransform
import RegularTransform

/-! The all-length recurrence for the actual 201-avoiding ascent-sequence
counts, connecting the rational kernel proof to the integer scalar extraction. -/
open Lean Grind
namespace A202062.CountingRecurrence
open A202062.GenericSeries
open A202062.Counting
open A202062.CountingTransform
open A202062.ExceptionalScalar A202062.CrossInvariant
open A202062.NormalizedInvariant
abbrev I := A202062.Power.S
abbrev A := A202062.GenericSeries.Series Rat

def intoRat (s:I) : A := ⟨fun n=>(s.cf n:Rat)⟩

private theorem embed_tail (a:I) : intoRat (A202062.Power.tail a)=tail (intoRat a) := rfl
private theorem map_const (a:Int) :
    intoRat (A202062.Power.const a)=const (a:Rat) := by
  apply ext; intro n
  cases n with
  | zero => rfl
  | succ n => rfl

private theorem map_conv (a b:I) (n:Nat) :
    (A202062.Power.conv a b n:Rat)=conv (intoRat a) (intoRat b) n := by
  induction n generalizing a b with
  | zero =>
    rw [A202062.Power.c0,c0,Rat.intCast_mul]
    rfl
  | succ n ih =>
    rw [A202062.Power.cS,cS,Rat.intCast_add,Rat.intCast_mul,ih,embed_tail]
    rfl

theorem map_add (a b:I) : intoRat (a+b)=intoRat a+intoRat b := by
  apply ext; intro n
  change ((a.cf n+b.cf n:Int):Rat)=(a.cf n:Rat)+(b.cf n:Rat)
  exact Rat.intCast_add ..

theorem map_sub (a b:I) : intoRat (a-b)=intoRat a-intoRat b := by
  apply ext; intro n
  simp only [intoRat,A202062.Power.cf_sub,cf_sub,Rat.intCast_sub]

theorem map_neg (a:I) : intoRat (-a)= -intoRat a := by
  apply ext; intro n
  change ((-a.cf n:Int):Rat)= -(a.cf n:Rat)
  exact Rat.intCast_neg ..

theorem map_mul (a b:I) : intoRat (a*b)=intoRat a*intoRat b := by
  apply ext; exact map_conv a b

private theorem map_nat (n:Nat) : intoRat (OfNat.ofNat n:I)=OfNat.ofNat n := by
  change intoRat (A202062.Power.const (n:Int))=const (OfNat.ofNat n:Rat)
  rw [map_const]
  congr 1

private theorem map1 : intoRat (1:I)=1 := map_nat 1
private theorem map2 : intoRat (2:I)=2 := map_nat 2
private theorem map6 : intoRat (6:I)=6 := map_nat 6
private theorem map9 : intoRat (9:I)=9 := map_nat 9
private theorem map10 : intoRat (10:I)=10 := map_nat 10
private theorem map12 : intoRat (12:I)=12 := map_nat 12
private theorem map18 : intoRat (18:I)=18 := map_nat 18
private theorem map24 : intoRat (24:I)=24 := map_nat 24
private theorem map26 : intoRat (26:I)=26 := map_nat 26
private theorem map30 : intoRat (30:I)=30 := map_nat 30
private theorem map36 : intoRat (36:I)=36 := map_nat 36
private theorem map42 : intoRat (42:I)=42 := map_nat 42
private theorem map45 : intoRat (45:I)=45 := map_nat 45
private theorem map54 : intoRat (54:I)=54 := map_nat 54
private theorem map72 : intoRat (72:I)=72 := map_nat 72
private theorem map111 : intoRat (111:I)=111 := map_nat 111
private theorem map115 : intoRat (115:I)=115 := map_nat 115
private theorem map166 : intoRat (166:I)=166 := map_nat 166
private theorem map0 : intoRat (0:I)=0 := map_nat 0

theorem map_pow (a:I) (n:Nat) : intoRat (a^n)=(intoRat a)^n := by
  induction n with
  | zero => rw [Semiring.pow_zero,Semiring.pow_zero,map1]
  | succ n ih => rw [Semiring.pow_succ,Semiring.pow_succ,map_mul,ih]

theorem map_X : intoRat A202062.Power.X=(X:A) := by
  apply ext; intro n
  cases n with
  | zero => rfl
  | succ n => cases n <;> rfl

theorem map_injective {a b:I} (h:intoRat a=intoRat b) : a=b := by
  apply A202062.Power.ext; intro n
  exact Rat.intCast_inj.mp (congrArg (fun p:A=>p.cf n) h)

/-- The actual integer series: its nth coefficient is the cardinality of the
duplicate-free exact enumeration proved in CountingTree. -/
def actualCounting : I := ⟨fun n=>(count n:Int)⟩

theorem map_actual_counting : intoRat actualCounting=(1:A)+boundaryAtOne := by
  apply ext; intro n
  cases n with
  | zero =>
    change (1:Rat)=1+0
    grind
  | succ n =>
    rw [cf_add]
    change ((Int.ofNat (count (n+1)):Int):Rat)=0+((levels n).length:Rat)
    rw [count_eq_levels_length]
    have e : ((Int.ofNat (levels n).length:Int):Rat)=((levels n).length:Rat) := by
      rfl
    rw [e]
    grind

private theorem map_P (w:I) :
    intoRat (A202062.Cubic.P A202062.Power.X w)=auxiliary X (intoRat w) := by
  simp only [A202062.Cubic.P,auxiliary,t,map_pow,map_sub,map_add,map_mul,map1,map2,map_X]

private theorem map_M (w:I) :
    intoRat (A202062.Cubic.M A202062.Power.X w)=Mpaper X (intoRat w) := by
  simp only [A202062.Cubic.M,Mpaper,map_pow,map_sub,map_add,map_mul,map_neg,map_X,
    map2,map6,map9,map10,map12,map26,map30,map36,map42,map45,map54,map72,map111,map115,map166]

private theorem map_target_actual :
    intoRat (A202062.Power.targetY actualCounting)=
      2*((1:A)-(X:A))^2*((X:A)^4+26*(X:A)^3-45*(X:A)^2+18*(X:A)+1)+24*((1:A)-(X:A))^3*(X:A)^3*(1+boundaryAtOne) := by
  simp only [A202062.Power.targetY,A202062.Scalar.paperY,map_pow,map_sub,map_add,map_mul,map_X,
    map1,map2,map12,map18,map26,map45,map_actual_counting]
  grind only

private theorem agree_neg {n:Nat} {a b:A} (h:Agree n a b) : Agree n (-a) (-b) := by
  intro k hk
  rw [cf_neg,cf_neg,h k hk]

private theorem aux_unique_rat (a b:A) (ha:a.cf 0=0) (hb:b.cf 0=0)
    (hpa:auxiliary X a=0) (hpb:auxiliary X b=0) : a=b := by
  have haux (v:A) : auxiliary X (X*v)=X*(v-1-X*A202062.Power.psi X v) := by
    exact A202062.Power.auxiliary_guard X v
  let f (v:A) := 1+X*A202062.Power.psi X v
  have hc (n:Nat) (v w:A) (h:Agree n v w) : Agree (n+1) (f v) (f w) := by
    unfold f
    apply agree_add (agree_refl _ _)
    apply agree_step_of_mulX
    unfold A202062.Power.psi
    rw [show -(X:A)*v^3=0-X*v^3 by grind only,show -(X:A)*w^3=0-X*w^3 by grind only]
    repeat' first | exact h | exact agree_refl _ _ | apply agree_add |
      apply agree_sub | apply agree_mul | apply agree_pow | apply agree_neg
  obtain ⟨p,_,hu⟩ := fixed_point f hc
  have H (s:A) (hs:s.cf 0=0) (hp:auxiliary X s=0) : s=X*p := by
    have es : s=X*tail s := by
      have e := Xtail s
      rw [hs,const_zero] at e
      grind only
    rw [es,haux] at hp
    have eh : (X:A)≠0 := by
      intro h
      have e := congrArg (fun a:A=>a.cf 1) h
      change (1:Rat)=0 at e
      contradiction
    have hv := series_cancel _ _ eh hp
    have ef : tail s=f (tail s) := by unfold f; grind only
    rw [es,hu _ ef]
  exact (H a ha hpa).trans (H b hb hpb).symm

theorem actual_counting_transform :
    A202062.Cubic.M A202062.Power.X A202062.Power.auxiliaryRoot =
      A202062.Power.targetY actualCounting := by
  obtain ⟨w,h0,hP,hM⟩ := counting_transform_rat
  have hB : auxiliary X (intoRat A202062.Power.auxiliaryRoot)=0 := by
    rw [←map_P,A202062.Power.auxiliaryRoot_eqn,map0]
  have hb0 : (intoRat A202062.Power.auxiliaryRoot).cf 0=0 := by
    change (A202062.Power.auxiliaryRoot.cf 0:Rat)=0
    rw [A202062.Power.auxiliaryRoot_zero]
    rfl
  have he := aux_unique_rat w (intoRat A202062.Power.auxiliaryRoot) h0 hb0 hP hB
  apply map_injective
  rw [map_M,map_target_actual,←he]
  exact hM

/-- Guttmann–Kotěšovec's recurrence holds at every length for the true counts. -/
theorem actual_counting_recurrence (n:Nat) :
    A202062.recurrence (fun k=>(count k:Int)) n=0 :=
  ((A202062.Power.exact_transform_characterization actualCounting).mp actual_counting_transform).1 n

theorem actual_counting_initials :
    (List.range 5).map (fun k=>(count k:Int))=[1,1,2,5,15] :=
  ((A202062.Power.exact_transform_characterization actualCounting).mp actual_counting_transform).2

#print axioms actual_counting_transform
#print axioms actual_counting_recurrence
#print axioms actual_counting_initials
end A202062.CountingRecurrence
