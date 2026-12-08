import Std.Tactic
namespace WiesnerSmallRows

set_option maxHeartbeats 1000000

private def width : Nat := 8192

structure Jet where
  c1 : Nat
  c2 : Nat
  c3 : Nat
  c4 : Nat

namespace Jet

def zero : Jet := ⟨0,0,0,0⟩
def x : Jet := ⟨1,0,0,0⟩
def squareSeed : Jet := ⟨1,1,0,0⟩
def eval (p : Jet) (t : Nat) : Nat :=
  8 * p.c1 * t + 32 * p.c2 * t^2 + 256 * p.c3 * t^3 + 1024 * p.c4 * t^4
def add (p q : Jet) : Jet := ⟨p.c1+q.c1,p.c2+q.c2,p.c3+q.c3,p.c4+q.c4⟩
def scale (a : Nat) (p : Jet) : Jet := ⟨a*p.c1,a*p.c2,a*p.c3,a*p.c4⟩
def mul (p q : Jet) : Jet :=
  ⟨0, 2*p.c1*q.c1, p.c1*q.c2+p.c2*q.c1,
    2*p.c1*q.c3+p.c2*q.c2+2*p.c3*q.c1⟩
def tail (p q : Jet) (t : Nat) : Nat :=
  (p.c1*q.c4+p.c2*q.c3+p.c3*q.c2+p.c4*q.c1)*t^5 +
  (4*p.c2*q.c4+8*p.c3*q.c3+4*p.c4*q.c2)*t^6 +
  (32*p.c3*q.c4+32*p.c4*q.c3)*t^7 + 128*p.c4*q.c4*t^8

theorem eval_add (p q : Jet) (t : Nat) :
    (add p q).eval t = p.eval t + q.eval t := by
  simp only [add,eval]
  grind only

theorem eval_scale (a : Nat) (p : Jet) (t : Nat) :
    (scale a p).eval t = a * p.eval t := by
  simp only [scale,eval]
  grind only

theorem eval_mul (p q : Jet) (t : Nat) :
    p.eval t * q.eval t = (mul p q).eval t + width * tail p q t := by
  simp only [eval,mul,tail,width]
  grind only

def Represents (f : Nat → Nat) (p : Jet) : Prop :=
  ∀ t, ∃ c : Nat, f t = p.eval t + width*c

theorem rep_add {f g : Nat → Nat} {p q : Jet}
    (hf : Represents f p) (hg : Represents g q) :
    Represents (fun t => f t + g t) (add p q) := by
  intro t
  obtain ⟨a,ha⟩ := hf t
  obtain ⟨b,hb⟩ := hg t
  refine ⟨a+b,?_⟩
  simp only [ha,hb,eval_add]
  grind only

theorem rep_scale {f : Nat → Nat} {p : Jet} (a : Nat) (hf : Represents f p) :
    Represents (fun t => a * f t) (scale a p) := by
  intro t
  obtain ⟨b,hb⟩ := hf t
  refine ⟨a*b,?_⟩
  simp only [hb,eval_scale]
  grind only

theorem rep_mul {f g : Nat → Nat} {p q : Jet}
    (hf : Represents f p) (hg : Represents g q) :
    Represents (fun t => f t * g t) (mul p q) := by
  intro t
  obtain ⟨a,ha⟩ := hf t
  obtain ⟨b,hb⟩ := hg t
  refine ⟨tail p q t + p.eval t*b + a*q.eval t + width*a*b,?_⟩
  simp only [ha,hb]
  have e := eval_mul p q t
  grind only

end Jet

/-- Exact doubling quotients: no division or truncation occurs in this definition. -/
def doub : Nat → Nat → Nat
  | 0,t => 8*t
  | 1,t => 8*t+32*t^2
  | k+2,t => doub (k+1) t + 2^k * (doub (k+1) t * doub (k+1) t)

def doubJet : Nat → Jet
  | 0 => .x
  | 1 => .squareSeed
  | k+2 =>
    let p := doubJet (k+1)
    .add p (.scale (2^k) (.mul p p))

theorem doub_jet (k : Nat) : Jet.Represents (doub k) (doubJet k) := by
  induction k with
  | zero => intro t; exact ⟨0, by simp [doub,doubJet,Jet.x,Jet.eval]⟩
  | succ k ih =>
    cases k with
    | zero => intro t; exact ⟨0, by simp [doub,doubJet,Jet.squareSeed,Jet.eval]⟩
    | succ k =>
      exact Jet.rep_add ih (Jet.rep_scale _ (Jet.rep_mul ih ih))

theorem doub_linear (k : Nat) : (doubJet k).c1 = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => rfl
    | succ k => simpa [doubJet,Jet.add,Jet.scale,Jet.mul] using ih

theorem doub_correct (k t : Nat) :
    (1+8*t)^(2^k) = 1 + 2^k*doub k t := by
  induction k with
  | zero => simp [doub]
  | succ k ih =>
    cases k with
    | zero =>
      change (1+8*t)^2 = 1 + 2*(8*t+32*t^2)
      grind only
    | succ k =>
      rw [Nat.pow_succ 2 (k+1), Nat.pow_mul, ih, doub]
      rw [Nat.pow_succ 2 k]
      grind only

/-- Quotient for a multiple of a fixed dyadic exponent. -/
def mult (k : Nat) : Nat → Nat → Nat
  | 0,_ => 0
  | d+1,t => mult k d t + doub k t + 2^k * (mult k d t * doub k t)

def multJet (k : Nat) : Nat → Jet
  | 0 => .zero
  | d+1 =>
    let p := multJet k d
    let q := doubJet k
    .add (.add p q) (.scale (2^k) (.mul p q))

theorem mult_correct (k d t : Nat) :
    (1+8*t)^(2^k*d) = 1 + 2^k*mult k d t := by
  induction d with
  | zero => simp [mult]
  | succ d ih =>
    rw [Nat.mul_succ, Nat.pow_add, ih, doub_correct, mult]
    grind only

theorem mult_jet (k d : Nat) : Jet.Represents (mult k d) (multJet k d) := by
  induction d with
  | zero => intro t; exact ⟨0, by simp [mult,multJet,Jet.zero,Jet.eval]⟩
  | succ d ih =>
    have hj := doub_jet k
    exact Jet.rep_add (Jet.rep_add ih hj) (Jet.rep_scale _ (Jet.rep_mul ih hj))

theorem mult_linear (k d : Nat) : (multJet k d).c1 = d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [multJet,Jet.add,Jet.scale,Jet.mul,ih,doub_linear]

def shifted (k d s t : Nat) : Nat := (1+8*t)^s * mult k d t

def shiftedJet (k d : Nat) : Nat → Jet
  | 0 => multJet k d
  | s+1 =>
    let p := shiftedJet k d s
    .add p (.mul p .x)

theorem shifted_jet (k d s : Nat) : Jet.Represents (shifted k d s) (shiftedJet k d s) := by
  induction s with
  | zero =>
    intro t
    simpa [shifted,shiftedJet] using mult_jet k d t
  | succ s ih =>
    have hx : Jet.Represents (fun t => 8*t) .x := by
      intro t
      exact ⟨0, by simp [Jet.x,Jet.eval]⟩
    have h := Jet.rep_add ih (Jet.rep_mul ih hx)
    intro t
    obtain ⟨b,hb⟩ := h t
    refine ⟨b,?_⟩
    simp only [shiftedJet]
    rw [← hb]
    simp only [shifted,Nat.pow_succ]
    grind only

theorem shifted_linear (k d s : Nat) : (shiftedJet k d s).c1 = d := by
  induction s with
  | zero => exact mult_linear k d
  | succ s ih => simp [shiftedJet,Jet.add,Jet.mul,ih]

/-- Successive rows of Pascal's triangle, with each row indexed from zero. -/
def pascal : Nat → List Nat
  | 0 => [1]
  | n+1 => List.zipWith (·+·) (0 :: pascal n) (pascal n ++ [0])

def full (q : Nat) : List Nat := pascal (2^q - 1)
def half (q : Nat) : List Nat := (full q).take (2^(q-1))

/-- The literal power sum on row 2^q-1, generated by Pascal's rule. -/
def franel (q r : Nat) : Nat := ((full q).map (·^r)).sum

def coord (a : Nat) : Nat := (a^2 - 1) / 8

def weight (l : List Nat) (f : Nat → Nat) : Nat :=
  (l.map fun a => a*f (coord a)).sum

def small (q : Nat) : Prop := 2 ≤ q ∧ q ≤ 5

def modulus (q : Nat) : Nat := 2^(3*q-2)
def target (q : Nat) : Nat := 2^(3*q-3)

theorem row_symmetry (q : Nat) (hq : small q) : full q = half q ++ (half q).reverse := by
  simp only [small] at hq
  have h : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> decide

theorem odd_square_coordinates (q : Nat) (hq : small q) :
    ∀ a ∈ half q, a^2=1+8*coord a := by
  have h : (half q).all (fun a => decide (a^2=1+8*coord a)) = true := by
    simp only [small] at hq
    have cases_q : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
    rcases cases_q with rfl | rfl | rfl | rfl <;> decide
  intro a ha
  exact of_decide_eq_true (List.all_eq_true.mp h a ha)

theorem width_dvd (q : Nat) (hq : small q) : modulus q ∣ width := by
  simp only [small] at hq
  have h : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> decide

theorem half_moments (q : Nat) (hq : small q) :
    [(weight (half q) (fun t => 8*t)) % modulus q,
     (weight (half q) (fun t => 32*t^2)) % modulus q,
     (weight (half q) (fun t => 256*t^3)) % modulus q,
     (weight (half q) (fun t => 1024*t^4)) % modulus q] =
    [target q,0,0,0] := by
  simp only [small] at hq
  have h : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> decide

theorem modulus_target (q : Nat) (hq : small q) :
    modulus q = 2*target q := by
  simp only [small] at hq
  have h : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
  rcases h with rfl | rfl | rfl | rfl <;> decide

theorem weight_jet (l : List Nat) {f : Nat→Nat} {p : Jet} (hf : p.Represents f) :
    ∃ d, weight l f = weight l p.eval + width*d := by
  induction l with
  | nil => exact ⟨0, by simp [weight]⟩
  | cons a l ih =>
    obtain ⟨c,hc⟩ := hf (coord a)
    obtain ⟨d,hd⟩ := ih
    refine ⟨a*c+d,?_⟩
    simp only [weight,List.map_cons,List.sum_cons] at hd ⊢
    grind only

theorem weight_eval (l : List Nat) (p : Jet) :
    weight l p.eval =
      (((p.c1 * weight l (fun t => 8*t)) +
         p.c2 * weight l (fun t => 32*t^2)) +
         p.c3 * weight l (fun t => 256*t^3)) +
         p.c4 * weight l (fun t => 1024*t^4) := by
  induction l with
  | nil => simp [weight]
  | cons a l ih =>
    simp only [weight,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih]
    simp only [Jet.eval]
    grind only

theorem doubled_half (q r : Nat) (hq : small q) :
    franel q r = 2*((half q).map (·^r)).sum := by
  unfold franel
  rw [row_symmetry q hq,List.map_append,List.sum_append_nat,List.map_reverse,List.sum_reverse_nat]
  omega

theorem each_power (k d s a : Nat) (ha : a^2=1+8*coord a) :
    a^(2*(s+2^k*d)+1) = a^(2*s+1) + 2^k*(a*shifted k d s (coord a)) := by
  have he (n : Nat) : a^(2*n+1) = (1+8*coord a)^n*a := by
    rw [Nat.pow_succ,Nat.pow_mul,ha]
  rw [he,he,Nat.pow_add,mult_correct]
  simp only [shifted]
  grind only

theorem sum_each_power (l : List Nat) (k d s : Nat)
    (hl : ∀ a ∈ l, a^2=1+8*coord a) :
    (l.map (·^(2*(s+2^k*d)+1))).sum =
    (l.map (·^(2*s+1))).sum + 2^k * weight l (shifted k d s) := by
  induction l with
  | nil => simp [weight]
  | cons a l ih =>
    have hh := each_power k d s a (hl a (by simp))
    have hh' := ih (fun b hb => hl b (by simp [hb]))
    simp only [List.map_cons,List.sum_cons,weight] at hh' ⊢
    grind only

theorem franel_difference (q k d s : Nat) (hq : small q) :
    franel q (2*(s+2^k*d)+1) - franel q (2*s+1) =
    2^(k+1) * weight (half q) (shifted k d s) := by
  rw [doubled_half q _ hq,doubled_half q _ hq,
      sum_each_power _ _ _ _ (odd_square_coordinates q hq),Nat.pow_succ]
  rw [Nat.mul_add,Nat.add_sub_cancel_left]
  grind only

theorem weighted_residue (q k d s : Nat) (hq : small q) (hd : d % 2 = 1) :
    weight (half q) (shifted k d s) % modulus q = target q := by
  obtain ⟨c,hc⟩ := weight_jet (half q) (shifted_jet k d s)
  obtain ⟨b,hb⟩ := width_dvd q hq
  have e := half_moments q hq
  simp only [List.cons.injEq] at e
  obtain ⟨h1,h2,h3,h4,_⟩ := e
  rw [hc,hb,Nat.mul_assoc,Nat.add_mul_mod_self_left,weight_eval,shifted_linear]
  have hm2 (x : Nat) : (x * weight (half q) (fun t => 32*t^2)) % modulus q = 0 := by
    rw [Nat.mul_mod,h2,Nat.mul_zero,Nat.zero_mod]
  have hm3 (x : Nat) : (x * weight (half q) (fun t => 256*t^3)) % modulus q = 0 := by
    rw [Nat.mul_mod,h3,Nat.mul_zero,Nat.zero_mod]
  have hm4 (x : Nat) : (x * weight (half q) (fun t => 1024*t^4)) % modulus q = 0 := by
    rw [Nat.mul_mod,h4,Nat.mul_zero,Nat.zero_mod]
  rw [Nat.add_mod,hm4,Nat.add_zero,Nat.mod_mod,
      Nat.add_mod,hm3,Nat.add_zero,Nat.mod_mod,
      Nat.add_mod,hm2,Nat.add_zero,Nat.mod_mod,
      Nat.mul_mod,h1,modulus_target q hq,Nat.mul_mod_mul_right]
  rw [Nat.mod_mod_of_dvd _ (show 2 ∣ 2*target q from ⟨target q,rfl⟩),hd,Nat.one_mul]

/-- Exact power of two dividing the difference, for every pair of exponents
    with dyadic distance 2^(k+1) times an arbitrary odd positive d. -/
theorem exact_small_row_mod (q k d s : Nat) (hq : small q) (hd : d % 2 = 1) :
    (franel q (2*(s+2^k*d)+1) - franel q (2*s+1)) % 2^(3*q-1+k) =
    2^(3*q-2+k) := by
  have hq2 : 2 ≤ q := hq.1
  have e1 : 3*q-1+k = (k+1)+(3*q-2) := by omega
  have e2 : 3*q-2+k = (k+1)+(3*q-3) := by omega
  have h1 : 2^(3*q-1+k) = 2^(k+1)*modulus q := by rw [e1,Nat.pow_add]; rfl
  have h2 : 2^(3*q-2+k) = 2^(k+1)*target q := by rw [e2,Nat.pow_add]; rfl
  rw [franel_difference q k d s hq,h1,h2,Nat.mul_mod_mul_left,
      weighted_residue q k d s hq hd]


/-- Exact order of a nonzero natural at 2, stated without a valuation convention for zero. -/
def ExactTwoOrder (n e : Nat) : Prop := 2^e ∣ n ∧ ¬ 2^(e+1) ∣ n

theorem exact_order_of_mod {n e : Nat} (h : n % 2^(e+1) = 2^e) : ExactTwoOrder n e := by
  refine ⟨?_,?_⟩
  · apply Nat.dvd_of_mod_eq_zero
    rw [← Nat.mod_mod_of_dvd n (Nat.pow_dvd_pow 2 (Nat.le_succ e)),h,Nat.mod_self]
  · intro hd
    have h0 := Nat.mod_eq_zero_of_dvd hd
    rw [h] at h0
    exact (Nat.ne_of_gt (Nat.two_pow_pos e)) h0

theorem exact_order_unique {n e f : Nat} (he : ExactTwoOrder n e)
    (hf : ExactTwoOrder n f) : e = f := by
  by_cases h : e = f
  · exact h
  · exfalso
    by_cases hef : e < f
    · exact he.2 (Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hf.1)
    · exact hf.2 (Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) he.1)

theorem odd_part (n : Nat) (hn : 0 < n) :
    ∃ k d, d % 2 = 1 ∧ n = 2^k*d := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n % 2 = 1
    · exact ⟨0,n,h,by simp⟩
    · obtain ⟨k,d,hd,he⟩ := ih (n/2) (by omega) (by omega)
      refine ⟨k+1,d,hd,?_⟩
      calc
        n = (n/2)*2 := by omega
        _ = (2^k*d)*2 := by rw [he]
        _ = 2^(k+1)*d := by rw [Nat.pow_succ]; grind only

theorem exact_pow_mul_odd (k d : Nat) (hd : d % 2 = 1) :
    ExactTwoOrder (2^k*d) k := by
  apply exact_order_of_mod
  rw [Nat.pow_succ,Nat.mul_mod_mul_left,hd,Nat.mul_one]

/-- Every ordered pair of distinct positive odd exponents has the stated exact orders. -/
theorem small_row_pair_exists (q r s : Nat) (hq : small q)
    (hrs : s < r) (hr : r % 2 = 1) (hs : s % 2 = 1) :
    ∃ m, ExactTwoOrder (r-s) m ∧
      ExactTwoOrder (franel q r - franel q s) (3*q-3+m) := by
  obtain ⟨k,d,hd,he⟩ := odd_part ((r-s)/2) (by omega)
  have hr' : r = 2*(s/2+2^k*d)+1 := by rw [← he]; omega
  have hs' : s = 2*(s/2)+1 := by omega
  have hdiff : r-s = 2^(k+1)*d := by
    calc
      r-s = 2*((r-s)/2) := by omega
      _ = 2*(2^k*d) := by rw [he]
      _ = 2^(k+1)*d := by rw [Nat.pow_succ]; grind only
  refine ⟨k+1, hdiff ▸ exact_pow_mul_odd (k+1) d hd, ?_⟩
  have hz := exact_small_row_mod q k d (s/2) hq hd
  rw [← hr',← hs'] at hz
  have hq2 : 2 ≤ q := hq.1
  have e : 3*q-1+k = (3*q-2+k)+1 := by omega
  rw [e] at hz
  have hn := exact_order_of_mod hz
  have e' : 3*q-2+k = 3*q-3+(k+1) := by omega
  rwa [e'] at hn

/-- Uniform exponent-pair valuation law for q = 2, 3, 4, 5.
    The order m of the exponent difference is exact, not just a lower bound. -/
theorem small_row_exponent_pair (q r s m : Nat) (hq : small q)
    (hrs : s < r) (hr : r % 2 = 1) (hs : s % 2 = 1)
    (hm : ExactTwoOrder (r-s) m) :
    ExactTwoOrder (franel q r - franel q s) (3*q-3+m) := by
  obtain ⟨m',hm',hF⟩ := small_row_pair_exists q r s hq hrs hr hs
  rwa [exact_order_unique hm' hm] at hF

#print axioms exact_small_row_mod
#print axioms small_row_pair_exists
#print axioms small_row_exponent_pair

end WiesnerSmallRows
