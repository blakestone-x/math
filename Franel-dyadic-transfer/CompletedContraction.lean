import CompletedAveraging

/-! Exact dyadic division and normalized averaging in the residue completion. -/
namespace WiesnerCompletion
open WiesnerAveraging

set_option maxHeartbeats 1000000

theorem modulus_add (j k : Nat) : modulus (j+k)=modulus j*modulus k :=
  Int.pow_add _ _ _

namespace Z2

private theorem rem_mul_left (a b m : Int) : ((a%m)*b)%m = (a*b)%m := by
  rw [Int.mul_emod (a%m) b m,Int.emod_emod,← Int.mul_emod]

private theorem rem_mul_right (a b m : Int) : (a*(b%m))%m = (a*b)%m := by
  rw [Int.mul_emod a (b%m) m,Int.emod_emod,← Int.mul_emod]

private theorem rem_neg (a m : Int) : (-(a%m))%m=(-a)%m := by
  simpa only [Int.zero_sub] using Int.sub_emod_emod 0 a m

def neg (a : Z2) : Z2 := sub (ofInt 0) a

@[simp] theorem neg_res (a : Z2) (k : Nat) :
    (neg a).res k=(-a.res k)%modulus k := by simp [neg]

theorem neg_add (a b : Z2) : neg (add a b)=add (neg a) (neg b) := by
  apply ext
  intro k
  simp only [neg_res,add_res,rem_neg,Int.add_emod_emod,Int.emod_add_emod,Int.neg_add]

theorem neg_neg (a : Z2) : neg (neg a)=a := by
  apply ext
  intro k
  simp only [neg_res,rem_neg,Int.neg_neg,canonical]

theorem mul_neg (a b : Z2) : mul a (neg b)=neg (mul a b) := by
  apply ext
  intro k
  simp only [mul_res,neg_res,rem_mul_right,rem_neg,Int.mul_neg]

theorem add_neg_self (a : Z2) : add a (neg a)=ofInt 0 := by
  apply ext
  intro k
  simp only [add_res,neg_res,ofInt_res,Int.add_emod_emod,Int.add_right_neg]

theorem res_divisible {x : Z2} {j k : Nat} (hj : x.res j=0) (h : j≤k) :
    modulus j∣x.res k := Int.dvd_iff_emod_eq_zero.mpr ((x.coherent h).trans hj)

/-- Exact division by 2^j in the completed residue ring. -/
def divPow (j : Nat) (x : Z2) (hx : x.res j=0) : Z2 where
  res k := x.res (j+k)/modulus j
  bounds k := by
    refine ⟨Int.ediv_nonneg (x.bounds (j+k)).1 (Int.le_of_lt (modulus_pos j)),?_⟩
    apply Int.ediv_lt_of_lt_mul (modulus_pos j)
    rw [Int.mul_comm,← modulus_add]
    exact (x.bounds (j+k)).2
  coherent {k l} h := by
    have hh := x.coherent (show j+k≤j+l by omega)
    have hd := Int.dvd_self_sub_of_emod_eq hh
    rw [modulus_add] at hd
    have he := Int.dvd_ediv_of_mul_dvd hd
    rw [Int.sub_ediv_of_dvd _ (res_divisible hx (by omega : j≤j+k))] at he
    exact (congr_residue he).trans (Int.emod_eq_of_lt
      (Int.ediv_nonneg (x.bounds (j+k)).1 (Int.le_of_lt (modulus_pos j)))
      (Int.ediv_lt_of_lt_mul (modulus_pos j)
        (by rw [Int.mul_comm,← modulus_add]; exact (x.bounds (j+k)).2)))

@[simp] theorem divPow_res (j : Nat) (x : Z2) (hx : x.res j=0) (k : Nat) :
    (divPow j x hx).res k=x.res (j+k)/modulus j := rfl

theorem mul_divPow (j : Nat) (x : Z2) (hx : x.res j=0) :
    mul (ofInt (modulus j)) (divPow j x hx)=x := by
  apply ext
  intro k
  rw [mul_res,ofInt_res,divPow_res,rem_mul_left,
    Int.mul_ediv_cancel_of_dvd (res_divisible hx (by omega : j≤j+k))]
  exact x.coherent (by omega)

theorem mul_power_res (j : Nat) (x : Z2) (k : Nat) :
    (mul (ofInt (modulus j)) x).res (j+k)=modulus j*x.res k := by
  rw [mul_res,ofInt_res,rem_mul_left,modulus_add,Int.mul_emod_mul_of_pos _ _ (modulus_pos j)]
  rw [x.coherent (show k≤j+k by omega)]

theorem mul_power_cancel (j : Nat) {x y : Z2}
    (h : mul (ofInt (modulus j)) x=mul (ofInt (modulus j)) y) : x=y := by
  apply ext
  intro k
  have hh := congrArg (fun a : Z2 => a.res (j+k)) h
  change (mul (ofInt (modulus j)) x).res (j+k)=(mul (ofInt (modulus j)) y).res (j+k) at hh
  rw [mul_power_res,mul_power_res] at hh
  exact Int.eq_of_mul_eq_mul_left (modulus_ne j) hh

end Z2

#print axioms Z2.mul_divPow
#print axioms Z2.mul_power_cancel


namespace WSeries

/-- Multiplying a completed series by a completed scalar commutes with
evaluation at every integer argument. -/
theorem evaluate_smul {h : Nat} (z : Z2) (a : WSeries h) (t : Int) :
    evaluate (smul h z a) t = Z2.mul z (evaluate a t) := by
  apply Z2.ext
  intro k
  have hh : SameMod (modulus k) (truncAt (smul h z a) k) (scale (z.res k) (truncAt a k)) := by
    intro d
    rw [coeff_scale,truncAt,truncAt,coeff_truncPoly,coeff_truncPoly]
    by_cases hd : d<2*k
    · rw [if_pos hd,if_pos hd]
      change modulus k ∣ (z.res k*(a.coeff d).res k)%modulus k-z.res k*(a.coeff d).res k
      have ha := Int.dvd_self_sub_of_emod_eq
        (show (z.res k*(a.coeff d).res k)%modulus k=
          (z.res k*(a.coeff d).res k)%modulus k from rfl)
      simpa only [Int.neg_sub] using Int.dvd_neg.mpr ha
    · simp [hd]
  have he := congr_residue (eval_sameMod _ t _ _ hh)
  rw [eval_scale] at he
  change eval (truncAt (smul h z a) k) t % modulus k=
    ((z.res k)*(eval (truncAt a k) t % modulus k)) % modulus k
  rw [Z2.rem_mul_right]
  exact he

/-- Actual oddness of a completed coefficient sequence, as an identity on
all integer evaluations; no finite truncation is required to be odd. -/
def OddComplete {h : Nat} (a : WSeries h) : Prop :=
  ∀ t : Int, evaluate a (-1-t)=Z2.neg (evaluate a t)

theorem numerator_odd_complete {h : Nat} (a : WSeries h) (ho : OddComplete a) :
    OddComplete (numeratorComplete a) := by
  intro t
  rw [evaluate_numerator,evaluate_numerator,
      show 2*(-1-t)=-1-(2*t+1) by grind only,
      show -1-(2*t+1)+1=-1-2*t by grind only,ho,ho,Z2.neg_add,Z2.add_comm]

end WSeries

section FiniteNumerator

local notation "cf" => WiesnerAveraging.coeff

private theorem short_two (x y z : Int) : cf (translate 1 [x,y,z]) 2=z := by
  simp [translate,add,scale,WiesnerAveraging.coeff]

private theorem translate_two_mod (p : P) (hp : Filtered 0 p) :
    (4:Int)∣cf (translate 1 p) 2-cf p 2 := by
  let q : P := [cf p 0,cf p 1,cf p 2]
  have hh : SameMod 4 p q := by
    intro d
    cases d with
    | zero => change (4:Int)∣cf p 0-cf p 0; simp
    | succ d =>
      cases d with
      | zero => change (4:Int)∣cf p 1-cf p 1; simp
      | succ d =>
        cases d with
        | zero => change (4:Int)∣cf p 2-cf p 2; simp
        | succ d =>
          change (4:Int)∣cf p (d+3)-0
          rw [Int.sub_zero]
          exact filtered_tail 0 p hp 3 (d+3) (by omega)
  have he := translate_sameMod 4 1 p q hh 2
  simpa only [q,short_two] using he

private theorem poly_numerator_high (p : P) (hp : Filtered 0 p) (d : Nat) (hd : 2≤d) :
    modulus (weight d+3) ∣ cf (averageNumerator p) d := by
  rw [averageNumerator,coeff_dilate]
  by_cases he : d=2
  · subst d
    obtain ⟨a,ha⟩ := translate_two_mod p hp
    obtain ⟨b,hb⟩ := hp 2
    change cf p 2=2*b at hb
    rw [coeff_add]
    exact ⟨a+b,by unfold modulus weight; change 4*(cf p 2+cf (translate 1 p) 2)=16*(a+b); omega⟩
  · have h1 := filtered_add 0 p (translate 1 p) hp (filtered_translate 0 p 1 hp) d
    have h2 := modulus_dvd (show 3≤d by omega)
    have hh := Int.mul_dvd_mul h2 h1
    change modulus 3*modulus (weight d+0)∣modulus d*cf (add p (translate 1 p)) d at hh
    rw [←modulus_add,show 3+(weight d+0)=weight d+3 by omega] at hh
    exact hh

/-- Only two values, at 0 and -1 modulo 16, are needed for the constant
coefficient estimate. In particular the finite polynomial need not be odd. -/
private theorem approx_constant (p : P) (hp : Filtered 0 p)
    (ha : (16:Int)∣eval (averageNumerator p) (-1)+eval (averageNumerator p) 0) :
    ∃ z : Int, cf (averageNumerator p) 0=4*slope p+8*z := by
  let q := averageNumerator p
  have h2 : SameMod 16 q [cf q 0,cf q 1] := by
    intro d
    cases d with
    | zero => change (16:Int)∣cf q 0-cf q 0; simp
    | succ d =>
      cases d with
      | zero => change (16:Int)∣cf q 1-cf q 1; simp
      | succ d =>
        change (16:Int)∣cf q (d+2)-0
        rw [Int.sub_zero]
        exact Int.dvd_trans (modulus_dvd (show 4≤weight (d+2)+3 by unfold weight; omega))
          (poly_numerator_high p hp (d+2) (by omega))
  obtain ⟨u,hu⟩ := eval_sameMod 16 (-1) q [cf q 0,cf q 1] h2
  have he : eval [cf q 0,cf q 1] (-1)=cf q 0-cf q 1 := by
    simp only [eval]
    grind only
  rw [he] at hu
  obtain ⟨v,hv⟩ := ha
  change eval q (-1)+eval q 0=16*v at hv
  rw [eval_zero] at hv
  have hl : cf q 1=8*slope p := numerator_linear p hp
  exact ⟨v-u,by change cf q 0=4*slope p+8*(v-u); omega⟩

end FiniteNumerator


namespace Z2

theorem mul_ofInt (a b : Int) : mul (ofInt a) (ofInt b)=ofInt (a*b) := by
  apply ext
  intro k
  exact (Int.mul_emod a b (modulus k)).symm

theorem res_zero_precision (a : Z2) : a.res 0=0 := by
  have h := a.bounds 0
  change 0≤a.res 0 ∧ a.res 0<1 at h
  omega

theorem vanishes_lower {x : Z2} {k l : Nat} (h : k≤l) (hz : x.res l=0) :
    x.res k=0 := by rw [← x.coherent h,hz,Int.zero_emod]

end Z2

namespace WSeries

local notation "cf" => WiesnerAveraging.coeff

private theorem coeff_num_res (a : WSeries 0) (d k : Nat) :
    ((numeratorComplete a).coeff d).res k=
      cf (averageNumerator (truncAt a k)) d % modulus k := rfl

private theorem completed_num_high (a : WSeries 0) (d : Nat) (hd : 2≤d) :
    ((numeratorComplete a).coeff d).res (weight d+3)=0 := by
  rw [coeff_num_res]
  exact Int.emod_eq_zero_of_dvd (poly_numerator_high _ (truncAt_filtered a _) d hd)

private theorem completed_num_linear (a : WSeries 0) :
    ((numeratorComplete a).coeff 1).res 3=0 := by
  rw [coeff_num_res,numerator_linear _ (truncAt_filtered a _)]
  exact Int.mul_emod_right _ _

private theorem residue_eval_add (a : WSeries 0) (s t : Int) (k : Nat) :
    (Z2.add (evaluate a s) (evaluate a t)).res k =
      (eval (truncAt a k) s+eval (truncAt a k) t)%modulus k :=
  (Int.add_emod _ _ _).symm

private theorem approximate_oddness (a : WSeries 0) (ho : OddComplete a) (k : Nat) :
    modulus k ∣ eval (averageNumerator (truncAt a k)) (-1)+
      eval (averageNumerator (truncAt a k)) 0 := by
  have hn := numerator_odd_complete a ho 0
  change evaluate (numeratorComplete a) (-1)=Z2.neg (evaluate (numeratorComplete a) 0) at hn
  have ho' : Z2.add (evaluate (numeratorComplete a) (-1)) (evaluate (numeratorComplete a) 0) =
      Z2.ofInt 0 := by
    rw [hn,Z2.add_comm,Z2.add_neg_self]
  have hr := congrArg (fun x : Z2 => x.res k) ho'
  change (Z2.add (evaluate (numeratorComplete a) (-1))
    (evaluate (numeratorComplete a) 0)).res k=0%modulus k at hr
  rw [Z2.add_res,evaluate_numerator,evaluate_numerator,residue_eval_add,residue_eval_add,
      Int.emod_add_emod,Int.add_emod_emod,Int.zero_emod] at hr
  apply Int.dvd_iff_emod_eq_zero.mpr
  simpa only [numerator_eval] using hr

private theorem approximation_at_four (a : WSeries 0) (ho : OddComplete a) :
    ∃ z : Int, cf (averageNumerator (truncAt a 4)) 0=4*slope (truncAt a 4)+8*z :=
  approx_constant _ (truncAt_filtered a 4) (approximate_oddness a ho 4)

private theorem completed_num_constant (a : WSeries 0) (ho : OddComplete a) :
    ((numeratorComplete a).coeff 0).res 2=0 := by
  obtain ⟨z,hz⟩ := approximation_at_four a ho
  rw [← ((numeratorComplete a).coeff 0).coherent (by decide : 2≤4),
    coeff_num_res,Int.emod_emod_of_dvd _ (modulus_dvd (by decide : 2≤4)),hz]
  apply Int.emod_eq_zero_of_dvd
  exact ⟨slope (truncAt a 4)+2*z,by change _=4*_; omega⟩

private theorem num_divisible4 (a : WSeries 0) (ho : OddComplete a) (d : Nat) :
    ((numeratorComplete a).coeff d).res 2=0 := by
  by_cases hz : d=0
  · subst d; exact completed_num_constant a ho
  by_cases h1 : d=1
  · subst d
    exact Z2.vanishes_lower (by decide : 2≤3) (completed_num_linear a)
  exact Z2.vanishes_lower (by omega : 2≤weight d+3) (completed_num_high a d (by omega))

/-- The completed normalized centered average on the base weighted filtration. -/
def averageComplete (a : WSeries 0) (ho : OddComplete a) : WSeries 0 where
  coeff d := Z2.divPow 2 ((numeratorComplete a).coeff d) (num_divisible4 a ho d)
  weighted d := by
    by_cases hz : d=0
    · subst d
      exact Z2.res_zero_precision _
    by_cases h1 : d=1
    · subst d
      change ((numeratorComplete a).coeff 1).res 3/modulus 2=0
      rw [completed_num_linear,Int.zero_ediv]
    change ((numeratorComplete a).coeff d).res (2+(weight d+0))/modulus 2=0
    rw [Z2.vanishes_lower
      (by omega : 2+(weight d+0)≤weight d+3) (completed_num_high a d (by omega)),
      Int.zero_ediv]

/-- The completed scalar \((g'(0)+g'(1))/4\), equivalently the first
coefficient of the unnormalized average divided by 8. -/
def slopeComplete (a : WSeries 0) : Z2 :=
  Z2.divPow 3 ((numeratorComplete a).coeff 1) (completed_num_linear a)

/-- The fixed odd linear line with a completed constant coefficient. -/
def lineComplete (x : Z2) : WSeries 0 where
  coeff
    | 0 => x
    | 1 => Z2.mul (Z2.ofInt (modulus 1)) x
    | _+2 => Z2.ofInt 0
  weighted d := by
    cases d with
    | zero => exact Z2.res_zero_precision _
    | succ d =>
      cases d with
      | zero =>
        change (Z2.mul (Z2.ofInt (modulus 1)) x).res (1+0)=0
        rw [Z2.mul_power_res,Z2.res_zero_precision,Int.mul_zero]
      | succ d => exact Int.zero_emod _

theorem average_complete_exact (a : WSeries 0) (ho : OddComplete a) :
    smul 0 (Z2.ofInt (modulus 2)) (averageComplete a ho)=numeratorComplete a := by
  apply ext
  intro d
  exact Z2.mul_divPow 2 ((numeratorComplete a).coeff d) (num_divisible4 a ho d)

theorem evaluate_average_complete (a : WSeries 0) (ho : OddComplete a) (t : Int) :
    Z2.mul (Z2.ofInt (modulus 2)) (evaluate (averageComplete a ho) t) =
      Z2.add (evaluate a (2*t)) (evaluate a (2*t+1)) := by
  rw [← evaluate_smul,average_complete_exact,evaluate_numerator]

theorem average_complete_odd (a : WSeries 0) (ho : OddComplete a) :
    OddComplete (averageComplete a ho) := by
  intro t
  apply Z2.mul_power_cancel 2
  rw [← evaluate_smul,average_complete_exact,Z2.mul_neg,← evaluate_smul,average_complete_exact]
  exact numerator_odd_complete a ho t

private theorem average_complete_linear (a : WSeries 0) (ho : OddComplete a) :
    (averageComplete a ho).coeff 1=Z2.mul (Z2.ofInt (modulus 1)) (slopeComplete a) := by
  apply Z2.mul_power_cancel 2
  have h := congrArg (fun a : WSeries 0 => a.coeff 1) (average_complete_exact a ho)
  change Z2.mul (Z2.ofInt (modulus 2)) ((averageComplete a ho).coeff 1)=
    (numeratorComplete a).coeff 1 at h
  rw [h,← Z2.mul_assoc,Z2.mul_ofInt,← modulus_add]
  exact (Z2.mul_divPow 3 _ _).symm

private theorem average_complete_constant (a : WSeries 0) (ho : OddComplete a) :
    ((averageComplete a ho).coeff 0).res 1=(slopeComplete a).res 1 := by
  change ((numeratorComplete a).coeff 0).res 3/modulus 2=
    ((numeratorComplete a).coeff 1).res 4/modulus 3
  obtain ⟨z,hz⟩ := approximation_at_four a ho
  rw [← ((numeratorComplete a).coeff 0).coherent (by decide : 3≤4),
    coeff_num_res a 0 4,coeff_num_res a 1 4,
    Int.emod_emod_of_dvd _ (modulus_dvd (by decide : 3≤4)),
    hz,numerator_linear _ (truncAt_filtered a 4)]
  change ((4*slope (truncAt a 4)+8*z)%8)/4=(8*slope (truncAt a 4)%16)/8
  rw [Int.add_mul_emod_self_left]
  have h4 := Int.mul_emod_mul_of_pos (a:=4) (slope (truncAt a 4)) 2 (by decide)
  have h8 := Int.mul_emod_mul_of_pos (a:=8) (slope (truncAt a 4)) 2 (by decide)
  change (4*slope (truncAt a 4))%8=4*(slope (truncAt a 4)%2) at h4
  change (8*slope (truncAt a 4))%16=8*(slope (truncAt a 4)%2) at h8
  rw [h4,h8,Int.mul_ediv_cancel_left _ (by decide),Int.mul_ediv_cancel_left _ (by decide)]

/-- Rank-one reduction after actual completion, not a finite-polynomial
hypothesis: every coefficient agrees with the fixed linear section one
full weighted filtration step beyond the input condition. -/
theorem completed_rank_one (a : WSeries 0) (ho : OddComplete a) (d : Nat) :
    ((averageComplete a ho).coeff d).res (weight d+1)=
      ((lineComplete (slopeComplete a)).coeff d).res (weight d+1) := by
  by_cases hz : d=0
  · subst d
    exact average_complete_constant a ho
  by_cases h1 : d=1
  · subst d
    rw [average_complete_linear]
    rfl
  obtain ⟨j,rfl⟩ : ∃j, d=j+2 := ⟨d-2,by omega⟩
  change ((numeratorComplete a).coeff (j+2)).res (2+(weight (j+2)+1))/modulus 2=0%modulus _
  rw [show 2+(weight (j+2)+1)=weight (j+2)+3 by omega,
    completed_num_high a _ (by omega),Int.zero_ediv,Int.zero_emod]

end WSeries

#print axioms WSeries.average_complete_exact
#print axioms WSeries.evaluate_average_complete
#print axioms WSeries.average_complete_odd
#print axioms WSeries.completed_rank_one

end WiesnerCompletion
