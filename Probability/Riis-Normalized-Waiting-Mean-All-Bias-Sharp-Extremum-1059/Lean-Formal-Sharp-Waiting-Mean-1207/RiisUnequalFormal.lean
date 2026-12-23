import Mathlib

/-!
A renewal-law comparison and residual sign certificate for unequal pattern lengths.
The return-operator / score-functional idea is credited to Søren Riis,
Which coins admit cyclic races? arXiv:2612.33153 and its archived Lean companion
Zenodo 25448693, Bridge.lean and Residual.lean (written for Lean 4.26).
This reconstruction uses independently parameterized memory lengths and offsets,
and is built against our pinned Lean 4.19.0 / Mathlib.
-/
noncomputable section
open Finset Filter Topology
open scoped BigOperators

namespace RiisUnequal

/-- A normalized first-hit delay law and its renewal return kernel.
The time variable starts at the first possible hit. -/
structure Law (m : Nat) where
  mass : Nat → Real
  prob : Real
  ret : Nat → Real
  mass_nonneg : ∀ t, 0 ≤ mass t
  initial : mass 0=prob
  normalized : HasSum mass 1
  memory : ∀ t, m ≤ t → ret t=prob
  renewal : ∀ t, (∑ d ∈ range (t+1), ret d * mass (t-d))=prob

def Law.coeff {m} (A : Law m) (d : Nat) : Real :=
  A.ret d - if d=0 then 0 else A.ret (d-1)

def delayed (f : Nat→Real) (d t : Nat) : Real := if d ≤ t then f (t-d) else 0

theorem coeff_recurrence {m} (A : Law m) (t : Nat) :
    (∑ d ∈ range (m+1), A.coeff d * delayed A.mass d t) =
      if t=0 then A.prob else 0 := by
  have Hcut : (∑ d ∈ range (m+1), A.coeff d * delayed A.mass d t) =
      ∑ d ∈ range (t+1), A.coeff d * delayed A.mass d t := by
    rcases le_total m t with h|h
    · apply sum_subset (range_mono (by omega))
      intro i hi hn
      simp only [mem_range,not_lt] at hn
      have He : A.coeff i=0 := by
        unfold Law.coeff
        rw [if_neg (by omega), A.memory _ (by omega),A.memory _ (by omega),sub_self]
      rw [He,zero_mul]
    · symm
      apply sum_subset (range_mono (by omega))
      intro i hi hn
      simp only [mem_range,not_lt] at hn
      simp [delayed,show ¬i ≤ t by omega]
  rw [Hcut]
  have Hterm (i : Nat) (hi : i ∈ range (t+1)) :
      A.coeff i * delayed A.mass i t =
        A.ret i * A.mass (t-i) - (if i=0 then 0 else A.ret (i-1))*A.mass (t-i) := by
    have Hit : i ≤ t := by have := mem_range.mp hi; omega
    simp only [Law.coeff,delayed,if_pos Hit,sub_mul]
  rw [sum_congr rfl Hterm,sum_sub_distrib,A.renewal,sum_range_succ']
  cases t with
  | zero => simp
  | succ t =>
    simp only [if_pos rfl,zero_mul,add_zero,Nat.succ_ne_zero,if_false,
      Nat.succ_sub_succ_eq_sub,Nat.sub_zero]
    rw [A.renewal]
    simp

theorem bounded_summable {m} (A : Law m) (g : Nat→Real) (hg : ∀ t, |g t| ≤ 1) :
    Summable (fun t => A.mass t * g t) := by
  apply Summable.of_norm_bounded A.mass A.normalized.summable
  intro t
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (A.mass_nonneg t)]
  exact mul_le_of_le_one_right (A.mass_nonneg t) (hg t)

theorem coeff_functional {m} (A : Law m) (g : Nat→Real) (hg : ∀ t, |g t| ≤ 1) :
    (∑ d ∈ range (m+1), A.coeff d * (∑' s, A.mass s*g (s+d))) =
      A.prob * g 0 := by
  let H (d t : Nat) := A.coeff d * (delayed A.mass d t * g t)
  have HS (d : Nat) : Summable (H d) := by
    rw [← summable_nat_add_iff d]
    simpa [H,delayed] using (bounded_summable A (fun i => g (i+d)) (fun i => hg _)).mul_left (A.coeff d)
  have HE (d : Nat) : (∑' t, H d t)= A.coeff d*(∑' s,A.mass s*g (s+d)) := by
    rw [← (HS d).sum_add_tsum_nat_add d, sum_eq_zero (fun i hi => by simp [H,delayed,Nat.not_le.mpr (mem_range.mp hi)])]
    simp [H,delayed,tsum_mul_left]
  simp_rw [← HE]
  rw [← Summable.tsum_finsetSum (fun i _ => HS i)]
  have Hsum (t : Nat) : (∑ d ∈ range (m+1), H d t) = (if t=0 then A.prob else 0)*g t := by
    simp only [H,← mul_assoc,← sum_mul,coeff_recurrence]
  simp_rw [Hsum]
  rw [tsum_eq_single 0]
  · simp
  · intro t ht
    simp [ht]

/-- Signed payoff: +1 if first player wins, -1 if the second wins, 0 for tie. -/
def payoff (i j : Nat) : Real := if i < j then 1 else if i=j then 0 else -1

theorem payoff_bound (i j : Nat) : |payoff i j| ≤ 1 := by
  unfold payoff
  split_ifs <;> simp

theorem payoff_swap (i j : Nat) : payoff i j = -payoff j i := by
  unfold payoff
  split_ifs <;> norm_num <;> omega

def score {m n} (A : Law m) (B : Law n) (i j : Nat) : Real :=
  ∑' s, A.mass s * ∑' t, B.mass t * payoff (s+i) (t+j)

theorem bounded_expectation {n} (B : Law n) (i j : Nat) :
    |∑' t, B.mass t * payoff i (t+j)| ≤ 1 := by
  have H (t : Nat) : ‖B.mass t * payoff i (t+j)‖ ≤ B.mass t := by
    rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (B.mass_nonneg t)]
    exact mul_le_of_le_one_right (B.mass_nonneg t) (payoff_bound _ _)
  have HS := Summable.of_nonneg_of_le (fun t => norm_nonneg _) H B.normalized.summable
  rw [← Real.norm_eq_abs]
  exact (norm_tsum_le_tsum_norm HS).trans
    ((HS.tsum_le_tsum H B.normalized.summable).trans_eq B.normalized.tsum_eq)

theorem score_bound {m n} (A : Law m) (B : Law n) (i j : Nat) : |score A B i j| ≤ 1 := by
  have H (s : Nat) : ‖A.mass s * ∑' t, B.mass t * payoff (s+i) (t+j)‖ ≤ A.mass s := by
    rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (A.mass_nonneg s)]
    exact mul_le_of_le_one_right (A.mass_nonneg s) (bounded_expectation B _ _)
  have HS := Summable.of_nonneg_of_le (fun t => norm_nonneg _) H A.normalized.summable
  rw [← Real.norm_eq_abs,score]
  exact (norm_tsum_le_tsum_norm HS).trans
    ((HS.tsum_le_tsum H A.normalized.summable).trans_eq A.normalized.tsum_eq)

theorem score_swap {m n} (A : Law m) (B : Law n) (i j : Nat) :
    score A B i j = -score B A j i := by
  let H (s t : Nat) := A.mass s * (B.mass t * payoff (s+i) (t+j))
  have Hpos : 0 ≤ (fun st : Nat×Nat => A.mass st.1*B.mass st.2) :=
    fun _ => mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _)
  have HS : Summable (fun st : Nat×Nat => A.mass st.1*B.mass st.2) := by
    rw [summable_prod_of_nonneg Hpos]
    constructor
    · intro a; exact B.normalized.summable.mul_left (A.mass a)
    · change Summable (fun a => ∑' b, A.mass a*B.mass b)
      simp only [tsum_mul_left,B.normalized.tsum_eq,mul_one]
      exact A.normalized.summable
  have HH : Summable (Function.uncurry H) := by
    apply Summable.of_norm_bounded (fun st : Nat×Nat => A.mass st.1*B.mass st.2) HS
    rintro ⟨s,t⟩
    simp only [Function.uncurry,H,Real.norm_eq_abs,abs_mul,abs_of_nonneg (A.mass_nonneg s),
      abs_of_nonneg (B.mass_nonneg t),← mul_assoc]
    exact mul_le_of_le_one_right (mul_nonneg (A.mass_nonneg s) (B.mass_nonneg t)) (payoff_bound _ _)
  unfold score
  simp_rw [← tsum_mul_left]
  change (∑' s, ∑' t,H s t) = _
  rw [← HH.tsum_comm,← tsum_neg]
  apply tsum_congr
  intro t
  rw [← tsum_neg]
  apply tsum_congr
  intro s
  unfold H
  rw [payoff_swap (s+i)]
  ring

theorem score_shift {m n} (A : Law m) (B : Law n) (i j i' j' : Nat)
    (h : i+j'=i'+j) : score A B i j=score A B i' j' := by
  have H (s t : Nat) : payoff (s+i) (t+j)=payoff (s+i') (t+j') := by
    unfold payoff
    split_ifs <;> first | rfl | omega
  simp only [score,H]

theorem score_eliminate {m n} (A : Law m) (B : Law n) (i j : Nat) :
    (∑ d ∈ range (m+1), A.coeff d * score A B (i+d) j) =
      A.prob * ∑' t, B.mass t * payoff i (t+j) := by
  let g (s : Nat) := ∑' t, B.mass t*payoff (s+i) (t+j)
  have H (s d : Nat) : s+(i+d)=(s+d)+i := by omega
  simpa only [score,g,H,zero_add] using coeff_functional A g (fun s => bounded_expectation B (s+i) j)

end RiisUnequal


namespace RiisUnequal
open Finset

theorem elimination_left {m n} (A : Law m) (B : Law n) (i : Nat) (hi : i < n) :
    (∑ d ∈ range (m+1), A.coeff d * score A B (i+d) n) = A.prob := by
  rw [score_eliminate]
  have H (t : Nat) : payoff i (t+n)=1 := by simp [payoff,show i < t+n by omega]
  simp [H,B.normalized.tsum_eq]

theorem elimination_right {m n} (A : Law m) (B : Law n) (i : Nat) :
    (∑ d ∈ range (n+1), B.coeff d * score A B (i+(n-d)) n) =
      - B.prob * (1-if i=0 then A.prob else 0) := by
  have H (d : Nat) (hd : d ∈ range (n+1)) :
      score A B (i+(n-d)) n = -score B A d i := by
    rw [score_swap]
    congr 1
    apply score_shift
    have := mem_range.mp hd
    omega
  rw [sum_congr rfl (fun d hd => congrArg (B.coeff d * ·) (H d hd))]
  simp only [mul_neg,Finset.sum_neg_distrib]
  have Helim := score_eliminate B A 0 i
  simp only [zero_add] at Helim
  rw [Helim]
  have HH (t : Nat) : A.mass t * payoff 0 (t+i) =
      A.mass t-(if i=0 then if t=0 then A.mass 0 else 0 else 0) := by
    by_cases hi : i=0
    · subst i
      by_cases ht : t=0
      · simp [ht,payoff]
      · simp [ht,payoff,Nat.pos_of_ne_zero ht]
    · simp [hi,payoff,show 0 < t+i by omega]
  have HS : Summable (fun t => if i=0 then if t=0 then A.mass 0 else 0 else 0) := by
    apply Summable.of_nonneg_of_le _ _ A.normalized.summable
    · intro t; split_ifs <;> first | exact A.mass_nonneg _ | exact le_rfl
    · intro t; split_ifs with a b <;> first | exact A.mass_nonneg _ | simp [b]
  simp_rw [HH]
  rw [A.normalized.summable.tsum_sub HS,A.normalized.tsum_eq,tsum_eq_single 0]
  · simp [A.initial]
  · intro t ht
    simp [ht]

/-- Scatter a two-index coefficient array into a bounded output index set. -/
theorem scatter_sum (s t u : Finset Nat) (P : Nat→Nat→Real) (pos : Nat→Nat→Nat)
    (w : Nat→Real) (hp : ∀ i∈s, ∀ d∈t, pos i d ∈ u) :
    (∑ k ∈ u, (∑ i ∈ s, ∑ d ∈ t, if k=pos i d then P i d else 0)*w k) =
       ∑ i ∈ s, ∑ d ∈ t, P i d*w (pos i d) := by
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro i hi
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro d hd
  simp [ite_mul,hp i hi d hd]

/-- Polynomial multiplication coefficients for a proposed split
    T(z) P_A(z) + R(z) z^n P_B(1/z) ≈ c z^m. -/
def splitCoeff (m n : Nat) (P Q T R : Nat→Real) (k : Nat) :=
  (∑ i ∈ range n, ∑ d ∈ range (m+1), if k=i+d then T i*P d else 0) +
  (∑ i ∈ range m, ∑ d ∈ range (n+1), if k=i+(n-d) then R i*Q d else 0)

theorem split_apply (m n : Nat) (P Q T R w : Nat→Real) :
    (∑ k ∈ range (m+n), splitCoeff m n P Q T R k*w k) =
       (∑ i ∈ range n, T i * (∑ d ∈ range (m+1), P d*w (i+d)))+
       (∑ i ∈ range m, R i * (∑ d ∈ range (n+1), Q d*w (i+(n-d)))) := by
  unfold splitCoeff
  simp_rw [add_mul, Finset.sum_add_distrib]
  congr 1
  · rw [scatter_sum _ _ _ (fun i d => T i*P d) (fun i d => i+d) w
      (by intro i hi d hd; simp only [mem_range] at *; omega)]
    simp_rw [Finset.mul_sum,mul_assoc]
  · rw [scatter_sum _ _ _ (fun i d => R i*Q d) (fun i d => i+(n-d)) w
      (by intro i hi d hd; simp only [mem_range] at *; omega)]
    simp_rw [Finset.mul_sum,mul_assoc]

def splitMargin {m n} (A : Law m) (B : Law n) (T R : Nat→Real) : Real :=
  A.prob*(∑ i ∈ range n,T i)-B.prob*(∑ i ∈ range m,R i)+A.prob*B.prob*R 0

theorem split_score {m n} (A : Law m) (B : Law n) (hm : 0 < m) (T R : Nat→Real) :
    (∑ k ∈ range (m+n), splitCoeff m n A.coeff B.coeff T R k*score A B k n) =
      splitMargin A B T R := by
  rw [split_apply]
  have H₁ : (∑ i ∈ range n, T i * (∑ d ∈ range (m+1), A.coeff d*score A B (i+d) n)) =
      ∑ i ∈ range n, T i*A.prob := by
    apply sum_congr rfl
    intro i hi
    rw [elimination_left A B i (mem_range.mp hi)]
  have H₂ : (∑ i ∈ range m, R i * (∑ d ∈ range (n+1), B.coeff d*score A B (i+(n-d)) n)) =
      ∑ i ∈ range m, ((-B.prob)*R i+(if i=0 then A.prob*B.prob*R i else 0)) := by
    apply sum_congr rfl
    intro i hi
    rw [elimination_right]
    split_ifs <;> ring
  rw [H₁,H₂,Finset.sum_add_distrib,← Finset.mul_sum]
  unfold splitMargin
  rw [← Finset.sum_mul]
  simp [hm,mul_comm,mul_left_comm,mul_assoc]
  ring

/-- Actual coefficient residual evaluated at the concrete bias. -/
def residual {m n} (A : Law m) (B : Law n) (T R : Nat→Real) (c : Real) (k : Nat) :=
  splitCoeff m n A.coeff B.coeff T R k-(if k=m then c else 0)

theorem residual_score_bound {m n} (A : Law m) (B : Law n) (hm : 0 < m) (hn : 0 < n)
    (T R : Nat→Real) (c : Real) :
    |c*score A B m n - splitMargin A B T R| ≤
      ∑ k ∈ range (m+n), |residual A B T R c k| := by
  have Hsum : (∑ k ∈ range (m+n), residual A B T R c k * score A B k n) =
      splitMargin A B T R - c*score A B m n := by
    unfold residual
    simp_rw [sub_mul,Finset.sum_sub_distrib]
    rw [split_score A B hm T R]
    congr 1
    simp [ite_mul,show m < m+n by omega]
  rw [abs_sub_comm,← Hsum]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro k hk
  rw [abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (score_bound A B k n)

theorem residual_cert_positive {m n} (A : Law m) (B : Law n) (hm : 0 < m) (hn : 0 < n)
    (T R : Nat→Real) (c M E : Real) (hc : 0 < c)
    (hM : M ≤ splitMargin A B T R)
    (hE : (∑ k ∈ range (m+n), |residual A B T R c k|) ≤ E)
    (H : E < M) :
    0 < score A B m n := by
  have HB := (residual_score_bound A B hm hn T R c).trans hE
  have He := (abs_le.mp HB).1
  have HC : 0 < c*score A B m n := by linarith
  exact pos_of_mul_pos_right HC hc.le

theorem residual_cert_negative {m n} (A : Law m) (B : Law n) (hm : 0 < m) (hn : 0 < n)
    (T R : Nat→Real) (c M E : Real) (hc : 0 < c)
    (hM : splitMargin A B T R ≤ M)
    (hE : (∑ k ∈ range (m+n), |residual A B T R c k|) ≤ E)
    (H : M+E < 0) :
    score A B m n < 0 := by
  have HB := (residual_score_bound A B hm hn T R c).trans hE
  have He := (abs_le.mp HB).2
  have HC : c*score A B m n < 0 := by linarith
  exact neg_of_mul_neg_right HC hc.le

end RiisUnequal

/-! Adapted (CC BY 4.0) from Søren Riis, Which coins admit cyclic races?, technical companion archive Zenodo 25448693, Source.lean, v1.0.0. Ported from Lean 4.26 to pinned Lean 4.19 and reconnected to the unequal-length Law definition. The probability and renewal proofs are Riis's, not new mathematical claims. -/
/-! The finite-dimensional laws of an iid Bernoulli stream, starting from the
empty prefix. An event only inspects the indicated initial segment, so the
arbitrary default tail after the segment is irrelevant. -/
noncomputable section
open Finset Filter Topology Classical
namespace RiisUnequal

abbrev Bits := ℕ → Bool
abbrev Event := Bits → Prop

def cons (b : Bool) (s : Bits) : Bits
  | 0 => b
  | k+1 => s k

def pr (p : ℝ) : ℕ → Event → ℝ
  | 0, e => if e (fun _ => false) then 1 else 0
  | n+1, e => (1-p) * pr p n (fun s => e (cons false s)) +
              p * pr p n (fun s => e (cons true s))

def coin (p : ℝ) (w : Bits) (n : ℕ) := ∏ j ∈ range n, if w j then p else 1-p
def atPos (w : Bits) (n i : ℕ) (s : Bits) : Prop := ∀ j < n, s (i+j) = w j
def firstHit (w : Bits) (n i : ℕ) (s : Bits) : Prop :=
  atPos w n i s ∧ ∀ j < i, ¬atPos w n j s

def past (e : Event) (m : ℕ) :=
  ∀ s t, (∀ i < m, s i = t i) → (e s ↔ e t)

variable {p : ℝ} {n : ℕ}

theorem pr_bound (hp : 0 ≤ p) (hq : p ≤ 1) (m : ℕ) (e : Event) :
    0 ≤ pr p m e ∧ pr p m e ≤ 1 := by
  induction m generalizing e with
  | zero => simp only [pr];split <;> simp
  | succ n ih =>
    rw [pr]
    obtain ⟨a,b⟩ := ih (fun s => e (cons false s))
    obtain ⟨c,d⟩ := ih (fun s => e (cons true s))
    constructor
    · exact add_nonneg (mul_nonneg (sub_nonneg.mpr hq) a) (mul_nonneg hp c)
    · linarith [mul_le_mul_of_nonneg_left b (sub_nonneg.mpr hq),mul_le_mul_of_nonneg_left d hp]

@[simp] theorem pr_true (p : ℝ) (n : ℕ) : pr p n (fun _ => True) = 1 := by
  induction n <;> simp [pr, *]

@[simp] theorem pr_false (p : ℝ) (n : ℕ) : pr p n (fun _ => False) = 0 := by
  induction n <;> simp [pr, *]

theorem pr_union (p : ℝ) (m : ℕ) (a b : Event) (h : ∀ s, a s → ¬ b s) :
    pr p m (fun s => a s ∨ b s) = pr p m a + pr p m b := by
  induction m generalizing a b with
  | zero =>
    simp only [pr]
    specialize h (fun _ => false)
    split_ifs <;> norm_num
    all_goals tauto
  | succ m ih =>
    simp only [pr]
    rw [ih (fun s => a (cons false s)) (fun s => b (cons false s)) (fun _ => h _),
        ih (fun s => a (cons true s)) (fun s => b (cons true s)) (fun _ => h _)]
    ring

theorem pr_sum (p : ℝ) (m : ℕ) (a : ℕ → Event)
    (h : ∀ i j s, a i s → a j s → i=j) (k : ℕ) :
    pr p m (fun s => ∃ i < k, a i s) = ∑ i ∈ range k, pr p m (a i) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : (fun s => ∃ i < k+1, a i s) = (fun s => (∃ i<k, a i s) ∨ a k s) := by
      funext s
      apply propext
      constructor
      · rintro ⟨i,hi,ha⟩
        by_cases z : i=k
        · exact .inr (z ▸ ha)
        · exact .inl ⟨i,by omega,ha⟩
      · rintro (⟨i,hi,ha⟩|ha)
        · exact ⟨i,by omega,ha⟩
        · exact ⟨k,by omega,ha⟩
    rw [e,pr_union p m (fun s => ∃ i < k, a i s) (a k), ih,sum_range_succ]
    rintro s ⟨i,hi,ha⟩ hb
    exact (ne_of_lt hi) (h i k s ha hb)

theorem past.cons {e : Event} {m : ℕ} (h : past e (m+1)) (b : Bool) :
    past (fun s => e (RiisUnequal.cons b s)) m := by
  intro s t he
  apply h
  intro i hi
  cases i with
  | zero => rfl
  | succ i => exact he i (by omega)

theorem first_past (w : Bits) (n i : ℕ) : past (firstHit w n i) (i+n) := by
  intro s t h
  have r (j : ℕ) (hj : j ≤ i) : atPos w n j s ↔ atPos w n j t := by
    unfold atPos
    apply forall_congr'
    intro k
    apply forall_congr'
    intro hk
    rw [h (j+k) (by omega)]
  exact and_congr (r i le_rfl) (forall_congr' fun j =>
    forall_congr' fun hj => not_congr (r j (le_of_lt hj)))

theorem split_pr (p : ℝ) (m d : ℕ) (a b : Event) (ha : past a m) :
    pr p (m+d) (fun s => a s ∧ b (fun i => s (m+i))) = pr p m a * pr p d b := by
  induction m generalizing a with
  | zero =>
    by_cases h : a (fun _ => false)
    · have he : a = (fun _ => True) := funext fun s => propext
        (iff_true_intro ((ha _ s (by simp)).mp h))
      simp [he]
    · have he : a = (fun _ => False) := funext fun s => propext
        (iff_false_intro (fun z => h ((ha _ s (by simp)).mpr z)))
      simp [he]
  | succ m ih =>
    rw [Nat.succ_add]
    simp only [pr]
    simp only [Nat.succ_add,cons]
    rw [ih _ (ha.cons false),ih _ (ha.cons true)]
    ring

theorem pr_past (p : ℝ) {m : ℕ} (d : ℕ) (a : Event) (ha : past a m) :
    pr p (m+d) a = pr p m a := by
  simpa using split_pr p m d a (fun _ => True) ha

theorem pr_block (p : ℝ) (n : ℕ) (w : Bits) :
    pr p n (atPos w n 0) = coin p w n := by
  induction n generalizing w with
  | zero => simp [pr,atPos,coin]
  | succ n ih =>
    have he (b : Bool) : (fun s => atPos w (n+1) 0 (cons b s)) =
        (fun s => b=w 0 ∧ atPos (fun i => w (i+1)) n 0 s) := by
      funext s
      apply propext
      simp only [atPos,zero_add]
      constructor
      · intro h
        exact ⟨h 0 (by omega),fun i hi => h (i+1) (by omega)⟩
      · rintro ⟨h,g⟩ (_|i) hi
        · exact h
        · exact g i (by omega)
    rw [pr,he,he,coin,prod_range_succ']
    cases hw : w 0 <;> simp [ih,coin,mul_comm]


theorem pr_atPos (p : ℝ) (n i : ℕ) (w : Bits) :
    pr p (i+n) (atPos w n i) = coin p w n := by
  have h := split_pr p i n (fun _ => True) (atPos w n 0) (by simp [past])
  rw [pr_block,pr_true,one_mul] at h
  simpa [atPos] using h

def mass (p : ℝ) (w : Bits) (n i : ℕ) := pr p (i+n) (firstHit w n i)
def retEvent (w : Bits) (n d : ℕ) (s : Bits) : Prop :=
  ∀ j < n, (if d+j < n then w (d+j) else s (d+j-n)) = w j
def ret (p : ℝ) (w : Bits) (n d : ℕ) := pr p d (retEvent w n d)
def overlap (w : Bits) (n d : ℕ) := ∀ j < n-d, w (d+j) = w j

theorem mass_first (p : ℝ) (w : Bits) (n : ℕ) : mass p w n 0 = coin p w n := by
  have e : firstHit w n 0 = atPos w n 0 := by funext s; simp [firstHit]
  rw [mass,e,pr_atPos]

theorem ret_memory (p : ℝ) (w : Bits) (n d : ℕ) (hd : n ≤ d) :
    ret p w n d = coin p w n := by
  have he : retEvent w n d = atPos w n (d-n) := by
    funext s
    apply propext
    apply forall_congr'
    intro j
    apply forall_congr'
    intro hj
    rw [if_neg (by omega : ¬ d+j < n),show d+j-n = d-n+j by omega]
  have h := pr_atPos p n (d-n) w
  rw [Nat.sub_add_cancel hd] at h
  rw [ret,he,h]

theorem ret_short (p : ℝ) (w : Bits) (n d : ℕ) (hd : d ≤ n) :
    ret p w n d = if overlap w n d then coin p (fun j => w (n-d+j)) d else 0 := by
  unfold ret
  by_cases h : overlap w n d
  · have he : retEvent w n d = atPos (fun j => w (n-d+j)) d 0 := by
      funext s
      apply propext
      constructor
      · intro r j hj
        specialize r (n-d+j) (by omega)
        rwa [if_neg (by omega : ¬ d+(n-d+j)<n),show d+(n-d+j)-n=0+j by omega] at r
      · intro r j hj
        split
        · exact h j (by omega)
        · specialize r (d+j-n) (by omega)
          simpa only [show n-d+(d+j-n)=j by omega,zero_add] using r
    rw [he,pr_block,if_pos h]
  · have he : retEvent w n d = fun _ => False := by
      funext s
      apply propext
      apply iff_false_intro
      intro r
      apply h
      intro j hj
      specialize r j (by omega)
      rwa [if_pos (show d+j<n by omega)] at r
    rw [he,pr_false,if_neg h]

theorem first_joint (p : ℝ) (w : Bits) (n i d : ℕ) :
    pr p (i+d+n) (fun s => firstHit w n i s ∧ atPos w n (i+d) s) =
    mass p w n i * ret p w n d := by
  rw [mass,ret,← split_pr p (i+n) d _ _ (first_past w n i),show i+d+n=i+n+d by omega]
  congr 1
  funext s
  apply propext
  apply and_congr_right
  intro h
  apply forall_congr'
  intro j
  apply forall_congr'
  intro hj
  by_cases e : d+j<n
  · rw [if_pos e, show i+d+j=i+(d+j) by omega, h.1 _ e]
  · rw [if_neg e,show i+d+j=i+n+(d+j-n) by omega]

theorem unique_first (w : Bits) (n i j : ℕ) (s : Bits)
    (a : firstHit w n i s) (b : firstHit w n j s) : i=j := by
  rcases lt_trichotomy i j with h|h|h
  · exact False.elim (b.2 i h a.1)
  · exact h
  · exact False.elim (a.2 j h b.1)


theorem mass_convolution (p : ℝ) (w : Bits) (n t : ℕ) :
    ∑ i ∈ range (t+1), mass p w n i * ret p w n (t-i) = coin p w n := by
  let a : ℕ → Event := fun i s => firstHit w n i s ∧ atPos w n t s
  have he : (fun s => ∃ i < t+1, a i s) = atPos w n t := by
    funext s
    apply propext
    constructor
    · rintro ⟨i,_,h⟩
      exact h.2
    · intro h
      have hh : ∃ i, atPos w n i s := ⟨t,h⟩
      exact ⟨Nat.find hh,Nat.lt_succ_of_le (Nat.find_min' hh h),
        ⟨Nat.find_spec hh,fun _ => Nat.find_min hh⟩,h⟩
  have hs := pr_sum p (t+n) a (fun i j s x y => unique_first w n i j s x.1 y.1) (t+1)
  rw [he,pr_atPos] at hs
  rw [hs]
  apply sum_congr rfl
  intro i hi
  have h := first_joint p w n i (t-i)
  rw [Nat.add_sub_of_le (Nat.le_of_lt_succ (mem_range.mp hi))] at h
  exact h.symm

theorem mass_renewal (p : ℝ) (w : Bits) (n t : ℕ) :
    ∑ d ∈ range (t+1), ret p w n d * mass p w n (t-d) = coin p w n := by
  rw [← sum_range_reflect,← mass_convolution p w n t]
  apply sum_congr rfl
  intro i hi
  simp only [mem_range] at hi
  rw [show t+1-1-i=t-i by omega,show t-(t-i)=i by omega,mul_comm]

theorem mass_summable (hp : 0 < p) (hq : p < 1) (w : Bits) (n : ℕ) :
    Summable (mass p w n) := by
  apply summable_of_sum_range_le (c := 1) (fun i =>
    (pr_bound hp.le hq.le (i+n) (firstHit w n i)).1)
  intro k
  have h := (pr_bound hp.le hq.le (k+n) (fun s => ∃ i<k, firstHit w n i s)).2
  rw [pr_sum _ _ _ (unique_first w n)] at h
  refine le_trans (le_of_eq ?_) h
  apply sum_congr rfl
  intro i hi
  simp only [mem_range] at hi
  have he := pr_past p (k-i) _ (first_past w n i)
  rw [show i+n+(k-i)=k+n by omega] at he
  exact he.symm

theorem mass_total (hp : 0 < p) (hq : p < 1) (w : Bits) (n : ℕ) :
    HasSum (mass p w n) 1 := by
  let f := mass p w n
  let b := ret p w n
  let u := coin p w n
  have hpos : 0 < u := by
    apply prod_pos
    intro i _
    split
    · exact hp
    · exact sub_pos.mpr hq
  have hf : Summable f := mass_summable hp hq w n
  have he (k : ℕ) :
      (∑ i ∈ range k, f i)*u + (∑ j ∈ range (n+1), f (k+j)*b (n-j)) = u := by
    have h := mass_convolution p w n (k+n)
    rw [Nat.add_assoc, sum_range_add] at h
    rw [sum_mul]
    refine Eq.trans ?_ h
    congr 1
    · apply sum_congr rfl
      intro i hi
      rw [ret_memory p w n _ (by simp only [mem_range] at hi;omega)]
    · apply sum_congr rfl
      intro j _
      rw [show k+n-(k+j)=n-j by omega]
  have ht : Tendsto (fun k => ∑ j ∈ range (n+1), f (k+j)*b (n-j)) atTop (𝓝 0) := by
    have hv (j : ℕ) (_ : j ∈ range (n+1)) :
        Tendsto (fun k => f (k+j)*b (n-j)) atTop (𝓝 (0:ℝ)) := by
      simpa using (hf.tendsto_atTop_zero.comp (tendsto_add_atTop_nat j)).mul_const (b (n-j))
    simpa using tendsto_finset_sum (range (n+1)) hv
  have hs := (hf.hasSum.tendsto_sum_nat.mul_const u).add ht
  simp only [he,add_zero] at hs
  have eq : (∑' i, f i)*u = 1*u := by
    rw [one_mul]
    exact tendsto_nhds_unique hs tendsto_const_nhds
  exact (mul_right_cancel₀ (ne_of_gt hpos) eq) ▸ hf.hasSum

def lawOf (hp : 0 < p) (hq : p < 1) (w : Bits) (n : ℕ) : Law n where
  mass := mass p w n
  prob := coin p w n
  ret := ret p w n
  mass_nonneg := fun i => (pr_bound hp.le hq.le (i+n) (firstHit w n i)).1
  initial := mass_first p w n
  normalized := mass_total hp hq w n
  memory := ret_memory p w n
  renewal := mass_renewal p w n



end RiisUnequal


namespace RiisUnequal

/-- Independent probability of winning, with half credit for ties, for words
    whose lengths may differ. The delay index starts at the earliest hit. -/
def credit (i j : Nat) : Real := if i < j then 1 else if i=j then 1/2 else 0

noncomputable def W (p : Real) (m n : Nat) (a b : Bits) : Real :=
  ∑' i, mass p a m i * ∑' j, mass p b n j * credit (i+m) (j+n)

theorem score_half_unequal {p : Real} (hp : 0<p) (hq : p<1)
    (m n : Nat) (a b : Bits) :
    score (lawOf hp hq a m) (lawOf hp hq b n) m n = 2*W p m n a b-1 := by
  let A := lawOf hp hq a m
  let B := lawOf hp hq b n
  let w (i : Nat) := ∑' j, B.mass j * credit (i+m) (j+n)
  have Hbound (i j : Nat) : |credit i j| ≤ 1 := by
    unfold credit; split_ifs <;> norm_num [abs_of_nonneg]
  have Hw (i : Nat) : |w i| ≤ 1 := by
    have H (j : Nat) : ‖B.mass j * credit (i+m) (j+n)‖ ≤ B.mass j := by
      rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (B.mass_nonneg j)]
      exact mul_le_of_le_one_right (B.mass_nonneg j) (Hbound _ _)
    have HS := Summable.of_nonneg_of_le (fun j => norm_nonneg _) H B.normalized.summable
    rw [← Real.norm_eq_abs]
    exact (norm_tsum_le_tsum_norm HS).trans
      ((HS.tsum_le_tsum H B.normalized.summable).trans_eq B.normalized.tsum_eq)
  have He (i : Nat) :
      (∑' j, B.mass j*payoff (i+m) (j+n))=2*w i-1 := by
    unfold w
    rw [← tsum_mul_left,← B.normalized.tsum_eq, ← (((bounded_summable B _ (fun j => Hbound (i+m) (j+n))).mul_left 2).tsum_sub B.normalized.summable)]
    apply tsum_congr
    intro j
    simp only [payoff,credit]
    split_ifs <;> ring
  change (∑' i, A.mass i * ∑' j, B.mass j * payoff (i+m) (j+n)) =
    2*(∑' i, A.mass i*w i)-1
  simp_rw [He]
  rw [← tsum_mul_left,← A.normalized.tsum_eq,← (((bounded_summable A w Hw).mul_left 2).tsum_sub
        A.normalized.summable)]
  apply tsum_congr
  intro i
  rw [A.normalized.tsum_eq]
  ring

theorem actual_word_residual_positive {p : Real} (hp : 0<p) (hq : p<1)
    (m n : Nat) (hm : 0 < m) (hn : 0 < n) (a b : Bits) (T R : Nat→Real) (c M E : Real)
    (hc : 0<c)
    (hM : M ≤ splitMargin (lawOf hp hq a m) (lawOf hp hq b n) T R)
    (hE : (∑ k ∈ range (m+n), |residual (lawOf hp hq a m) (lawOf hp hq b n) T R c k|) ≤ E)
    (H : E<M) : 1/2 < W p m n a b := by
  have HP := residual_cert_positive (lawOf hp hq a m) (lawOf hp hq b n) hm hn T R c M E hc hM hE H
  rw [score_half_unequal hp hq] at HP
  linarith

theorem actual_word_residual_negative {p : Real} (hp : 0<p) (hq : p<1)
    (m n : Nat) (hm : 0 < m) (hn : 0 < n) (a b : Bits) (T R : Nat→Real) (c M E : Real)
    (hc : 0<c)
    (hM : splitMargin (lawOf hp hq a m) (lawOf hp hq b n) T R ≤ M)
    (hE : (∑ k ∈ range (m+n), |residual (lawOf hp hq a m) (lawOf hp hq b n) T R c k|) ≤ E)
    (H : M+E<0) : W p m n a b < 1/2 := by
  have HP := residual_cert_negative (lawOf hp hq a m) (lawOf hp hq b n) hm hn T R c M E hc hM hE H
  rw [score_half_unequal hp hq] at HP
  linarith

end RiisUnequal
#print axioms RiisUnequal.actual_word_residual_positive
#print axioms RiisUnequal.actual_word_residual_negative


namespace RiisUnequal
open Finset

def l1 (n : Nat) (P : Nat→Real) : Real := ∑ d ∈ range n, |P d|

theorem l1_nonneg (n : Nat) (P : Nat→Real) : 0 ≤ l1 n P := by
  exact sum_nonneg (fun i hi => abs_nonneg _)

theorem l1_add_le (n : Nat) (P Q : Nat→Real) :
    l1 n (fun i => P i+Q i) ≤ l1 n P+l1 n Q := by
  unfold l1
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  exact abs_add_le _ _

theorem split_sub (m n : Nat) (P Q P' Q' T R : Nat→Real) (k : Nat) :
    splitCoeff m n P Q T R k - splitCoeff m n P' Q' T R k =
      splitCoeff m n (fun i => P i-P' i) (fun i => Q i-Q' i) T R k := by
  unfold splitCoeff
  rw [add_sub_add_comm]
  congr 1
  · simp_rw [← sum_sub_distrib]
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro d hd
    split_ifs <;> ring
  · simp_rw [← sum_sub_distrib]
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro d hd
    split_ifs <;> ring

theorem split_l1_le (m n : Nat) (P Q T R : Nat→Real) :
    l1 (m+n) (splitCoeff m n P Q T R) ≤ l1 n T*l1 (m+1) P+l1 m R*l1 (n+1) Q := by
  have Hterm (k : Nat) :
      |splitCoeff m n P Q T R k| ≤ splitCoeff m n (fun d => |P d|) (fun d => |Q d|) (fun i => |T i|) (fun i => |R i|) k := by
    unfold splitCoeff
    apply (abs_add_le _ _).trans
    apply add_le_add
    · apply (Finset.abs_sum_le_sum_abs _ _).trans
      apply sum_le_sum
      intro i hi
      apply (Finset.abs_sum_le_sum_abs _ _).trans
      apply sum_le_sum
      intro d hd
      split_ifs <;> simp [abs_mul]
    · apply (Finset.abs_sum_le_sum_abs _ _).trans
      apply sum_le_sum
      intro i hi
      apply (Finset.abs_sum_le_sum_abs _ _).trans
      apply sum_le_sum
      intro d hd
      split_ifs <;> simp [abs_mul]
  unfold l1
  apply (sum_le_sum (fun k hk => Hterm k)).trans
  have H := split_apply m n (fun d => |P d|) (fun d => |Q d|) (fun i => |T i|) (fun i => |R i|) (fun _ => 1)
  simp only [mul_one,← sum_mul] at H
  exact H.le

theorem scaled_split (m n : Nat) (P Q T R : Nat→Real) (D : Real) (k : Nat) :
    splitCoeff m n P Q (fun i => D*T i) (fun i => D*R i) k =
      splitCoeff m n (fun d => D*P d) (fun d => D*Q d) T R k := by
  unfold splitCoeff
  congr 1 <;> apply sum_congr rfl <;> intro i hi <;> apply sum_congr rfl <;> intro d hd <;>
    split_ifs <;> ring

/-- Compare exact real coefficients to rounded ones, before checking the
    residual of an integer proposed split. -/
theorem scaled_residual_bound {m n} (A : Law m) (B : Law n)
    (P Q T R : Nat→Real) (D : Real) :
    l1 (m+n) (residual A B (fun i => D*T i) (fun i => D*R i) (D^2)) ≤
      l1 (m+n) (fun k => splitCoeff m n P Q T R k - if k=m then D^2 else 0) +
      l1 n T * l1 (m+1) (fun i => D*A.coeff i-P i) +
      l1 m R * l1 (n+1) (fun i => D*B.coeff i-Q i) := by
  let Res := fun k => splitCoeff m n P Q T R k - if k=m then D^2 else 0
  let Err := splitCoeff m n (fun i => D*A.coeff i-P i) (fun i => D*B.coeff i-Q i) T R
  have Heq : residual A B (fun i => D*T i) (fun i => D*R i) (D^2) = fun k => Res k+Err k := by
    funext k
    unfold residual Res Err
    rw [scaled_split,← split_sub]
    ring
  rw [Heq]
  have H := l1_add_le (m+n) Res Err
  have H' := split_l1_le m n (fun i => D*A.coeff i-P i) (fun i => D*B.coeff i-Q i) T R
  unfold Err at H
  unfold Res at H
  linarith

theorem mul_rounded_error (D x y U V : Real) (hD : 0 ≤ D)
    (hy : |y| ≤ 1) (hU : |U| ≤ D)
    (hxerr : |D*x-U| ≤ 1) (hyerr : |D*y-V| ≤ 1) :
    |D^2*x*y-U*V| ≤ 2*D := by
  have HE : D^2*x*y-U*V=(D*x-U)*(D*y)+U*(D*y-V) := by ring
  rw [HE]
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg hD]
  have H₁ : |D*x-U| * (D*|y|) ≤ D := by
    calc
      _ ≤ 1*(D*1) := mul_le_mul hxerr (mul_le_mul_of_nonneg_left hy hD) (mul_nonneg hD (abs_nonneg _)) (by norm_num)
      _ = D := by ring
  have H₂ : |U| * |D*y-V| ≤ D := by
    calc
      _ ≤ D*1 := mul_le_mul hU hyerr (abs_nonneg _) hD
      _ = D := by ring
  linarith

def roundedMargin (D U V : Real) (m n : Nat) (T R : Nat→Real) : Real :=
  D*(U*(∑ i ∈ range n,T i)-V*(∑ i ∈ range m,R i))+U*V*R 0

theorem rounded_margin_bound {m n} (A : Law m) (B : Law n) (T R : Nat→Real)
    (D U V : Real) (hD : 0 ≤ D) (hB : |B.prob| ≤ 1) (hU : |U| ≤ D)
    (hx : |D*A.prob-U| ≤ 1) (hy : |D*B.prob-V| ≤ 1) :
    |D*splitMargin A B (fun i => D*T i) (fun i => D*R i) - roundedMargin D U V m n T R| ≤
      D*(|(∑ i ∈ range n,T i)| + |(∑ i ∈ range m,R i)| + 2*|R 0|) := by
  let s := ∑ i ∈ range n,T i
  let t := ∑ i ∈ range m,R i
  let z := R 0
  have HE : D*splitMargin A B (fun i => D*T i) (fun i => D*R i) - roundedMargin D U V m n T R =
      D*(D*A.prob-U)*s - D*(D*B.prob-V)*t + (D^2*A.prob*B.prob-U*V)*z := by
    simp only [splitMargin,roundedMargin,← mul_sum,s,t,z]
    ring
  rw [HE]
  have H₃ := mul_rounded_error D A.prob B.prob U V hD hB hU hx hy
  calc
    _ ≤ |D*(D*A.prob-U)*s-D*(D*B.prob-V)*t|+|(D^2*A.prob*B.prob-U*V)*z| := abs_add_le _ _
    _ ≤ (|D*(D*A.prob-U)*s|+|D*(D*B.prob-V)*t|)+|(D^2*A.prob*B.prob-U*V)*z| :=
      add_le_add_right (abs_sub _ _) _
    _ ≤ D*|s|+D*|t|+2*D*|z| := by
      simp only [abs_mul,abs_of_nonneg hD]
      apply add_le_add
      · apply add_le_add
        · have Hmul := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hx hD) (abs_nonneg s)
          simpa using Hmul
        · have Hmul := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hy hD) (abs_nonneg t)
          simpa using Hmul
      · exact mul_le_mul_of_nonneg_right H₃ (abs_nonneg z)
    _ = _ := by dsimp [s,t,z]; ring

end RiisUnequal


namespace RiisUnequal
open Finset

def roundedBound (D : Real) (m n : Nat) (P Q T R : Nat→Real) (EA EB : Real) :=
  D*(l1 (m+n) (fun k => splitCoeff m n P Q T R k-if k=m then D^2 else 0)
      +EA*l1 n T+EB*l1 m R
      +|(∑ i ∈ range n,T i)|+|(∑ i ∈ range m,R i)|+2*|R 0|)

theorem rounded_score_bound {m n} (A : Law m) (B : Law n) (hm : 0 < m) (hn : 0 < n)
    (P Q T R : Nat→Real) (D U V EA EB : Real) (hD : 0 ≤ D)
    (hB : |B.prob| ≤ 1) (hU : |U| ≤ D)
    (hx : |D*A.prob-U| ≤ 1) (hy : |D*B.prob-V| ≤ 1)
    (hP : l1 (m+1) (fun i => D*A.coeff i-P i) ≤ EA)
    (hQ : l1 (n+1) (fun i => D*B.coeff i-Q i) ≤ EB) :
    |D^3*score A B m n-roundedMargin D U V m n T R| ≤
      roundedBound D m n P Q T R EA EB := by
  have Hres := residual_score_bound A B hm hn (fun i => D*T i) (fun i => D*R i) (D^2)
  have Hres' := Hres.trans (scaled_residual_bound A B P Q T R D)
  have H1 := mul_le_mul_of_nonneg_left hP (l1_nonneg n T)
  have H2 := mul_le_mul_of_nonneg_left hQ (l1_nonneg m R)
  have Hres'' :
      |D^2*score A B m n-splitMargin A B (fun i => D*T i) (fun i => D*R i)| ≤
        l1 (m+n) (fun k => splitCoeff m n P Q T R k-if k=m then D^2 else 0)
        +EA*l1 n T+EB*l1 m R := by
    rw [mul_comm EA,mul_comm EB]
    linarith
  have Hmargin := rounded_margin_bound A B T R D U V hD hB hU hx hy
  have Heq : D^3*score A B m n-roundedMargin D U V m n T R =
      D*(D^2*score A B m n-splitMargin A B (fun i => D*T i) (fun i => D*R i)) +
      (D*splitMargin A B (fun i => D*T i) (fun i => D*R i)-roundedMargin D U V m n T R) := by ring
  rw [Heq]
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_of_nonneg hD]
  have Hscaled := mul_le_mul_of_nonneg_left Hres'' hD
  unfold roundedBound
  linarith

/-- Pure integer checker quantities. No floating-point step is part of the certificate. -/
def coeffZ (m n : Nat) (P Q T R : Nat→Int) (k : Nat) : Int :=
  (∑ i ∈ range n, ∑ d ∈ range (m+1), if k=i+d then T i*P d else 0)+
  (∑ i ∈ range m, ∑ d ∈ range (n+1), if k=i+(n-d) then R i*Q d else 0)

def l1Z (n : Nat) (P : Nat→Int) : Int := ∑ d ∈ range n, |P d|

def marginZ (D U V : Int) (m n : Nat) (T R : Nat→Int) : Int :=
  D*(U*(∑ i ∈ range n,T i)-V*(∑ i ∈ range m,R i))+U*V*R 0

def boundZ (D : Int) (m n : Nat) (P Q T R : Nat→Int) (EA EB : Int) : Int :=
  D*(l1Z (m+n) (fun k => coeffZ m n P Q T R k-if k=m then D^2 else 0)
      +EA*l1Z n T+EB*l1Z m R
      +|(∑ i ∈ range n,T i)|+|(∑ i ∈ range m,R i)|+2*|R 0|)

theorem coeffZ_cast (m n : Nat) (P Q T R : Nat→Int) (k : Nat) :
    (coeffZ m n P Q T R k:Real)=splitCoeff m n (fun i => (P i:Real)) (fun i => (Q i:Real))
      (fun i => (T i:Real)) (fun i => (R i:Real)) k := by
  simp only [coeffZ,splitCoeff,Int.cast_add,Int.cast_sum,Int.cast_ite,Int.cast_mul,Int.cast_zero]

theorem l1Z_cast (n : Nat) (P : Nat→Int) :
    (l1Z n P:Real)=l1 n (fun i => (P i:Real)) := by
  simp [l1Z,l1,Int.cast_sum,Int.cast_abs]

theorem marginZ_cast (D U V : Int) (m n : Nat) (T R : Nat→Int) :
    (marginZ D U V m n T R:Real)=roundedMargin D U V m n (fun i => (T i:Real)) (fun i => (R i:Real)) := by
  simp [marginZ,roundedMargin,Int.cast_sum,Int.cast_add,Int.cast_sub,Int.cast_mul]

theorem boundZ_cast (D : Int) (m n : Nat) (P Q T R : Nat→Int) (EA EB : Int) :
    (boundZ D m n P Q T R EA EB:Real)=roundedBound D m n (fun i => (P i:Real)) (fun i => (Q i:Real))
        (fun i => (T i:Real)) (fun i => (R i:Real)) EA EB := by
  simp only [boundZ,roundedBound,Int.cast_mul,Int.cast_add,Int.cast_sub,Int.cast_pow,Int.cast_ofNat,
    Int.cast_abs,Int.cast_sum,l1Z_cast,Int.cast_ite,Int.cast_zero,coeffZ_cast]

theorem dyadic_word_positive {p : Real} (hp : 0<p) (hq : p<1) (m n : Nat) (hm : 0 < m) (hn : 0 < n)
    (a b : Bits) (P Q T R : Nat→Int) (D U V EA EB : Int) (hD : 0 < D)
    (hB : |(lawOf hp hq b n).prob| ≤ 1) (hU : |(U:Real)| ≤ D)
    (hx : |(D:Real)*(lawOf hp hq a m).prob-U| ≤ 1)
    (hy : |(D:Real)*(lawOf hp hq b n).prob-V| ≤ 1)
    (hP : l1 (m+1) (fun i => (D:Real)*(lawOf hp hq a m).coeff i-P i) ≤ EA)
    (hQ : l1 (n+1) (fun i => (D:Real)*(lawOf hp hq b n).coeff i-Q i) ≤ EB)
    (hcert : boundZ D m n P Q T R EA EB < marginZ D U V m n T R) :
    1/2 < W p m n a b := by
  have HD : (0:Real)<D := by exact_mod_cast hD
  have H := rounded_score_bound (lawOf hp hq a m) (lawOf hp hq b n) hm hn
    (fun i => (P i:Real)) (fun i => (Q i:Real)) (fun i => (T i:Real)) (fun i => (R i:Real))
    D U V EA EB HD.le hB hU hx hy hP hQ
  rw [← marginZ_cast,← boundZ_cast] at H
  have Hcert : (boundZ D m n P Q T R EA EB:Real) < marginZ D U V m n T R := by exact_mod_cast hcert
  have Hlo := (abs_le.mp H).1
  have Hscore : 0<(D:Real)^3*score (lawOf hp hq a m) (lawOf hp hq b n) m n := by linarith
  have Hpos := pos_of_mul_pos_right Hscore (by positivity : 0≤(D:Real)^3)
  rw [score_half_unequal hp hq] at Hpos
  linarith

theorem dyadic_word_negative {p : Real} (hp : 0<p) (hq : p<1) (m n : Nat) (hm : 0 < m) (hn : 0 < n)
    (a b : Bits) (P Q T R : Nat→Int) (D U V EA EB : Int) (hD : 0 < D)
    (hB : |(lawOf hp hq b n).prob| ≤ 1) (hU : |(U:Real)| ≤ D)
    (hx : |(D:Real)*(lawOf hp hq a m).prob-U| ≤ 1)
    (hy : |(D:Real)*(lawOf hp hq b n).prob-V| ≤ 1)
    (hP : l1 (m+1) (fun i => (D:Real)*(lawOf hp hq a m).coeff i-P i) ≤ EA)
    (hQ : l1 (n+1) (fun i => (D:Real)*(lawOf hp hq b n).coeff i-Q i) ≤ EB)
    (hcert : marginZ D U V m n T R + boundZ D m n P Q T R EA EB < 0) :
    W p m n a b < 1/2 := by
  have HD : (0:Real)<D := by exact_mod_cast hD
  have H := rounded_score_bound (lawOf hp hq a m) (lawOf hp hq b n) hm hn
    (fun i => (P i:Real)) (fun i => (Q i:Real)) (fun i => (T i:Real)) (fun i => (R i:Real))
    D U V EA EB HD.le hB hU hx hy hP hQ
  rw [← marginZ_cast,← boundZ_cast] at H
  have Hcert : (marginZ D U V m n T R:Real) + boundZ D m n P Q T R EA EB < 0 := by exact_mod_cast hcert
  have Hhi := (abs_le.mp H).2
  have Hscore : (D:Real)^3*score (lawOf hp hq a m) (lawOf hp hq b n) m n<0 := by linarith
  have Hneg := neg_of_mul_neg_right Hscore (by positivity : 0≤(D:Real)^3)
  rw [score_half_unequal hp hq] at Hneg
  linarith

end RiisUnequal
#print axioms RiisUnequal.dyadic_word_positive
#print axioms RiisUnequal.dyadic_word_negative

