import CompletedContraction

/-! The normalized completed contraction at every weighted filtration level. -/
namespace WiesnerCompletion
open WiesnerAveraging

set_option maxHeartbeats 1000000

namespace WSeries

local notation "cf" => WiesnerAveraging.coeff

private theorem translate_scaled_coeff (c a : Int) (p : P) (d : Nat) :
    cf (translate c (scale a p)) d=a*cf (translate c p) d := by
  induction p generalizing d with
  | nil => simp [scale,translate]
  | cons b p ih =>
    change cf (translate c ((a*b)::scale a p)) d = _
    cases d with
    | zero =>
      rw [translate_coeff_zero,translate_coeff_zero,ih]
      grind only
    | succ d =>
      rw [translate_coeff_succ,translate_coeff_succ,ih,ih]
      grind only

private theorem numerator_scaled_coeff (a : Int) (p : P) (d : Nat) :
    cf (averageNumerator (scale a p)) d=a*cf (averageNumerator p) d := by
  simp only [averageNumerator,coeff_dilate,coeff_add,coeff_scale,translate_scaled_coeff]
  grind only

private theorem truncAt_smul_sameMod {h : Nat} (a : WSeries h) (z : Z2) (k : Nat) :
    SameMod (modulus k) (truncAt (smul h z a) k) (scale (z.res k) (truncAt a k)) := by
  intro d
  rw [coeff_scale,truncAt,truncAt,coeff_truncPoly,coeff_truncPoly]
  by_cases hd : d<2*k
  · rw [if_pos hd,if_pos hd]
    change modulus k∣(z.res k*(a.coeff d).res k)%modulus k-z.res k*(a.coeff d).res k
    have hm := Int.dvd_self_sub_of_emod_eq
      (show (z.res k*(a.coeff d).res k)%modulus k =
        (z.res k*(a.coeff d).res k)%modulus k from rfl)
    simpa only [Int.neg_sub] using Int.dvd_neg.mpr hm
  · simp [hd]

/-- Homogeneity of the completed numerator in a completed scalar. -/
theorem numerator_smul {h : Nat} (a : WSeries h) (z : Z2) :
    numeratorComplete (smul h z a)=smul h z (numeratorComplete a) := by
  apply ext
  intro d
  apply Z2.ext
  intro k
  have hh := congr_residue (numerator_sameMod _ _ _ (truncAt_smul_sameMod a z k) d)
  rw [numerator_scaled_coeff] at hh
  change cf (averageNumerator (truncAt (smul h z a) k)) d % modulus k =
    (z.res k*(cf (averageNumerator (truncAt a k)) d % modulus k))%modulus k
  have he (x y m : Int) : (x*(y%m))%m=(x*y)%m := by
    rw [Int.mul_emod x (y%m) m,Int.emod_emod,← Int.mul_emod]
  rw [he]
  exact hh

/-- Embed a higher filtration level into the base level without changing its
coefficients or evaluation. -/
def toBase {h : Nat} (a : WSeries h) : WSeries 0 where
  coeff := a.coeff
  weighted d := Z2.vanishes_lower (by omega : weight d+0≤weight d+h) (a.weighted d)

theorem evaluate_toBase {h : Nat} (a : WSeries h) (t : Int) :
    evaluate (toBase a) t=evaluate a t := by
  apply Z2.ext
  intro k
  rfl

theorem numerator_toBase {h : Nat} (a : WSeries h) :
    numeratorComplete (toBase a)=toBase (numeratorComplete a) := by
  apply ext
  intro d
  apply Z2.ext
  intro k
  rfl

/-- Multiplication by 2^h identifies the base level with level h. -/
def raise (h : Nat) (a : WSeries 0) : WSeries h where
  coeff d := Z2.mul (Z2.ofInt (modulus h)) (a.coeff d)
  weighted d := by
    rw [Nat.add_comm (weight d) h,Z2.mul_power_res]
    have he := a.weighted d
    change (a.coeff d).res (weight d)=0 at he
    rw [he,Int.mul_zero]

def descend {h : Nat} (a : WSeries h) : WSeries 0 where
  coeff d := Z2.divPow h (a.coeff d)
    (Z2.vanishes_lower (by omega : h≤weight d+h) (a.weighted d))
  weighted d := by
    rw [Z2.divPow_res,show h+(weight d+0)=weight d+h by omega,a.weighted,Int.zero_ediv]

theorem raise_descend {h : Nat} (a : WSeries h) : raise h (descend a)=a := by
  apply ext
  intro d
  exact Z2.mul_divPow h _ (Z2.vanishes_lower (by omega : h≤weight d+h) (a.weighted d))

theorem toBase_raise (h : Nat) (a : WSeries 0) :
    toBase (raise h a)=smul 0 (Z2.ofInt (modulus h)) a := by
  apply ext
  intro d
  rfl

theorem evaluate_raise (h : Nat) (a : WSeries 0) (t : Int) :
    evaluate (raise h a) t=Z2.mul (Z2.ofInt (modulus h)) (evaluate a t) := by
  rw [← evaluate_toBase (raise h a) t,toBase_raise,evaluate_smul]

theorem descend_odd {h : Nat} (a : WSeries h) (ho : OddComplete a) :
    OddComplete (descend a) := by
  intro t
  apply Z2.mul_power_cancel h
  rw [← evaluate_raise,Z2.mul_neg,← evaluate_raise,raise_descend]
  exact ho t

theorem raise_odd (h : Nat) (a : WSeries 0) (ho : OddComplete a) :
    OddComplete (raise h a) := by
  intro t
  rw [evaluate_raise,evaluate_raise,ho,Z2.mul_neg]

theorem numerator_raise (h : Nat) (a : WSeries 0) :
    numeratorComplete (raise h a)=raise h (numeratorComplete a) := by
  have h1 := numerator_smul a (Z2.ofInt (modulus h))
  rw [← toBase_raise,← toBase_raise,numerator_toBase] at h1
  apply ext
  intro d
  exact congrArg (fun s : WSeries 0 => s.coeff d) h1

theorem raise_smul (h : Nat) (z : Z2) (a : WSeries 0) :
    smul h z (raise h a)=raise h (smul 0 z a) := by
  apply ext
  intro d
  change Z2.mul z (Z2.mul (Z2.ofInt (modulus h)) (a.coeff d))=
    Z2.mul (Z2.ofInt (modulus h)) (Z2.mul z (a.coeff d))
  rw [← Z2.mul_assoc,← Z2.mul_assoc,Z2.mul_comm z]

/-- The normalized centered average at arbitrary filtration level h. -/
def averageAt {h : Nat} (a : WSeries h) (ho : OddComplete a) : WSeries h :=
  raise h (averageComplete (descend a) (descend_odd a ho))

/-- The rank-one section at level h (the scalar is automatically a multiple
of 2^h by the explicit raising map). -/
def rankSectionAt {h : Nat} (a : WSeries h) : WSeries h :=
  raise h (lineComplete (slopeComplete (descend a)))

theorem averageAt_exact {h : Nat} (a : WSeries h) (ho : OddComplete a) :
    smul h (Z2.ofInt (modulus 2)) (averageAt a ho)=numeratorComplete a := by
  rw [averageAt,raise_smul,average_complete_exact,← numerator_raise,raise_descend]

theorem averageAt_odd {h : Nat} (a : WSeries h) (ho : OddComplete a) :
    OddComplete (averageAt a ho) :=
  raise_odd h _ (average_complete_odd _ _)

theorem evaluate_averageAt {h : Nat} (a : WSeries h) (ho : OddComplete a) (t : Int) :
    Z2.mul (Z2.ofInt (modulus 2)) (evaluate (averageAt a ho) t) =
      Z2.add (evaluate a (2*t)) (evaluate a (2*t+1)) := by
  rw [← evaluate_smul,averageAt_exact,evaluate_numerator]

/-- The complete weighted average contracts to rank one by one extra power of
two at each coefficient, for every starting filtration level. -/
theorem completed_rank_one_at {h : Nat} (a : WSeries h) (ho : OddComplete a) (d : Nat) :
    ((averageAt a ho).coeff d).res (weight d+h+1)=
      ((rankSectionAt a).coeff d).res (weight d+h+1) := by
  change (Z2.mul (Z2.ofInt (modulus h))
    ((averageComplete (descend a) (descend_odd a ho)).coeff d)).res (weight d+h+1)=
    (Z2.mul (Z2.ofInt (modulus h))
      ((lineComplete (slopeComplete (descend a))).coeff d)).res (weight d+h+1)
  rw [show weight d+h+1=h+(weight d+1) by omega,Z2.mul_power_res,Z2.mul_power_res,
    completed_rank_one (descend a) (descend_odd a ho) d]

theorem averageAt_coefficient_division {h : Nat} (a : WSeries h) (ho : OddComplete a) (d : Nat) :
    ∃ hz : ((numeratorComplete a).coeff d).res 2=0,
      (averageAt a ho).coeff d=Z2.divPow 2 ((numeratorComplete a).coeff d) hz := by
  have he := congrArg (fun s : WSeries h => s.coeff d) (averageAt_exact a ho)
  change Z2.mul (Z2.ofInt (modulus 2)) ((averageAt a ho).coeff d)=
    (numeratorComplete a).coeff d at he
  have hz : ((numeratorComplete a).coeff d).res 2=0 := by
    rw [← he,show (2:Nat)=2+0 by decide,Z2.mul_power_res,Z2.res_zero_precision,Int.mul_zero]
  refine ⟨hz,?_⟩
  apply Z2.mul_power_cancel 2
  rw [he,Z2.mul_divPow]

/-- Normalization loses two bits of precision, with an exact finite cutoff:
the output at precision k depends only on the first 2(k+2) input residues
at precision k+2. -/
theorem averageAt_local {h : Nat} (a b : WSeries h) (ha : OddComplete a) (hb : OddComplete b)
    (d k : Nat) (he : ∀ j<2*(2+k), (a.coeff j).res (2+k)=(b.coeff j).res (2+k)) :
    ((averageAt a ha).coeff d).res k=((averageAt b hb).coeff d).res k := by
  obtain ⟨za,ea⟩ := averageAt_coefficient_division a ha d
  obtain ⟨zb,eb⟩ := averageAt_coefficient_division b hb d
  rw [ea,eb,Z2.divPow_res,Z2.divPow_res,numerator_local a b d (2+k) he]

end WSeries

#print axioms WSeries.numerator_smul
#print axioms WSeries.evaluate_averageAt
#print axioms WSeries.completed_rank_one_at
#print axioms WSeries.averageAt_local

end WiesnerCompletion
