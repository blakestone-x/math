import ReciprocalSums

/-!
Convolution of completed weighted coefficient sequences. The product
preserves additive filtration and evaluates as the exact product.
-/
namespace WiesnerConvolution
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums WiesnerReciprocalSums

set_option maxHeartbeats 1000000

local notation "cf" => WiesnerAveraging.coeff

/-- Ordinary finite polynomial product, in the same padded-list representation. -/
def polyMul : P→P→P
  | [],_=>[]
  | a::p,q=>WiesnerAveraging.add (scale a q) (0::polyMul p q)

theorem eval_polyMul (p q : P) (t : Int) : eval (polyMul p q) t=eval p t*eval q t := by
  induction p with
  | nil => simp [polyMul,eval]
  | cons a p ih =>
    simp only [polyMul,eval_add,eval_scale,eval,ih]
    grind only

private theorem sum_zero (n : Nat) : sum n (fun _=>0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => change sum n (fun _=>0)+0=0; rw [Int.add_zero,ih]

private theorem sum_shift (n : Nat) (f : Nat→Int) :
    sum (n+1) f=f 0+sum n (fun j=>f (j+1)) := by
  induction n with
  | zero => change 0+f 0=f 0+0; grind only
  | succ n ih =>
    change sum (n+1) f+f (n+1)=f 0+(sum n (fun j=>f (j+1))+f (n+1))
    rw [ih,Int.add_assoc]

private theorem sum_congr (n : Nat) {f g : Nat→Int} (h : ∀ i<n, f i=g i) :
    sum n f=sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n f+f n=sum n g+g n
    rw [ih (fun j hj=>h j (by omega)),h n (by omega)]

theorem polyMul_coeff (p q : P) (d : Nat) :
    cf (polyMul p q) d=sum (d+1) (fun i=>cf p i*cf q (d-i)) := by
  induction p generalizing d with
  | nil =>
    change 0=sum (d+1) (fun i=>cf [] i*cf q (d-i))
    simp only [coeff_nil,Int.zero_mul,sum_zero]
  | cons a p ih =>
    cases d with
    | zero =>
      simp only [polyMul,coeff_add,coeff_scale,coeff_zero,Int.add_zero]
      change a*cf q 0=0+a*cf q 0
      rw [Int.zero_add]
    | succ d =>
      rw [polyMul,coeff_add,coeff_scale,coeff_succ,ih,
        sum_shift (d+1) (fun i=>cf (a::p) i*cf q (d+1-i)),coeff_zero,Nat.sub_zero]
      congr 1
      apply sum_congr
      intro j hj
      rw [coeff_succ,show d+1-(j+1)=d-j by omega]

/-- If two completed residues vanish at the given levels, their product
vanishes at the sum of those levels. -/
theorem mul_vanishes {a b : Z2} {h k : Nat} (ha : a.res h=0) (hb : b.res k=0) :
    (Z2.mul a b).res (h+k)=0 := by
  rw [Z2.mul_res]
  apply Int.emod_eq_zero_of_dvd
  rw [modulus_add]
  exact Int.mul_dvd_mul (Z2.res_divisible ha (by omega)) (Z2.res_divisible hb (by omega))

theorem zsum_vanishes (f : Nat→Z2) (n k : Nat) (hf : ∀ j<n,(f j).res k=0) :
    (zsum f n).res k=0 := by
  induction n with
  | zero => exact Int.zero_emod _
  | succ n ih =>
    rw [zsum,Z2.add_res,ih (fun j hj=>hf j (by omega)),hf n (by omega),Int.zero_add,Int.zero_emod]

theorem zsum_res (f : Nat→Z2) (n k : Nat) :
    (zsum f n).res k=(sum n (fun j=>(f j).res k))%modulus k := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [zsum,Z2.add_res,ih,Int.emod_add_emod]
    rfl

private theorem sum_mod (f g : Nat→Int) (n : Nat) (m : Int)
    (hf : ∀ j<n,f j%m=g j%m) : sum n f%m=sum n g%m := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (sum n f+f n)%m=(sum n g+g n)%m
    rw [Int.add_emod (sum n f),Int.add_emod (sum n g),
        ih (fun j hj=>hf j (by omega)),hf n (by omega)]

/-- Weighted completed convolution. The target filtration is the sum of the
two input filtrations and is proved directly on residue coefficients. -/
def convolve {h k : Nat} (p : WSeries h) (q : WSeries k) : WSeries (h+k) where
  coeff d := zsum (fun i=>Z2.mul (p.coeff i) (q.coeff (d-i))) (d+1)
  weighted d := by
    apply zsum_vanishes
    intro i hi
    have he : weight d+(h+k)≤(weight i+h)+(weight (d-i)+k) := by
      unfold weight
      omega
    exact Z2.vanishes_lower he (mul_vanishes (p.weighted i) (q.weighted (d-i)))

theorem convolve_coeff {h k : Nat} (p : WSeries h) (q : WSeries k) (d : Nat) :
    (convolve p q).coeff d=zsum (fun i=>Z2.mul (p.coeff i) (q.coeff (d-i))) (d+1) := rfl

private theorem truncAt_coeff_exact {h : Nat} (p : WSeries h) (m d : Nat) :
    cf (WSeries.truncAt p m) d=(p.coeff d).res m := by
  rw [WSeries.truncAt,coeff_truncPoly]
  by_cases hd : d<2*m
  · rw [if_pos hd]
  · rw [if_neg hd]
    exact (Z2.vanishes_lower (show m≤weight d+h by unfold weight; omega)
      (p.weighted d)).symm

theorem convolve_res {h k : Nat} (a : WSeries h) (b : WSeries k) (d m : Nat) :
    ((convolve a b).coeff d).res m =
      cf (polyMul (WSeries.truncAt a m) (WSeries.truncAt b m)) d % modulus m := by
  rw [convolve_coeff,zsum_res,polyMul_coeff]
  apply sum_mod
  intro j _
  rw [Z2.mul_res,truncAt_coeff_exact,truncAt_coeff_exact,Int.emod_emod]

/-- Evaluation of a weighted convoluted series is exact multiplication in
the compatible-residue ring. -/
theorem evaluate_convolve {h k : Nat} (a : WSeries h) (b : WSeries k) (t : Int) :
    WSeries.evaluate (convolve a b) t=Z2.mul (WSeries.evaluate a t) (WSeries.evaluate b t) := by
  apply Z2.ext
  intro m
  have hp : SameMod (modulus m) (WSeries.truncAt (convolve a b) m)
      (polyMul (WSeries.truncAt a m) (WSeries.truncAt b m)) := by
    intro d
    rw [truncAt_coeff_exact,convolve_res]
    let z := cf (polyMul (WSeries.truncAt a m) (WSeries.truncAt b m)) d
    have he : modulus m∣z-z%modulus m := Int.dvd_self_sub_of_emod_eq rfl
    exact Int.dvd_neg.mp (by simpa only [Int.neg_sub] using he)
  have he := congr_residue (eval_sameMod _ t _ _ hp)
  rw [eval_polyMul,Int.mul_emod] at he
  exact he

/-- Constant series, using the actual polynomial embedding. -/
def const (a : Z2) : WSeries 0 :=
  WSeries.smul 0 a (WSeries.ofPolynomial [1] (by
    intro d
    cases d with
    | zero => exact Int.one_dvd _
    | succ d => exact Int.dvd_zero _))

theorem evaluate_const (a : Z2) (t : Int) :
    WSeries.evaluate (const a) t=a := by
  rw [const,WSeries.evaluate_smul,WSeries.evaluate_ofPolynomial]
  change Z2.mul a (Z2.ofInt (1+t*0))=a
  rw [Int.mul_zero,Int.add_zero,Z2.mul_comm,Z2.one_mul]

/-- Build weighted powers without any rational coefficient ring. -/
def weightedPow {h : Nat} (a : WSeries h) : (n : Nat)→WSeries (h*n)
  | 0=>(by simpa only [Nat.mul_zero] using const (Z2.ofInt 1))
  | n+1=>(by simpa only [Nat.mul_succ] using convolve (weightedPow a n) a)

theorem weightedPow_eval {h : Nat} (a : WSeries h) (n : Nat) (t : Int) :
    WSeries.evaluate (weightedPow a n) t=zpow (WSeries.evaluate a t) n := by
  induction n with
  | zero =>
    exact evaluate_const _ _
  | succ n ih =>
    simp only [weightedPow,id_eq]
    rw [evaluate_convolve,ih,zpow]

#print axioms polyMul_coeff
#print axioms convolve_res
#print axioms evaluate_convolve
#print axioms weightedPow_eval

end WiesnerConvolution
