import ScalarBlockIdentity

/-! Exact completed affine reciprocal and the centered dyadic kernels. -/
namespace WiesnerCenteredKernels
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums WiesnerReciprocalSums
     WiesnerConvolution WiesnerExponential WiesnerScalarBlock WiesnerBlockIdentity
set_option maxHeartbeats 1000000

theorem odd_affine (t : Int) : (2:Int)∣1-(2*t+1) :=
  ⟨-t, by omega⟩

private theorem eval_truncPoly_sum (a : Nat→Int) (n : Nat) (t : Int) :
    eval (truncPoly a n) t=sum n (fun i=>a i*t^i) := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    have h : truncPoly a (n+1)=a 0::truncPoly (fun i=>a (i+1)) n := by
      simp [truncPoly,List.range_succ_eq_map,List.map_map,Function.comp_def]
    rw [h,eval,ih]
    have he (f : Nat→Int) (m : Nat) : sum (m+1) f=f 0+sum m (fun i=>f (i+1)) := by
      induction m with
      | zero => change 0+f 0=f 0+0; grind only
      | succ m hi =>
        change sum (m+1) f+f (m+1)=f 0+(sum m (fun i=>f (i+1))+f (m+1))
        rw [hi,Int.add_assoc]
    rw [he,Int.pow_zero,Int.mul_one]
    congr 1
    have hs (m : Nat) : t*sum m (fun i=>a (i+1)*t^i)=sum m (fun i=>a (i+1)*t^(i+1)) := by
      induction m with
      | zero => change t*0=0; exact Int.mul_zero _
      | succ m hi =>
        change t*(sum m (fun i=>a (i+1)*t^i)+a (m+1)*t^m)=
          sum m (fun i=>a (i+1)*t^(i+1))+a (m+1)*t^(m+1)
        rw [Int.mul_add,hi,Int.pow_succ]
        grind only
    exact hs n

private theorem pow_mul_int (a b : Int) (d : Nat) : (a*b)^d=a^d*b^d := by
  induction d with
  | zero => simp
  | succ d ih => rw [Int.pow_succ,Int.pow_succ a,Int.pow_succ b,ih]; grind only

private theorem weight_le_degree (d : Nat) : weight d≤d := by
  unfold weight
  omega

/-- The completed geometric series with coefficients `(-2)^d`. -/
def reciprocalAffineBase : WSeries 0 where
  coeff d := Z2.ofInt ((-2:Int)^d)
  weighted d := by
    rw [Z2.ofInt_res,Nat.add_zero]
    exact Int.emod_eq_zero_of_dvd
      (Int.dvd_trans (modulus_dvd (weight_le_degree d)) (even_pow_dvd _ ⟨-1, by decide⟩ d))

/-- Geometric interpolation is exact at each integer, including the negative
coordinates required by centered row transfer. -/
theorem evaluate_reciprocalAffineBase (t : Int) :
    WSeries.evaluate reciprocalAffineBase t=oddInv (2*t+1) (odd_affine t) := by
  apply Z2.ext
  intro k
  change eval (truncPoly (fun d => (-2:Int)^d % modulus k) (2*k)) t % modulus k =
    geom (1-(2*t+1)) k % modulus k
  have hmod : SameMod (modulus k)
      (truncPoly (fun d => (-2:Int)^d % modulus k) (2*k))
      (truncPoly (fun d => (-2:Int)^d) (2*k)) := by
    intro d
    rw [coeff_truncPoly,coeff_truncPoly]
    split
    · exact Int.dvd_neg.mp (by
        simpa only [Int.neg_sub] using Int.dvd_self_sub_of_emod_eq
          (show (-2:Int)^d%modulus k=(-2:Int)^d%modulus k from rfl))
    · exact Int.dvd_zero _
  rw [congr_residue (eval_sameMod _ t _ _ hmod),eval_truncPoly_sum]
  have hs (n : Nat) : sum n (fun i => (-2:Int)^i*t^i) = geom (1-(2*t+1)) n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change sum n (fun i => (-2:Int)^i*t^i)+(-2:Int)^n*t^n =
        geom (1-(2*t+1)) n+(1-(2*t+1))^n
      rw [ih,show 1-(2*t+1)=(-2)*t by omega,pow_mul_int]
  rw [hs]
  apply congr_residue
  exact sum_tail_dvd _ _ _ _ (by omega) (fun j hj =>
    Int.dvd_trans (modulus_dvd hj) (even_pow_dvd _ (odd_affine t) j))

/-- The actual centered reciprocal `1/(2(t+c)+1)` as a weighted series. -/
def reciprocalAffine (c : Int) : WSeries 0 :=
  WSeries.translateComplete reciprocalAffineBase c

theorem evaluate_reciprocalAffine (c t : Int) :
    WSeries.evaluate (reciprocalAffine c) t=oddInv (2*(t+c)+1) (odd_affine (t+c)) := by
  rw [reciprocalAffine,WSeries.evaluate_translation,evaluate_reciprocalAffineBase]

/-- The exact completed correction `D-1 = -2^q/(2(t+c)+1)`. -/
def weightedDCorrection (q : Nat) (c : Int) : WSeries q :=
  WSeries.raise q (WSeries.smul 0 (Z2.ofInt (-1)) (reciprocalAffine c))

theorem weightedDCorrection_eval (q : Nat) (c t : Int) :
    WSeries.evaluate (weightedDCorrection q c) t=
      Z2.neg (Z2.mul (Z2.ofInt (modulus q)) (oddInv (2*(t+c)+1) (odd_affine (t+c)))) := by
  rw [weightedDCorrection,WSeries.evaluate_raise,WSeries.evaluate_smul,evaluate_reciprocalAffine]
  have h : Z2.ofInt (-1)=Z2.neg (Z2.ofInt 1) := by
    apply Z2.ext
    intro k
    rw [Z2.ofInt_res,Z2.neg_res,Z2.ofInt_res]
    simpa only [Int.zero_emod,Int.zero_sub] using (Int.sub_emod 0 1 (modulus k))
  rw [h,Z2.mul_comm (Z2.neg _),Z2.mul_neg,
    Z2.mul_comm _ (Z2.ofInt 1),Z2.one_mul,Z2.mul_neg]

private theorem reciprocal_one (j : Nat) :
    reciprocalValue 1 j=oddInv (2*(j:Int)+1) (odd_affine j) := by
  unfold reciprocalValue
  exact Z2.one_mul _

theorem centeredD_eval (q c j : Nat) :
    Z2.add (Z2.ofInt 1) (WSeries.evaluate (weightedDCorrection q c) ((j:Int)-c))=blockFactor q j := by
  rw [weightedDCorrection_eval,blockFactor,blockIncrement,reciprocal_one]
  have h : (j:Int)-(c:Int)+(c:Int) = (j:Int) := by omega
  rw [h]

/-- The exact completed correction for the U product at a centered integer
coordinate. Translation must be performed before applying its endpoint theorem. -/
noncomputable def weightedUCorrection (q : Nat) (hq : 2≤q) (c : Int) : WSeries (q-1) :=
  WSeries.translateComplete (weightedBlockCorrection q 0 hq) c

theorem centeredU_eval (q c j : Nat) (hq : 2≤q) :
    Z2.add (Z2.ofInt 1) (WSeries.evaluate (weightedUCorrection q hq c) ((j:Int)-c))=blockProduct q j := by
  rw [weightedUCorrection,WSeries.evaluate_translation,show (j:Int)-(c:Int)+c=j by omega]
  simpa only [Nat.add_zero] using weightedBlockCorrection_eval q 0 hq j

#print axioms evaluate_reciprocalAffine
#print axioms centeredD_eval
#print axioms centeredU_eval

end WiesnerCenteredKernels
