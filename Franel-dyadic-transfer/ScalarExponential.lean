import WeightedExponential

/-! Exact Taylor arithmetic for the scalar exponential in the completed ring. -/
namespace WiesnerScalarExp
open WiesnerAveraging WiesnerCompletion WiesnerReciprocalSums WiesnerConvolution WiesnerExponential

set_option maxHeartbeats 1000000

private theorem const_coeff_zero (x : Z2) : (const x).coeff 0=x := by
  change Z2.mul x (Z2.ofInt 1)=x
  rw [Z2.mul_comm,Z2.one_mul]

private theorem const_coeff_succ (x : Z2) (d : Nat) :
    (const x).coeff (d+1)=Z2.ofInt 0 := by
  change Z2.mul x (Z2.ofInt 0)=Z2.ofInt 0
  exact mul_zero x

private def constAt (q : Nat) (x : Z2) (hx : x.res q=0) : WSeries (q-1) :=
  WSeries.raise (q-1) (const (Z2.divPow (q-1) x (Z2.vanishes_lower (by omega) hx)))

private theorem constAt_eval (q : Nat) (x : Z2) (hx : x.res q=0) (t : Int) :
    WSeries.evaluate (constAt q x hx) t=x := by
  rw [constAt,WSeries.evaluate_raise,evaluate_const,Z2.mul_divPow]

private theorem constAt_uniform (q : Nat) (x : Z2) (hx : x.res q=0) :
    Uniform q (constAt q x hx) := by
  intro d
  cases d with
  | zero =>
    change (Z2.mul (Z2.ofInt (modulus (q-1))) ((const (Z2.divPow (q-1) x _)).coeff 0)).res q=0
    rw [const_coeff_zero,Z2.mul_divPow,hx]
  | succ d =>
    change (Z2.mul (Z2.ofInt (modulus (q-1))) ((const (Z2.divPow (q-1) x _)).coeff (d+1))).res q=0
    rw [const_coeff_succ,mul_zero]
    exact Int.zero_emod _

/-- The scalar Taylor coefficient x^n/n!, with exact quotient in Z2. -/
noncomputable def scalarTerm (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) : Nat→Z2
  | 0 => Z2.ofInt 1
  | j+1 => WSeries.evaluate (expTerm q hq (constAt q x hx) j) 0

theorem scalarTerm_exact (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) (n : Nat) :
    Z2.mul (Z2.ofInt (factorial n:Int)) (scalarTerm q hq x hx n)=zpow x n := by
  cases n with
  | zero => exact Z2.one_mul _
  | succ j =>
    rw [scalarTerm,expTerm_eval,constAt_eval]

private theorem nat_odd_inverse_arg (o : Nat) (ho : o%2=1) : (2:Int)∣1-(o:Int) := by
  refine ⟨-((o/2:Nat):Int),?_⟩
  have he : o=2*(o/2)+1 := by omega
  have hc := congrArg (fun n:Nat=>(n:Int)) he
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_one] at hc
  change (o:Int)=2*((o/2:Nat):Int)+1 at hc
  omega

/-- Every positive ordinary integer acts cancellatively in Z2, including
factorials; the odd factor is removed by its constructed inverse. -/
theorem mul_nat_cancel (n : Nat) (hn : 0<n) {x y : Z2}
    (h : Z2.mul (Z2.ofInt (n:Int)) x=Z2.mul (Z2.ofInt (n:Int)) y) : x=y := by
  obtain ⟨e,o,ho,hf⟩ := WiesnerSmallRows.odd_part n hn
  have hF := congrArg (fun a:Nat=>(a:Int)) hf
  simp only [Int.natCast_mul,Int.natCast_pow] at hF
  change (n:Int)=modulus e*(o:Int) at hF
  rw [hF,← Z2.mul_ofInt,Z2.mul_comm (Z2.ofInt (modulus e)) (Z2.ofInt (o:Int)),
      Z2.mul_assoc,Z2.mul_assoc] at h
  let i := oddInv (o:Int) (nat_odd_inverse_arg o ho)
  have hh := congrArg (fun z:Z2=>Z2.mul i z) h
  change Z2.mul i (Z2.mul (Z2.ofInt (o:Int)) (Z2.mul (Z2.ofInt (modulus e)) x))=
    Z2.mul i (Z2.mul (Z2.ofInt (o:Int)) (Z2.mul (Z2.ofInt (modulus e)) y)) at hh
  have hi : Z2.mul i (Z2.ofInt (o:Int))=Z2.ofInt 1 := by
    rw [Z2.mul_comm]; exact oddInv_exact _ _
  rw [← Z2.mul_assoc i,← Z2.mul_assoc i,hi,Z2.one_mul,Z2.one_mul] at hh
  exact Z2.mul_power_cancel e hh

private theorem factorial_pos (n : Nat) : 0<factorial n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos ih (by omega)

private theorem exchange (a b c : Z2) :
    Z2.mul a (Z2.mul b c)=Z2.mul b (Z2.mul a c) := by
  rw [← Z2.mul_assoc,Z2.mul_comm a b,Z2.mul_assoc]

/-- The exact Taylor recurrence (n+1)T_(n+1)(x)=x T_n(x). -/
theorem scalarTerm_step (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) (n : Nat) :
    Z2.mul (Z2.ofInt ((n+1:Nat):Int)) (scalarTerm q hq x hx (n+1))=
      Z2.mul x (scalarTerm q hq x hx n) := by
  apply mul_nat_cancel (factorial n) (factorial_pos n)
  rw [← Z2.mul_assoc (Z2.ofInt (factorial n:Int)),Z2.mul_ofInt,
    ← Int.natCast_mul,show factorial n*(n+1)=factorial (n+1) from rfl,scalarTerm_exact,
    exchange (Z2.ofInt (factorial n:Int)) x,scalarTerm_exact,zpow,Z2.mul_comm]

/-- Scalar exponential on q-adically small elements, with genuine completed
Taylor coefficients. -/
noncomputable def scalarExp (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) : Z2 :=
  WSeries.evaluate (exponential q hq (constAt q x hx) (constAt_uniform q x hx)) 0

theorem scalarExp_at (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) (k : Nat) :
    (scalarExp q hq x hx).res k=
      (Z2.add (Z2.ofInt 1) (zsum (fun j=>scalarTerm q hq x hx (j+1)) k)).res k :=
  exponential_eval_at q hq _ _ _ _

theorem evaluate_uniform {h : Nat} (q : Nat) (a : WSeries h) (ha : Uniform q a) (t : Int) :
    (WSeries.evaluate a t).res q=0 := by
  have he := WSeries.evaluate_local a (WSeries.zero h) t q (fun d _=>by
    rw [ha d]; exact (Int.zero_emod _).symm)
  have hz : WSeries.zero h=WSeries.ofPolynomial [] (by intro d; exact Int.dvd_zero _) := by
    apply WSeries.ext
    intro d
    rfl
  rw [hz,WSeries.evaluate_ofPolynomial] at he
  exact he

private theorem zsum_res_congr (f g : Nat→Z2) (n k : Nat) (h : ∀ j<n,(f j).res k=(g j).res k) :
    (zsum f n).res k=(zsum g n).res k := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [zsum,zsum,Z2.add_res,Z2.add_res,
      ih (fun j hj => h j (by omega)),h n (by omega)]

/-- The weighted convolution exponential specializes to the scalar
exponential at every integer evaluation point. -/
theorem evaluate_exponential (q : Nat) (hq : 2≤q) (a : WSeries (q-1)) (ha : Uniform q a) (t : Int) :
    WSeries.evaluate (exponential q hq a ha) t=
      scalarExp q hq (WSeries.evaluate a t) (evaluate_uniform q a ha t) := by
  apply Z2.ext
  intro k
  rw [exponential_eval_at,scalarExp_at,Z2.add_res,Z2.add_res]
  congr 1
  congr 1
  apply zsum_res_congr
  intro j _
  have h : WSeries.evaluate (expTerm q hq a j) t=
      scalarTerm q hq (WSeries.evaluate a t) (evaluate_uniform q a ha t) (j+1) := by
    apply mul_nat_cancel (factorial (j+1)) (factorial_pos _)
    rw [expTerm_eval,scalarTerm_exact]
  rw [h]

/-- Tail estimate for the actual scalar Taylor coefficient after all exact
divisions: n>0 contributes at least n+1 bits when q≥2. -/
theorem scalarTerm_tail (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) (j : Nat) :
    (scalarTerm q hq x hx (j+1)).res (j+2)=0 :=
  evaluate_uniform _ _ (expTerm_uniform q hq _ (constAt_uniform q x hx) j) 0

#print axioms mul_nat_cancel
#print axioms scalarTerm_step
#print axioms evaluate_exponential
#print axioms scalarTerm_tail


private theorem zsum_shift (f : Nat→Z2) (n : Nat) :
    zsum f (n+1)=Z2.add (f 0) (zsum (fun i=>f (i+1)) n) := by
  induction n with
  | zero =>
    change Z2.add (Z2.ofInt 0) (f 0)=Z2.add (f 0) (Z2.ofInt 0)
    rw [Z2.add_comm]
  | succ n ih =>
    rw [zsum,ih,zsum,Z2.add_assoc]

private theorem zsum_congr (f g : Nat→Z2) (n : Nat) (h : ∀ j<n,f j=g j) :
    zsum f n=zsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem zsum_mul (z : Z2) (f : Nat→Z2) (n : Nat) :
    Z2.mul z (zsum f n)=zsum (fun i=>Z2.mul z (f i)) n := by
  induction n with
  | zero => exact mul_zero _
  | succ n ih => rw [zsum,Z2.mul_add,ih,zsum]

private theorem zsum_add (f g : Nat→Z2) (n : Nat) :
    zsum (fun i=>Z2.add (f i) (g i)) n=Z2.add (zsum f n) (zsum g n) := by
  induction n with
  | zero => exact (Z2.add_zero _).symm
  | succ n ih =>
    rw [zsum,ih,zsum,zsum]
    rw [Z2.add_assoc (zsum f n),←Z2.add_assoc (zsum g n),Z2.add_comm (zsum g n) (f n),
      Z2.add_assoc (f n),←Z2.add_assoc (zsum f n)]

private theorem zero_left (a : Z2) : Z2.add (Z2.ofInt 0) a=a := by
  rw [Z2.add_comm,Z2.add_zero]

private theorem zero_left_mul (a : Z2) : Z2.mul (Z2.ofInt 0) a=Z2.ofInt 0 := by
  rw [Z2.mul_comm,mul_zero]

private theorem diagonal_step (q : Nat) (hq : 2≤q) (x y : Z2)
    (hx : x.res q=0) (hy : y.res q=0) (n : Nat) :
    let tx := scalarTerm q hq x hx
    let ty := scalarTerm q hq y hy
    let D := fun d => zsum (fun i=>Z2.mul (tx i) (ty (d-i))) (d+1)
    Z2.mul (Z2.ofInt ((n+1:Nat):Int)) (D (n+1))=Z2.add (Z2.mul x (D n)) (Z2.mul y (D n)) := by
  intro tx ty D
  rw [show D (n+1)=zsum (fun i=>Z2.mul (tx i) (ty (n+1-i))) (n+2) from rfl,zsum_mul]
  let f := fun (i:Nat)=>Z2.mul (Z2.ofInt (i:Int)) (Z2.mul (tx i) (ty (n+1-i)))
  let g := fun i=>Z2.mul (Z2.ofInt ((n+1-i:Nat):Int)) (Z2.mul (tx i) (ty (n+1-i)))
  have hs : zsum (fun i=>Z2.mul (Z2.ofInt ((n+1:Nat):Int))
        (Z2.mul (tx i) (ty (n+1-i)))) (n+2) =
      Z2.add (zsum f (n+2)) (zsum g (n+2)) := by
    rw [← zsum_add]
    apply zsum_congr
    intro i hi
    have he : ((n+1:Nat):Int)=(i:Int)+((n+1-i:Nat):Int) := by omega
    rw [he,← ofInt_add,Z2.add_mul]
  rw [hs]
  have hf : zsum f (n+2)=Z2.mul x (D n) := by
    unfold D
    rw [zsum_shift,show f 0=Z2.ofInt 0 from zero_left_mul _,zero_left,zsum_mul]
    apply zsum_congr
    intro j _
    change Z2.mul (Z2.ofInt ((j+1:Nat):Int)) (Z2.mul (tx (j+1)) (ty (n+1-(j+1))))=
      Z2.mul x (Z2.mul (tx j) (ty (n-j)))
    rw [show n+1-(j+1)=n-j by omega,← Z2.mul_assoc,show Z2.mul (Z2.ofInt ((j+1:Nat):Int))
      (tx (j+1))=Z2.mul x (tx j) from scalarTerm_step _ _ _ _ _, Z2.mul_assoc]
  rw [hf]
  have hg : zsum g (n+2)=Z2.mul y (D n) := by
    unfold D
    rw [zsum,show g (n+1)=Z2.ofInt 0 by
      change Z2.mul (Z2.ofInt ((n+1-(n+1):Nat):Int)) _=_
      rw [Nat.sub_self]; exact zero_left_mul _,Z2.add_zero,zsum_mul]
    apply zsum_congr
    intro j hj
    change Z2.mul (Z2.ofInt ((n+1-j:Nat):Int)) (Z2.mul (tx j) (ty (n+1-j)))=
      Z2.mul y (Z2.mul (tx j) (ty (n-j)))
    rw [show n+1-j=(n-j)+1 by omega,exchange,
      show Z2.mul (Z2.ofInt (((n-j)+1:Nat):Int))
        (ty ((n-j)+1))=Z2.mul y (ty (n-j)) from scalarTerm_step _ _ _ _ _,exchange]
  rw [hg]

theorem sum_input_small (q : Nat) (x y : Z2) (hx : x.res q=0) (hy : y.res q=0) :
    (Z2.add x y).res q=0 := by rw [Z2.add_res,hx,hy,Int.zero_add,Int.zero_emod]

/-- Exact Cauchy product identity for the scalar Taylor coefficients,
proved by the first-order factorial recurrence, not assumed. -/
theorem scalarTerm_add (q : Nat) (hq : 2≤q) (x y : Z2)
    (hx : x.res q=0) (hy : y.res q=0) (n : Nat) :
    scalarTerm q hq (Z2.add x y) (sum_input_small q x y hx hy) n=
      zsum (fun i=>Z2.mul (scalarTerm q hq x hx i) (scalarTerm q hq y hy (n-i))) (n+1) := by
  induction n with
  | zero =>
    change Z2.ofInt 1=Z2.add (Z2.ofInt 0) (Z2.mul (Z2.ofInt 1) (Z2.ofInt 1))
    rw [Z2.one_mul,zero_left]
  | succ n ih =>
    apply mul_nat_cancel (n+1) (by omega)
    rw [scalarTerm_step,ih]
    have hd := diagonal_step q hq x y hx hy n
    dsimp only at hd
    rw [hd,Z2.add_mul]

#print axioms scalarTerm_add


private def diagonals (n : Nat) (f : Nat→Nat→Z2) : Z2 :=
  zsum (fun d=>zsum (fun i=>f i (d-i)) (d+1)) n

private def triangleRows (n : Nat) (f : Nat→Nat→Z2) : Z2 :=
  zsum (fun i=>zsum (f i) (n-i)) n

private theorem diagonal_shift (f : Nat→Nat→Z2) (d : Nat) :
    zsum (fun i=>f i (d+1-i)) (d+2)=
      Z2.add (f 0 (d+1)) (zsum (fun i=>f (i+1) (d-i)) (d+1)) := by
  rw [zsum_shift,Nat.sub_zero]
  congr 1
  apply zsum_congr
  intro i _
  rw [show d+1-(i+1)=d-i by omega]

private theorem diagonal_rows (n : Nat) (f : Nat→Nat→Z2) :
    diagonals n f=triangleRows n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    let g := fun i j=>f (i+1) j
    have he : diagonals (n+1) f=Z2.add (zsum (f 0) (n+1)) (diagonals n g) := by
      unfold diagonals
      rw [zsum_shift]
      have h0 : zsum (fun i=>f i (0-i)) 1=f 0 0 := zero_left _
      rw [h0]
      have h1 : zsum (fun j=>zsum (fun i=>f i (j+1-i)) (j+1+1)) n=
          Z2.add (zsum (fun j=>f 0 (j+1)) n)
            (zsum (fun d=>zsum (fun i=>g i (d-i)) (d+1)) n) := by
        rw [← zsum_add]
        apply zsum_congr
        intro j _
        exact diagonal_shift f j
      rw [h1,← Z2.add_assoc,← zsum_shift]
    have hr : triangleRows (n+1) f=Z2.add (zsum (f 0) (n+1)) (triangleRows n g) := by
      unfold triangleRows
      rw [zsum_shift,Nat.sub_zero]
      congr 1
      apply zsum_congr
      intro i _
      rw [show n+1-(i+1)=n-i by omega]
    rw [he,hr,ih]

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

private theorem zsum_product (f g : Nat→Z2) (n m : Nat) :
    Z2.mul (zsum f n) (zsum g m)=
      zsum (fun i=>zsum (fun j=>Z2.mul (f i) (g j)) m) n := by
  rw [Z2.mul_comm,zsum_mul]
  apply zsum_congr
  intro i _
  rw [Z2.mul_comm,zsum_mul]

theorem scalarExp_at_all (q : Nat) (hq : 2≤q) (x : Z2) (hx : x.res q=0) (k : Nat) :
    (scalarExp q hq x hx).res k=(zsum (scalarTerm q hq x hx) (k+1)).res k := by
  rw [scalarExp_at,zsum_shift,scalarTerm]

private theorem term_vanishes_own_index (q : Nat) (hq : 2≤q)
    (a : Z2) (ha : a.res q=0) (i : Nat) :
    (scalarTerm q hq a ha i).res i=0 := by
  cases i with
  | zero => exact Z2.res_zero_precision _
  | succ i => exact Z2.vanishes_lower (by omega : i+1≤i+2) (scalarTerm_tail q hq a ha i)

/-- Additivity of the scalar p-adic exponential on the q-adically small
domain, from the proved Taylor convolution and an exact triangular cutoff. -/
theorem scalarExp_add (q : Nat) (hq : 2≤q) (x y : Z2) (hx : x.res q=0) (hy : y.res q=0) :
    scalarExp q hq (Z2.add x y) (sum_input_small q x y hx hy)=
      Z2.mul (scalarExp q hq x hx) (scalarExp q hq y hy) := by
  apply Z2.ext
  intro k
  rw [scalarExp_at_all,Z2.mul_res,scalarExp_at_all,scalarExp_at_all,← Z2.mul_res,zsum_product]
  let f := fun i j=>Z2.mul (scalarTerm q hq x hx i) (scalarTerm q hq y hy j)
  have hd : zsum (scalarTerm q hq (Z2.add x y) (sum_input_small q x y hx hy)) (k+1)=
      diagonals (k+1) f := by
    unfold diagonals
    apply zsum_congr
    intro d _
    exact scalarTerm_add q hq x y hx hy d
  rw [hd,diagonal_rows]
  unfold triangleRows
  apply zsum_res_congr
  intro i hi
  apply Eq.symm
  apply zsum_tail_at _ _ _ _ (by omega)
  intro j hj
  have hh : k≤i+j := by omega
  exact Z2.vanishes_lower hh (mul_vanishes
    (term_vanishes_own_index q hq x hx i)
    (term_vanishes_own_index q hq y hy j))

#print axioms scalarExp_add

end WiesnerScalarExp
