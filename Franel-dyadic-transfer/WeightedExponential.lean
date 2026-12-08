import WeightedConvolution
import LogKernel

/-!
Completed weighted exponential and its q=2 convergence boundary.
-/
namespace WiesnerExponential
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums WiesnerReciprocalSums
     WiesnerConvolution WiesnerLogKernel

set_option maxHeartbeats 1000000

def factorial : Nat→Nat
  | 0=>1
  | n+1=>factorial n*(n+1)

def oddProduct : Nat→Nat
  | 0=>1
  | n+1=>oddProduct n*(if (n+1)%2=1 then n+1 else 1)

theorem oddProduct_odd (n : Nat) : oddProduct n % 2=1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [oddProduct,Nat.mul_mod,ih]
    split
    · rename_i he
      rw [he]
    · decide

/-- Binary splitting of the factorial. -/
theorem factorial_split (n : Nat) :
    factorial n=2^(n/2)*factorial (n/2)*oddProduct n := by
  induction n with
  | zero => decide
  | succ n ih =>
    change factorial n*(n+1)=2^((n+1)/2)*factorial ((n+1)/2)*
      (oddProduct n*(if (n+1)%2=1 then n+1 else 1))
    by_cases ho : (n+1)%2=1
    · have hp : (n+1)/2=n/2 := by omega
      rw [if_pos ho,hp,ih]
      grind only
    · have hp : (n+1)/2=n/2+1 := by omega
      have hn : n+1=2*(n/2+1) := by omega
      rw [if_neg ho,hp,ih,Nat.pow_succ,factorial]
      grind only

/-- The dyadic order of n! is at most n-1, proved by splitting its even
and odd factors and strong induction, with the full odd part retained. -/
theorem factorial_decompose (n : Nat) (hn : 0<n) :
    ∃ e o : Nat, e<n ∧ o%2=1 ∧ factorial n=2^e*o := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases he : n=1
    · subst n
      exact ⟨0,1,by decide,by decide,by decide⟩
    · let m := n/2
      have hm1 : m<n := by unfold m; omega
      have hm2 : 0<m := by unfold m; omega
      obtain ⟨e,o,he,ho,hf⟩ := ih m hm1 hm2
      refine ⟨m+e,o*oddProduct n,?_,?_,?_⟩
      · unfold m at *
        omega
      · rw [Nat.mul_mod,ho,oddProduct_odd]
      · rw [factorial_split]
        change 2^m*factorial m*oddProduct n=2^(m+e)*(o*oddProduct n)
        rw [hf,Nat.pow_add]
        grind only

private noncomputable def factData (j : Nat) := factorial_decompose (j+1) (by omega)

noncomputable def factTwos (j : Nat) : Nat := Classical.choose (factData j)
noncomputable def factOdd (j : Nat) : Nat := Classical.choose (Classical.choose_spec (factData j))

theorem factTwos_le (j : Nat) : factTwos j≤j := by
  have h := (Classical.choose_spec (Classical.choose_spec (factData j))).1
  change factTwos j<j+1 at h
  omega

theorem factOdd_odd (j : Nat) : factOdd j%2=1 :=
  (Classical.choose_spec (Classical.choose_spec (factData j))).2.1

theorem fact_factor (j : Nat) : factorial (j+1)=2^(factTwos j)*factOdd j :=
  (Classical.choose_spec (Classical.choose_spec (factData j))).2.2

private theorem factOdd_even (j : Nat) : (2:Int)∣1-(factOdd j:Int) := by
  refine ⟨-((factOdd j/2:Nat):Int),?_⟩
  have h := factOdd_odd j
  have he : factOdd j=2*(factOdd j/2)+1 := by omega
  have hc := congrArg (fun a : Nat => (a:Int)) he
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_one] at hc
  change (factOdd j:Int)=2*((factOdd j/2:Nat):Int)+1 at hc
  omega

/-- Uniform (unweighted) coefficient divisibility. -/
def Uniform {h : Nat} (k : Nat) (a : WSeries h) : Prop :=
  ∀ d, (a.coeff d).res k=0

theorem uniform_convolve {h i : Nat} (k l : Nat) (a : WSeries h) (b : WSeries i)
    (ha : Uniform k a) (hb : Uniform l b) :
    Uniform (k+l) (convolve a b) := by
  intro d
  rw [convolve_coeff]
  exact zsum_vanishes _ _ _ (fun j _ => mul_vanishes (ha j) (hb (d-j)))

theorem uniform_weightedPow {h : Nat} (k : Nat) (a : WSeries h) (ha : Uniform k a) (n : Nat) :
    Uniform (k*n) (weightedPow a n) := by
  induction n with
  | zero =>
    intro d
    change ((weightedPow a 0).coeff d).res 0=0
    exact Z2.res_zero_precision _
  | succ n ih =>
    simp only [weightedPow,id_eq,Nat.mul_succ]
    exact uniform_convolve _ _ _ _ ih ha

theorem uniform_smul {h : Nat} (k : Nat) (x : Z2) (a : WSeries h) (ha : Uniform k a) :
    Uniform k (WSeries.smul h x a) := by
  intro d
  change (Z2.mul x (a.coeff d)).res k=0
  rw [Z2.mul_res,ha d,Int.mul_zero,Int.zero_emod]

/-- Exact division of every coefficient by 2^e, lowering the weighted
filtration by e. -/
def lowerBy {h : Nat} (a : WSeries h) (e : Nat) (he : e≤h) : WSeries (h-e) where
  coeff d := Z2.divPow e (a.coeff d)
    (Z2.vanishes_lower (by omega : e≤weight d+h) (a.weighted d))
  weighted d := by
    rw [Z2.divPow_res,show e+(weight d+(h-e))=weight d+h by omega,a.weighted,Int.zero_ediv]

theorem uniform_lowerBy {h : Nat} (a : WSeries h) (e k : Nat) (he : e≤h) (hek : e≤k)
    (hu : Uniform k a) : Uniform (k-e) (lowerBy a e he) := by
  intro d
  change (a.coeff d).res (e+(k-e))/modulus e=0
  rw [show e+(k-e)=k by omega,hu d,Int.zero_ediv]

theorem evaluate_lowerBy {h : Nat} (a : WSeries h) (e : Nat) (he : e≤h) (t : Int) :
    Z2.mul (Z2.ofInt (modulus e)) (WSeries.evaluate (lowerBy a e he) t)=
      WSeries.evaluate a t := by
  have hh : WSeries.smul 0 (Z2.ofInt (modulus e)) (WSeries.toBase (lowerBy a e he))=
      WSeries.toBase a := by
    apply WSeries.ext
    intro d
    exact Z2.mul_divPow e (a.coeff d) (Z2.vanishes_lower (by omega : e≤weight d+h) (a.weighted d))
  have hv := congrArg (fun x : WSeries 0=>WSeries.evaluate x t) hh
  change WSeries.evaluate (WSeries.smul 0 (Z2.ofInt (modulus e)) (WSeries.toBase (lowerBy a e he))) t=
    WSeries.evaluate (WSeries.toBase a) t at hv
  rw [WSeries.evaluate_smul,WSeries.evaluate_toBase,WSeries.evaluate_toBase] at hv
  exact hv

private theorem evaluate_zero_coeff {h : Nat} (a : WSeries h) :
    WSeries.evaluate a 0=a.coeff 0 := by
  apply Z2.ext
  intro k
  change eval (WSeries.truncAt a k) 0%modulus k=(a.coeff 0).res k
  rw [eval_zero,WSeries.truncAt,coeff_truncPoly]
  by_cases hk : 0<2*k
  · rw [if_pos hk,(a.coeff 0).canonical]
  · have he : k=0 := by omega
    rw [if_neg hk,Int.zero_emod,he,Z2.res_zero_precision]

private theorem all_log_terms_at_q (q : Nat) (hq : 2≤q) (i : Nat) :
    (scalarLog q hq i).res q=0 := by
  rw [scalarLog_at]
  apply zsum_vanishes
  intro j hj
  have hg := (log_gain q j hq).1
  rw [logScalarTerm,Z2.mul_res,Z2.ofInt_res,
    Int.emod_eq_zero_of_dvd (modulus_dvd (by omega : q≤logGain q j+1)),
    Int.zero_mul,Int.zero_emod]

/-- The key q=2 boundary: not merely weighted filtration q-1, but uniform
divisibility by 2^q in every coefficient of the actual logarithm. -/
theorem log_uniform_extra (q c : Nat) (hq : 2≤q) :
    Uniform q (logSeries q c hq) := by
  intro d
  by_cases hd : d=0
  · subst d
    rw [← evaluate_zero_coeff,show (0:Int)=(0:Nat) by rfl,logSeries_eval]
    apply zsum_vanishes
    intro i _
    exact all_log_terms_at_q q hq i
  · exact Z2.vanishes_lower (show q≤weight d+(q-1) by unfold weight; omega)
      ((logSeries q c hq).weighted d)

#print axioms factorial_decompose
#print axioms evaluate_lowerBy
#print axioms log_uniform_extra


private theorem term_grades (q j : Nat) (hq : 2≤q) :
    factTwos j≤(q-1)*(j+1) ∧
    q-1≤(q-1)*(j+1)-factTwos j ∧ j+2≤q*(j+1)-factTwos j := by
  have he := factTwos_le j
  have h1 : 1*j≤(q-1)*j := Nat.mul_le_mul_right j (by omega)
  have h2 : 2*(j+1)≤q*(j+1) := Nat.mul_le_mul_right _ hq
  rw [Nat.one_mul] at h1
  rw [Nat.mul_succ (q-1) j]
  omega

/-- The positive-degree Taylor term of the weighted completed exponential:
index j represents L^(j+1)/(j+1)!. -/
noncomputable def expTerm (q : Nat) (hq : 2≤q) (a : WSeries (q-1)) (j : Nat) : WSeries 0 :=
  WSeries.toBase (WSeries.smul ((q-1)*(j+1)-factTwos j)
    (oddInv (factOdd j:Int) (factOdd_even j))
    (lowerBy (weightedPow a (j+1)) (factTwos j) (term_grades q j hq).1))

theorem expTerm_weighted (q : Nat) (hq : 2≤q) (a : WSeries (q-1)) (j d : Nat) :
    ((expTerm q hq a j).coeff d).res (weight d+(q-1))=0 := by
  let b := WSeries.smul ((q-1)*(j+1)-factTwos j)
    (oddInv (factOdd j:Int) (factOdd_even j))
    (lowerBy (weightedPow a (j+1)) (factTwos j) (term_grades q j hq).1)
  change (b.coeff d).res (weight d+(q-1))=0
  have hc := (term_grades q j hq).2.1
  exact Z2.vanishes_lower (by omega) (b.weighted d)

theorem expTerm_uniform (q : Nat) (hq : 2≤q) (a : WSeries (q-1)) (hu : Uniform q a) (j : Nat) :
    Uniform (j+2) (expTerm q hq a j) := by
  let b := lowerBy (weightedPow a (j+1)) (factTwos j) (term_grades q j hq).1
  have he := (term_grades q j hq).2.2
  have hb : Uniform (q*(j+1)-factTwos j) b :=
    uniform_lowerBy _ _ _ _ (by omega) (uniform_weightedPow q a hu (j+1))
  have hh := uniform_smul (q*(j+1)-factTwos j)
    (oddInv (factOdd j:Int) (factOdd_even j)) b hb
  intro d
  exact Z2.vanishes_lower he (hh d)

/-- The Taylor quotient is exact in the completed ring: multiplication by
the whole factorial recovers the exact evaluated power. -/
theorem expTerm_eval (q : Nat) (hq : 2≤q) (a : WSeries (q-1)) (j : Nat) (t : Int) :
    Z2.mul (Z2.ofInt (factorial (j+1):Int)) (WSeries.evaluate (expTerm q hq a j) t)=
      zpow (WSeries.evaluate a t) (j+1) := by
  rw [expTerm,WSeries.evaluate_toBase,WSeries.evaluate_smul]
  have hF := congrArg (fun n : Nat=>(n:Int)) (fact_factor j)
  simp only [Int.natCast_mul,Int.natCast_pow] at hF
  change (factorial (j+1):Int)=modulus (factTwos j)*(factOdd j:Int) at hF
  rw [hF,← Z2.mul_ofInt,
      Z2.mul_assoc (Z2.ofInt (modulus (factTwos j))) (Z2.ofInt (factOdd j:Int)),
      ← Z2.mul_assoc (Z2.ofInt (factOdd j:Int)),
      oddInv_exact,Z2.one_mul,evaluate_lowerBy,weightedPow_eval]

private theorem expUniformTails (q : Nat) (hq : 2≤q) (a : WSeries (q-1)) (hu : Uniform q a) :
    UniformTails (expTerm q hq a) id := by
  intro k j d hj
  change k≤j at hj
  exact Z2.vanishes_lower (by omega : k≤j+2) (expTerm_uniform q hq a hu j d)

private noncomputable def expTailBase (q : Nat) (hq : 2≤q)
    (a : WSeries (q-1)) (hu : Uniform q a) : WSeries 0 :=
  completeSum (expTerm q hq a) id (expUniformTails q hq a hu)

private theorem wsum_weighted_zero (f : Nat→WSeries 0) (k n d : Nat)
    (h : ∀j<n, ((f j).coeff d).res k=0) : ((wsum f n).coeff d).res k=0 := by
  induction n with
  | zero => exact Int.zero_emod _
  | succ n ih =>
    change (((wsum f n).coeff d).res k+((f n).coeff d).res k)%modulus k=0
    rw [ih (fun j hj=>h j (by omega)),h n (by omega),Int.zero_add,Int.zero_emod]

/-- The completed exponential minus one, with its q-1 weighted
filtration certified also for q=2. -/
noncomputable def exponentialTail (q : Nat) (hq : 2≤q)
    (a : WSeries (q-1)) (hu : Uniform q a) : WSeries (q-1) where
  coeff := (expTailBase q hq a hu).coeff
  weighted d := by
    let k := weight d+(q-1)
    change ((expTailBase q hq a hu).coeff d).res k=0
    rw [expTailBase,completeSum_at]
    apply wsum_weighted_zero
    intro j _
    exact expTerm_weighted q hq a j d

theorem exponentialTail_eval_at (q : Nat) (hq : 2≤q) (a : WSeries (q-1))
    (hu : Uniform q a) (t : Int) (k : Nat) :
    (WSeries.evaluate (exponentialTail q hq a hu) t).res k=
      (zsum (fun j=>WSeries.evaluate (expTerm q hq a j) t) k).res k :=
  completeSum_eval_at (expTerm q hq a) id (expUniformTails q hq a hu) k t

theorem evaluate_completed_add {h : Nat} (a b : WSeries h) (t : Int) :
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

noncomputable def exponential (q : Nat) (hq : 2≤q)
    (a : WSeries (q-1)) (hu : Uniform q a) : WSeries 0 :=
  WSeries.add 0 (const (Z2.ofInt 1)) (WSeries.toBase (exponentialTail q hq a hu))

theorem exponential_eval_at (q : Nat) (hq : 2≤q) (a : WSeries (q-1))
    (hu : Uniform q a) (t : Int) (k : Nat) :
    (WSeries.evaluate (exponential q hq a hu) t).res k=
      (Z2.add (Z2.ofInt 1) (zsum (fun j=>WSeries.evaluate (expTerm q hq a j) t) k)).res k := by
  rw [exponential,evaluate_completed_add,evaluate_const,WSeries.evaluate_toBase,
      Z2.add_res,Z2.add_res,exponentialTail_eval_at]

/-- The weighted interpolation candidate for the dyadic odd block,
obtained by the actual convergent completed exponential of the log kernel. -/
noncomputable def expLog (q c : Nat) (hq : 2≤q) : WSeries 0 :=
  exponential q hq (logSeries q c hq) (log_uniform_extra q c hq)

#print axioms expTerm_eval
#print axioms exponentialTail
#print axioms exponential_eval_at
#print axioms expLog

end WiesnerExponential
