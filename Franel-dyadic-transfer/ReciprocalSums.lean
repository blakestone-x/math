import WeightedPowerSums
import CompletedContractionLevels

/-! Odd reciprocals and uniformly convergent weighted sums in the residue completion. -/
namespace WiesnerReciprocalSums
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums

set_option maxHeartbeats 1000000

theorem sum_tail_dvd (f : Nat→Int) (m : Int) (i n : Nat) (hin : i≤n)
    (hf : ∀ j, i≤j → m∣f j) :
    m∣sum n f-sum i f := by
  induction n with
  | zero =>
    have hi : i=0 := by omega
    subst i
    simp
  | succ n ih =>
    by_cases hi : i=n+1
    · subst i
      simp
    · have hlo : i≤n := by omega
      have h1 := ih hlo
      have h2 := hf n hlo
      have hh := Int.dvd_add h1 h2
      change m∣sum n f+f n-sum i f
      rwa [show sum n f-sum i f+f n=sum n f+f n-sum i f by grind only] at hh

private theorem mul_pow_int (a b : Int) (i : Nat) : (a*b)^i=a^i*b^i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Int.pow_succ (a*b),Int.pow_succ a,Int.pow_succ b,ih]
    grind only

theorem even_pow_dvd (b : Int) (hb : (2:Int)∣b) (i : Nat) :
    modulus i∣b^i := by
  obtain ⟨s,hs⟩ := hb
  refine ⟨s^i,?_⟩
  rw [hs]
  exact mul_pow_int _ _ _

def geom (x : Int) (n : Nat) : Int := sum n (fun i=>x^i)

theorem geom_product (x : Int) (n : Nat) :
    (1-x)*geom x n=1-x^n := by
  induction n with
  | zero => change (1-x)*0=1-x^0; simp
  | succ n ih =>
    change (1-x)*(geom x n+x^n)=1-x^(n+1)
    rw [Int.pow_succ]
    grind only

/-- The inverse of an odd integer, constructed by finite geometric sums at
each compatible residue precision. -/
def oddInv (b : Int) (hb : (2:Int)∣1-b) : Z2 :=
  Z2.ofRaw (geom (1-b)) (by
    intro k l h
    apply congr_residue
    exact sum_tail_dvd _ _ _ _ h (fun j hj =>
      Int.dvd_trans (modulus_dvd hj) (even_pow_dvd _ hb j)))

theorem oddInv_exact (b : Int) (hb : (2:Int)∣1-b) :
    Z2.mul (Z2.ofInt b) (oddInv b hb)=Z2.ofInt 1 := by
  apply Z2.ext
  intro k
  change ((b%modulus k)*(geom (1-b) k%modulus k))%modulus k=1%modulus k
  rw [← Int.mul_emod]
  have he := geom_product (1-b) k
  have hh : b=1-(1-b) := by omega
  apply congr_residue
  have h0 : b*geom (1-b) k-1= -(1-b)^k := by grind only
  rw [h0,Int.dvd_neg]
  exact even_pow_dvd _ hb k

private theorem odd_nat_to_even (b : Nat) (hb : b%2=1) : (2:Int)∣1-(b:Int) := by
  refine ⟨-((b/2:Nat):Int),?_⟩
  have he : b=2*(b/2)+1 := by omega
  have hc := congrArg (fun n : Nat => (n:Int)) he
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_one] at hc
  change (b:Int)=2*((b/2:Nat):Int)+1 at hc
  omega

theorem ofInt_add (a b : Int) : Z2.add (Z2.ofInt a) (Z2.ofInt b)=Z2.ofInt (a+b) := by
  apply Z2.ext
  intro k
  exact (Int.add_emod _ _ _).symm

theorem mul_zero (a : Z2) : Z2.mul a (Z2.ofInt 0)=Z2.ofInt 0 := by
  apply Z2.ext
  intro k
  simp [Z2.mul_res]

/-- The weighted power-sum series with its odd denominator divided out in Z2. -/
noncomputable def powerSumSeries (d c : Nat) : WSeries (gain d) := by
  let h := weighted_centered_power_sum d c
  let o := Classical.choose h
  let hs := Classical.choose_spec h
  let p := Classical.choose hs.2
  let hp := (Classical.choose_spec hs.2).1
  exact WSeries.smul (gain d) (oddInv (o:Int) (odd_nat_to_even o hs.1))
    (WSeries.ofPolynomial p hp)

theorem powerSumSeries_eval (d c n : Nat) :
    WSeries.evaluate (powerSumSeries d c) (n:Int)=
      Z2.ofInt ((2:Int)^(d+1)*powerSum d (n+c)) := by
  unfold powerSumSeries
  dsimp only
  rw [WSeries.evaluate_smul,WSeries.evaluate_ofPolynomial]
  have hs := Classical.choose_spec (weighted_centered_power_sum d c)
  have he := (Classical.choose_spec hs.2).2 n
  rw [he]
  let o := Classical.choose (weighted_centered_power_sum d c)
  let v := (2:Int)^(d+1)*powerSum d (n+c)
  change Z2.mul (oddInv (o:Int) _) (Z2.ofInt ((o:Int)*(2:Int)^(d+1)*powerSum d (n+c)))=
    Z2.ofInt v
  have h1 : (o:Int)*(2:Int)^(d+1)*powerSum d (n+c)=(o:Int)*v := by unfold v; grind only
  rw [h1,← Z2.mul_ofInt,← Z2.mul_assoc,Z2.mul_comm (oddInv (o:Int) _) (Z2.ofInt (o:Int)),
    oddInv_exact,Z2.one_mul]

/-- Finite sums in the completed weighted module, for arbitrary summands. -/
def wsum {h : Nat} (f : Nat→WSeries h) : Nat→WSeries h
  | 0=>WSeries.zero h
  | n+1=>WSeries.add h (wsum f n) (f n)

def zsum (f : Nat→Z2) : Nat→Z2
  | 0=>Z2.ofInt 0
  | n+1=>Z2.add (zsum f n) (f n)

private theorem eval_add_complete {h : Nat} (a b : WSeries h) (t : Int) :
    WSeries.evaluate (WSeries.add h a b) t=Z2.add (WSeries.evaluate a t) (WSeries.evaluate b t) := by
  apply Z2.ext
  intro k
  have hQ : SameMod (modulus k) (WSeries.truncAt (WSeries.add h a b) k)
      (WiesnerAveraging.add (WSeries.truncAt a k) (WSeries.truncAt b k)) := by
    intro d
    rw [coeff_add,WSeries.truncAt,WSeries.truncAt,WSeries.truncAt,
      coeff_truncPoly,coeff_truncPoly,coeff_truncPoly]
    by_cases hd : d<2*k
    · rw [if_pos hd,if_pos hd,if_pos hd]
      change modulus k∣((a.coeff d).res k+(b.coeff d).res k)%modulus k-
        ((a.coeff d).res k+(b.coeff d).res k)
      have hm := Int.dvd_self_sub_of_emod_eq
        (show ((a.coeff d).res k+(b.coeff d).res k)%modulus k=
          ((a.coeff d).res k+(b.coeff d).res k)%modulus k from rfl)
      simpa only [Int.neg_sub] using Int.dvd_neg.mpr hm
    · simp [hd]
  have he := congr_residue (eval_sameMod _ t _ _ hQ)
  rw [eval_add,Int.add_emod] at he
  exact he

private theorem eval_zero_complete (h : Nat) (t : Int) :
    WSeries.evaluate (WSeries.zero h) t=Z2.ofInt 0 := by
  have hz : WSeries.zero h = WSeries.ofPolynomial [] (by intro d; exact Int.dvd_zero _) := by
    apply WSeries.ext
    intro d
    rfl
  rw [hz,WSeries.evaluate_ofPolynomial]
  rfl

theorem evaluate_wsum {h : Nat} (f : Nat→WSeries h) (n : Nat) (t : Int) :
    WSeries.evaluate (wsum f n) t = zsum (fun j=>WSeries.evaluate (f j) t) n := by
  induction n with
  | zero => exact eval_zero_complete _ _
  | succ n ih => rw [wsum,eval_add_complete,ih,zsum]

/-- Uniform summability is a finite cutoff at each residue precision, valid
simultaneously in all coefficient positions. -/
def UniformTails (f : Nat→WSeries 0) (cut : Nat→Nat) : Prop :=
  ∀ k j d, cut k≤j → ((f j).coeff d).res k=0

private theorem wsum_agree (f : Nat→WSeries 0) (cut : Nat→Nat) (hf : UniformTails f cut)
    (k d n : Nat) (hn : cut k≤n) :
    ((wsum f n).coeff d).res k=((wsum f (cut k)).coeff d).res k := by
  induction n with
  | zero =>
    have h : cut k=0 := by omega
    rw [h]
  | succ n ih =>
    by_cases h : cut k=n+1
    · rw [h]
    · have hl : cut k≤n := by omega
      change (((wsum f n).coeff d).res k+((f n).coeff d).res k)%modulus k=_
      rw [hf k n d hl,Int.add_zero,((wsum f n).coeff d).canonical,ih hl]

private theorem wsum_cauchy (f : Nat→WSeries 0) (cut : Nat→Nat) (hf : UniformTails f cut) :
    WSeries.CoefficientCauchy (wsum f) := by
  intro d k
  refine ⟨cut k,?_⟩
  intro n m hn hm
  exact (wsum_agree f cut hf k d n hn).trans (wsum_agree f cut hf k d m hm).symm

noncomputable def completeSum (f : Nat→WSeries 0) (cut : Nat→Nat) (hf : UniformTails f cut) :
    WSeries 0 := WSeries.coefficientLimit (wsum f) (wsum_cauchy f cut hf)

theorem completeSum_at (f : Nat→WSeries 0) (cut : Nat→Nat) (hf : UniformTails f cut)
    (k d : Nat) :
    ((completeSum f cut hf).coeff d).res k=((wsum f (cut k)).coeff d).res k := by
  obtain ⟨n,hn⟩ := WSeries.coefficientLimit_tends (wsum f) (wsum_cauchy f cut hf) d k
  let N := max n (cut k)
  exact (hn N (Nat.le_max_left _ _)).symm.trans
    (wsum_agree f cut hf k d N (Nat.le_max_right _ _))

theorem completeSum_eval_at (f : Nat→WSeries 0) (cut : Nat→Nat) (hf : UniformTails f cut)
    (k : Nat) (t : Int) :
    (WSeries.evaluate (completeSum f cut hf) t).res k =
      (zsum (fun j=>WSeries.evaluate (f j) t) (cut k)).res k := by
  rw [← evaluate_wsum]
  apply WSeries.evaluate_local
  intro d _
  exact completeSum_at f cut hf k d

#print axioms oddInv_exact
#print axioms powerSumSeries_eval
#print axioms completeSum_eval_at


/-- Coefficients of (1-X)^(-a), obtained by iterating prefix sums
rather than assuming a binomial-series formula. -/
def inverseCoeff : Nat → Nat → Int
  | 0,d => if d=0 then 1 else 0
  | a+1,d => sum (d+1) (inverseCoeff a)

def inversePoly (a n : Nat) (x : Int) : Int :=
  sum n (fun i => inverseCoeff a i*x^i)

private theorem inverseCoeff_zero (a : Nat) : inverseCoeff (a+1) 0=inverseCoeff a 0 := by
  change 0+inverseCoeff a 0=inverseCoeff a 0
  rw [Int.zero_add]

private theorem inverseCoeff_step (a n : Nat) :
    inverseCoeff (a+1) (n+1)=inverseCoeff (a+1) n+inverseCoeff a (n+1) := rfl

private theorem inversePoly_zeropower (n : Nat) (x : Int) : inversePoly 0 (n+1) x=1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change inversePoly 0 (n+1) x+inverseCoeff 0 (n+1)*x^(n+1)=1
    rw [ih]
    simp [inverseCoeff]

/-- Exact telescoping before the discarded term is set to zero modulo a
power of two. -/
theorem inversePoly_step (a n : Nat) (x : Int) :
    (1-x)*inversePoly (a+1) (n+1) x =
      inversePoly a (n+1) x-inverseCoeff (a+1) n*x^(n+1) := by
  induction n with
  | zero =>
    change (1-x)*(0+inverseCoeff (a+1) 0*x^0)=
      0+inverseCoeff a 0*x^0-inverseCoeff (a+1) 0*x^1
    rw [inverseCoeff_zero]
    simp
    grind only
  | succ n ih =>
    change (1-x)*(inversePoly (a+1) (n+1) x+inverseCoeff (a+1) (n+1)*x^(n+1))=
      inversePoly a (n+1) x+inverseCoeff a (n+1)*x^(n+1)-
        inverseCoeff (a+1) (n+1)*x^(n+1+1)
    rw [Int.pow_succ x (n+1)]
    have hh := inverseCoeff_step a n
    grind only

theorem inversePoly_mod (a k : Nat) (x : Int) (hx : (2:Int)∣x) :
    ((1-x)*inversePoly (a+1) k x)%modulus k=
      inversePoly a k x%modulus k := by
  cases k with
  | zero => simp [modulus]
  | succ k =>
    rw [inversePoly_step]
    apply congr_residue
    have hh : (inversePoly a (k+1) x-inverseCoeff (a+1) k*x^(k+1))-
        inversePoly a (k+1) x = -(inverseCoeff (a+1) k*x^(k+1)) := by grind only
    rw [hh,Int.dvd_neg]
    exact Int.dvd_trans (even_pow_dvd x hx (k+1)) (Int.dvd_mul_left _ _)

def zpow (x : Z2) : Nat→Z2
  | 0=>Z2.ofInt 1
  | n+1=>Z2.mul (zpow x n) x

private theorem oddInv_cancel_at (b : Int) (hb : (2:Int)∣1-b) (u v : Z2) (k : Nat)
    (h : (Z2.mul (Z2.ofInt b) u).res k=(Z2.mul (Z2.ofInt b) v).res k) :
    u.res k=v.res k := by
  have he (z : Z2) : Z2.mul (oddInv b hb) (Z2.mul (Z2.ofInt b) z)=z := by
    rw [← Z2.mul_assoc,Z2.mul_comm (oddInv b hb) (Z2.ofInt b),oddInv_exact,Z2.one_mul]
  have hh := congrArg (fun n : Int => ((oddInv b hb).res k*n)%modulus k) h
  change ((Z2.mul (oddInv b hb) (Z2.mul (Z2.ofInt b) u)).res k)=
    ((Z2.mul (oddInv b hb) (Z2.mul (Z2.ofInt b) v)).res k) at hh
  rwa [he,he] at hh

theorem inverse_power_res (b : Int) (hb : (2:Int)∣1-b) (a k : Nat) :
    (zpow (oddInv b hb) a).res k=inversePoly a k (1-b)%modulus k := by
  induction a with
  | zero =>
    cases k with
    | zero => exact Z2.res_zero_precision _
    | succ k => rw [inversePoly_zeropower]; rfl
  | succ a ih =>
    change (zpow (oddInv b hb) (a+1)).res k=
      (Z2.ofInt (inversePoly (a+1) k (1-b))).res k
    apply oddInv_cancel_at b hb
    have hp : Z2.mul (Z2.ofInt b) (zpow (oddInv b hb) (a+1))=zpow (oddInv b hb) a := by
      rw [zpow,Z2.mul_comm (zpow (oddInv b hb) a) _,← Z2.mul_assoc,oddInv_exact,Z2.one_mul]
    rw [hp,ih,Z2.mul_ofInt,Z2.ofInt_res]
    have hv := inversePoly_mod a k (1-b) hb
    have he : 1-(1-b)=b := by omega
    rw [he] at hv
    exact hv.symm

#print axioms inversePoly_step
#print axioms inverse_power_res


private theorem sum_congr (n : Nat) {f g : Nat→Int} (h : ∀ j<n,f j=g j) :
    sum n f=sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n f+f n=sum n g+g n
    rw [ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem sum_add (n : Nat) (f g : Nat→Int) :
    sum n (fun i=>f i+g i)=sum n f+sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n (fun i=>f i+g i)+(f n+g n)=sum n f+f n+(sum n g+g n)
    rw [ih]
    grind only

private theorem sum_scale (n : Nat) (c : Int) (f : Nat→Int) :
    sum n (fun i=>c*f i)=c*sum n f := by
  induction n with
  | zero => change 0=c*0; simp
  | succ n ih =>
    change sum n (fun i=>c*f i)+c*f n=c*(sum n f+f n)
    rw [ih]
    grind only

private theorem sum_zero (n : Nat) : sum n (fun _=>0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change sum n (fun _=>0)+0=0
    rw [Int.add_zero,ih]

private theorem sum_swap (n m : Nat) (f : Nat→Nat→Int) :
    sum n (fun i=>sum m (fun j=>f i j))=
      sum m (fun j=>sum n (fun i=>f i j)) := by
  induction n with
  | zero => exact (sum_zero m).symm
  | succ n ih =>
    change sum n (fun i=>sum m (fun j=>f i j))+sum m (fun j=>f n j)=
      sum m (fun j=>sum n (fun i=>f i j)+f n j)
    rw [ih,sum_add]

private theorem zsum_ofInt (f : Nat→Int) (n : Nat) :
    zsum (fun j=>Z2.ofInt (f j)) n=Z2.ofInt (sum n f) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,ih,ofInt_add]; rfl

private theorem zsum_res_congr (f g : Nat→Z2) (n k : Nat) (h : ∀ j<n,(f j).res k=(g j).res k) :
    (zsum f n).res k=(zsum g n).res k := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [zsum,zsum,Z2.add_res,Z2.add_res,
      ih (fun j hj => h j (by omega)),h n (by omega)]

noncomputable def reciprocalTerm (a c d : Nat) : WSeries 0 :=
  WSeries.toBase (WSeries.smul (gain d)
    (Z2.ofInt ((-1:Int)^d*inverseCoeff a d)) (powerSumSeries d c))

private theorem cut_gain (k d : Nat) (h : 4*(k+1)≤d) : k≤gain d := by
  unfold gain
  omega

theorem reciprocal_uniform (a c : Nat) :
    UniformTails (reciprocalTerm a c) (fun k=>4*(k+1)) := by
  intro k j d hj
  let p := WSeries.smul (gain j)
    (Z2.ofInt ((-1:Int)^j*inverseCoeff a j)) (powerSumSeries j c)
  change (p.coeff d).res k=0
  exact Z2.vanishes_lower (show k≤weight d+gain j from Nat.le_trans
      (cut_gain k j hj) (by omega)) (p.weighted d)

/-- The complete weighted series for twice the reciprocal-power sum,
with arbitrary nonnegative integer centering shift c. -/
noncomputable def reciprocalSeries (a c : Nat) : WSeries 0 :=
  completeSum (reciprocalTerm a c) (fun k=>4*(k+1)) (reciprocal_uniform a c)

theorem reciprocalTerm_eval (a c d n : Nat) :
    WSeries.evaluate (reciprocalTerm a c d) (n:Int)=
      Z2.ofInt (2*inverseCoeff a d*sum (n+c) (fun i=>(-2*(i:Int))^d)) := by
  rw [reciprocalTerm,WSeries.evaluate_toBase,WSeries.evaluate_smul,powerSumSeries_eval,Z2.mul_ofInt]
  have he : sum (n+c) (fun i=>(-2*(i:Int))^d)=(-2:Int)^d*powerSum d (n+c) := by
    unfold powerSum
    rw [← sum_scale]
    apply sum_congr
    intro i hi
    exact mul_pow_int _ _ _
  have hp : (-2:Int)^d=(-1:Int)^d*(2:Int)^d := by
    rw [show (-2:Int)=(-1)*2 by decide,mul_pow_int]
  rw [he,hp,Int.pow_succ (2:Int)]
  congr 1
  grind only

private theorem denom_odd (i : Nat) : (2:Int)∣1-(2*(i:Int)+1) := by
  exact ⟨-(i:Int),by omega⟩

def reciprocalValue (a i : Nat) : Z2 :=
  zpow (oddInv (2*(i:Int)+1) (denom_odd i)) a

theorem value_res (a i k : Nat) :
    (reciprocalValue a i).res k=inversePoly a k (-2*(i:Int))%modulus k := by
  rw [reciprocalValue,inverse_power_res,show 1-(2*(i:Int)+1) = -2*(i:Int) by omega]

private theorem poly_reduce_precision (a k m i : Nat) (hkm : k≤m) :
    inversePoly a m (-2*(i:Int))%modulus k=
      inversePoly a k (-2*(i:Int))%modulus k := by
  apply congr_residue
  exact sum_tail_dvd _ _ _ _ hkm (fun j hj =>
    Int.dvd_trans (modulus_dvd hj) (Int.dvd_trans
      (even_pow_dvd _ ⟨-(i:Int),by omega⟩ j) (Int.dvd_mul_left _ _)))

private theorem flat_terms (a c n L : Nat) :
    sum L (fun d=>2*inverseCoeff a d*sum (n+c) (fun i=>(-2*(i:Int))^d))=
      2*sum (n+c) (fun i=>inversePoly a L (-2*(i:Int))) := by
  calc
    _ = sum L (fun d=>sum (n+c) (fun i=>(2*inverseCoeff a d)*(-2*(i:Int))^d)) := by
      apply sum_congr
      intro d _
      exact (sum_scale _ _ _).symm
    _ = sum (n+c) (fun i=>sum L (fun d=>(2*inverseCoeff a d)*(-2*(i:Int))^d)) := sum_swap _ _ _
    _ = sum (n+c) (fun i=>2*inversePoly a L (-2*(i:Int))) := by
      apply sum_congr
      intro i _
      rw [inversePoly,← sum_scale]
      apply sum_congr
      intro d _
      grind only
    _ = _ := sum_scale _ _ _

/-- Exact evaluation of the completed weighted reciprocal-power sum
at every natural endpoint, for every reciprocal exponent. -/
theorem reciprocalSeries_eval (a c n : Nat) :
    WSeries.evaluate (reciprocalSeries a c) (n:Int)=
      Z2.mul (Z2.ofInt 2) (zsum (reciprocalValue a) (n+c)) := by
  apply Z2.ext
  intro k
  let L := 4*(k+1)
  have hL : k≤L := by unfold L; omega
  have hh := completeSum_eval_at (reciprocalTerm a c) (fun k=>4*(k+1))
    (reciprocal_uniform a c) k (n:Int)
  change (WSeries.evaluate (reciprocalSeries a c) (n:Int)).res k=
    (zsum (fun j=>WSeries.evaluate (reciprocalTerm a c j) (n:Int)) L).res k at hh
  rw [hh]
  have he : (fun j=>WSeries.evaluate (reciprocalTerm a c j) (n:Int)) =
      (fun d=>Z2.ofInt (2*inverseCoeff a d*sum (n+c) (fun i=>(-2*(i:Int))^d))) :=
    funext (fun d=>reciprocalTerm_eval a c d n)
  rw [he,zsum_ofInt,flat_terms,← Z2.mul_ofInt,Z2.mul_res,Z2.mul_res,← zsum_ofInt]
  congr 1
  congr 1
  apply zsum_res_congr
  intro j h
  rw [Z2.ofInt_res,value_res,poly_reduce_precision a k L j hL]

#print axioms reciprocalSeries_eval

end WiesnerReciprocalSums
