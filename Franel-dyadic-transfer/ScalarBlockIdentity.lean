import ScalarBlockPower

/-! Identification of the exponential of an odd-factor logarithm. -/
namespace WiesnerBlockIdentity
open WiesnerCompletion WiesnerReciprocalSums WiesnerConvolution WiesnerExponential
     WiesnerScalarExp WiesnerLogKernel WiesnerScalarBlock

set_option maxHeartbeats 1000000

private theorem mul_rem_left (a b m : Int) : ((a%m)*b)%m=(a*b)%m := by
  rw [Int.mul_emod (a%m) b m,Int.emod_emod,← Int.mul_emod]

private theorem mul_rem_right (a b m : Int) : (a*(b%m))%m=(a*b)%m := by
  rw [Int.mul_emod a (b%m) m,Int.emod_emod,← Int.mul_emod]

private theorem odd_residue_cancel (u x : Z2) (k : Nat) (hu : u.res 1=1)
    (hx : (Z2.mul u x).res k=0) : x.res k=0 := by
  by_cases h0 : k=0
  · subst k; exact Z2.res_zero_precision _
  have h1 : 1≤k := by omega
  let a : Int := u.res k
  have ha : a%2=1 := (u.coherent h1).trans hu
  have hd : (2:Int)∣1-a := ⟨-(a/2),by omega⟩
  have hA : (Z2.mul (Z2.ofInt a) x).res k=0 := by
    rw [Z2.mul_res,Z2.ofInt_res,u.canonical]
    exact hx
  have hi : (Z2.mul (oddInv a hd) (Z2.mul (Z2.ofInt a) x)).res k=0 := by
    rw [Z2.mul_res,hA,Int.mul_zero,Int.zero_emod]
  rwa [← Z2.mul_assoc,Z2.mul_comm (oddInv a hd) (Z2.ofInt a),oddInv_exact,Z2.one_mul] at hi

private theorem square_difference (x y : Z2) :
    Z2.mul (Z2.add x y) (Z2.sub x y)=Z2.sub (Z2.mul x x) (Z2.mul y y) := by
  apply Z2.ext
  intro k
  simp only [Z2.mul_res,Z2.add_res,Z2.sub_res,mul_rem_left,mul_rem_right]
  rw [← Int.sub_emod]
  congr 1
  grind only

/-- On 1+4Z2, squaring gains precisely one bit of residue agreement. -/
theorem square_cancel (k : Nat) (x y : Z2) (hx : x.res 2=1) (hy : y.res 2=1)
    (he : (Z2.mul x x).res (1+k)=(Z2.mul y y).res (1+k)) :
    x.res k=y.res k := by
  have hp : (Z2.add x y).res 2=2 := by rw [Z2.add_res,hx,hy]; rfl
  have h1 := (Z2.add x y).coherent (by decide : 1≤2)
  rw [hp] at h1
  have hz : (Z2.add x y).res 1=0 := h1.symm
  let u := Z2.divPow 1 (Z2.add x y) hz
  have hu : u.res 1=1 := by
    change (Z2.add x y).res 2/modulus 1=1
    rw [hp]; rfl
  have hm : (Z2.mul (Z2.add x y) (Z2.sub x y)).res (1+k)=0 := by
    rw [square_difference,Z2.sub_res,he,Int.sub_self,Int.zero_emod]
  have hscale : Z2.mul (Z2.ofInt (modulus 1)) u=Z2.add x y := Z2.mul_divPow _ _ _
  rw [← hscale,Z2.mul_assoc,Z2.mul_power_res] at hm
  have hprod : (Z2.mul u (Z2.sub x y)).res k=0 := Int.eq_of_mul_eq_mul_left (modulus_ne 1)
    (hm.trans (Int.mul_zero _).symm)
  have hd := odd_residue_cancel u (Z2.sub x y) k hu hprod
  rw [Z2.sub_res] at hd
  have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hd
  rwa [x.canonical,y.canonical] at hh

private theorem zpow_one (x : Z2) : zpow x 1=x := Z2.one_mul _
private theorem zpow_two (x : Z2) : zpow x 2=Z2.mul x x := by rw [zpow,zpow_one]

private theorem power_near_one (x : Z2) (hx : x.res 2=1) (n : Nat) :
    (zpow x n).res 2=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zpow,Z2.mul_res,ih,hx]; rfl

/-- Injectivity with an exact precision budget for repeated squares. -/
theorem repeated_square_cancel (m k : Nat) (x y : Z2) (hx : x.res 2=1) (hy : y.res 2=1)
    (he : (zpow x (2^m)).res (m+k)=(zpow y (2^m)).res (m+k)) :
    x.res k=y.res k := by
  induction m with
  | zero =>
    rwa [Nat.pow_zero,Nat.zero_add,zpow_one,zpow_one] at he
  | succ m ih =>
    apply ih
    rw [Nat.pow_succ,zpow_composition,zpow_composition,zpow_two,zpow_two,
        show m+1+k=1+(m+k) by omega] at he
    exact square_cancel (m+k) _ _ (power_near_one x hx _) (power_near_one y hy _) he

private theorem zpow_vanishes (x : Z2) (p n : Nat) (hx : x.res p=0) :
    (zpow x n).res (p*n)=0 := by
  induction n with
  | zero => exact Z2.res_zero_precision _
  | succ n ih =>
    rw [zpow,Nat.mul_succ]
    exact mul_vanishes ih hx

private theorem odd_factor_unit (j : Nat) : (Z2.ofInt (factOdd j:Int)).res 1=1 := by
  have hO := factOdd_odd j
  have he : factOdd j=2*(factOdd j/2)+1 := by omega
  have hC := congrArg (fun n : Nat=>(n:Int)) he
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_one] at hC
  change (factOdd j:Int)=2*((factOdd j/2:Nat):Int)+1 at hC
  change (factOdd j:Int)%2=1
  omega

private theorem precise_term_vanishes (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0)
    (p : Nat) (hxp : x.res p=0) (j : Nat) (hB : factTwos j≤p*(j+1)) :
    (scalarTerm q hq x hx (j+1)).res (p*(j+1)-factTwos j)=0 := by
  have he := scalarTerm_exact q hq x hx (j+1)
  have hf := congrArg (fun n:Nat=>(n:Int)) (fact_factor j)
  simp only [Int.natCast_mul,Int.natCast_pow] at hf
  change (factorial (j+1):Int)=modulus (factTwos j)*(factOdd j:Int) at hf
  rw [hf,← Z2.mul_ofInt,Z2.mul_assoc] at he
  let e := factTwos j
  let k := p*(j+1)-e
  let y := Z2.mul (Z2.ofInt (factOdd j:Int)) (scalarTerm q hq x hx (j+1))
  have h1 : (Z2.mul (Z2.ofInt (modulus e)) y).res (e+k)=0 := by
    unfold y e at *
    rw [he,show factTwos j+k=p*(j+1) by unfold k e; omega]
    exact zpow_vanishes x p _ hxp
  rw [Z2.mul_power_res] at h1
  apply odd_residue_cancel (Z2.ofInt (factOdd j:Int)) _ _ (odd_factor_unit j)
  exact Int.eq_of_mul_eq_mul_left (modulus_ne e) (h1.trans (Int.mul_zero _).symm)

private theorem tail_at (f : Nat→Z2) (n m k : Nat) (hm : m≤n)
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

private theorem scaled_small (m q : Nat) (x : Z2) (hx : x.res q=0) :
    (Z2.mul (Z2.ofInt (modulus m)) x).res q=0 := by
  rw [Z2.mul_res,hx,Int.mul_zero,Int.zero_emod]

private theorem term_one (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) :
    scalarTerm q hq x hx 1=x := by
  have h := scalarTerm_exact q hq x hx 1
  change Z2.mul (Z2.ofInt 1) (scalarTerm q hq x hx 1)=zpow x 1 at h
  rwa [Z2.one_mul,zpow_one] at h

theorem scalar_exp_near_one (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) :
    (scalarExp q hq x hx).res 2=1 := by
  rw [scalarExp_at,Z2.add_res]
  have hz : (zsum (fun j=>scalarTerm q hq x hx (j+1)) 2).res 2=0 :=
    zsum_vanishes _ _ _ (fun j _=>Z2.vanishes_lower (by omega : 2≤j+2) (scalarTerm_tail q hq x hx j))
  rw [hz,Int.add_zero]
  rfl

private theorem exp_arg_congr (q : Nat) (hq : 2≤q) {x y : Z2}
    (he : x=y) (hx : x.res q=0) (hy : y.res q=0) :
    scalarExp q hq x hx=scalarExp q hq y hy := by
  subst y
  rfl

theorem scalar_exp_dyadic (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) (m : Nat) :
    zpow (scalarExp q hq x hx) (2^m)=
      scalarExp q hq (Z2.mul (Z2.ofInt (modulus m)) x) (scaled_small m q x hx) := by
  induction m with
  | zero =>
    change zpow (scalarExp q hq x hx) 1=_
    rw [zpow_one]
    apply exp_arg_congr
    exact (Z2.one_mul _).symm
  | succ m ih =>
    rw [Nat.pow_succ,zpow_composition,zpow_two,ih,← scalarExp_add]
    apply exp_arg_congr
    rw [← Z2.add_mul,WiesnerReciprocalSums.ofInt_add]
    have h : modulus m+modulus m=modulus (m+1) := by
      rw [modulus_add]
      change modulus m+modulus m=modulus m*2
      omega
    rw [h]

theorem scalar_exp_scaled_congruence (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0)
    (m k : Nat) (hm : k≤m) :
    (scalarExp q hq (Z2.mul (Z2.ofInt (modulus m)) x) (scaled_small m q x hx)).res (m+k)=
      (Z2.add (Z2.ofInt 1) (Z2.mul (Z2.ofInt (modulus m)) x)).res (m+k) := by
  let y := Z2.mul (Z2.ofInt (modulus m)) x
  let hy : y.res q=0 := scaled_small m q x hx
  have hp : y.res (m+q)=0 := by
    change (Z2.mul (Z2.ofInt (modulus m)) x).res (m+q)=0
    rw [Z2.mul_power_res,hx,Int.mul_zero]
  by_cases h0 : m+k=0
  · rw [h0,Z2.res_zero_precision,Z2.res_zero_precision]
  change (scalarExp q hq y hy).res (m+k)=(Z2.add (Z2.ofInt 1) y).res (m+k)
  rw [scalarExp_at,Z2.add_res,Z2.add_res]
  have hh : (zsum (fun j=>scalarTerm q hq y hy (j+1)) (m+k)).res (m+k)=
      (zsum (fun j=>scalarTerm q hq y hy (j+1)) 1).res (m+k) := by
    apply tail_at _ _ _ _ (by omega)
    intro j hj
    have h2 := factTwos_le j
    have h3 := Nat.mul_le_mul_right (j+1) (show m+2≤m+q by omega)
    have h4 : m*1≤m*j := Nat.mul_le_mul_left m hj
    rw [Nat.mul_one] at h4
    have h5 : (m+2)*(j+1)=m*j+m+2*j+2 := by grind only
    rw [h5] at h3
    have he : m+k≤(m+q)*(j+1)-factTwos j := by omega
    exact Z2.vanishes_lower he (precise_term_vanishes q hq y hy (m+q) hp j (by omega))
  rw [hh,zsum,term_one]
  change ((Z2.ofInt 1).res (m+k)+(Z2.add (Z2.ofInt 0) y).res (m+k))%modulus (m+k)=_
  rw [Z2.add_comm (Z2.ofInt 0) y,Z2.add_zero]

#print axioms repeated_square_cancel
#print axioms scalar_exp_dyadic
#print axioms scalar_exp_scaled_congruence


private theorem increment_small (q i : Nat) : (blockIncrement q i).res q=0 := by
  rw [blockIncrement,Z2.neg_res,Z2.mul_res,Z2.ofInt_res,Int.emod_self,Int.zero_mul,Int.zero_emod]
  rfl

theorem block_factor_near_one (q : Nat) (hq : 2≤q) (i : Nat) :
    (blockFactor q i).res 2=1 := by
  rw [blockFactor,Z2.add_res,Z2.vanishes_lower hq (increment_small q i),Int.add_zero]
  rfl

theorem scalar_log_small (q : Nat) (hq : 2≤q) (i : Nat) :
    (scalarLog q hq i).res q=0 := by
  rw [scalarLog_at]
  apply zsum_vanishes
  intro j _
  have h := (log_gain q j hq).1
  rw [logScalarTerm,Z2.mul_res,Z2.ofInt_res,
    Int.emod_eq_zero_of_dvd (modulus_dvd (show q≤logGain q j+1 by omega)),
    Int.zero_mul,Int.zero_emod]

/-- Exact scalar inverse identification for each actual odd-block factor,
including the q=2 boundary. -/
theorem exp_log_factor (q : Nat) (hq : 2≤q) (i : Nat) :
    scalarExp q hq (scalarLog q hq i) (scalar_log_small q hq i)=blockFactor q i := by
  apply Z2.ext
  intro k
  let m := 2*k
  apply repeated_square_cancel m k _ _
    (scalar_exp_near_one q hq _ _) (block_factor_near_one q hq i)
  rw [scalar_exp_dyadic]
  have hm : k≤m := by unfold m; omega
  exact (scalar_exp_scaled_congruence q hq (scalarLog q hq i) (scalar_log_small q hq i) m k hm).trans
    (block_power_log_congruence q i m k hq (by unfold m; omega)).symm

private theorem scalar_exp_zero (q : Nat) (hq : 2≤q) :
    scalarExp q hq (Z2.ofInt 0) (Int.zero_emod _)=Z2.ofInt 1 := by
  apply Z2.ext
  intro k
  rw [scalarExp_at,Z2.add_res]
  have hz : (zsum (fun j=>scalarTerm q hq (Z2.ofInt 0) (Int.zero_emod _) (j+1)) k).res k=0 := by
    apply zsum_vanishes
    intro j _
    have h0 : scalarTerm q hq (Z2.ofInt 0) (Int.zero_emod _) (j+1)=Z2.ofInt 0 := by
      have hf (n : Nat) : 0<factorial n := by
        induction n with
        | zero => decide
        | succ n ih => exact Nat.mul_pos ih (by omega)
      apply mul_nat_cancel (factorial (j+1)) (hf _)
      rw [scalarTerm_exact,zpow,mul_zero,mul_zero]
    rw [h0,Z2.ofInt_res,Int.zero_emod]
  rw [hz,Int.add_zero,(Z2.ofInt 1).canonical]

def blockProduct (q : Nat) : Nat→Z2
  | 0=>Z2.ofInt 1
  | j+1=>Z2.mul (blockProduct q j) (blockFactor q j)

theorem log_sum_small (q : Nat) (hq : 2≤q) (n : Nat) :
    (zsum (scalarLog q hq) n).res q=0 :=
  zsum_vanishes _ _ _ (fun j _=>scalar_log_small q hq j)

theorem exp_log_sum (q : Nat) (hq : 2≤q) (n : Nat) :
    scalarExp q hq (zsum (scalarLog q hq) n) (log_sum_small q hq n)=blockProduct q n := by
  induction n with
  | zero => exact scalar_exp_zero q hq
  | succ n ih =>
    let x := zsum (scalarLog q hq) n
    let y := scalarLog q hq n
    have hx : x.res q=0 := log_sum_small q hq n
    have hy : y.res q=0 := scalar_log_small q hq n
    change scalarExp q hq (Z2.add x y) (log_sum_small q hq (n+1))=blockProduct q (n+1)
    rw [scalarExp_add q hq x y hx hy,blockProduct]
    congr 1
    exact exp_log_factor q hq n

/-- The completed weighted exponential of the logarithmic kernel evaluates
to the actual finite odd-block product at every natural endpoint. -/
theorem expLog_block_product (q c : Nat) (hq : 2≤q) (n : Nat) :
    WSeries.evaluate (expLog q c hq) (n:Int)=blockProduct q (n+c) := by
  rw [expLog,evaluate_exponential]
  have hh := logSeries_eval q c hq n
  calc
    _ = scalarExp q hq (zsum (scalarLog q hq) (n+c)) (log_sum_small q hq (n+c)) :=
      exp_arg_congr q hq hh _ _
    _ = _ := exp_log_sum q hq (n+c)

/-- The block-product correction is itself weighted in filtration q-1. -/
noncomputable def weightedBlockCorrection (q c : Nat) (hq : 2≤q) : WSeries (q-1) :=
  exponentialTail q hq (logSeries q c hq) (log_uniform_extra q c hq)

theorem weightedBlockCorrection_eval (q c : Nat) (hq : 2≤q) (n : Nat) :
    Z2.add (Z2.ofInt 1) (WSeries.evaluate (weightedBlockCorrection q c hq) (n:Int))=
      blockProduct q (n+c) := by
  rw [← expLog_block_product q c hq n,expLog,exponential,evaluate_completed_add,
      evaluate_const,WSeries.evaluate_toBase,weightedBlockCorrection]

#print axioms exp_log_factor
#print axioms expLog_block_product
#print axioms weightedBlockCorrection_eval

end WiesnerBlockIdentity
