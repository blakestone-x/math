import ReciprocalSums

/-! Weighted logarithm interpolation for the dyadic odd block. -/
namespace WiesnerLogKernel
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums WiesnerReciprocalSums

set_option maxHeartbeats 1000000

private noncomputable def odd_data (j : Nat) :=
  WiesnerSmallRows.odd_part (j+1) (by omega)

noncomputable def twos (j : Nat) : Nat := Classical.choose (odd_data j)
noncomputable def odd (j : Nat) : Nat := Classical.choose (Classical.choose_spec (odd_data j))

theorem odd_is_odd (j : Nat) : (odd j)%2=1 :=
  (Classical.choose_spec (Classical.choose_spec (odd_data j))).1

theorem odd_factorization (j : Nat) : j+1=2^(twos j)*odd j :=
  (Classical.choose_spec (Classical.choose_spec (odd_data j))).2

private theorem twos_le (j : Nat) : twos j≤j := by
  have h2 : twos j+1≤2^(twos j) := by
    induction (twos j) with
    | zero => decide
    | succ n ih => rw [Nat.pow_succ]; omega
  have hp : 1≤odd j := by have he := odd_is_odd j; omega
  have hh := Nat.mul_le_mul_left (2^(twos j)) hp
  rw [Nat.mul_one,← odd_factorization] at hh
  omega

noncomputable def logGain (q j : Nat) : Nat := q*(j+1)-1-twos j

theorem log_gain (q j : Nat) (hq : 2≤q) :
    q-1≤logGain q j ∧ j+1≤logGain q j := by
  have he := twos_le j
  have hQ : 2*(j+1)≤q*(j+1) := Nat.mul_le_mul_right _ hq
  have hS : q*(0+1) + 2*j≤q*(j+1) := by
    rw [Nat.mul_succ q j,Nat.zero_add,Nat.mul_one]
    have hh : 2*j≤q*j := Nat.mul_le_mul_right _ hq
    omega
  unfold logGain
  omega

private theorem oddInv_arg (j : Nat) : (2:Int)∣1-(odd j:Int) := by
  refine ⟨-((odd j/2:Nat):Int),?_⟩
  have hs := odd_is_odd j
  have he : odd j=2*(odd j/2)+1 := by omega
  have hc := congrArg (fun n : Nat=>(n:Int)) he
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_one] at hc
  change (odd j:Int)=2*((odd j/2:Nat):Int)+1 at hc
  omega

noncomputable def oddDenInv (j : Nat) : Z2 := oddInv (odd j:Int) (oddInv_arg j)

noncomputable def logSeriesTerm (q c j : Nat) : WSeries 0 :=
  WSeries.toBase (WSeries.raise (logGain q j)
    (WSeries.smul 0 (Z2.neg (oddDenInv j)) (reciprocalSeries (j+1) c)))

noncomputable def logScalarTerm (q j i : Nat) : Z2 :=
  Z2.mul (Z2.ofInt (modulus (logGain q j+1)))
    (Z2.mul (Z2.neg (oddDenInv j)) (reciprocalValue (j+1) i))

private theorem mul_exchange (x y z : Z2) :
    Z2.mul x (Z2.mul y z)=Z2.mul y (Z2.mul x z) := by
  rw [← Z2.mul_assoc,Z2.mul_comm x y,Z2.mul_assoc]

/-- The scalar term really is -((2^q)/(2i+1))^(j+1)/(j+1), expressed
without assuming a field of fractions. -/
theorem scalar_term_exact (q j i : Nat) (hq : 2≤q) :
    Z2.mul (Z2.ofInt ((j+1:Nat):Int)) (logScalarTerm q j i) =
      Z2.neg (Z2.mul (Z2.ofInt (modulus (q*(j+1)))) (reciprocalValue (j+1) i)) := by
  have hO := congrArg (fun n : Nat => (n:Int)) (odd_factorization j)
  simp only [Int.natCast_mul,Int.natCast_pow] at hO
  change ((j+1:Nat):Int)=modulus (twos j)*(odd j:Int) at hO
  have hj : logGain q j+1+twos j=q*(j+1) := by
    have h2 := twos_le j
    have ht := Nat.mul_le_mul_right (j+1) hq
    unfold logGain
    omega
  rw [logScalarTerm,hO,← Z2.mul_ofInt,
    Z2.mul_assoc (Z2.ofInt (modulus (twos j))) (Z2.ofInt (odd j:Int)),
    mul_exchange (Z2.ofInt (odd j:Int)) (Z2.ofInt (modulus (logGain q j+1))),
    ← Z2.mul_assoc (Z2.ofInt (odd j:Int)),Z2.mul_neg,oddDenInv,oddInv_exact]
  have hNeg : Z2.mul (Z2.neg (Z2.ofInt 1)) (reciprocalValue (j+1) i)=
      Z2.neg (reciprocalValue (j+1) i) := by
    rw [Z2.mul_comm,Z2.mul_neg,Z2.mul_comm,Z2.one_mul]
  rw [hNeg,← Z2.mul_assoc,Z2.mul_ofInt,← modulus_add,
    show twos j+(logGain q j+1)=q*(j+1) by omega,Z2.mul_neg]

private theorem zsum_mul (a : Z2) (f : Nat→Z2) (n : Nat) :
    Z2.mul a (zsum f n)=zsum (fun i=>Z2.mul a (f i)) n := by
  induction n with
  | zero => exact mul_zero _
  | succ n ih => rw [zsum,Z2.mul_add,ih,zsum]

private theorem zsum_zero (n : Nat) : zsum (fun _=>Z2.ofInt 0) n=Z2.ofInt 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,Z2.add_zero,ih]

private theorem zsum_add (f g : Nat→Z2) (n : Nat) :
    zsum (fun i=>Z2.add (f i) (g i)) n=Z2.add (zsum f n) (zsum g n) := by
  induction n with
  | zero => exact (Z2.add_zero _).symm
  | succ n ih =>
    rw [zsum,ih,zsum,zsum]
    rw [Z2.add_assoc (zsum f n),←Z2.add_assoc (zsum g n),Z2.add_comm (zsum g n) (f n),
      Z2.add_assoc (f n),←Z2.add_assoc (zsum f n)]

private theorem zsum_swap (f : Nat→Nat→Z2) (n m : Nat) :
    zsum (fun i=>zsum (fun j=>f i j) m) n=
      zsum (fun j=>zsum (fun i=>f i j) n) m := by
  induction n with
  | zero => exact (zsum_zero m).symm
  | succ n ih =>
    change Z2.add (zsum (fun i=>zsum (fun j=>f i j) m) n) (zsum (fun j=>f n j) m)=
      zsum (fun j=>Z2.add (zsum (fun i=>f i j) n) (f n j)) m
    rw [ih,zsum_add]

private theorem zsum_res_congr (f g : Nat→Z2) (n k : Nat) (h : ∀ j<n,(f j).res k=(g j).res k) :
    (zsum f n).res k=(zsum g n).res k := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [zsum,zsum,Z2.add_res,Z2.add_res,
      ih (fun j hj => h j (by omega)),h n (by omega)]

theorem logSeriesTerm_eval (q c j n : Nat) :
    WSeries.evaluate (logSeriesTerm q c j) (n:Int)=
      zsum (logScalarTerm q j) (n+c) := by
  rw [logSeriesTerm,WSeries.evaluate_toBase,WSeries.evaluate_raise,
      WSeries.evaluate_smul,reciprocalSeries_eval]
  rw [mul_exchange (Z2.neg (oddDenInv j)) (Z2.ofInt 2),← Z2.mul_assoc,
    Z2.mul_ofInt]
  have he : modulus (logGain q j)*2=modulus (logGain q j+1) :=
    (modulus_add _ 1).symm
  rw [he,zsum_mul,zsum_mul]
  rfl

private theorem log_uniform (q c : Nat) (hq : 2≤q) :
    UniformTails (logSeriesTerm q c) id := by
  intro k j d hj
  change k≤j at hj
  let r := WSeries.raise (logGain q j)
    (WSeries.smul 0 (Z2.neg (oddDenInv j)) (reciprocalSeries (j+1) c))
  change (r.coeff d).res k=0
  have hb := (log_gain q j hq).2
  exact Z2.vanishes_lower (by omega : k≤weight d+logGain q j) (r.weighted d)

private noncomputable def logBase (q c : Nat) (hq : 2≤q) : WSeries 0 :=
  completeSum (logSeriesTerm q c) id (log_uniform q c hq)

private theorem wsum_zero_res (f : Nat→WSeries 0) (k d n : Nat)
    (h : ∀j<n, ((f j).coeff d).res k=0) : ((wsum f n).coeff d).res k=0 := by
  induction n with
  | zero => exact Int.zero_emod _
  | succ n ih =>
    change (((wsum f n).coeff d).res k+((f n).coeff d).res k)%modulus k=0
    rw [ih (fun j hj=>h j (by omega)),h n (by omega),Int.zero_add,Int.zero_emod]

/-- The actual interpolated logarithm series, with filtration q-1. -/
noncomputable def logSeries (q c : Nat) (hq : 2≤q) : WSeries (q-1) where
  coeff := (logBase q c hq).coeff
  weighted d := by
    let k := weight d+(q-1)
    change ((logBase q c hq).coeff d).res k=0
    rw [logBase,completeSum_at]
    apply wsum_zero_res
    intro j hj
    let r := WSeries.raise (logGain q j)
      (WSeries.smul 0 (Z2.neg (oddDenInv j)) (reciprocalSeries (j+1) c))
    change (r.coeff d).res k=0
    have he := (log_gain q j hq).1
    exact Z2.vanishes_lower (by unfold k; omega) (r.weighted d)

/-- The exact logarithm series evaluated at any endpoint, as a finite
prefix at each residue precision. -/
theorem logSeries_eval_at (q c : Nat) (hq : 2≤q) (n k : Nat) :
    (WSeries.evaluate (logSeries q c hq) (n:Int)).res k=
      (zsum (fun i=>zsum (fun j=>logScalarTerm q j i) k) (n+c)).res k := by
  change (WSeries.evaluate (logBase q c hq) (n:Int)).res k=_
  rw [logBase,completeSum_eval_at]
  have he : (fun j=>WSeries.evaluate (logSeriesTerm q c j) (n:Int)) =
      (fun j=>zsum (logScalarTerm q j) (n+c)) :=
    funext (fun j=>logSeriesTerm_eval q c j n)
  rw [he]
  exact congrArg (fun x : Z2=>x.res k) (zsum_swap _ _ _)

#print axioms scalar_term_exact
#print axioms logSeries_eval_at


private theorem scalar_tail_zero (q j i k : Nat) (hq : 2≤q) (hj : k≤j) :
    (logScalarTerm q j i).res k=0 := by
  have h := (log_gain q j hq).2
  rw [logScalarTerm,Z2.mul_res,Z2.ofInt_res,
    Int.emod_eq_zero_of_dvd (modulus_dvd (by omega : k≤logGain q j+1)),
    Int.zero_mul,Int.zero_emod]

private theorem scalar_partial (q i : Nat) (hq : 2≤q) (k n : Nat) (hn : k≤n) :
    (zsum (fun j=>logScalarTerm q j i) n).res k=
      (zsum (fun j=>logScalarTerm q j i) k).res k := by
  induction n with
  | zero =>
    have he : k=0 := by omega
    rw [he]
  | succ n ih =>
    by_cases hk : k=n+1
    · rw [hk]
    · have hh : k≤n := by omega
      rw [zsum,Z2.add_res,scalar_tail_zero q n i k hq hh,Int.add_zero,
          (zsum (fun j=>logScalarTerm q j i) n).canonical,ih hh]

private theorem scalar_cauchy (q i : Nat) (hq : 2≤q) :
    Z2.Cauchy (fun n=>zsum (fun j=>logScalarTerm q j i) n) := by
  intro k
  refine ⟨k,?_⟩
  intro n m hn hm
  exact (scalar_partial q i hq k n hn).trans (scalar_partial q i hq k m hm).symm

/-- The scalar 2-adic logarithm of 1-2^q/(2i+1) in compatible residues.
The exact Taylor coefficient relation is scalar_term_exact. -/
noncomputable def scalarLog (q : Nat) (hq : 2≤q) (i : Nat) : Z2 :=
  Z2.limit (fun n=>zsum (fun j=>logScalarTerm q j i) n) (scalar_cauchy q i hq)

theorem scalarLog_at (q : Nat) (hq : 2≤q) (i k : Nat) :
    (scalarLog q hq i).res k=(zsum (fun j=>logScalarTerm q j i) k).res k := by
  obtain ⟨n,hn⟩ := Z2.limit_tends (fun n=>zsum (fun j=>logScalarTerm q j i) n)
    (scalar_cauchy q i hq) k
  let N := max n k
  exact (hn N (Nat.le_max_left _ _)).symm.trans
    (scalar_partial q i hq k N (Nat.le_max_right _ _))

/-- The completed interpolated logarithm is the sum of the scalar
logarithms over every centered odd block at its natural endpoints. -/
theorem logSeries_eval (q c : Nat) (hq : 2≤q) (n : Nat) :
    WSeries.evaluate (logSeries q c hq) (n:Int)=
      zsum (scalarLog q hq) (n+c) := by
  apply Z2.ext
  intro k
  rw [logSeries_eval_at]
  apply zsum_res_congr
  intro i _
  exact (scalarLog_at q hq i k).symm

#print axioms logSeries_eval

end WiesnerLogKernel
