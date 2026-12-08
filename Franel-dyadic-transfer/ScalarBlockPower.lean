import ScalarExponential
import BinomialBlock

/-! A normalized 2^m-power approximation to the actual odd-block logarithm. -/
namespace WiesnerScalarBlock
open WiesnerCompletion WiesnerReciprocalSums WiesnerExponential
     WiesnerLogKernel WiesnerScalarExp WiesnerBlock

set_option maxHeartbeats 1000000

theorem zpow_add (x : Z2) (n m : Nat) :
    zpow x (n+m)=Z2.mul (zpow x n) (zpow x m) := by
  induction m with
  | zero => rw [Nat.add_zero,zpow,Z2.mul_comm,Z2.one_mul]
  | succ m ih =>
    rw [Nat.add_succ,zpow,ih,zpow,Z2.mul_assoc]

theorem zpow_composition (x : Z2) (n m : Nat) :
    zpow x (n*m)=zpow (zpow x n) m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Nat.mul_succ,zpow_add,ih,zpow]

theorem zpow_mul (x y : Z2) (n : Nat) :
    zpow (Z2.mul x y) n=Z2.mul (zpow x n) (zpow y n) := by
  induction n with
  | zero => exact (Z2.one_mul _).symm
  | succ n ih =>
    rw [zpow,zpow,zpow,ih]
    rw [Z2.mul_assoc (zpow x n),← Z2.mul_assoc (zpow y n),Z2.mul_comm (zpow y n) x,
      Z2.mul_assoc x,← Z2.mul_assoc (zpow x n)]

theorem zpow_ofInt (x : Int) (n : Nat) : zpow (Z2.ofInt x) n=Z2.ofInt (x^n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zpow,ih,Z2.mul_ofInt,Int.pow_succ]

private theorem pow_modulus (q n : Nat) : (modulus q)^n=modulus (q*n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Int.pow_succ,ih,← modulus_add,Nat.mul_succ]

private theorem ofInt_neg (x : Int) : Z2.ofInt (-x)=Z2.neg (Z2.ofInt x) := by
  apply Z2.ext
  intro k
  simp only [Z2.ofInt_res,Z2.neg_res]
  simpa only [Int.zero_sub] using (Int.sub_emod_emod 0 x (modulus k)).symm

private theorem neg_as_mul (x : Z2) : Z2.neg x=Z2.mul (Z2.ofInt (-1)) x := by
  have he := ofInt_neg 1
  rw [he,Z2.mul_comm,Z2.mul_neg,Z2.mul_comm,Z2.one_mul]

private theorem ofInt_add' (a b : Int) : Z2.ofInt (a+b)=Z2.add (Z2.ofInt a) (Z2.ofInt b) :=
  (WiesnerReciprocalSums.ofInt_add a b).symm

private theorem zero_mul' (x : Z2) : Z2.mul (Z2.ofInt 0) x=Z2.ofInt 0 := by
  rw [Z2.mul_comm,mul_zero]
private theorem zero_add' (x : Z2) : Z2.add (Z2.ofInt 0) x=x := by
  rw [Z2.add_comm,Z2.add_zero]

private theorem zsum_shift (f : Nat→Z2) (n : Nat) :
    zsum f (n+1)=Z2.add (f 0) (zsum (fun i=>f (i+1)) n) := by
  induction n with
  | zero => rw [zsum,Z2.add_comm]; rfl
  | succ n ih => rw [zsum,ih,zsum,Z2.add_assoc]

private theorem zsum_congr (f g : Nat→Z2) (n : Nat) (h : ∀j<n,f j=g j) :
    zsum f n=zsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem zsum_mul (x : Z2) (f : Nat→Z2) (n : Nat) :
    Z2.mul x (zsum f n)=zsum (fun j=>Z2.mul x (f j)) n := by
  induction n with
  | zero => exact mul_zero _
  | succ n ih => rw [zsum,Z2.mul_add,ih,zsum]

private theorem zsum_add (f g : Nat→Z2) (n : Nat) :
    zsum (fun j=>Z2.add (f j) (g j)) n=Z2.add (zsum f n) (zsum g n) := by
  induction n with
  | zero => exact (Z2.add_zero _).symm
  | succ n ih =>
    rw [zsum,ih,zsum,zsum]
    rw [Z2.add_assoc (zsum f n),←Z2.add_assoc (zsum g n),Z2.add_comm (zsum g n) (f n),
      Z2.add_assoc (f n),←Z2.add_assoc (zsum f n)]

private def bp (x : Z2) (n j : Nat) : Z2 :=
  Z2.mul (Z2.ofInt (choose n j:Int)) (zpow x j)

private theorem bp_zero (x : Z2) (n : Nat) : bp x n 0=Z2.ofInt 1 := by
  rw [bp,choose_zero]; exact Z2.one_mul _

private theorem bp_pascal (x : Z2) (n j : Nat) :
    bp x (n+1) (j+1)=Z2.add (bp x n (j+1)) (Z2.mul x (bp x n j)) := by
  unfold bp
  rw [choose,Int.natCast_add,ofInt_add',Z2.add_mul,Z2.add_comm]
  congr 1
  rw [zpow,← Z2.mul_assoc,Z2.mul_comm]

/-- Exact completed binomial expansion using the actual verified Pascal coefficients. -/
theorem completed_binomial (x : Z2) (n : Nat) :
    zpow (Z2.add (Z2.ofInt 1) x) n=zsum (bp x n) (n+1) := by
  induction n with
  | zero =>
    rw [zsum,bp_zero]
    exact (zero_add' _).symm
  | succ n ih =>
    rw [zpow,ih,Z2.mul_add,Z2.mul_comm (zsum (bp x n) (n+1)) (Z2.ofInt 1),
        Z2.one_mul,Z2.mul_comm (zsum (bp x n) (n+1)) x,zsum_mul]
    rw [zsum_shift (bp x (n+1)),bp_zero]
    have hb : zsum (fun j=>bp x (n+1) (j+1)) (n+1)=
        Z2.add (zsum (fun j=>bp x n (j+1)) (n+1))
          (zsum (fun j=>Z2.mul x (bp x n j)) (n+1)) := by
      rw [← zsum_add]
      exact zsum_congr _ _ _ (fun j _=>bp_pascal x n j)
    rw [hb,← Z2.add_assoc]
    have hs := zsum_shift (bp x n) (n+1)
    rw [bp_zero] at hs
    rw [← hs]
    have he : bp x n (n+1)=Z2.ofInt 0 := by rw [bp,choose_oob n (n+1) (by omega)]; exact zero_mul' _
    have hEq : zsum (bp x n) (n+1)=zsum (bp x n) (n+2) := by
      change zsum (bp x n) (n+1)=Z2.add (zsum (bp x n) (n+1)) (bp x n (n+1))
      rw [he,Z2.add_zero]
    rw [hEq]

theorem choose_weighted (n j : Nat) :
    (j+1)*choose (n+1) (j+1)=(n+1)*choose n j := by
  by_cases hj : j≤n
  · simp only [choose,Nat.mul_add,choose_adjacent]
    have h : j+1+(n-j)=n+1 := by omega
    rw [← Nat.add_mul,h]
  · rw [choose_oob _ _ (by omega),choose_oob _ _ (by omega),Nat.mul_zero,Nat.mul_zero]

private theorem pow_sign (j : Nat) : (-1:Int)^j*(-1:Int)^j=1 := by
  induction j with
  | zero => decide
  | succ j ih => rw [Int.pow_succ]; grind only

theorem scaled_sign_dvd (m j : Nat) (hj : j<2^m) :
    modulus m ∣ (factorial j:Int)*((choose (2^m-1) j:Int)-(-1:Int)^j) := by
  induction j with
  | zero => simp [factorial]
  | succ j ih =>
    have hI := ih (by omega)
    have hc := congrArg (fun a : Nat=>(a:Int)) (choose_adjacent (2^m-1) j)
    simp only [Int.natCast_mul,Int.natCast_add,Int.natCast_one] at hc
    have hd : (2^m-1-j)+(j+1)=2^m := by omega
    have hD := congrArg (fun a : Nat=>(a:Int)) hd
    simp only [Int.natCast_add,Int.natCast_one,Int.natCast_pow] at hD
    change ((2^m-1-j:Nat):Int)+((j:Int)+1)=modulus m at hD
    rw [factorial,Int.natCast_mul,Int.natCast_add,Int.natCast_one,Int.pow_succ]
    have h0 : (factorial j:Int)*((j:Int)+1)*
        ((choose (2^m-1) (j+1):Int)-(-1:Int)^j*(-1)) =
      (modulus m-((j:Int)+1))*((factorial j:Int)*((choose (2^m-1) j:Int)-(-1:Int)^j))+
        modulus m*((factorial j:Int)*(-1:Int)^j) := by grind only
    rw [h0]
    exact Int.dvd_add (Int.dvd_trans hI (Int.dvd_mul_left _ _)) (Int.dvd_mul_right _ _)

private theorem odd_nat_to_even (a : Nat) (h : a%2=1) : (2:Int)∣1-(a:Int) := by
  refine ⟨-((a/2:Nat):Int),?_⟩
  have he : a=2*(a/2)+1 := by omega
  have hc := congrArg (fun n : Nat=>(n:Int)) he
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_one] at hc
  change (a:Int)=2*((a/2:Nat):Int)+1 at hc
  omega

private theorem odd_factor_cancel (k o : Nat) (d : Int) (ho : o%2=1)
    (hd : modulus k ∣ (o:Int)*d) : modulus k∣d := by
  have h0 : (Z2.mul (Z2.ofInt (o:Int)) (Z2.ofInt d)).res k=0 := by
    rw [Z2.mul_ofInt,Z2.ofInt_res,Int.emod_eq_zero_of_dvd hd]
  let inv := oddInv (o:Int) (odd_nat_to_even o ho)
  have h1 : (Z2.mul inv (Z2.mul (Z2.ofInt (o:Int)) (Z2.ofInt d))).res k=0 := by
    rw [Z2.mul_res,h0,Int.mul_zero,Int.zero_emod]
  rw [← Z2.mul_assoc,Z2.mul_comm inv (Z2.ofInt (o:Int)),oddInv_exact,Z2.one_mul] at h1
  exact Int.dvd_iff_emod_eq_zero.mpr h1

/-- Binomial coefficients of the row 2^m-1 tend to alternating signs
at each fixed position, with an explicit common precision bound. -/
theorem binomial_sign_limit (m j k : Nat) (hj : j<2^m) (hm : k+j≤m) :
    modulus k∣(choose (2^m-1) j:Int)-(-1:Int)^j := by
  cases j with
  | zero => simp
  | succ j =>
    obtain ⟨e,o,he,ho,hf⟩ := factorial_decompose (j+1) (by omega)
    have hh := Int.dvd_trans (modulus_dvd (show e+k≤m by omega))
      (scaled_sign_dvd m (j+1) hj)
    have hf' := congrArg (fun n : Nat=>(n:Int)) hf
    simp only [Int.natCast_mul,Int.natCast_pow] at hf'
    change (factorial (j+1):Int)=modulus e*(o:Int) at hf'
    rw [hf',modulus_add,Int.mul_assoc] at hh
    exact odd_factor_cancel k o _ ho (Int.dvd_of_mul_dvd_mul_left (modulus_ne e) hh)

#print axioms completed_binomial
#print axioms choose_weighted
#print axioms binomial_sign_limit


/-- The scalar x = -2^q/(2i+1), so the actual factor is 1+x. -/
def blockIncrement (q i : Nat) : Z2 :=
  Z2.neg (Z2.mul (Z2.ofInt (modulus q)) (reciprocalValue 1 i))

def blockFactor (q i : Nat) : Z2 := Z2.add (Z2.ofInt 1) (blockIncrement q i)

private theorem exchange (a b c : Z2) :
    Z2.mul a (Z2.mul b c)=Z2.mul b (Z2.mul a c) := by
  rw [← Z2.mul_assoc,Z2.mul_comm a b,Z2.mul_assoc]

private theorem reciprocal_one_power (j i : Nat) :
    zpow (reciprocalValue 1 i) j=reciprocalValue j i := by
  unfold reciprocalValue
  rw [zpow,zpow,Z2.one_mul]

private theorem increment_power (q j i : Nat) (hq : 2≤q) :
    zpow (blockIncrement q i) (j+1)=
      Z2.mul (Z2.ofInt ((-1:Int)^j))
        (Z2.mul (Z2.ofInt ((j+1:Nat):Int)) (logScalarTerm q j i)) := by
  rw [blockIncrement,neg_as_mul,zpow_mul,zpow_ofInt,zpow_mul,zpow_ofInt,
      pow_modulus,reciprocal_one_power,scalar_term_exact q j i hq,Int.pow_succ]
  let T := Z2.mul (Z2.ofInt (modulus (q*(j+1)))) (reciprocalValue (j+1) i)
  change Z2.mul (Z2.ofInt ((-1:Int)^j*(-1))) T =
    Z2.mul (Z2.ofInt ((-1:Int)^j)) (Z2.neg T)
  rw [neg_as_mul T,← Z2.mul_assoc (Z2.ofInt ((-1:Int)^j)) (Z2.ofInt (-1)) T,
      Z2.mul_ofInt ((-1:Int)^j) (-1)]

private noncomputable def scaledTerm (q i m j : Nat) : Z2 :=
  Z2.mul (Z2.ofInt ((-1:Int)^j*(choose (2^m-1) j:Int))) (logScalarTerm q j i)

private theorem scaled_term_exact (q i m j : Nat) (hq : 2≤q) :
    bp (blockIncrement q i) (2^m) (j+1)=
      Z2.mul (Z2.ofInt (modulus m)) (scaledTerm q i m j) := by
  apply mul_nat_cancel (j+1) (by omega)
  have hm := Nat.two_pow_pos m
  have hc := choose_weighted (2^m-1) j
  rw [show (2^m-1)+1=2^m by omega] at hc
  have he := congrArg (fun n : Nat=>(n:Int)) hc
  simp only [Int.natCast_mul,Int.natCast_pow] at he
  change ((j+1:Nat):Int)*(choose (2^m) (j+1):Int)=
    modulus m*(choose (2^m-1) j:Int) at he
  rw [bp,← Z2.mul_assoc,Z2.mul_ofInt,he,← Z2.mul_ofInt,
    Z2.mul_assoc,increment_power q j i hq,scaledTerm,← Z2.mul_ofInt,
    exchange (Z2.ofInt ((j+1:Nat):Int)) (Z2.ofInt (modulus m)),
    Z2.mul_assoc (Z2.ofInt ((-1:Int)^j)) (Z2.ofInt (choose (2^m-1) j:Int)),
    exchange (Z2.ofInt ((j+1:Nat):Int)) (Z2.ofInt ((-1:Int)^j)),
    exchange (Z2.ofInt ((j+1:Nat):Int)) (Z2.ofInt (choose (2^m-1) j:Int)),
    exchange (Z2.ofInt (choose (2^m-1) j:Int)) (Z2.ofInt ((-1:Int)^j))]

noncomputable def powerLogApprox (q i m : Nat) : Z2 := zsum (scaledTerm q i m) (2^m)

theorem block_power_exact (q i m : Nat) (hq : 2≤q) :
    zpow (blockFactor q i) (2^m)=
      Z2.add (Z2.ofInt 1) (Z2.mul (Z2.ofInt (modulus m)) (powerLogApprox q i m)) := by
  rw [blockFactor,completed_binomial,zsum_shift,bp_zero,powerLogApprox,zsum_mul]
  congr 1
  exact zsum_congr _ _ _ (fun j _=>scaled_term_exact q i m j hq)

private theorem scalar_tail (q j i k : Nat) (hq : 2≤q) (hj : k≤j) :
    (logScalarTerm q j i).res k=0 := by
  have h := (log_gain q j hq).2
  rw [logScalarTerm,Z2.mul_res,Z2.ofInt_res,
    Int.emod_eq_zero_of_dvd (modulus_dvd (by omega : k≤logGain q j+1)),
    Int.zero_mul,Int.zero_emod]

private theorem scaled_tail (q j i k m : Nat) (hq : 2≤q) (hj : k≤j) :
    (scaledTerm q i m j).res k=0 := by
  rw [scaledTerm,Z2.mul_res,scalar_tail q j i k hq hj,Int.mul_zero,Int.zero_emod]

private theorem zsum_tail_at (f : Nat→Z2) (n m k : Nat) (hm : m≤n)
    (h : ∀ j, m≤j → (f j).res k=0) : (zsum f n).res k=(zsum f m).res k := by
  induction n with
  | zero =>
    have he : m=0 := by omega
    rw [he]
  | succ n ih =>
    by_cases he : m=n+1
    · rw [he]
    · have hn : m≤n := by omega
      rw [zsum,Z2.add_res,h n hn,Int.add_zero,(zsum f n).canonical,ih hn]

private theorem zsum_res_congr (f g : Nat→Z2) (n k : Nat)
    (h : ∀j<n,(f j).res k=(g j).res k) : (zsum f n).res k=(zsum g n).res k := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,Z2.add_res,Z2.add_res,
      ih (fun j hj=>h j (by omega)),h n (by omega)]

/-- Explicit normalized power limit: once m≥2k the power quotient
agrees with the scalar logarithm modulo 2^k. -/
theorem powerLogApprox_res (q i m k : Nat) (hq : 2≤q)
    (hm : 2*k≤m) : (powerLogApprox q i m).res k=(scalarLog q hq i).res k := by
  have hp : k≤2^m := by have ht : m<2^m := Nat.lt_two_pow_self; omega
  rw [powerLogApprox,zsum_tail_at _ _ _ _ hp
     (fun j hj=>scaled_tail q j i k m hq hj),scalarLog_at]
  apply zsum_res_congr
  intro j hj
  have h := binomial_sign_limit m j k (by omega) (by omega)
  have h2 : ((-1:Int)^j*(choose (2^m-1) j:Int))%modulus k=1%modulus k := by
    apply congr_residue
    rw [show (-1:Int)^j*(choose (2^m-1) j:Int)-1 =
      (-1:Int)^j*((choose (2^m-1) j:Int)-(-1:Int)^j) by
        have hS := pow_sign j
        grind only]
    exact Int.dvd_trans h (Int.dvd_mul_left _ _)
  rw [scaledTerm,Z2.mul_res,Z2.ofInt_res,h2]
  change (Z2.mul (Z2.ofInt 1) (logScalarTerm q j i)).res k=_
  rw [Z2.one_mul]

theorem block_power_log_congruence (q i m k : Nat) (hq : 2≤q) (hm : 2*k≤m) :
    (zpow (blockFactor q i) (2^m)).res (m+k)=
      (Z2.add (Z2.ofInt 1) (Z2.mul (Z2.ofInt (modulus m)) (scalarLog q hq i))).res (m+k) := by
  rw [block_power_exact q i m hq,Z2.add_res,Z2.add_res,Z2.mul_power_res,Z2.mul_power_res,
      powerLogApprox_res q i m k hq hm]

#print axioms block_power_exact
#print axioms powerLogApprox_res
#print axioms block_power_log_congruence

end WiesnerScalarBlock
