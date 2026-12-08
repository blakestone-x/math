import CompletedRing
import ScalarBlockPower

/-! Exact first-order power estimates in any positive completed weighted level. -/
namespace WiesnerWeightedPower
open WiesnerAveraging WiesnerCompletion WiesnerConvolution WiesnerReciprocalSums
     WiesnerExponential WiesnerScalarBlock
set_option maxHeartbeats 1000000

local notation "ev" => WSeries.evaluate

theorem ev_zero (h : Nat) (t : Int) : ev (WSeries.zero h) t=0 := by
  have hz : WSeries.zero h = WSeries.ofPolynomial [] (by intro d; exact Int.dvd_zero _) := by
    apply WSeries.ext
    intro d
    rfl
  rw [hz,WSeries.evaluate_ofPolynomial]
  rfl

/-- Scalar multiplication by a dyadic power, promoting the filtration level. -/
def boost {h : Nat} (e : Nat) (a : WSeries h) : WSeries (h+e) where
  coeff d := Z2.ofInt (modulus e)*a.coeff d
  weighted d := by
    change (Z2.mul (Z2.ofInt (modulus e)) (a.coeff d)).res (weight d+(h+e))=0
    rw [show weight d+(h+e)=e+(weight d+h) by omega,Z2.mul_power_res,a.weighted,Int.mul_zero]

theorem ev_boost {h : Nat} (e : Nat) (a : WSeries h) (t : Int) :
    ev (boost e a) t=Z2.ofInt (modulus e)*ev a t := by
  have hbase : WSeries.toBase (boost e a) =
      WSeries.smul 0 (Z2.ofInt (modulus e)) (WSeries.toBase a) :=
    WSeries.ext (fun _=>rfl)
  rw [← WSeries.evaluate_toBase (boost e a),hbase,WSeries.evaluate_smul,WSeries.evaluate_toBase]
  rfl

def onePlus {h : Nat} (a : WSeries h) : WSeries 0 :=
  WSeries.add 0 (const 1) (WSeries.toBase a)

theorem ev_onePlus {h : Nat} (a : WSeries h) (t : Int) : ev (onePlus a) t=1+ev a t := by
  rw [onePlus,WSeries.evaluate_addRing,evaluate_const,WSeries.evaluate_toBase]

theorem ev_pow {h : Nat} (a : WSeries h) (n : Nat) (t : Int) : ev (weightedPow a n) t=(ev a t)^n :=
  weightedPow_eval a n t

private theorem pow_add (x : Z2) (m n : Nat) : x^(m+n)=x^m*x^n :=
  zpow_add x m n

private theorem pow_mul (x : Z2) (m n : Nat) : x^(m*n)=(x^m)^n :=
  zpow_composition x m n

private theorem modulus_succ (n : Nat) :
    Z2.ofInt (modulus (n+1))=(2:Z2)*Z2.ofInt (modulus n) := by
  rw [modulus_add,Z2.cast_mul]
  change Z2.ofInt (modulus n)*(2:Z2)=2*Z2.ofInt (modulus n)
  grind only

private theorem modulus_zero : Z2.ofInt (modulus 0)=(1:Z2) := rfl
private theorem modulus_one : Z2.ofInt (modulus 1)=(2:Z2) := rfl

/-- The leading correction and the second-order remainder after a dyadic
power, with no limit procedure or bounded-exponent assumption. -/
theorem dyadic_power_expansion {h : Nat} (hh : 1≤h) (a : WSeries h) (e : Nat) :
    ∃ b : WSeries (h+e), ∃ c : WSeries (2*h+e-1), ∀ t,
      (1+ev a t)^(2^e : Nat)=1+ev b t ∧
      ev b t=Z2.ofInt (modulus e)*ev a t+ev c t := by
  induction e with
  | zero =>
    refine ⟨a,WSeries.zero _,fun t=>⟨?_,?_⟩⟩
    · rw [Nat.pow_zero]
      change 1*(1+ev a t)=1+ev a t
      grind only
    · rw [ev_zero,modulus_zero]
      grind only
  | succ e ih =>
    obtain ⟨b,c,hbc⟩ := ih
    let p := convolve b b
    refine ⟨WSeries.add _ (WSeries.weaken (by omega) (boost 1 b)) (WSeries.weaken (by omega) p),
      WSeries.add _ (WSeries.weaken (by omega) (boost 1 c)) (WSeries.weaken (by omega) p),
      fun t=>⟨?_,?_⟩⟩
    · simp only [WSeries.evaluate_addRing,WSeries.evaluate_weaken,ev_boost,modulus_one,
        p,evaluate_convolve]
      have hf := (hbc t).1
      rw [Nat.pow_succ,pow_mul,hf]
      rw [show (2:Nat)=1+1 by decide,pow_add]
      have hn (z : Z2) : z^1=z := Z2.one_mul _
      rw [hn]
      change (1+ev b t)*(1+ev b t) = 1+(2*ev b t+ev b t*ev b t)
      grind only
    · simp only [WSeries.evaluate_addRing,WSeries.evaluate_weaken,ev_boost,modulus_succ,modulus_zero,
        p,evaluate_convolve]
      have hf := (hbc t).2
      grind only

/-- The ordinary binomial expansion with its linear term isolated. The
remainder has the double input level for every natural exponent. -/
theorem ordinary_power_expansion {h : Nat} (a : WSeries h) (n : Nat) :
    ∃ b : WSeries h, ∃ c : WSeries (2*h), ∀ t,
      (1+ev a t)^n=1+ev b t ∧ ev b t=Z2.ofInt n*ev a t+ev c t := by
  induction n with
  | zero =>
    refine ⟨WSeries.zero _,WSeries.zero _,fun t=>⟨?_,?_⟩⟩ <;> simp only [ev_zero]
    · change (1:Z2)=1+0
      grind only
    · change (0:Z2)=0*ev a t+0
      grind only
  | succ n ih =>
    obtain ⟨b,c,hbc⟩ := ih
    let p := convolve b a
    let p' : WSeries (2*h) := WSeries.weaken (by omega) p
    refine ⟨WSeries.add _ (WSeries.add _ b a) (WSeries.weaken (by omega) p),
      WSeries.add _ c p',fun t=>⟨?_,?_⟩⟩
    · simp only [Lean.Grind.Semiring.pow_succ,WSeries.evaluate_addRing,WSeries.evaluate_weaken,p,evaluate_convolve]
      rw [(hbc t).1]
      change (1+ev b t)*(1+ev a t)=1+(ev b t+ev a t+ev b t*ev a t)
      grind only
    · simp only [WSeries.evaluate_addRing,WSeries.evaluate_weaken,p',p,evaluate_convolve,
        Int.natCast_succ,Z2.cast_add]
      change ev b t+ev a t+ev b t*ev a t=(Z2.ofInt n+1)*ev a t+(ev c t+ev b t*ev a t)
      have hf := (hbc t).2
      grind only

/-- Both the full increment and the first-order error remain in their
claimed weighted filtration for arbitrary exponent `2^e*n`. -/
theorem weighted_power_expansion {h : Nat} (hh : 1≤h) (a : WSeries h) (e n : Nat) :
    ∃ b : WSeries (h+e), ∃ c : WSeries (2*h+e-1), ∀ t,
      (1+ev a t)^(2^e*n : Nat)=1+ev b t ∧
      ev b t=Z2.ofInt (2^e*n : Nat)*ev a t+ev c t := by
  obtain ⟨b,c,hbc⟩ := dyadic_power_expansion hh a e
  obtain ⟨p,s,hps⟩ := ordinary_power_expansion b n
  refine ⟨p,WSeries.add _ (WSeries.smul _ (Z2.ofInt n) c) (WSeries.weaken (by omega) s),
    fun t=>⟨?_,?_⟩⟩
  · rw [pow_mul,(hbc t).1]
    exact (hps t).1
  · rw [WSeries.evaluate_addRing,WSeries.evaluate_smul,WSeries.evaluate_weaken,
      Int.natCast_mul,Int.natCast_pow,Z2.cast_mul]
    change ev p t=Z2.ofInt (modulus e)*Z2.ofInt n*ev a t+
      (Z2.ofInt n*ev c t+ev s t)
    have he := (hps t).2
    have hc := (hbc t).2
    grind only

/-- Multiplying the full increment by a lower power gives the uniform
difference estimate for exponents separated by an arbitrary dyadic multiple. -/
theorem weighted_power_difference {h : Nat} (hh : 1≤h) (a : WSeries h) (e n s : Nat) :
    ∃ b : WSeries (h+e), ∀ t,
      (1+ev a t)^(s+2^e*n : Nat)-(1+ev a t)^s=ev b t := by
  obtain ⟨b,_,hb⟩ := weighted_power_expansion hh a e n
  refine ⟨WSeries.weaken (by omega) (convolve (weightedPow (onePlus a) s) b),?_⟩
  intro t
  rw [WSeries.evaluate_weaken,evaluate_convolve,ev_pow,ev_onePlus,pow_add,(hb t).1]
  change (1+ev a t)^s*(1+ev b t)-(1+ev a t)^s=(1+ev a t)^s*ev b t
  grind only

#print axioms dyadic_power_expansion
#print axioms ordinary_power_expansion
#print axioms weighted_power_expansion
#print axioms weighted_power_difference

end WiesnerWeightedPower
